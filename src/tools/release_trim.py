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


def trim_achievement_ui(code,include_menu=True):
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
    if not include_menu:return preserve_game_data(original, code)
    start = code.index('  elseif main_menu==4 and not menu_exit then')
    end = code.index('  elseif s then menu_exit=false end', start)
    code = code[:start] + code[end:]
    code = replace_once(code, ' if main_menu%3==1 and menu_open then',
                        ' if main_menu==1 and menu_open then')
    code = replace_once(code, '''   if main_menu==4 then
    if photo<6 then main_menu=1 flow_prepare() flow=ord("ABCD,",photo)-33 end
   elseif flow_nodes[flow][10] then flow_enter() end''',
                        '   if flow_nodes[flow][10] then flow_enter() end')
    code = replace_once(code, ' elseif main_menu==4 and menu_open then photo_draw()\n', '\n')
    code = replace_once(code, ' elseif a!=d then main_menu=(main_menu+(a and -2 or 0))%6+1',
                        ''' elseif a!=d then
  main_menu=(main_menu+(a and -2 or 0))%6+1
  if main_menu==4 then main_menu=a and 3 or 5 end''')
    code = replace_once(code, ''' if k==11 then
  if resume then menu_start(true,n[4]) ending_enter(arg) else main_menu=4 photo=n[9] end
  return
 end
''', '')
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


def trim_menu(code, menu_source):
    original = code
    removed = set(re.findall(r'^function (\w+)\(', menu_source, re.M)) - {'save_progress','storage_set','directory_current'}
    for name in sorted(removed):
        if 'function ' + name + '(' in code:
            code = replace_function(code, name, '')
    code = re.sub(r'^menu_labels=[^\n]*\n', '', code, flags=re.M)
    code = code.replace(' storage_flush()', '')
    code = replace_once(code, ' reload(0x5e00,0,256,"ants_directory.p8")\n', '')
    code = replace_once(code, 'dset(index,value) save_dirty=true', 'dset(index,value)')
    code = replace_function(code, 'skip_update', '')
    code = replace_once(code, ' if skip_update() then return end\n', '')
    code = replace_once(code, 'if f_pressed("interact_before") then menu_begin() end',
                        'if f_pressed("interact_before") then restart_campaign() end')
    code = replace_once(code, 'key_hint("F","Return",46,118)',
                        'key_hint("F","Restart",44,118)')
    code = replace_once(code, '''  if caption and cx!=64 and main_menu>3 then choice_boxes(selected,"CONFIRM","BACK")
  else rect(cx-22,86,cx+21,94,12) ui_text("CONFIRM",cx-14,88,7) end''',
                        '  rect(cx-22,86,cx+21,94,12) ui_text("CONFIRM",cx-14,88,7)')
    code = replace_once(code, 'key_hint("P","is the only way",28,53) ui_text("to back menu",42,66,7)',
                        'key_hint("F","Restart",44,53)')
    code = code.replace('(main_menu and 10 or 12)', '12').replace('main_menu and 10 or 7', '7')
    code = replace_function(code, 'setting_value', '''function setting_value(i)
 return split("1,50,100,150,200,1")[i]
end''')
    code = replace_once(code, 'if e.mail>=32 then menu_begin()',
                        'if e.mail>=32 then restart_campaign()')
    code = replace_once(code, 'key_hint("F","Menu",96,118)',
                        'key_hint("F","Restart",84,118)')
    code = replace_once(code, '''  if dget(0)>=103 and dget(1)>=1 and dget(1)<=33 then
   flow_prepare() flow=dget(1) flow_enter(true)
  elseif dget(0)>=101 and dget(1)>=1 and dget(1)<=5 then menu_start(true) end
  if band(dget(31),7)!=0 then save_ready=true menu_begin() end
''', '')
    code = replace_once(code, 'if not save_ready or main_menu then', 'if not save_ready then')
    code += '''
function restart_campaign()
 scene=nil ending=nil fifth_story=nil bridge_loader=nil
 deployed=nil reward_open=false dialog=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="restart"
 camera() pal() palt() fillp() poke(0x5f54,0)
 reload(0x3100,0x3100,0x1200) start_round()
 f_before=true interact_before=true reward_f=true scene_f=true
end
'''
    for name in removed | {'main_menu', 'skip_update'}:
        if re.search(r'\b' + re.escape(name) + r'\b', code):
            raise ValueError('Removed menu still referenced: ' + name)
    return preserve_game_data(original, code)


def trim_save(code):
    """Keep campaign state in memory and remove persistent storage from PNGs."""
    for name in ('save_progress','storage_set','directory_current','achievement_unlock'):
        code=replace_function(code,name,'')
    code=re.sub(r'\bsave_progress\(\)', '', code)
    code=re.sub(r'\bstorage_flush\(\)', '', code)
    code=re.sub(r'\bachievement_unlock\((?:id\+1|\d+)\)', '', code)
    code=replace_once(code, ' cartdata("ants_reverse_v1")\n', '')
    code=re.sub(r'\bsave_ready=(?:true|false)\s*', '', code)
    code=re.sub(r'^save_keys=[^\n]*\n', '', code, flags=re.M)
    code=replace_once(code, '''   local id=ending=="Luna" and 1 or ending=="Terra" and 2 or 3
   storage_set(32,bor(dget(32),shl(1,id-1)))
   if dget(32)==7 then  end
''', '')
    if re.search(r'\b(?:cartdata|dget|dset|cstore|storage_set|storage_flush|save_progress|save_ready)\b',code):
        raise ValueError('Persistent storage remains in PNG release: '+str(re.findall(r'\b(?:cartdata|dget|dset|cstore|storage_set|storage_flush|save_progress|save_ready)\b',code)))
    if 'ants_directory.p8' in code:raise ValueError('External save cart remains in PNG release')
    return code
