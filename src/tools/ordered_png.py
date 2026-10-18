"""Apply the six authorized removals in order to the original assembled game."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

from png_presentations import function, configuration
from release_trim import replace_function, trim_transition
from pack_pixels import compact
from rom_resources import pack
from radio_audio import with_scan
from ending_audio import with_ending_theme
from achievement_audio import with_achievement
from cart_capacity import measure, load_codec
from check_cart import token_count

ROOT=Path(__file__).resolve().parents[2]
HEADER='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'


def put(code,name,body):
    old=function(code,name)
    if old is None:raise ValueError('Missing original function: '+name)
    return code.replace(old,body,1)


def drop(code,name):
    old=function(code,name)
    return code.replace(old,'',1) if old else code


def global_drop(code,name):
    match=re.search(r'^'+re.escape(name)+r'\s*=',code,re.M)
    if not match:return code
    value=configuration(code,name)
    start=match.start();end=match.end()+len(value)
    return code[:start]+code[end:]


def once(code,old,new):
    if code.count(old)!=1:raise ValueError('PNG source anchor changed: '+old[:75])
    return code.replace(old,new,1)


def no_menu(code):
    menu=(ROOT/'src/game/main_menu.lua').read_text(encoding='utf-8-sig')
    keep={'storage_set','storage_flush','directory_current','save_progress'}
    for name in set(re.findall(r'^function (\w+)\(',menu,re.M))-keep:code=drop(code,name)
    code=global_drop(code,'menu_labels')
    code=drop(code,'skip_update').replace(' if skip_update() then return end\n','')
    code=code.replace('if main_menu then menu_update() else iteration_update() end','iteration_update()')
    code=code.replace('if main_menu then menu_cached_draw() else iteration_draw() end','iteration_draw()')
    code=code.replace('menu_begin()','restart_campaign()')
    code=once(code,'''  if dget(0)>=103 and dget(1)>=1 and dget(1)<=33 then
   flow_prepare() flow=dget(1) flow_enter(true)
  elseif dget(0)>=101 and dget(1)>=1 and dget(1)<=5 then menu_start(true) end
  if band(dget(31),7)!=0 then save_ready=true restart_campaign() end
''','')
    code=put(code,'setting_value','''function setting_value(i)
 return split("1,50,100,150,200,1")[i]
end''')
    code=once(code,'''  if caption and cx!=64 and main_menu>3 then choice_boxes(selected,"CONFIRM","BACK")
  else rect(cx-22,86,cx+21,94,12) ui_text("CONFIRM",cx-14,88,7) end''',
        '  rect(cx-22,86,cx+21,94,12) ui_text("CONFIRM",cx-14,88,7)')
    code=code.replace('if not save_ready or main_menu then','if not save_ready then')
    code=code.replace('(main_menu and 10 or 12)','12').replace('main_menu and 10 or 7','7')
    code=code.replace('key_hint("P","is the only way",28,53) ui_text("to back menu",42,66,7)', 'key_hint("F","Restart",44,53)')
    code=code.replace('key_hint("F","Menu",96,118)','key_hint("F","Restart",84,118)')
    code+='''
function restart_campaign()
 scene=nil ending=nil fifth_story=nil bridge_loader=nil
 deployed=nil reward_open=false dialog=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="restart" camera() pal() palt() fillp() poke(0x5f54,0)
 reload(0x3100,0x3100,0x1200) start_round()
 f_before=true interact_before=true reward_f=true scene_f=true
end
'''
    if re.search(r'\b(?:main_menu|menu_begin|menu_start|flow_prepare|menu_cached_draw)\b',code):
        raise ValueError('Menu reference remains')
    return code


def no_save(code):
    for name in ('save_progress','storage_set','storage_flush','directory_current'):code=drop(code,name)
    code=code.replace('save_progress()','').replace('storage_flush()','')
    code=put(code,'achievement_unlock','function achievement_unlock(id) end')
    code=once(code,' cartdata("ants_reverse_v1")\n','')
    code=once(code,' reload(0x5e00,0,256,"ants_directory.p8")\n','')
    code=re.sub(r'\bsave_ready=(?:true|false)\s*','',code)
    code=global_drop(code,'save_keys')
    code=once(code,'''   local id=ending=="Luna" and 1 or ending=="Terra" and 2 or 3
   storage_set(32,bor(dget(32),shl(1,id-1)))
   if dget(32)==7 then achievement_unlock(4) end
''','')
    if re.search(r'\b(?:cartdata|dget|dset|cstore|storage_set|storage_flush|save_progress|save_ready)\b',code):
        raise ValueError('Save-system reference remains')
    return code


def no_achievements(code):
    for name in ('achievement_icon','achievement_unlock','achievement_step','achievement_draw','photo_draw'):code=drop(code,name)
    code=re.sub(r'\bachievement_unlock\([^)]*\)','',code)
    code=code.replace('achievement_step()','').replace('achievement_draw()','')
    code=re.sub(r'^achievement_\w+=[^\n]*\n','',code,flags=re.M)
    if re.search(r'\bachievement_\w+\b',code):raise ValueError('Achievement reference remains')
    return code


def no_bridge(code):
    code=trim_transition(code)
    old=function(code,'scene_begin')
    a=old.index(' if kind=="bridge" then');b=old.index(' elseif kind=="phase" then',a)
    changed=old[:a]+''' if kind=="bridge" then
  bridge_entry={run=run,charge=charge,gravity=1}
  run.seen.fourth_bridge=true scene=nil start_fifth(bridge_entry) return
'''+old[b:]
    code=put(code,'scene_begin',changed)
    old=function(code,'scene_update');a=old.index(' if s.kind=="bridge" then');b=old.index(' elseif s.kind=="phase" then',a)
    code=put(code,'scene_update',old[:a]+' if s.kind=="phase" then'+old[b+len(' elseif s.kind=="phase" then'):])
    old=function(code,'scene_draw');a=old.index(' if stage==5 then');b=old.index(' if s.step=="signal" then',a)
    code=put(code,'scene_draw',old[:a]+' fifth_world(s.scale) fifth_hud()\n'+old[b:])
    for name in ('scene_bridge_depart','scene_bridge_enter'):code=drop(code,name)
    code=global_drop(code,'bridge_pages')
    return code


def no_martius(code):
    # Remove the invitation/refusal branch entirely. The existing objective,
    # pod contact, inverted-gravity check and lab_complete callback stay intact.
    code=once(code,'state="lab_invite" invite_page=1 choice=nil choice_ready=false interact_before=true music(-1)','lab_complete()')
    old=function(code,'update_lab');a=old.index(' if state=="lab_reject" then');b=old.index(' if brief_page then',a)
    code=put(code,'update_lab',old[:a]+old[b:])
    old=function(code,'draw_lab');a=old.index(' if state=="lab_reject" then');b=old.index(' if state=="lab_dead" then',a)
    code=put(code,'draw_lab',old[:a]+old[b:])
    old=function(code,'modal_popup');a=old.index(' elseif state=="lab_invite" then');b=old.index(' elseif state=="choice" then',a)
    code=put(code,'modal_popup',old[:a]+old[b:])
    if re.search(r'Marti(?:us|s)|lab_reject|lab_invite|invite_page|NINE TO FIVE',code,re.I):raise ValueError('Martius branch reference remains')
    return code


def no_story(code):
    code=code.replace(' if state=="gift_intro" then gift_intro_update() return end\n','')
    code=code.replace(' if state=="gift_intro" then gift_intro_draw() end\n','')
    code=code.replace(' if warehouse_advance(edge) then return end\n','')
    code=put(code,'finish','''function finish()
 if state!="play" then return end
 run.done[stage]=true run.seen.gifts=true run.pending=1
 state="delivery_wait" delivery_wait=30
end''')
    code=put(code,'warehouse_talk','''function warehouse_talk(first,last)
 dialog=nil dialog_line=(last or first)+1
end''')
    code=put(code,'warehouse_advance','function warehouse_advance(edge) return false end')
    code=put(code,'warehouse_overlay','''function warehouse_overlay()
 if state=="choice" then modal_popup(choice) end
end''')
    code=put(code,'fifth_talk','''function fifth_talk(kind)
 run.seen.fifth_intro=true fifth_story=nil
end''')
    code=put(code,'scene_begin','''function scene_begin(kind,phase)
 scene=nil deployed=nil reward_open=false dialog=nil
 if kind=="bridge" then
  bridge_entry={run=run,charge=charge,gravity=1}
  run.seen.fourth_bridge=true start_fifth(bridge_entry)
 elseif kind=="phase" then
  if phase==3 then run.done[5]=true ending_enter(ending_resolve()) end
 else run.done[5]=true ending_enter(type(phase)=="string" and phase or ending_resolve()) end
end''')
    code=put(code,'scene_update','''function scene_update()
 if ending then return ending_present_update() end
 return false
end''')
    code=put(code,'scene_draw','''function scene_draw()
 if ending then return ending_present_draw() end
 return false
end''')
    code=put(code,'draw_reward','''function draw_reward()
 if reward_open then
  modal_popup(reward_choice)
  if reward_warning then ui_text("MECH REQUIRED",30,16,8) end
 end
end''')
    # All retained callers are gameplay choices, so remove letter/notice paths.
    old=function(code,'modal_popup')
    old=old.replace('selected,letter,overlay,caption','selected')
    old=old.replace('camera() if not overlay then pal() end popup_frame()','camera() pal() popup_frame()')
    a=old.index(' local cx=caption==');b=old.index(" -- EVE's white shell",a)
    old=old[:a]+' line(83,42,83,86,12)\n'+old[b:]
    a=old.index(' end\n end\n if letter then');b=old.index(' elseif state=="choice" then',a)
    old=old[:a]+' if state=="choice" then'+old[b+len(' elseif state=="choice" then'):]
    old=old.replace(' if not letter then\n','').replace('  key_hint("F","Confirm",73,104)\n end','  key_hint("F","Confirm",73,104)')
    code=put(code,'modal_popup',old)
    old=function(code,'reward_update')
    a=old.index('   if reward_page<=2 then');b=old.index('   local a,d=',a)
    code=put(code,'reward_update',old[:a]+old[b:])
    old=function(code,'base_update');a=old.index(' if tutorial then');b=old.index(' if drone then',a)
    old=old[:a]+old[b:]
    a=old.index(' if charge>=level.capacity and not collection_guidance then');b=old.index(' step_particles(sparks,0.08)',a)
    code=put(code,'base_update',old[:a]+old[b:])
    old=function(code,'base_draw')
    a=old.index(' if state=="play" then\n');b=old.index('\nend',a)
    code=put(code,'base_draw',old[:a]+old[b:])
    old=function(code,'start_round')
    old=old.replace('tutorial="intro"','tutorial=nil').replace('delivery_unlocked=false','delivery_unlocked=true')
    old=old.replace('collection_guidance=false','collection_guidance=true')
    old=re.sub(r'^ if run\.seen\.(?:intro|delivery) then[^\n]*\n','',old,flags=re.M)
    code=put(code,'start_round',old)
    old=function(code,'start_lab');a=old.index(' brief_page=1');b=old.index('\nend',a)
    code=put(code,'start_lab',old[:a]+' brief_page=nil run.seen.lab=true\n'+old[b:])
    old=function(code,'update_lab').replace(' if brief_page then update_lab_briefing() return end\n','')
    code=put(code,'update_lab',old)
    old=function(code,'draw_lab').replace(' if brief_page then draw_lab_briefing() end\n','')
    code=put(code,'draw_lab',old)
    code=put(code,'draw_lab_bridge','''function draw_lab_bridge()
 cls(0) ui_text("AREA CLEAR",44,52,12)
 if bridge_age>=540 and not bridge_loader then key_hint("F","Continue",42,112) end
end''')
    code=put(code,'update_accident','''function update_accident()
 accident_age+=1 frame+=1
 if accident_age==30 then sfx(60,3) end
 if accident_age>=120 then
  batteries={} sparks={} debris={} smoke={} dialog=nil charge=0
  run.seen.accident=true state="title"
 end
end''')
    code=put(code,'draw_accident','''function draw_accident()
 circ(player.x+8,24,min(50,accident_age/2),9)
end''')
    code=put(code,'accident_dialog','function accident_dialog() end')
    code=put(code,'reverse_title','''function reverse_title(t)
 memcpy(0x6000,0xa000,0x2000)
end''')
    code=put(code,'init_reverse','function init_reverse() end')
    old=function(code,'robot').replace(' if scene and scene.rotation then robot_turn(player,scene.rotation) return end\n','')
    a=old.index(' if state=="accident" and accident_age>=270 then');b=old.index(' palt(0,false) palt(15,true)',a)
    code=put(code,'robot',old[:a]+old[b:])
    code=remove_title_transition(code)
    code=put(code,'ending_present_begin','''function ending_present_begin(name)
 scene=nil ending=name state="ending" deployed=nil reward_open=false dialog=nil fifth_story=nil
 camera() pal() palt() fillp() poke(0x5f54,0)
 ending_image_load() memcpy(0x6000,0x8000,0x2000) ending_title(12,13)
 memcpy(0x8000,0x6000,0x2000) ending_theme()
end''')
    code=put(code,'ending_present_update','''function ending_present_update()
 if not ending then return false end
 if key_pressed(9,"ending_f") then restart_campaign() end
 return true
end''')
    code=put(code,'ending_present_draw','''function ending_present_draw()
 if not ending then return false end
 camera() pal() palt() fillp() poke(0x5f54,0)
 for i=1,16 do pal(i-1,ending_palette[i],1) end
 memcpy(0x6000,0x8000,0x2000)
 ui_text("by Ants",50,108,12) key_hint("F","Restart",84,118)
 return true
end''')
    for name in ('tutorial_pages','warehouse_pages','lab_pages','bridge_pages','bridge_text','ending_words'):code=global_drop(code,name)
    # Story-only entry points must not remain reachable through an input branch.
    old=function(code,'fifth_update');a=old.index(' if fifth_story then');b=old.index(' if state!="play"',a)
    code=put(code,'fifth_update',old[:a]+old[b:])
    code=code.replace(' if fifth_story then fifth_page_draw(fifth_pages[fifth_page]) end\n','')
    return code


def remove_title_transition(code):
    # This is the factory-to-lab title animation, not a playable map or HUD.
    old=function(code,'update_accident')
    code=put(code,'update_accident',old.replace('run.seen.accident=true state="title"','run.seen.accident=true start_lab()'))
    old=function(code,'base_update')
    a=old.index(' if state=="dead" or state=="title" then');b=old.index('\n end',a)+len('\n end')
    code=put(code,'base_update',old[:a]+' if state=="dead" then menu_continue(start_round) return end'+old[b:])
    old=function(code,'base_draw')
    a=old.index(' if state=="title" then');b=old.index(' local shake=',a)
    code=put(code,'base_draw',old[:a]+old[b:])
    code=drop(code,'cache_titles').replace(' cache_titles()\n','')
    code=global_drop(code,'title_frames')
    return code


def no_presentations(code):
    """Remove scene time while keeping the original playable geometry changes."""
    old=function(code,'start_round').replace('drone={x=player.x+26,y=player.y-18}','drone=nil')
    code=put(code,'start_round',old)
    old=function(code,'base_update')
    a=old.index(' if drone then');b=old.index(' if state!="play" then',a)
    code=put(code,'base_update',old[:a]+old[b:])
    old=function(code,'base_draw').replace(' draw_drone()\n','')
    a=old.index(' local shake=');b=old.index(' workshop()',a)
    old=old[:a]+' camera(flr(cam_x),flr(cam_y))\n'+old[b:]
    code=put(code,'base_draw',old)
    code=put(code,'finish','''function finish()
 if state!="play" then return end
 run.done[1]=true run.seen.gifts=true run.pending=1
 charge=0 start_lab()
end''')
    code=put(code,'lab_complete','''function lab_complete()
 run.done[2]=true run.seen.bridge=true
 state="lab_clear" bridge_age=nil charge=0
 load_third_resources() music(0,0,7) start_third()
end''')
    old=function(code,'update_lab')
    a=old.index(' elseif state=="lab_clear" then');b=old.index(' player.immune=',a)
    code=put(code,'update_lab',old[:a]+' end\n'+old[b:])
    old=function(code,'draw_lab')
    a=old.index(' elseif state=="lab_clear" then');b=old.index('\n end',a)
    old=old[:a]+old[b:]
    code=put(code,'draw_lab',old)
    code=put(code,'warehouse_capture','''function warehouse_capture()
 if stage!=3 or state!="play" then return end
 run.done[3]=true
 -- Apply the original post-capture world state immediately, without a scene.
 eva=nil del(platforms,exit_floor) gate=nil rebuild_third_solids()
 reload(0x3100,0x3100,0x1200) music(7,0,7)
 flashes={{x=236,y=56,life=0,scar=true}}
 state="choice" choice_ready=false choice=nil
end''')
    old=function(code,'warehouse_scene');a=old.index(' if state=="capture" then');b=old.index(' elseif state=="choice" then',a)
    code=put(code,'warehouse_scene',old[:a]+' if state=="choice" then'+old[b+len(' elseif state=="choice" then'):])
    old=function(code,'third_art_world')
    old=old.replace('   if state=="capture" and not eva then draw_explosion(f.y,160-f.life,8)\n   else motif(9+min(3,flr((12-f.life)/3)),f.x-16,f.y-16) end',
                    '   motif(9+min(3,flr((12-f.life)/3)),f.x-16,f.y-16)')
    code=put(code,'third_art_world',old)
    code=put(code,'update_third',function(code,'update_third').replace('state=="capture" or state=="choice"','state=="choice"'))
    old=function(code,'fifth_world')
    old=old.replace('if not (scene and scene.kind=="finale" and scene.ending=="Sol" and scene.step!="speech") and (scene or player.immune==0 or frame%4<2) then','if player.immune==0 or frame%4<2 then')
    old=old.replace('  if scene and scene.rotation then robot_turn(player,scene.rotation,z,fifth_left)\n  else sspr','  sspr')
    old=old.replace('16*z,16*z,facing_left,gravity<0) end','16*z,16*z,facing_left,gravity<0)')
    code=put(code,'fifth_world',old)
    code=put(code,'ending_present_begin','''function ending_present_begin(name)
 scene=nil ending=name state="ending" deployed=nil reward_open=false dialog=nil fifth_story=nil
 camera() pal() palt() fillp() poke(0x5f54,0) music(-1)
end''')
    code=put(code,'ending_present_draw','''function ending_present_draw()
 if not ending then return false end
 camera() pal() palt() fillp() cls(0)
 ui_text("ENDING",52,44,12) ui_text(ending,64-#ending*2,60,7)
 ui_text("by Ants",50,88,6) key_hint("F","Restart",44,108)
 return true
end''')
    # These are presentation helpers, never gameplay drones or combat effects.
    for name in ('update_drone','update_approach','begin_accident','update_accident','draw_accident','init_reverse','lab_bridge_done','draw_lab_bridge'):
        code=drop(code,name)
    code=code.replace(' init_reverse()\n','')
    code=code.replace(' if state=="accident" then draw_accident() end\n','')
    return code


STEPS=[('menu',no_menu),('save',no_save),('achievements',no_achievements),
       ('level4_to_5_scene',no_bridge),('martius',no_martius),('dialogue_story',no_story),('all_presentations_and_level1_drone',no_presentations)]


def prune(code):
    bodies={name:function(code,name) for name in re.findall(r'^function (\w+)\(',code,re.M)}
    top=code
    for body in bodies.values():top=top.replace(body,'',1)
    def names(text):
        text=re.sub(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|--[^\n]*',' ',text)
        return set(re.findall(r'\b[A-Za-z_]\w*\b',text))&bodies.keys()
    reachable={'_init','_update','_draw'}|names(top)
    pending=list(reachable)
    while pending:
        name=pending.pop()
        for child in names(bodies.get(name,''))-reachable:
            reachable.add(child);pending.append(child)
    for name,body in bodies.items():
        if name not in reachable:code=code.replace(body,'',1)
    return code


def native_candidate(code,art,path,audio):
    # Use the original dictionary baked by the shared assembler. Compacting
    # strings is lossless and ROM references use the original reload helper.
    code=prune(code)
    from inline_config import pack as inline_config
    from reuse_aliases import pack as aliases
    from minify_names import pack as minify
    from pack_tables import pack as tables
    code=inline_config(aliases(code))
    code=tables(code)
    code=compact(code,'decode_frame')
    code,art,rom=pack(code,art)
    code,ids=minify(code)
    raw=path.with_name(path.stem+'-source.p8')
    raw.write_text(HEADER+code+'\n'+art+'\n'+audio,encoding='utf-8')
    codec=ROOT/'tmp/shrinko8'
    subprocess.run([sys.executable,str(codec/'shrinko8.py'),str(raw),str(path),
                    '--minify-safe-only','--no-minify-rename'],cwd=ROOT,check=True)
    capacity=measure(path)
    tokens,_=token_count(path,path.parent)
    capacity.update(tokens=tokens,token_limit=8192)
    print(path.stem,capacity,flush=True)
    return capacity,ids,rom


def image_pixels(value):
    pieces=value.split('~');data=pieces[0]
    for part in pieces[1:]:
        start=len(data)-int(part[:3],16)
        for index in range(int(part[3:5],16)):data+=data[start+index]
        data+=part[5:]
    return ''.join(data[i+1]*(int(data[i],16)+1) for i in range(0,len(data),2))


def reduced_images(code,resolution,block=2):
    from pack_level3_resources import rle
    expected={}
    def reduce(value,size):
        pixels=image_pixels(value)
        assert len(pixels)==16384
        step=128//size
        return ''.join(pixels[y//step*step*128+x//step*step] for y in range(128) for x in range(128))
    import collections
    palette=[(0,0,0),(29,43,83),(126,37,83),(0,135,81),(171,82,54),(95,87,79),(194,195,199),(255,241,232),(255,0,77),(255,163,0),(255,236,39),(0,228,54),(41,173,255),(131,118,156),(255,119,168),(255,204,170)]
    keep=[0,5,7,8,10,12,15]
    mapping={i:min(keep,key=lambda j:sum((a-b)**2 for a,b in zip(palette[i],palette[j]))) for i in range(16)}
    def quantize(pixels,actors=False):
        height=len(pixels)//128;out=list(pixels)
        for y in range(0,height,block):
            for x in range(0,128,block):
                colors=[int(pixels[yy*128+xx],16) if actors else mapping[int(pixels[yy*128+xx],16)] for yy in range(y,min(y+block,height)) for xx in range(x,x+block)]
                if any(c!=15 for c in colors):colors=[c for c in colors if c!=15]
                c=collections.Counter(colors).most_common(1)[0][0]
                for yy in range(y,min(y+block,height)):
                    for xx in range(x,x+block):out[yy*128+xx]=format(c,'x')
        if actors:
            # Restore original pixels/colors for actors, slabs, pods and device.
            for x,y,w,h in ((0,0,128,16),(0,16,16,16),(0,56,24,16),
                            (16,16,8,8),(0,96,24,32),(120,48,8,16)):
                for yy in range(y,y+h):out[yy*128+x:yy*128+x+w]=pixels[yy*128+x:yy*128+x+w]
                assert all(''.join(out[yy*128+x:yy*128+x+w])==pixels[yy*128+x:yy*128+x+w] for yy in range(y,y+h))
        return ''.join(out)
    base_match=re.search(r'function restore_base\(\)\s+decode_frame\("([0-9a-f~]+)"',code)
    base=image_pixels(base_match[1]);base_reduced=quantize(base,True)
    def graphics(match):
        value=match[1];args=match[2];name=re.findall(r'^function (\w+)',code[:match.start()],re.M)[-1]
        pixels=image_pixels(value)
        if name=='restore_base' and args.startswith('0,'):
            pixels=base_reduced;expected['base_sprite']=pixels
        elif name=='load_third_resources' and args.startswith('0,'):
            restored=''.join(format(int(a,16)^int(b,16),'x') for a,b in zip(pixels,base))
            reduced=quantize(restored,True)
            pixels=''.join(format(int(a,16)^int(b,16),'x') for a,b in zip(reduced,base_reduced))
            expected['third_sprite_delta']=pixels
        elif name in ('motif','draw_portrait'):
            original=pixels;pixels=quantize(pixels)
            if name=='motif':
                # The 47x47 gravity instrument is motif 20, at atlas origin.
                frame=configuration(code,'motif_frames')
                rows=json.loads(re.search(r'"[^"]*"',frame)[0]).split(';')
                x,y,w,h=map(int,rows[19].split('|'))
                restored=list(pixels)
                for yy in range(y,y+h):restored[yy*128+x:yy*128+x+w]=original[yy*128+x:yy*128+x+w]
                assert all(''.join(restored[yy*128+x:yy*128+x+w])==original[yy*128+x:yy*128+x+w] for yy in range(y,y+h))
                pixels=''.join(restored)
            expected[name+'_atlas']=pixels
        else:return match[0]
        return 'decode_frame('+json.dumps(rle(pixels))+','+args
    code=re.sub(r'decode_frame\("([0-9a-f~]+)",([^\n]+)',graphics,code)
    pattern=re.compile(r'(function ending_image_load\(\)\s+decode_frame\()"([0-9a-f~]+)"')
    def ending(match):
        pixels=reduce(match[2],resolution);expected['ending_cg']=pixels
        return match[1]+json.dumps(rle(pixels))
    code,n=pattern.subn(ending,code)
    if n!=1 and function(code,'ending_image_load'):raise ValueError('Missing ending CG')
    match=re.search(r'^title_frames=\{("(?:\\.|[^"\\])*")[^\n]*',code,re.M)
    if match:
        title=reduce(json.loads(match[1]),64);expected['title_frame']=title
        code=code[:match.start()]+'title_frames={'+json.dumps(rle(title))+'}'+code[match.end():]
        code=put(code,'cache_titles','''function cache_titles()
 decode_frame(title_frames[1],0x8000,0x2000)
 memcpy(0xa000,0x8000,0x2000)
end''')
    for name,resource in (('ui_text','ui_font'),('load_third_resources','third_audio')):
        body=function(code,name)
        match=re.search(r'decode_frame\("([0-9a-f~]+)",0x(?:5600|3100),',body)
        if not match:raise ValueError('Missing original resource: '+resource)
        expected[resource]=image_pixels(match[1])
    # Retrain the pixel dictionary for the actual retained, reduced resources.
    code=code[code.index('function unpack_text'):]
    from pack_pixels import helpers
    return helpers(code)+'\n'+code,expected


def binary_candidate(code,art,work,resolution=64,block=2):
    from inline_config import pack as inline_config
    from reuse_aliases import pack as aliases
    from minify_names import pack as minify
    from pack_tables import pack as tables
    from binary_programs import compile,quote_bytes
    # The shared assembler lowers these input helpers after its old PNG hook.
    # Apply the same lowering here before compiling the original functions.
    code=re.sub(r'\bf_pressed\(', 'key_pressed(9,',code)
    code=re.sub(r'\bedge_key\(', 'key_pressed(',code)
    code,expected=reduced_images(prune(code),resolution,block)
    code=tables(inline_config(aliases(code)))
    # Catch missing shared helpers before their names become binary operands.
    from minify_names import RESERVED
    masked=re.sub(r'"(?:\\.|[^"\\])*"|--[^\n]*',' ',code)
    declared=set(re.findall(r'function (\w+)\(',masked))
    for local_name,function_name in re.findall(r'\blocal (\w+)|\b(\w+)\s*=\s*function',masked):
        declared.update((local_name,function_name))
    declared.update(re.findall(r'\b(\w+)\s*=\s*[A-Za-z_]\w*',masked))
    params={v.strip() for group in re.findall(r'function \w+\(([^)]*)\)',masked) for v in group.split(',')}
    missing=set(re.findall(r'\b([A-Za-z_]\w*)\(',masked))-declared-params-RESERVED
    if missing:raise ValueError('Unresolved original call targets: '+','.join(sorted(missing)))
    code=compact(code,'decode_frame')
    code,art,rom=pack(code,art)
    audio=with_ending_theme(with_scan((ROOT/'src/data/audio.p8data').read_text()))
    read_cart,write_cart,CartFormat=load_codec()
    audio_path=work/'original-audio.p8'
    audio_path.write_text(HEADER+'\n'+art+'\n'+audio,encoding='utf-8')
    original_cart=read_cart(str(audio_path))
    audio_bytes=bytes(original_cart.rom[0x3100:0x4300])
    code=code.replace('reload(0x3100,0x3100,0x1200)','_brestore_audio()')
    code,ids=minify(code)
    audio_alias=ids.get('_brestore_audio','_brestore_audio')
    if audio_alias!='_brestore_audio':
        parts=re.split(r'("(?:\\.|[^"\\])*")',code)
        code=''.join(part if i%2 else re.sub(r'\b'+re.escape(audio_alias)+r'\b','_brestore_audio',part) for i,part in enumerate(parts))
    protected={'decode_frame','unpack_text','unpack_pixels','motif','fifth_world','fourth_fog','mini_world','robot_turn',
               'cell_step','step_projectiles','fifth_cache_gun','overlap','touch','integrate',
               'step_particles','draw_cells','draw_sparks'}
    code,packed,programs=compile(code,{ids.get(n,n) for n in protected},audio_bytes)
    programs.pop('_packed',None)
    words=programs.pop('_words')
    count=min(0x4300-rom['bytes'],len(packed))
    code=code.replace('ROMSTART',str(rom['bytes'])).replace('ROMCOUNT',str(count))
    code='_bs='+quote_bytes(packed[count:])+'\n'+code
    raw=work/f'binary-{resolution}-source.p8'
    raw.write_text(HEADER+code+'\n'+art+'\n'+audio,encoding='utf-8')
    cart=read_cart(str(raw))
    for i,value in enumerate(packed[:count]):cart.rom.set8(rom['bytes']+i,value)
    write_cart(str(raw),cart,CartFormat.p8)
    path=work/f'binary-{resolution}.p8'
    subprocess.run([sys.executable,str(ROOT/'tmp/shrinko8/shrinko8.py'),str(raw),str(path),
                    '--minify-safe-only','--no-minify-rename'],cwd=ROOT,check=True)
    capacity=measure(path);tokens,_=token_count(path,work)
    capacity.update(tokens=tokens,token_limit=8192)
    programs.update(offloaded_bytes=count,ending_cg_resolution=resolution,capacity=capacity,
                    ids=ids,expected_resources=expected,rom=rom,literal_pool=words)
    (work/f'binary-{resolution}.json').write_text(json.dumps(programs,indent=2)+'\n',encoding='utf-8')
    print('Binary original gameplay',programs['functions'],capacity,flush=True)
    return path,programs


def build(code,art,work):
    work.mkdir(parents=True,exist_ok=True)
    (work/'ordered-original.lua').write_text(code,encoding='utf-8')
    baseline=code
    audio_base=with_ending_theme(with_scan((ROOT/'src/data/audio.p8data').read_text()))
    rows=[]
    for index,(name,apply) in enumerate(STEPS,1):
        code=apply(code)
        (work/f'ordered-{index}-{name}.lua').write_text(code,encoding='utf-8')
        cap,ids,rom=native_candidate(code,art,work/f'ordered-{index}-{name}.p8',
                                     with_achievement(audio_base) if index<3 else audio_base)
        rows.append({'step':index,'removed':name,**cap})
        (work/'ordered-removals.json').write_text(json.dumps(rows,indent=2)+'\n',encoding='utf-8')
    (work/'ordered-final.lua').write_text(prune(code),encoding='utf-8')
    return finalize(baseline,prune(code),art,work,rows)


PRESENTATION_CHANGES=set("_init start_round finish base_update update_accident draw_accident robot base_draw init_reverse start_lab lab_unload update_lab draw_lab draw_lab_bridge warehouse_talk warehouse_overlay setting_value reward_update modal_popup draw_reward choice_boxes iteration_update iteration_draw ending_enter scene_begin scene_update start_fifth fifth_talk fifth_update fifth_draw scene_draw ending_present_begin ending_present_update ending_present_draw update_third _update _draw restart_campaign lab_complete warehouse_capture warehouse_scene fifth_world".split())


def finalize(original,code,art,work,rows):
    """Fail closed on gameplay changes, capacity overflow or damaged resources."""
    from audit_resources import audit
    from binary_programs import inflate_check
    from pack_pixels import ALPHABET
    checked={};changed=[]
    presentation_changes=PRESENTATION_CHANGES|{'third_art_world'}
    for name in re.findall(r'^function (\w+)\(',code,re.M):
        before,after=function(original,name),function(code,name)
        if before==after:checked[name]=hashlib.sha256(before.encode()).hexdigest()
        elif name not in presentation_changes:raise ValueError('Unapproved original function change: '+name)
        else:changed.append(name)
    required='lab_layout new_player player_input player_animation integrate integrate_y move_player contact_hurt check_blades deposit lab_solids lab_move round_enter collect_cell cell_budget collector_step register_cell cell_step deploy_update deployed_move start_third start_fourth third_transport third_flip launch_bomb step_projectiles aircraft_update eva_step fourth_route fifth_reset fifth_projectiles fifth_phase_begin fifth_damage fifth_beam_box fifth_laser fifth_attacks fifth_turret fifth_feed fifth_distance fifth_pits draw_charge key_hint power_hint pair_hint popup_frame fifth_hud fifth_gravity'.split()
    for name in required:
        if name not in checked:raise ValueError('Missing protected original function: '+name)
    for name in ('level','third','fifth_config','lab'):
        if configuration(original,name)!=configuration(code,name):raise ValueError('Original map/configuration changed: '+name)
    forbidden=r'\b(?:cartdata|dget|dset|cstore|save_progress|storage_flush|storage_set|main_menu|menu_begin|menu_update|menu_cached_draw|flow_enter|achievement_\w+|lab_invite|lab_reject|invite_page|draw_speech|dialogue_page|draw_dialog|gift_intro_update|gift_intro_draw)\b|Marti(?:us|s)|ants_directory'
    if re.search(forbidden,code,re.I):raise ValueError('A removed system remains reachable')
    path,meta=binary_candidate(code,art,work,32,2)
    cap=meta['capacity']
    if cap['tokens']>8192 or cap['characters']>65535 or cap['compressed_over_limit']:
        raise ValueError('Original-gameplay PNG candidate exceeds capacity')
    read_cart,_,_=load_codec()
    cart=read_cart(str(path))
    # Recover the actual final cartridge bytes, including the inline remainder.
    from pico_process import Source
    from pico_tokenize import tokenize,parse_string_literal
    tokens,errors=tokenize(Source(str(path),cart.code))
    if errors:raise ValueError('Final cartridge tokenization failed')
    inline=None
    for i,token in enumerate(tokens[:-2]):
        if token.value=='_bs' and tokens[i+1].value=='=':
            inline=parse_string_literal(tokens[i+2].value);break
    if inline is None:raise ValueError('Missing inline binary remainder')
    from pico_defs import to_p8str
    alphabet=to_p8str(ALPHABET);lookup={c:i for i,c in enumerate(alphabet)}
    tail=bytearray();i=0
    while i<len(inline):
        n=lookup[inline[i]];i+=1
        if n==len(alphabet)-1:n+=lookup[inline[i]];i+=1
        tail.append(n)
    offset=meta['rom']['bytes'];count=meta['offloaded_bytes']
    packed=bytes(cart.rom[offset:offset+count])+tail
    if len(packed)!=meta['packed_bytes']:raise ValueError('Packed program length differs after cart write')
    raw=inflate_check(packed)
    if hashlib.sha256(raw).hexdigest()!=meta['uncompressed_sha256']:
        raise ValueError('Binary payload damaged in cartridge storage')
    audio=read_cart(str(work/'original-audio.p8'))
    if raw[:0x1200]!=bytes(audio.rom[0x3100:0x4300]):raise ValueError('Base audio differs')
    ids_path=work/'game-identifiers.json'
    ids_path.write_text(json.dumps(meta['ids']),encoding='utf-8')
    resources=audit(path,ids_path,include_menu=False,extra_sources=meta['expected_resources'],extra_literals=meta['literal_pool'],include_ending='ending_cg' in meta['expected_resources'])
    resources['base_audio']={'bytes':0x1200,'exact':True,'sha256':hashlib.sha256(raw[:0x1200]).hexdigest()}
    preservation={'basis':'original assembled five-level game before compression',
                  'protected_functions_exact':True,'protected_functions':checked,
                  'protected_configurations':['level','third','fifth_config','lab'],
                  'authorized_changed_functions':changed,
                  'editable_sources_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
                    for folder in ('src/game','src/level5') for p in sorted((ROOT/folder).glob('*.lua'))}}
    checks={k:meta[k] for k in ('binary_ast_exact_round_trip','lua_format_inflate_exact_round_trip','deflate_exact_round_trip','uncompressed_sha256','functions','binary_bytes','packed_bytes','base_audio_bytes')}
    checks['final_cartridge_binary_payload_exact']=True
    checks['playable_map_configurations_exact']=True
    checks['level1_drone_and_presentation_functions_absent']=all(function(code,n) is None for n in ('update_drone','update_approach','begin_accident','update_accident','draw_accident','draw_lab_bridge','ending_image_load'))
    if not checks['level1_drone_and_presentation_functions_absent']:raise ValueError('Presentation remains reachable')
    counter_log=(work/'token-count-output.txt').read_text(encoding='utf-8')
    checks['token_counter']='Shrinko8 static PICO-8 tokenizer' if counter_log.startswith('Counter: Shrinko8') else 'native PICO-8 forced-overflow diagnostic; gameplay never executes'
    target=work/'game-build.p8';target.write_bytes(path.read_bytes())
    report={'edition':'original-core-pruned','release_profile':'png','status':'ready',
            'source_sha256':hashlib.sha256(target.read_bytes()).hexdigest(),**cap,
            'persistent_save':False,'runtime_tests_run':False,'gameplay_launched':False,
            'ordered_removals':[name for name,_ in STEPS],'removal_measurements':rows,
            'removed_features':['menu','save_system','achievements','level4_to_5_cinematic','Martius_branch','dialogue_story','all_cinematics','level1_companion_drone','ending_cg_and_music'],
            'retained_features':['original_five_maps','original_physics','original_boss_rules','in_game_HUD','gift_choices','Luna_Terra_Sol','original_robot_and_battery_sprites'],
            'graphics_reduction':{'decorative_palette_colors':7,'environment_palette_colors':16,'decorative_pixel_block':2,
                                  'robot_and_battery_pixels_exact':True,
                                  'platform_pod_device_pixels_exact':True,'gravity_instrument_pixels_exact':True,
                                  'exact_sprite_regions':[[16,16,8,8],[0,96,24,32],[120,48,8,16]],
                                  'exact_motif_ids':[20]},
            'ending_cg_resolution':None,'codecs':['ROM pixel dictionary','binary original function programs','raw DEFLATE','Shrinko8 PXA'],
            'program_reference_audit':{'binary_typed_instructions_and_targets_round_trip':True,'compiled_functions':meta['functions']},
            'source_resource_round_trip':resources,'preservation':preservation,'construction_checks':checks,
            'implementation_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in
                [ROOT/'src/tools/ordered_png.py',ROOT/'src/tools/binary_programs.py']}}
    (work/'preservation.json').write_text(json.dumps(preservation,indent=2)+'\n',encoding='utf-8')
    (work/'build-report.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print('Original five-level PNG candidate ready; all construction checks passed.',flush=True)
    return report
