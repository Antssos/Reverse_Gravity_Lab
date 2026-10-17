"""Apply the user's release-only content reductions before compilation."""
import re


def replace_function(code, name, body):
    start = code.index('function ' + name + '(')
    following = re.search(r'\nfunction ', code[start + 1:])
    limit = start + 1 + following.start() if following else len(code)
    endings = list(re.finditer(r'\nend(?=[ \t]*(?:\n|$))', code[start:limit]))
    if not endings:
        raise ValueError('Cannot locate release function end: ' + name)
    end = start + endings[-1].end()
    return code[:start] + body + '\n' + code[end:]


BRIDGE_FUNCTIONS = {
    'scene_bridge_motion', 'bridge_army', 'bridge_spawn', 'bridge_world',
    'bridge_backdrop', 'bridge_drones', 'bridge_drone', 'bridge_ruins',
    'bridge_fog', 'bridge_tint',
}


def preserve_game_data(before, after):
    for name in ('ending_palette', 'ending_words', 'spark_colors', 'third',
                 'fifth_poses', 'level', 'lab_pages', 'gift_words'):
        pattern = r'^' + re.escape(name) + r'='
        if len(re.findall(pattern, before, re.M)) != len(re.findall(pattern, after, re.M)):
            raise ValueError('Release trim removed gameplay data: ' + name)
    return after


def replace_once(code, old, new):
    if code.count(old) != 1:
        raise ValueError('Release trim source anchor changed: ' + old[:70])
    return code.replace(old, new, 1)


def trim_transition(code):
    original = code
    # Preserve the dialogue, reward state, level entry and normal boss intro.
    code = replace_function(code, 'scene_bridge_depart', '''function scene_bridge_depart()
 sfx(-1,3) music(-1)
 scene_bridge_enter()
end''')
    code = replace_once(code, '''  elseif s.step=="rise" or s.step=="reveal" or s.step=="exit" then
   scene_bridge_motion(s)
  elseif s.step=="black" then
   if s.age==15 then music(-1) scene_bridge_enter(true) end
   if s.age==30 then music(7,500,7) end
   if s.age>=45 then scene_resume() end
''', '')
    code = replace_once(code, '''  if s.step=="rise" or s.step=="reveal" or s.step=="exit" then bridge_backdrop()
  else third_art_world() industrial_truss(32,0,224)
   industrial_slab({x=28,y=0,w=4,h=192}) end''',
                        '''  third_art_world() industrial_truss(32,0,224)
  industrial_slab({x=28,y=0,w=4,h=192})''')
    for name in BRIDGE_FUNCTIONS:
        code = replace_function(code, name, '')
    for name in BRIDGE_FUNCTIONS:
        if name + '(' in code:
            raise ValueError('Removed transition helper still referenced: ' + name)
    return preserve_game_data(original, code)


def trim_achievement_ui(code):
    original = code
    # Keep save bits and ending-letter progression; omit the optional UI.
    for name in ('achievement_icon', 'achievement_step', 'achievement_draw', 'photo_draw'):
        code = replace_function(code, name, '')
    code = replace_function(code, 'achievement_unlock', '''function achievement_unlock(id)
 dset(31,bor(dget(31),shl(1,id-1)))
end''')
    code = re.sub(r'^achievement_(?:arts|labels|names|queue)=[^\n]*\n', '', code, flags=re.M)
    code = code.replace('achievement_step()', '').replace('achievement_draw()', '')
    code = code.replace(' achievement_queue={} achievement_toast=nil', '')
    start = code.index('  elseif main_menu==4 and not menu_exit then')
    end = code.index('  elseif s then menu_exit=false end', start)
    code = code[:start] + code[end:]
    code = replace_once(code, ' if main_menu%3==1 and menu_open then',
                        ' if main_menu==1 and menu_open then')
    code = replace_once(code, '''   if main_menu==4 then
    if photo<6 then main_menu=1 flow_prepare() flow=ord("ABCD,",photo)-33 end
   elseif flow_nodes[flow][10] or flow_nodes[flow][7]==11 then flow_enter() end''',
                        '   if flow_nodes[flow][10] then flow_enter() end')
    code = replace_once(code, ' elseif main_menu==4 and menu_open then photo_draw()\n', '\n')
    code = replace_once(code, ' elseif a!=d then main_menu=(main_menu+(a and -2 or 0))%6+1',
                        ''' elseif a!=d then
  main_menu=(main_menu+(a and -2 or 0))%6+1
  if main_menu==4 then main_menu=a and 3 or 5 end''')
    code = replace_once(code, ' if k==11 then main_menu=4 photo=n[9] return end\n', '')
    code = replace_once(code, '   if kind==11 and enabled then achievement_icon(n[9],x-8,y-7) end\n', '')
    pattern = re.compile(r'flow_nodes=dialog_rows\("([^"\n]+)"\)')
    def remove_photo_nodes(match):
        rows = [row.split('|') for row in match[1].split(';')]
        retained = [(i, row) for i, row in enumerate(rows, 1) if row[6] != '11']
        mapping = {i: n for n, (i, _) in enumerate(retained, 1)}
        for _, row in retained:
            parent = int(row[2])
            row[2] = str(mapping[parent] if parent else 0)
        return 'flow_nodes=dialog_rows("' + ';'.join('|'.join(row) for _, row in retained) + '")'
    code, count = pattern.subn(remove_photo_nodes, code)
    if count != 1:
        raise ValueError('Achievement route trim source anchor changed')
    for name in ('achievement_icon', 'achievement_step', 'achievement_draw', 'photo_draw'):
        if name + '(' in code:
            raise ValueError('Removed achievement UI still referenced: ' + name)
    return preserve_game_data(original, code)
