"""PNG-only reductions of cinematics and CG; original game and UI stay shared."""
import hashlib
import json
import re
from release_trim import replace_function

REDUCED_CG=None


def function(code,name):
    match=re.search(r'^function '+re.escape(name)+r'\(',code,re.M)
    if not match:return None
    following=re.search(r'^function ',code[match.end():],re.M)
    limit=match.end()+following.start() if following else len(code)
    ends=list(re.finditer(r'^end(?=\s*(?:\n|$))',code[match.start():limit],re.M))
    if not ends:return code[match.start():limit].splitlines()[0]
    return code[match.start():match.start()+ends[-1].end()]


def configuration(code,name):
    match=re.search(r'^\s*'+re.escape(name)+r'\s*=',code,re.M)
    if not match:return None
    start=match.end()
    if code[start:start+1]!='{':return code[start:].splitlines()[0]
    depth=0
    for token in re.finditer(r'"(?:\\.|[^"\\])*"|\{|\}',code[start:]):
        if token[0]=='{':depth+=1
        elif token[0]=='}':
            depth-=1
            if depth==0:return code[start:start+token.end()]
    raise ValueError('Unclosed configuration: '+name)


def reduce_cg(code):
    """Nearest-neighbor 64x64 CG, expanded to the unchanged 128x128 frame."""
    pattern=re.compile(r'(function ending_image_load\(\)\s+decode_frame\()"([0-9a-f~]+)"')
    def reduce(match):
        global REDUCED_CG
        parts=match[2].split('~');data=parts[0]
        for part in parts[1:]:
            start=len(data)-int(part[:3],16)
            for index in range(int(part[3:5],16)):data+=data[start+index]
            data+=part[5:]
        pixels=''.join(data[i+1]*(int(data[i],16)+1) for i in range(0,len(data),2))
        assert len(pixels)==16384
        reduced=''.join(pixels[(y//2*2)*128+x//2*2] for y in range(128) for x in range(128))
        REDUCED_CG=reduced
        from pack_level3_resources import rle
        return match[1]+json.dumps(rle(reduced))
    result,n=pattern.subn(reduce,code)
    if n!=1:raise ValueError('Ending CG anchor changed')
    return result


def trim(code):
    original=code
    replacements={
        'storage_flush':'function storage_flush() end',
        'init_reverse':'function init_reverse() end',
        'update_accident':'''function update_accident()
 accident_age+=1 frame+=1
 if accident_age==30 then sfx(60,3) end
 if accident_age>=120 then
  batteries={} sparks={} debris={} smoke={} dialog=nil charge=0
  run.seen.accident=true state="title"
 end
end''',
        'draw_accident':'''function draw_accident()
 local r=min(50,accident_age/2)
 circfill(player.x+8,24,r,9) circ(player.x+8,24,r+4,10)
end''',
        'accident_dialog':'''function accident_dialog()
 draw_dialog(accident_age<60 and 3 or 4)
end''',
        'dim_workshop':'function dim_workshop() end',
        'reverse_title':'''function reverse_title(t)
 memcpy(0x6000,0xa000,0x2000)
end''',
        'draw_lab_bridge':'''function draw_lab_bridge()
 cls(0) draw_speech("Dr.Red","Hunters, deploy.\\nBring him down.",8,96)
 if bridge_age>=540 and not bridge_loader then key_hint("F","Continue",42,118) end
end''',
        'scene_begin':'''function scene_begin(kind,phase)
 scene={kind=kind,age=0,index=1} scene_f=stat(28,9)
 deployed=nil reward_open=false dialog=nil
 if kind=="bridge" then
  bridge_entry={run=run,charge=charge,gravity=1}
  if run.seen.fourth_bridge then scene_bridge_enter() return end
  state="fourth_end" scene.pages=bridge_pages
 elseif kind=="phase" then
  scene.phase=phase boss.phase=phase boss.hp=boss.max_hp
  bombs={} lasers={} laser=nil
  if phase==2 then scene.pages=dialog_rows("Dr.Red|But you're still\\nin check, WALLE.|8|96") end
 elseif kind=="finale" then
  scene.ending=type(phase)=="string" and phase or ending_resolve()
  scene.pages=dialog_rows(scene.ending=="Sol" and "Dr.Red|No moves left,\\nWALLE.|8|96;EVE|WALLE, get out!|12|64;WALLE|EVE. Keep going.|10|0" or "EVE|WALLE, move!|12|64;WALLE|EVE, no!|10|0;EVE|Now it's my turn.|12|64")
 end
 if scene and scene.pages then scene.page=scene.pages[1] end
end''',
        'scene_update':'''function scene_update()
 if ending then return ending_present_update() end
 if not scene then return false end
 local f=stat(28,9) local edge=f and not scene_f scene_f=f
 local s=scene s.age+=1
 if s.pages then
  if not edge then return true end
  s.index+=1 s.page=s.pages[s.index]
  if s.page then return true end
 elseif s.age<20 then return true end
 if s.kind=="bridge" then scene_bridge_enter()
 elseif s.kind=="phase" then
  if s.phase==3 then scene_begin("finale",ending_resolve()) else scene_resume() end
 else run.done[5]=true ending_enter(s.ending) end
 return true
end''',
        'scene_draw':'''function scene_draw()
 if ending then return ending_present_draw() end
 if not scene then return false end
 camera() pal()
 if stage==5 then fifth_world() fifth_hud()
 else camera(cam_x,cam_y) third_art_world() camera() end
 if scene.page then
  if stage==5 then fifth_page_draw(scene.page) else dialogue_page(scene.page) end
 end
 return true
end''',
    }
    for name,body in replacements.items():code=replace_function(code,name,body)
    code=code.replace(' reload(0x5e00,0,256,"ants_directory.p8")\n','')
    # Only the transition's clock changes. Loading, input gating and the next
    # level callback remain the original branches.
    code=code.replace('bridge_age=min(540,bridge_age+1)','bridge_age=min(540,bridge_age+60)')
    code=code.replace('if bridge_age==1 then','if bridge_age==60 then')
    protected=set(re.findall(r'^function (\w+)\(',original,re.M))-set(replacements)-{'_init','update_lab'}
    checked={}
    for name in sorted(protected):
        before,after=function(original,name),function(code,name)
        if before!=after:raise ValueError('Protected original function changed: '+name)
        checked[name]=hashlib.sha256(before.encode()).hexdigest()
    allowed_changes={
        '_init':lambda body:body.replace(' reload(0x5e00,0,256,"ants_directory.p8")\n',''),
        'update_lab':lambda body:body.replace('bridge_age=min(540,bridge_age+1)','bridge_age=min(540,bridge_age+60)').replace('if bridge_age==1 then','if bridge_age==60 then'),
    }
    for name,normalize in allowed_changes.items():
        if normalize(function(original,name))!=function(code,name):raise ValueError('Unapproved change in '+name)
    for name in ('level','third','fifth_config','lab','menu_labels','flow_nodes'):
        if configuration(original,name)!=configuration(code,name):
            raise ValueError('Protected original configuration changed: '+name)
    return code,{'basis':'original assembled game, before VM transforms',
                 'protected_functions':checked,'protected_functions_exact':True,
                 'protected_configurations':['level','third','fifth_config','lab','menu_labels','flow_nodes'],
                 'presentation_functions_changed':sorted(replacements),
                 'other_changes':['remove external save mirror','shorten level2-to-3 transition clock'],
                 'gameplay_runtime_tests_run':False}
