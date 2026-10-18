from pathlib import Path
import re
import subprocess
import sys
import json
import hashlib
from check_cart import token_count
from rom_resources import bootstrap as rom_bootstrap,pack as pack_rom
from audit_resources import audit as audit_resources
from pack_tables import pack as pack_tables
from pack_fields import pack as pack_fields
from bake_motifs import bake as bake_motifs
from short_if import pack as short_if
from reuse_aliases import pack as reuse_aliases
from inline_config import pack as inline_config
from pack_pixels import helpers as pixel_helpers,compact as compact_pixels
from pack_level3_resources import build as third_resources
from pack_draw_templates import pack as pack_draw_templates
from pack_layouts import pack as pack_layouts
from reuse_game_logic import pack as reuse_logic,replace_function
from pack_ui_font import bake as bake_ui_font
from pack_calculations import pack as pack_calculations

# PNG must use the original game's maps, mechanics and UI.
preserve_png='--png-release' in sys.argv and '--legacy-png-vm' not in sys.argv
if preserve_png and '--ordered-png' not in sys.argv:sys.argv.append('--ordered-png')
if preserve_png and any(flag in sys.argv for flag in ('--release-no-menu','--release-no-achievements','--legacy-level12','--logic-level3','--split-level3')):
    raise SystemExit('PNG release requires the original five maps, gameplay and UI. Conflicting trim/build flag rejected.')
def option(name, default):
    values=[arg.split('=',1)[1] for arg in sys.argv if arg.startswith(name+'=')]
    return values[-1] if values else default

png_release='--png-release' in sys.argv
if png_release and not preserve_png and '--release-no-menu' not in sys.argv:sys.argv.append('--release-no-menu')
script_codec=option('--script-codec','bpe-programs' if png_release else 'bpe')
binding_codec=option('--binding-codec','plain' if png_release else 'lz')
literal_codec=option('--literal-codec','plain' if png_release else 'lz')
dictionary_pairs=int(option('--dictionary-pairs','128' if preserve_png else '96' if png_release else '2600'))
calculation_saving=int(option('--calculation-saving','1' if preserve_png else '24' if png_release else '1'))
if calculation_saving<1:raise SystemExit('Calculation saving must be positive')
if dictionary_pairs<0 or dictionary_pairs>2600:raise SystemExit('Dictionary pair limit must be 0..2600')
if script_codec not in ('bpe','bpe-programs','plain') or binding_codec not in ('lz','plain') or literal_codec not in ('lz','plain'):
    raise SystemExit('Unknown script, binding or literal codec')
ROOT=Path(__file__).resolve().parents[2]
src=ROOT/'src'; tmp=ROOT/'tmp'
release_no_menu='--release-no-menu' in sys.argv
if release_no_menu:
    for flag in ('--release-trim-transition','--release-no-achievements'):
        if flag not in sys.argv:sys.argv.append(flag)
release_trim='--release-trim-transition' in sys.argv
release_no_achievements='--release-no-achievements' in sys.argv
if release_no_achievements and not release_trim:
    raise SystemExit('--release-no-achievements requires --release-trim-transition')
if release_trim:
    tmp=tmp/('png-release' if png_release else 'png-release-no-menu' if release_no_menu else 'png-release-transition-no-achievements' if release_no_achievements else 'png-release-transition')
    tmp.mkdir(parents=True,exist_ok=True)
    if '--candidate-only' not in sys.argv:sys.argv.append('--candidate-only')
candidate_dir=option('--candidate-dir','')
if candidate_dir:
    tmp=Path(candidate_dir).resolve()
    if not tmp.is_relative_to(ROOT/'tmp'):raise SystemExit('Candidate directory must be inside workspace tmp/')
    tmp.mkdir(parents=True,exist_ok=True)
    if '--candidate-only' not in sys.argv:sys.argv.append('--candidate-only')
if not any(flag in sys.argv for flag in ('--legacy-level12','--single-cart','--split-level3')):
    sys.argv.append('--single-cart')
if '--logic-level3' in sys.argv or '--single-cart' in sys.argv:
    for flag in ('--draw-templates','--packed-layouts','--reuse-logic','--native-font','--calculation-plans'):
        if flag not in sys.argv:sys.argv.append(flag)
if '--draw-templates' in sys.argv and '--calculation-plans' not in sys.argv:
    sys.argv.append('--calculation-plans')
subprocess.run([sys.executable,str(src/'tools/build_industrial.py')],check=True)
subprocess.run([sys.executable,str(src/'tools/build_ending_assets.py')],check=True)
subprocess.run([sys.executable,str(src/'tools/bake_titles.py')],check=True)
if '--single-cart' in sys.argv and '--logic-level3' not in sys.argv:
    subprocess.run([sys.executable,str(src/'tools/build_level3.py'),'--resources-only'],check=True)
    artpath=src/'data/art.p8data'
    base=artpath.read_text();before,body=base.split('__map__\n');rows,label=body.split('__label__\n')
    target=(src/'data/level3_art.p8data').read_text().split('__map__\n')[1].split('__label__\n')[0].strip().splitlines()
    rows=rows.strip().splitlines()
    for i in range(24):rows[i]=rows[i][:96]+target[i][:64]+rows[i][160:]
    artpath.write_text(before+'__map__\n'+'\n'.join(rows)+'\n__label__\n'+label)
cinematic=(src/'game/cinematic.lua').read_text(encoding='utf-8-sig')
cinematic=cinematic[:cinematic.index('-- Native scanline polygons')]+cinematic[cinematic.index('function title_robot_position'):]
cinematic=cinematic[:cinematic.index(' else\n  title_lab()')]+''' else
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
 end
end
function cache_titles()
 decode_frame(title_frames[1],0x8000,0x2000)
 memcpy(0xa000,0x8000,0x2000)
 decode_frame(title_frames[2],0xa000,0x2000,true)
end
function unpack_text(data,separator)
 local pieces=split(data,separator or "~",false) data=pieces[1]
 for i=2,#pieces do
  if bridge_loader and stat(1)>0.35 then yield() end
  local p=pieces[i] local start=#data-tonum("0x"..sub(p,1,3))+1
  local count=tonum("0x"..sub(p,4,5)) local piece=sub(data,start)
  while count>0 do data..=sub(piece,1,min(count,#piece)) count-=#piece end
  data..=sub(p,6)
 end
 return data
end
function decode_frame(data,dest,size,delta)
 if sub(data,1,4)=="ROM:" then data=resource_data(data) end
 if sub(data,1,1)=="!" then data=unpack_pixels(data) end
 data=unpack_text(data)
 local pos=0
 if not delta then memset(dest,0,size) end
 for i=1,#data,2 do
  if bridge_loader and i%128==1 then yield() end
  local byte=tonum("0x"..sub(data,i,i+1))
  local count,c=flr(byte/16)+1,byte%16
  for j=1,count do
   local addr=dest+flr(pos/2)
   poke(addr,bxor(peek(addr),shl(c,pos%2*4))) pos+=1
  end
 end
end
'''
a=cinematic.index('function unpack_text(');b=cinematic.index('function decode_frame(',a)
unpack_helper=cinematic[a:b];cinematic=cinematic[:a]+cinematic[b:]
# Bake fixed REVERSE letter pixels instead of constructing four glyph tables.
reverse_glyphs={'r':['11110','10001','10001','11110','10100','10010','10001'],
'e':['11111','10000','10000','11110','10000','10000','11111'],
'v':['10001','10001','10001','10001','10001','01010','00100'],
's':['01111','10000','10000','01110','00001','00001','11110']}
points=''.join(f'{(i*6+x)*8+y:03x}' for i,ch in enumerate('reverse')
 for y,row in enumerate(reverse_glyphs[ch]) for x,bit in enumerate(row) if bit=='1')
points+=''.join(f'{43*8+y:03x}' for y in range(7) if y!=4)
cinematic='function init_reverse()\n reverse_pixels={}\n local data="'+points+'"\n for i=1,#data,3 do\n local p=tonum("0x"..sub(data,i,i+2))\n add(reverse_pixels,{flr(p/8),p%8})\n end\nend\n'+cinematic[cinematic.index('function reverse_text'):]
assets=(src/'data/assets.lua').read_text(encoding='utf-8-sig')
used={'emitter_fire','emitter_idle',
      'battery_1','battery_2','battery_3'}
assets=re.sub(r'^ (\w+)=\{[^\n]+\},?\n',lambda m:m[0] if m[1] in used else '',assets,flags=re.M)
assets=re.sub(r'(\w+)=\{(\d+),[^\n]+\}',r'\1=\2',assets)
assets=assets[:assets.index('function draw_asset')]+'''function draw_asset(name,x,y,flip)
 local a=asset[name] local size=a>=80 and a<=92 and 2 or 1
 if a<=86 then palt(0,false) end
 spr(a,x,y,size,size,flip) palt()
end
'''
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
split_levels='--split-level3' in sys.argv
single_cart='--single-cart' in sys.argv
logic_level3='--logic-level3' in sys.argv
include_third=split_levels or single_cart
if single_cart:
    first=first.replace(' elseif stat(6)=="level2" then',' elseif stat(6)=="level5" then\n  start_fifth()\n elseif stat(6)=="level2" then')
    first=first.replace('function _update()\n','function _update()\n if stage>=3 then update_third() return end\n')
    first=first.replace('function _draw()\n','function _draw()\n if stage>=3 then draw_third() return end\n')
if include_third:
    first=first.replace(' elseif stat(6)=="level2" then',' elseif stat(6)=="level3" or stat(6)=="level4" then\n  start_third()\n  if stat(6)=="level4" then checkpoint={charge=0,gravity=1} reload(0x3100,0x3100,0x1200) music(7,0,7) start_fourth() end\n elseif stat(6)=="level2" then')
# Disabled legacy exit helpers and unused industrial lettering options stay in source.
first=first[:first.index('function image(')]+first[first.index('function robot_pose()'):]
first=first.replace('a[1]%16','a%16').replace('a[1]/16','a/16')
from reuse_game_logic import pack_dialogue
first=pack_dialogue(first,'tutorial_pages')
pages=re.search(r'tutorial_pages=dialog_rows\("(?:\\.|[^"\\])*"\)',first)[0]
first=first.replace(pages,'')
for unused in ('tutorial_key','drone_portrait'):
    first=replace_function(first,unused,'')
first=first.replace('function ui_text(',pages+'\nfunction ui_text(')
first=re.sub(r'function charge_bars\(n\).*?\nend\n','',first,flags=re.S)
first=first.replace('charge_bars(charge)','mid(0,flr(charge*5/level.capacity),5)')
first=first.replace(' text=tostr(text)\n','')
first=first.replace(' message=0','').replace(' message=18','').replace(' message=max(0,message-1)\n','')
first=first.replace(' if n<0.5 then return 1 end\n if n<0.8 then return 2 end\n return 3',' return n<0.5 and 1 or (n<0.8 and 2 or 3)')
font_match=re.search(r'local glyphs=\{([^}]+)\}',first)
font_data=''.join(f'{int(v,16):04x}' for v in font_match[1].split(','))
first=first[:font_match.start()]+'local glyphs="'+font_data+'"'+first[font_match.end():]
first=first.replace('local g=glyphs[code-96]','local offset=(code-97)*4+1 local g=tonum("0x"..sub(glyphs,offset,offset+3))')
if '--native-font' in sys.argv:
    first=first[:first.index('function ui_text(')]+bake_ui_font()
cinematic=cinematic.replace(' and not title_building','').replace('c,shout,industrial)','c,shout)')
cinematic=cinematic.replace('local shear=industrial and (3-p[2])*0.65 or 0','local shear=0').replace('local stroke=industrial and scale-0.3 or scale-1','local stroke=scale-1')
cinematic=cinematic.replace('  local shear=0\n','').replace('p[1]-20+shear','p[1]-20').replace('  local stroke=scale-1\n','').replace('max(0,stroke)','max(0,scale-1)')
first=first.replace(' reverse_y=58 reverse_vy=0 reverse_origin_x=nil reverse_origin_y=nil',' reverse_origin_x=nil reverse_origin_y=nil')
first=first.replace(' if t>=270 and t<450 then\n  reverse_vy-=0.015\n  reverse_y=reverse_y+reverse_vy\n end\n','')
# Both levels share the robot renderer; retain the standalone lab helper in source.
first=first.replace('2,2,facing_left)\n','2,2,facing_left,stage==2 and gravity<0)\n')
second=(src/'game/level2.lua').read_text()
second=second.replace('print(split(bridge_text,"|",false)[beat+1],6,18,8)', 'local rows=split(bridge_text,"|",false) print(rows[beat+1],6,18,8)')
second=second[:second.index('function lab_robot()')]+second[second.index('function draw_lab()'):]
second=second.replace(' lab_robot() camera()', ' robot() camera()')
second=second.replace(' lab_hint="space: jump to device"','')
second=second.replace('for i,b in ipairs(lab.platforms) do industrial_slab(b,i==3) end',
                      'for slab=1,#lab.platforms do industrial_slab(lab.platforms[slab],slab==3) end')
second_original=second
if include_third:
    second=second.replace('then state="third" end','then start_third() end')
third=(src/'game/level3.lua').read_text()
third=third[:third.index('function _init()')]
third_art=(src/'game/level3_art.lua').read_text() if (src/'game/level3_art.lua').exists() else ''
third_art=third_art.replace('blast(f.x,f.y,max(1,14-(12-f.life)))','motif(9+min(3,flr((12-f.life)/3)),f.x-16,f.y-16)')
if logic_level3:
    # Accept both the original prototype renderer and the later art wrapper.
    third=third.replace('batteries={} bombs={} flashes={} radio=nil','batteries={} bombs={} flashes={} sparks={} radio=nil')
    third=third.replace('function draw_third()\n cls(1)','function draw_third()\n camera() pal() cls(1)')
    third=third.replace('function draw_third()\n camera() pal() cls(0)','function draw_third()\n camera() pal() cls(1)')
    a=third.index(' camera(cam_x,cam_y)',third.index('function draw_third()'))
    a=third.index('\n',a)+1
    b=third.index(' for s in all(slots)',a)
    third=third[:a]+' third_art_world()\n'+third[b:]
    third=third.replace('add(flashes,{x=c.x,y=c.y,life=12})','third_explosion(c)')
    if ' step_particles(sparks,0.08)' not in third:
        third=third.replace(' for b in all(flashes) do b.life-=1 if b.life<=0 then del(flashes,b) end end',
            ' for b in all(flashes) do b.life-=1 if b.life<=0 then del(flashes,b) end end\n step_particles(sparks,0.08)')
    third_art='''function third_explosion(b)
 add(flashes,{x=b.x+b.w/2,y=b.y+b.h/2,life=12})
end
function third_art_world()
 for s in all(platforms) do fill_box(s,5) line(s.x,s.y,s.x+s.w-1,s.y,6) end
 for s in all(walls) do fill_box(s,5) end
 for m in all(movers) do fill_box(m,10) end
 for s in all(structures) do fill_box(s,5) end
 fill_box(shredder,8) fill_box(gate,11)
 for b in all(batteries) do fill_box(b,10) end
 for b in all(bombs) do fill_box(b,8) end
 for flash in all(flashes) do circ(flash.x,flash.y,1+(12-flash.life)/3,10) end
 for c in all(craft_list()) do fill_box(c,c==eva and 7 or 8) end
 if player.immune==0 or frame%4<2 then fill_box(player,9) end
end
function draw_boxes(list,c)
 for b in all(list) do fill_box(b,c) end
end
'''
    for list_name,color in (('walls',5),('movers',10),('structures',5),('batteries',10),('bombs',8)):
        third_art=third_art.replace('for '+('m' if list_name=='movers' else 'b' if list_name in ('batteries','bombs') else 's')+' in all('+list_name+') do fill_box('+('m' if list_name=='movers' else 'b' if list_name in ('batteries','bombs') else 's')+','+str(color)+') end','draw_boxes('+list_name+','+str(color)+')')
if third_art and not logic_level3:
    for name in ('start_round','start_lab'):
        target=first if name=='start_round' else second
        target=target.replace('function '+name+'()\n','function '+name+'()\n if third_resources_ready then reload(0,0,0x3000) third_resources_ready=nil end\n')
        if name=='start_round':first=target
        else:second=target
    a=third_art.index('function third_robot()')
    b=third_art.index('function third_art_world()',a)
    third_art=third_art[:a]+third_art[b:]
    third_art=third_art.replace('third_robot()','robot()').replace('map(0,0,0,0,32,24)','map(48,0,0,0,32,24)')
    first=first.replace('spr(id,flr(p.x),flr(p.y),2,2,facing_left,stage==2 and gravity<0)',
        'local flip=facing_left if stage>=3 then flip=p.vx<0 end\n spr(id,flr(p.x),flr(p.y),2,2,flip,stage>1 and gravity<0)')
if third_art:
    third=third.replace(' if not carry then music(0,0,7) end',' if not carry then load_third_resources() music(0,0,7) end')
third=third.replace('function draw_third()\n','function draw_third()\n camera() pal()\n')
# Lab and rooftop movement retain their different contact tolerances while
# sharing horizontal clipping, four-substep integration and floor resolution.
lab_start=second.index('function lab_move()')
lab_end=second.index(' if abs(p.vx)>0.1',lab_start)
second=second[:lab_start]+'''function lab_move()
 local p=player
 move_on_solids(lab_solids(),false)
'''+second[lab_end:]
third_start=third.index('function third_move()')
third_end=third.index(' -- Integer camera',third_start)
movement=third[third_start:third_end]
movement=movement.replace('function third_move()','function move_on_solids(solids,rooftop)')
movement=movement.replace('if overlap(p,b) then','if fifth_touch(p,b) then')
movement=movement.replace('  p.x+=p.vx*dt\n','  if p.vx!=0 then p.x+=p.vx*dt\n').replace('  integrate_y(p,level.player_g*gravity,dt)','  end\n  integrate_y(p,level.player_g*gravity,dt)')

movement=movement.replace(' local solids=third_solids() local dt=1/level.substeps',' local steps=stage==5 and p.grounded and p.vx==0 and p.vy==0 and 1 or level.substeps local dt=1/steps local tolerance=rooftop and 0.01 or 0')
movement=movement.replace('for i=1,level.substeps do','for i=1,steps do')
movement=movement.replace('elseif ox>=b.x+b.w then p.x=b.x+b.w p.vx=0 end','elseif ox>=b.x+b.w then p.x=b.x+b.w p.vx=0 end\n    if not rooftop then p.vx=0 end')
movement=movement.replace('p.ride=nil local landed=false','local landed=false\n  if rooftop then p.ride=nil end')
movement=movement.replace('+0.01','+tolerance').replace('-0.01','-tolerance')
movement=movement.replace('if p.grounded and not landed then','if rooftop and p.grounded and not landed then')
third=third[:third_start]+movement+'end\nfunction third_move()\n local p=player\n move_on_solids(third_solids(),true)\n'+third[third_end:]
if split_levels:
    overlap_start=third.index('function overlap(')
    overlap_end=third.index('function third_transport()',overlap_start)
    third=third[overlap_start:overlap_end]+movement+'end\n'
    first=first.replace('start_third()','load("level3_preview.p8")')
    second=second.replace('start_third()','load("level3_preview.p8")')
    third_art=''
elif single_cart:
    resources=third_resources(audio_only=logic_level3)
    third_art+=resources
else:
    third=''
    third_art=''
    second=second_original
# Dynamic geometry must retain Lua expressions; string packing would turn them into text.
if '--packed-layouts' in sys.argv and single_cart:
    first,second,third=pack_layouts(first,second,third)
def delta_frames(name):
    data=(src/'data'/(name+'.lua')).read_text()
    frames=re.findall(r'"([0-9a-f]+)"',data)
    def decode(frame):
        return [int(frame[i+1],16) for i in range(0,len(frame),2) for _ in range(int(frame[i],16)+1)]
    base=decode(frames[0]); packed=[frames[0]]
    for frame in frames[1:]:
        pixels=decode(frame)
        diff=[a^b for a,b in zip(base,pixels)]
        out=[];i=0
        while i<len(diff):
            count=1
            while count<16 and i+count<len(diff) and diff[i+count]==diff[i]:count+=1
            out.append(f'{count-1:x}{diff[i]:x}');i+=count
        encoded=''.join(out)
        assert [a^b for a,b in zip(base,decode(encoded))]==pixels
        packed.append(encoded)
    def compress(data):
        seen={};out=[];i=0
        while i<len(data):
            key=data[i:i+3];best=0;offset=0
            for at in reversed(seen.get(key,[])[-512:]):
                distance=i-at
                if distance>4095:break
                n=0
                while n<min(255,len(data)-i) and data[at+n]==data[i+n]:n+=1
                if n>best:best=n;offset=distance
            step=best if best>=8 else 1
            out.append(f'~{offset:03x}{best:02x}' if best>=8 else data[i])
            for j in range(i,i+step):seen.setdefault(data[j:j+3],[]).append(j)
            i+=step
        encoded=''.join(out)
        parts=encoded.split('~');restored=parts[0]
        for p in parts[1:]:
            start=len(restored)-int(p[:3],16)
            for j in range(int(p[3:5],16)):restored+=restored[start+j]
            restored+=p[5:]
        assert restored==data
        return encoded
    return name+'={'+','.join('"'+compress(f)+'"' for f in packed)+'}\n'

from bake_warehouse_dialogue import bake as dialogue_art
from reuse_game_logic import pack_dialogue
first=replace_function(first,'draw_portrait',dialogue_art())
warehouse=pack_dialogue((src/'game/warehouse_story.lua').read_text(),'warehouse_pages')+'\n'+(src/'game/level4.lua').read_text()+'\n'+(src/'game/progression.lua').read_text()
sys.path.insert(0,str(src/'level5'))
from assembler import source as fifth_source
warehouse+='\n'+pack_dialogue((src/'game/story_scenes.lua').read_text(),'bridge_pages')+'\n'+fifth_source(src)
warehouse+='\n'+(src/'game/skip_units.lua').read_text(encoding='utf-8-sig')+'\n'+(src/'game/ui_prompts.lua').read_text(encoding='utf-8-sig')
warehouse+='\n'+(src/'game/main_menu.lua').read_text(encoding='utf-8-sig')
warehouse+='\n'+(src/'game/achievements.lua').read_text(encoding='utf-8-sig')
warehouse=warehouse.replace('  if fifth_cancel_charge then fifth_cancel_charge() end\n','')
third=third.replace(' if state=="normal_end" then warehouse_overlay() return end\n','')
briefing=(src/'data/lab_dialogue_data.lua').read_text()
logic_helpers='''function dialog_rows(data,reader)
 local out={}
 for row in all(split(data,";",false)) do add(out,reader and reader(row) or split(row,"|")) end
 return out
end
''' if '--reuse-logic' not in sys.argv else ''
if '--reuse-logic' in sys.argv:
    first,second,third,briefing,logic_helpers=reuse_logic(first,second,third,briefing)
    first=replace_function(first,'f_pressed','')
    first=replace_function(first,'check_crushers','').replace('check_crushers()','check_blades(pits)')
    warehouse=replace_function(warehouse,'fourth_unload','')
    second=replace_function(second,'lab_fire','')
    second=second.replace('lab_fire(choose_type(rnd()),next_port)','spawn_battery(choose_type(rnd()),lab.ports[next_port]) sfx(next_port==1 and 19 or 22,3)')
    logic_helpers=replace_function(logic_helpers,'edge_key','')
    a=cinematic.index('function init_reverse()')
    b=cinematic.index('function reverse_text(',a)
    reverse_data=';'.join(str(int(points[i:i+3],16)//8)+'|'+str(int(points[i:i+3],16)%8) for i in range(0,len(points),3))
    cinematic=cinematic[:a]+'function init_reverse()\n reverse_pixels=dialog_rows("'+reverse_data+'")\nend\n'+cinematic[b:]
if single_cart:
    first=re.sub(r' if state=="third" then\n.*?\n end\n','',first,flags=re.S)

assets=assets.replace('local size=a>=80 and a<=92 and 2 or 1','local size=a<100 and 2 or 1').replace(' if a<=86 then palt(0,false) end\n','')
first=replace_function(first,'workshop',"""function workshop()
 industrial_scene(0,144)
 for h in all(pits) do draw_crusher(h) end
 pal(1,fade>0 and 0 or 1) draw_recycler()
 for i=1,2 do
  local p=ports[i] local phase=(frame-1)%level.interval
  draw_asset(i==3-next_port and phase<6 and "emitter_fire" or "emitter_idle",p.x-(i==1 and 13 or 2),p.y-8,i==2)
 end
end""")
first,second,motif_helpers=bake_motifs(first,second)
first=first.replace('function robot()\n','function robot()\n if scene and scene.rotation then robot_turn(player,scene.rotation) return end\n').replace('if stage>1 and player.immune>0','if not scene and stage>1 and player.immune>0')
first=first.replace('function draw_explosion(y,t,spacing)\n','function draw_explosion(y,t,spacing,z,left)\n z=z or 1 left=left or 0\n')
first=first.replace('circfill(p.x,p.y,p.r+(160-p.life)*0.035,p.life>60 and 5 or 1)','circfill(left+p.x*z,p.y*z,(p.r+(160-p.life)*0.035)*z,p.life>60 and 5 or 1)')
first=first.replace('blast(x,y,r)\n   end','blast(left+x*z,y*z,r*z)\n   end').replace('rectfill(p.x,p.y,p.x+3,p.y+4,p.c)','rectfill(left+p.x*z,p.y*z,left+(p.x+3)*z,(p.y+4)*z,p.c)')
briefing_logic=(src/'game/lab_dialogue.lua').read_text().replace('local edge,radio=f_pressed("interact_before"),lab_pages[brief_page][4]==3','local page=lab_pages[brief_page] local edge,radio=f_pressed("interact_before"),page[4]==3')
if preserve_png and '--ordered-png' not in sys.argv:
    from png_presentations import reduce_cg
    warehouse=reduce_cg(warehouse)
industrial=(src/'game/industrial.lua').read_text()
industrial=industrial[:industrial.index('function industrial_lamp(')]+'function industrial_lamp(x,y) motif(19,x-12,y-2) end\n'+industrial[industrial.index('function industrial_scene('):]
rom_art=(src/'data/art.p8data').read_text()
base_restore=rom_bootstrap(rom_art)
first=first.replace('function start_round()\n','function start_round()\n restore_base()\n')
lua='\n'.join([pixel_helpers(first+motif_helpers+warehouse+third_art+delta_frames('title_frames')+base_restore),unpack_helper,base_restore,logic_helpers,motif_helpers,assets,first,industrial,delta_frames('title_frames'),cinematic,second,
 briefing,briefing_logic,warehouse,third_art,third])
if release_trim:
    from release_trim import trim_transition
    lua=trim_transition(lua)
    if release_no_achievements:
        from release_trim import trim_achievement_ui
        lua=trim_achievement_ui(lua,include_menu=not release_no_menu)
    if release_no_menu:
        from release_trim import trim_menu
        lua=trim_menu(lua,(src/'game/main_menu.lua').read_text(encoding='utf-8-sig'))
# Walk each branch in visual order before continuing to the next branch.
route_links=[]
def route_neighbors(match):
    rows=[row.split('|') for row in match[1].split(';')]
    points=[(int(row[0]),int(row[1])) for row in rows]
    order=[]
    def visit(parent):
        children=[i for i,row in enumerate(rows) if int(row[2])==parent]
        for i in sorted(children,key=lambda i:(points[i],i)):
            order.append(i);visit(i+1)
    visit(0)
    assert sorted(order)==list(range(len(rows)))
    for index, row in enumerate(rows):
        for axis, sign in ((0,-1),(0,1),(1,-1),(1,1)):
            if axis==0:
                route_links.append(chr(53+order[(order.index(index)+sign)%len(order)]))
                continue
            choices=[]
            for other, point in enumerate(points):
                forward=(point[axis]-points[index][axis])*sign
                side=abs(point[1-axis]-points[index][1-axis])
                if forward>0 and (axis==0 or side<=64):
                    choices.append((forward+side/(2 if axis==0 else 1),other+1))
            route_links.append(chr(52+(min(choices)[1] if choices else 0 if axis==1 and sign<0 else index+1)))
    return match[0]
lua=re.sub(r'flow_nodes=dialog_rows\("([^"\n]+)"\)',route_neighbors,lua)
lua=lua.replace('@route_links@',json.dumps(''.join(route_links))[1:-1])
lua=lua.replace('reload(0,0,0x3000)','restore_base()')
lua=lua.replace('function iteration_draw()\n','function iteration_draw()\n if scene_draw() then return end\n')
lua=lua.replace('function _update()', 'function base_update()').replace('function _draw()', 'function base_draw()')+'\nfunction _update() poke(0x5f30,1) if main_menu then menu_update() else iteration_update() end save_progress() achievement_step() storage_flush() end\nfunction _draw() poke(0x5f30,1) if main_menu then menu_cached_draw() else iteration_draw() end achievement_draw() end\n'
if release_no_menu:
    lua=lua.replace('if main_menu then menu_update() else iteration_update() end','iteration_update()').replace('if main_menu then menu_cached_draw() else iteration_draw() end','iteration_draw()')
    lua=lua.replace('storage_flush()', '')
lua=lua.replace('sfx(23,3)', 'sfx(23,3,0,4)')
if release_no_achievements:
    lua=lua.replace('achievement_step()', '').replace('achievement_draw()', '')
if preserve_png and '--ordered-png' in sys.argv:
    from ordered_png import build
    build(lua,rom_art,tmp)
    raise SystemExit(0)
elif preserve_png:
    from png_presentations import trim
    lua,preservation=trim(lua)
    (tmp/'preservation.json').write_text(json.dumps(preservation,indent=2)+'\n',encoding='utf-8')
elif png_release:
    from release_trim import trim_save
    lua=trim_save(lua)
# Remove source helpers no longer reachable after the shared implementations.
while True:
    unused=[]
    for name in re.findall(r'^function (\w+)\(',lua,re.M):
        if name not in {'_init','_update','_draw'} and len(re.findall(r'\b'+name+r'\b',lua))==1:
            unused.append(name)
    if not unused:break
    print('Unused helpers:',','.join(unused))
    for name in unused:lua=replace_function(lua,name,'')
for name in ('gift_words','gift_warning'):
    if not re.search(r'\b'+name+r'\s*=',lua):
        raise ValueError('Required gift dialogue initializer removed: '+name)
for name in ('ending_present_music','scene_blast_done','lab_bridge_done','gift_intro_done','fifth_intro_done',
             'update_approach','warehouse_overlay','ending_theme','third_move',
             'menu_cached_draw','update_tutorial','fifth_supply'):
    match=re.search(r'\nfunction '+name+r'\(\)\n(.*?)\nend(?=\n)',lua,re.S)
    if match and len(re.findall(r'\b'+name+r'\b',lua))==2:
        lua=lua[:match.start()]+lua[match.end():]
        lua=lua.replace(name+'()',match[1])
lua=lua.replace('function dialog_rows(data,reader)\n','function dialog_rows(data,reader)\n data=unpack_text(data)\n')
lua=re.sub(r'\bf_pressed\(', 'key_pressed(9,',lua)
lua=re.sub(r'\bedge_key\(', 'key_pressed(',lua)
a=lua.index('  local angle=reverse_angle(accident_age)',lua.index('function robot()'))
b=lua.index('  return',a)
turn=lua[a:b]
turn=turn.replace('local angle=reverse_angle(accident_age)','angle=angle or reverse_angle(accident_age) z=z or 1 left=left or 0\n  local radius=ceil(11*z)')
turn=turn.replace('for y=-11,11 do for x=-11,11 do','for y=-radius,radius do for x=-radius,radius do')
turn=turn.replace('flr(x*ca+y*sa+8)','flr((x*ca+y*sa)/z+8)').replace('flr(-x*sa+y*ca+8)','flr((-x*sa+y*ca)/z+8)')
turn=turn.replace('flr(p.x)+8+x,flr(p.y)+8+y','flr((p.x+8)*z+left)+x,flr((p.y+8)*z)+y')
lua=lua[:a]+'  robot_turn(p)\n'+lua[b:]+'\nfunction robot_turn(p,angle,z,left)\n'+turn+'end\n'
# Keep the collision face resolver native; it runs at every physics substep.
face=re.search(r'    if p.vy>=0 and not b.ceiling_only.*?\n    end',lua,re.S)
if face:
    body=face[0]
    lua=lua[:face.start()]+'    land_on(p,b,oy,tolerance)'+lua[face.end():]
    lua+='\nfunction land_on(p,b,oy,tolerance)\n'+body+'\nend\n'
hot={}
for name in ('move_on_solids','bridge_army','bridge_tint','bridge_world','bridge_drones','bridge_drone','menu_bytes','decode_frame','fourth_fog','fourth_route','fifth_sprite','fifth_items','fifth_beam_draw','draw_cells','draw_sparks','third_explosion','industrial_slab','land_on','robot_turn','iteration_draw','cell_step','mini_world','mini_background','step_projectiles','hit_solid','collect_cell','burst','draw_charge','effect'):
    if release_trim and name in ('bridge_army','bridge_tint','bridge_world','bridge_drones','bridge_drone'):continue
    if release_no_menu and name=='menu_bytes':continue
    if preserve_png and not re.search(r'\bfunction '+re.escape(name)+r'\(',lua):continue
    a=lua.index('function '+name+'(')
    m=re.search(r'\nfunction ',lua[a+1:]);b=a+1+m.start() if m else len(lua)
    endings=list(re.finditer(r'\nend(?=[ \t]*(?:\n|$))',lua[a:b]))
    if not endings:raise ValueError('Missing function end: '+name)
    endfunc=a+endings[-1].end()
    hot[name]=lua[a:endfunc]+'\n'
    lua=lua[:a]+'function '+name+'() end\n'+lua[endfunc:]
lua=inline_config(reuse_aliases(lua)).replace("fifth_config={}","")
if '--draw-templates' in sys.argv:
    lua,plans=pack_draw_templates(lua)
    print('Shared cached drawing plans:',plans)
if '--draw-templates' not in sys.argv:
    # Pack runs of constant drawing commands; editable source and pixel order stay intact.
    ops={'rectfill':1,'rect':2,'line':3,'pset':4}
    call=r'(rectfill|rect|line|pset)\(([-0-9., ]+)\)'
    run=re.compile(r'(?<![\w])'+call+r'(?:[ \t\n]+'+call+r')+')
    def pack_paint(m):
        commands=[]
        for item in re.finditer(call,m[0]):
            commands.append(str(ops[item[1]])+','+item[2].replace(' ',''))
        return 'paint("'+';'.join(commands)+'")\n'
    lua=run.sub(pack_paint,lua)
    lua=re.sub(r"(?<![\w])"+call,pack_paint,lua)
    lua+='\npaint_ops={rectfill,rect,line,pset}\nfunction paint(data)\n for row in all(split(data,";")) do\n  local p=split(row) paint_ops[p[1]](p[2],p[3],p[4],p[5],p[6])\n end\nend\n'
# Specialize calls that always have zero horizontal acceleration.
lua=lua.replace('integrate(b,ax,ay,dt)','integrate(b,ay,dt)').replace('+ax*dt*dt/2','').replace(' b.vx+=ax*dt','')
lua=re.sub(r'integrate\((\w+),0,',r'integrate(\1,',lua)
lua=pack_tables(lua)
from pack_cold import pack as pack_cold
(tmp/'before-cold.lua').write_text(lua,encoding='utf-8')
lua,cold_count=pack_cold(lua)
print('Shared cold programs:',cold_count)
if '--calculation-plans' in sys.argv:
    protected={}
    for name in ('touch','overlap','step_particles','unpack_text','dialog_rows','integrate','integrate_y'):
        start=lua.index('function '+name+'(')
        next_function=re.search(r'\nfunction ',lua[start+1:])
        end=start+1+next_function.start()
        protected[name]=lua[start:end]
        lua=lua[:start]+'function '+name+'(a,b) return nil end\n'+lua[end:]
    from pack_calls import pack as pack_calls
    lua,call_count=pack_calls(lua)
    print("Shared call programs:",call_count)
    lua,calculations=pack_calculations(lua,minimum_saving=calculation_saving)
    for name,original in protected.items():
        lua=lua.replace('function '+name+'(a,b) return nil end\n',original)
    print('Shared calculation programs:',calculations)
for name,body in hot.items():
    lua=re.sub(r'function '+name+r'\(\)\s*end\b',lambda m:inline_config(reuse_aliases(body)),lua)
lua=re.sub(r'integrate\((\w+),0,',r'integrate(\1,',lua)
# Assignment plans use the same executor as cold function bodies.
lua=re.sub(r'\bcalculate\(("(?:\\.|[^"\\])*")',lambda m:'execute('+json.dumps('`'.join('s:'+row.replace('?',':',1) for row in json.loads(m[1]).split('`'))),lua)
def unify_assignment(m):
    try:value=json.loads(m[0])
    except json.JSONDecodeError:return m[0]
    if re.match(r'^[1234]\|[^?]+\?',value):value='`'.join('s:'+row.replace('?',':',1) for row in value.split('`'))
    return json.dumps(value.replace('4|calculate|','4|execute|'),ensure_ascii=False)
lua=re.sub(r'"(?:\\.|[^"\\])*"',unify_assignment,lua)
lua=replace_function(lua,'calculate','')
a=lua.index('function execute(')
m=re.search(r'\nfunction ',lua[a+1:]);b=a+1+m.start() if m else len(lua)
executor=lua[a:b]
lua=lua[:a]+lua[b:]
lua='execution_cache={}\n'+executor+'\n'+lua.replace('execution_cache={}','')

lua=lua.replace('state=="lab" or state=="lab_dead" or state=="lab_clear"','sub(state,1,3)=="lab"')

lua='\n'.join(line.strip() for line in lua.splitlines() if line.strip() and not line.lstrip().startswith('--'))
chunks=re.split(r'("(?:\\.|[^"\\])*")',lua)
lua=''.join(chunk if i%2 else re.sub(r'[ \t]*([=,{}()+*/<>])[ \t]*',r'\1',chunk) for i,chunk in enumerate(chunks))
lua=pack_fields(lua)
lua=short_if(lua)
# Keep editable names in sources; shorten private functions in the shipped cart.
public={'_init','_update','_draw','start_round','start_lab','lab_move','lab_transport','lab_camera','decode_frame','lab_fail','draw_charge'}
names=[n for n in re.findall(r'function (\w+)\(',lua) if n not in public]
short={n:f'z{i}' for i,n in enumerate(names)}
(tmp/('game-split-symbols.json' if split_levels else 'game-symbols.json' if single_cart else 'game-optimized-symbols.json')).write_text(json.dumps(short),encoding='utf-8')
pattern=re.compile(r'\b('+ '|'.join(map(re.escape,short))+r')\b')
chunks=re.split(r'("(?:\\.|[^"\\])*")',lua)
def shorten_program(chunk):
    if re.match(r'"(?:[0-6]\||[sicrvjw]:)',chunk):
        return pattern.sub(lambda m:short[m[0]],chunk)
    return chunk
lua=''.join(shorten_program(chunk) if i%2 else pattern.sub(lambda m:short[m[0]],chunk) for i,chunk in enumerate(chunks))
lua=compact_pixels(lua,'decode_frame')
from minify_names import pack as minify_names
lua,identifiers=minify_names(lua)
short={k:identifiers.get(v,v) for k,v in short.items()}
for name in public:
 if name in identifiers:short[name]=identifiers[name]
(tmp/'game-identifiers.json').write_text(json.dumps(identifiers))
(tmp/'game-symbols.json').write_text(json.dumps(short))
from pack_level3_resources import compress
(tmp/'before-script-codecs.lua').write_text(lua,encoding='utf-8')
for name in ('calculate','compute','draw_plan','execute'):
    alias=short.get(name,name)
    pattern_data=re.compile(r'\b'+alias+r'\(("(?:\\.|[^"\\])*")')
    def compact_data(m):
        data=json.loads(m[1])
        if '~' in data:return m[0]
        packed=compress(data)
        return alias+'('+json.dumps(packed) if len(packed)<len(data) else m[0]
    if literal_codec=='lz':lua=pattern_data.sub(compact_data,lua)
from pack_scripts import pack as pack_scripts
lua=pack_scripts(lua,[short.get(n,n) for n in ('calculate','compute','execute','dialog_rows')],short.get('unpack_text','unpack_text'),identifiers.get('pixel_alphabet','pixel_alphabet'),identifiers.get('calculation_literals','calculation_literals'),identifiers.get('pixel_lookup','pixel_lookup'),programs_only=script_codec!='bpe',pair_limit=0 if script_codec=='plain' else dictionary_pairs)
from audit_programs import audit as audit_programs
program_audit=audit_programs(lua)
(tmp/'program-audit.json').write_text(json.dumps(program_audit,indent=2),encoding='utf-8')
print('Packed program reference audit:',program_audit)
from pack_bindings import pack as pack_bindings,optimal_chunk
lua,bindings=pack_bindings(lua,[short.get("start_round","start_round")],codec=binding_codec)
print('Shared forwarding bindings:',bindings)
lua,art,rom_manifest=pack_rom(lua,rom_art)
# Preserve the exact literal order, but avoid one Lua token per pool entry.
# A tab separator is lossless here; all entries stay strings via split(...,false).
pool_name=identifiers.get('calculation_literals','calculation_literals')
pool=re.search(r'\b'+re.escape(pool_name)+r'=\{([^\n]+)\}',lua)
if pool:
    items=re.findall(r'"(?:\\.|[^"\\])*"',pool[1])
    values=[json.loads(item) for item in items]
    joined='\t'.join(values)
    if values and all('\t' not in value for value in values) and len(joined)<32767:
        assert joined.split('\t')==values
        replacement=pool_name+'=split('+json.dumps(joined,ensure_ascii=False)+',"\\t",false)'
        from pack_level3_resources import compress
        marker=next((c for c in ('"','\u3055','\u30bb') if c not in joined),None)
        if marker and literal_codec=='lz':
            # Three printable ASCII characters encode distance and length.
            # This avoids five hex digits per reference in a prose-heavy pool.
            seen={};matches=[]
            for at in range(len(joined)):
                best=distance=0
                for previous in reversed(seen.get(joined[at:at+3],[])[-1024:]):
                    offset=at-previous
                    if offset>7224:break
                    size=0
                    while size<min(91,len(joined)-at) and joined[previous+size]==joined[at+size]:size+=1
                    if size>best:best,distance=size,offset
                matches.append((best,distance))
                seen.setdefault(joined[at:at+3],[]).append(at)
            costs=[0]*(len(joined)+1);choices=[None]*len(joined)
            for at in range(len(joined)-1,-1,-1):
                costs[at]=1+costs[at+1];choices[at]=(1,0)
                best,distance=matches[at]
                for size in range(5,best+1):
                    if 4+costs[at+size]<costs[at]:costs[at]=4+costs[at+size];choices[at]=(size,distance)
            output=[];at=0
            while at<len(joined):
                size,distance=choices[at]
                output.append(marker+chr(35+distance//85)+chr(35+distance%85)+chr(35+size) if size>=5 else joined[at])
                at+=size
            packed=''.join(output)
            parts=packed.split(marker);restored=parts[0]
            for part in parts[1:]:
                start=len(restored)-(ord(part[0])-35)*85-ord(part[1])+35
                for index in range(ord(part[2])-35):restored+=restored[start+index]
                restored+=part[3:]
            assert restored==joined
            decoder='_lp'
            compact=pool_name+'=split('+decoder+'('+json.dumps(packed,ensure_ascii=False)+','+json.dumps(marker,ensure_ascii=False)+'),"\\t",false)'
            if len(compact)<len(replacement):
                print('Literal pool LZ saving:',len(replacement)-len(compact),'characters')
                replacement=compact
                lua='function _lp(d,m)local p=split(d,m,false)local o=p[1]for i=2,#p do local q=p[i]local a=sub(o,#o-(ord(q,1)-35)*85-ord(q,2)+36)local n=ord(q,3)-35 while n>0 do o..=sub(a,1,min(n,#a))n-=#a end o..=sub(q,4)end return o end\n'+lua
                pool=re.search(r'\b'+re.escape(pool_name)+r'=\{([^\n]+)\}',lua)
        lua=lua[:pool.start()]+replacement+lua[pool.end():]
        print('Joined literal pool:',len(values),'entries,',len(joined),'characters')

# Forwarding rows can reuse the literal pool's compact LZ decoder.
forwarding=re.search(r'for d in all\(\{([^\n]+)\}\) do',lua)
if forwarding and 'function _lp(' in lua and binding_codec=='lz':
    chunks=[]
    for quoted in re.findall(r'"(?:\\.|[^"\\])*"',forwarding[1]):
        encoded=json.loads(quoted);parts=encoded.split('"');data=parts[0]
        for part in parts[1:]:
            start=len(data)-int(part[:3],16)
            for index in range(int(part[3:5],16)):data+=data[start+index]
            data+=part[5:]
        seen={};matches=[]
        for at in range(len(data)):
            best=distance=0
            for previous in reversed(seen.get(data[at:at+3],[])[-1024:]):
                offset=at-previous
                if offset>7224:break
                size=0
                while size<min(91,len(data)-at) and data[previous+size]==data[at+size]:size+=1
                if size>best:best,distance=size,offset
            matches.append((best,distance));seen.setdefault(data[at:at+3],[]).append(at)
        costs=[0]*(len(data)+1);choices=[None]*len(data)
        for at in range(len(data)-1,-1,-1):
            costs[at]=1+costs[at+1];choices[at]=(1,0)
            for size in range(5,matches[at][0]+1):
                if 4+costs[at+size]<costs[at]:costs[at]=4+costs[at+size];choices[at]=(size,matches[at][1])
        output=[];at=0
        while at<len(data):
            size,distance=choices[at]
            output.append('"'+chr(35+distance//85)+chr(35+distance%85)+chr(35+size) if size>=5 else data[at])
            at+=size
        packed=''.join(output);parts=packed.split('"');restored=parts[0]
        for part in parts[1:]:
            start=len(restored)-(ord(part[0])-35)*85-ord(part[1])+35
            for index in range(ord(part[2])-35):restored+=restored[start+index]
            restored+=part[3:]
        assert restored==data
        chunks.append(json.dumps(packed,ensure_ascii=False))
    replacement=','.join(chunks)
    if len(replacement)<len(forwarding[1]):
        print('Forwarding LZ saving:',len(forwarding[1])-len(replacement),'characters')
        lua=lua[:forwarding.start(1)]+replacement+lua[forwarding.end(1):]
        lua=lua.replace('_ut(d,'+json.dumps('"')+')','_lp(d,'+json.dumps('"')+')',1)

# Shorten native helper locals while retaining record keys and packed programs.
for helper in dict.fromkeys((*short,'execute','evaluate_calculation','read_calculation','compute')):
    name=short.get(helper,helper)
    match=re.search(r'function '+re.escape(name)+r'\(([^)]*)\)',lua)
    if not match:continue
    following=re.search(r'\nfunction ',lua[match.end():])
    stop=match.end()+following.start() if following else len(lua)
    endings=list(re.finditer(r'\nend(?=\n|$)',lua[match.start():stop]))
    if not endings:continue
    stop=match.start()+endings[-1].end()
    body=lua[match.start():stop]
    chunks=re.split(r'("(?:\\.|[^"\\])*")',body)
    native_body=''.join(chunks[::2])
    if len(re.findall(r'\bfunction\b',native_body))!=1:continue
    locals=set(re.findall(r'[A-Za-z_]\w*',match[1]))
    for declaration in re.findall(r'\blocal\s+([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)',native_body):
        locals.update(re.findall(r'[A-Za-z_]\w*',declaration))
    used=set(re.findall(r'\b[A-Za-z_]\w*\b',native_body));renames={}
    for local in sorted(locals,key=lambda n:(-len(re.findall(r'\b'+re.escape(n)+r'\b',native_body)),n)):
        if len(local)<2 or re.search(r'\.\s*'+re.escape(local)+r'\b|[{,]\s*'+re.escape(local)+r'\s*=',native_body):continue
        alias=next((c for c in 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ' if c not in used),None)
        if alias is None:break
        used.add(alias);renames[local]=alias
    if renames:
        pattern=re.compile(r'\b('+'|'.join(map(re.escape,renames))+r')\b')
        body=''.join(p if i%2 else pattern.sub(lambda m:renames[m[0]],p) for i,p in enumerate(chunks))
        lua=lua[:match.start()]+body+lua[stop:]

# Native calls can share short builtin aliases; packed programs and literals stay exact.
parts=re.split(r'("(?:\\.|[^"\\])*")',lua)
native=''.join(parts[::2])
counts={name:len(re.findall(r'\b'+name+r'(?=\s*\()',native)) for name in ('all','rectfill','split','flr','sspr','sub','add','palt','del','min','max','mid','circfill','pset','memcpy','poke','peek','line','rect','stat','time','abs','sqrt','rnd','cos','sin','music','sfx','band','bor','tonum','type','tostr','ord','chr','camera','clip','pal','fillp','cls','spr')}
counts.update({name:len(re.findall(r'\b'+name+r'\b',native)) for name in ('true','false','_ENV')})
used=set(re.findall(r'\b\w+\b',native));native_aliases={}
for name,count in sorted(counts.items(),key=lambda item:-item[1]):
    if (len(name)-2)*count-len(name)-5<5:continue
    alias=next((c for c in 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ' if c not in used),None)
    if alias is None:alias=next('_'+chr(97+i) for i in range(26) if '_'+chr(97+i) not in used)
    used.add(alias);native_aliases[name]=alias
if native_aliases:
    pattern=re.compile(r'\b('+'|'.join(native_aliases)+r')\b')
    lua=''.join(part if i%2 else pattern.sub(lambda m:native_aliases[m[0]],part) for i,part in enumerate(parts))
    lua=' '.join(('local ' if len(alias)==1 or name=='_ENV' else '')+alias+'='+name for name,alias in native_aliases.items())+'\n'+lua
    print('Native builtin aliases:',','.join(native_aliases))

(tmp/'rom-resources.json').write_text(json.dumps(rom_manifest,indent=2),encoding='utf-8')
from radio_audio import with_scan
from ending_audio import with_ending_theme
from achievement_audio import with_achievement
audio=with_achievement(with_ending_theme(with_scan((src/'data/audio.p8data').read_text())))
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
candidate=tmp/('game-split-build.p8' if split_levels else 'game-build.p8' if single_cart else 'game-optimized.p8')
# Also compact the flat conditionals emitted by the late packing helpers.
lua=short_if(lua)
lua='\n'.join(line.strip() for line in lua.splitlines() if line.strip())
pieces=re.split(r'("(?:\\.|[^"\\])*")',lua)
lua=''.join(p if i%2 else re.sub(r'([)\]}]) +(then|do|end|and|or)\b',r'\1\2',p) for i,p in enumerate(pieces))
# Named function headers end with a delimiter; their line break is optional.
pieces=re.split(r'("(?:\\.|[^"\\])*")',lua)
lua=''.join(p if i%2 else re.sub(r'(function [A-Za-z_]\w*\([^\n)]*\))\n',r'\1',p) for i,p in enumerate(pieces))
# Closing delimiters separate adjacent statements without a line break.
# Preserve lines containing control flow, including PICO-8's line-scoped shorthand.
pieces=re.split(r'("(?:\\.|[^"\\])*")',lua)
masked=''.join(' '*len(p) if i%2 else p for i,p in enumerate(pieces))
cuts={m.start()+1 for m in re.finditer(r'[)\]}]\n(?=[A-Za-z_])',masked)
      if not re.search(r'\bif\b',masked[masked.rfind('\n',0,m.start())+1:m.start()])}
lua=''.join(c for i,c in enumerate(lua) if i not in cuts)
# Quotes delimit tokens themselves; surrounding horizontal padding is optional.
pieces=re.split(r'("(?:\\.|[^"\\])*")',lua)
def compact_numbers(part):
    # PICO-8 signed integer hex literals below 0x8000 have exact decimal forms.
    # Keep strings and hexadecimal fractions unchanged.
    def decimal(m):
        value=int(m[0],16);short=str(value)
        return short if value<32768 and len(short)<len(m[0]) else m[0]
    part=re.sub(r'\b0x[0-9a-fA-F]+(?![\w.])',decimal,part)
    return re.sub(r'(?<![\w.])0\.(\d+)',r'.\1',part)
lua=''.join(p if i%2 else compact_numbers(p.strip(' \t')) for i,p in enumerate(pieces))
# Delimiters separate tokens without horizontal padding; retain every newline.
pieces=re.split(r'("(?:\\.|[^"\\])*")',lua)
lua=''.join(p if i%2 else re.sub(r'[ \t]+(?=[=,+*/\[\]{}()<>])|(?<=[=,+*/\[\]{}()<>])[ \t]+','',p) for i,p in enumerate(pieces))
# Final packaging only: long literals preserve tabs/newlines without JSON escapes.
# No source transforms may run after this conversion.
def raw_long_literal(m):
    try:value=json.loads(m[0])
    except ValueError:return m[0]
    if '\r' in value or value.startswith('\n') or len(m[0])<=len(value)+6:return m[0]
    fence=''
    while ']'+fence+']' in value+(']'+fence+']')[:-1]:fence+='='
    return '['+fence+'['+value+']'+fence+']'
lua=re.sub(r'"(?:\\.|[^"\\])*"',raw_long_literal,lua)
candidate.write_text(head+lua+'\n'+art+'\n'+audio,encoding='utf-8')
extra_resources={}
if preserve_png:
    from png_presentations import REDUCED_CG
    extra_resources['ending_cg']=REDUCED_CG
resource_audit=audit_resources(candidate,tmp/'game-identifiers.json',include_menu=not release_no_menu,extra_sources=extra_resources)
(tmp/'resource-audit.json').write_text(json.dumps(resource_audit,indent=2),encoding='utf-8')
tokens,characters=token_count(candidate,tmp)
from cart_capacity import measure
capacity=measure(candidate)
capacity.update(tokens=tokens,token_limit=8192)
capacity_ok=tokens<=8192 and capacity['characters']<=65535
report={
    'candidate':str(candidate.relative_to(ROOT)),
    'source_sha256':hashlib.sha256(candidate.read_bytes()).hexdigest(),
    'capacity':capacity,
    'program_reference_audit':program_audit,
    'source_resource_round_trip':resource_audit,
    'rom_resources':rom_manifest,
    'codecs':{'scripts':script_codec,'bindings':binding_codec,'literals':literal_codec,
              'dictionary_pairs':dictionary_pairs,'calculation_saving':calculation_saving},
    'release_profile':'png' if png_release else 'no-menu' if release_no_menu else 'transition-no-achievements' if release_no_achievements else 'transition' if release_trim else 'full',
    'persistent_save':not png_release or preserve_png,
    'runtime_tests_run':False,
    'gameplay_launched':False,
    'removed_features':(['custom_menu','achievement_ui','level4_to_5_animation'] if release_no_menu else [])+(['persistent_save'] if png_release and not preserve_png else [])+(['long_cinematics','full_resolution_ending_cg','external_save_mirror'] if preserve_png else []),
    'status':'capacity_exceeded' if not capacity_ok or png_release and capacity['compressed_over_limit'] else 'built',
}
if preserve_png:
    preserved_sources=[src/'game'/name for name in ('level1.lua','level2.lua','level3.lua','level4.lua','level5.lua',
                       'progression.lua','main_menu.lua','ui_prompts.lua')]+[src/'level5/abilities.lua',src/'level5/integrated_render.lua']
    preservation['editable_sources_sha256']={str(path.relative_to(ROOT)):hashlib.sha256(path.read_bytes()).hexdigest() for path in preserved_sources}
    report.update(edition='original-gameplay-preserved',preservation=preservation,
                  retained_features=['original_maps','original_physics','original_rewards','original_boss_logic',
                                     'original_menu','original_hud','original_modals','original_settings','original_achievements'],
                  ending_cg_resolution=[64,64])
(tmp/'build-report.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
print(f"Capacity: {tokens}/8192 tokens, {capacity['characters']}/65535 characters, {capacity['compressed_bytes']}/{capacity['compressed_limit']} compressed bytes.")
if tokens>8192 or characters>65535:
    raise SystemExit(f'Build rejected: {tokens}/8192 tokens, {characters}/65535 characters. Previous game preserved.')
if png_release and capacity['compressed_over_limit']:
    raise SystemExit('PNG build rejected: compressed capacity exceeded. Previous game preserved.')
if '--skip-runtime-check' not in sys.argv:
    # Execute the actual compiled candidate, including its unchanged initialization.
    # Source-only fixtures cannot detect mistakes introduced by packing transforms.
    process=subprocess.Popen([str(ROOT/'pico-8/pico8.exe'),'-x',str(candidate),'-p','level2'],
                             stdout=subprocess.PIPE,stderr=subprocess.STDOUT,cwd=tmp)
    try:
        output=process.communicate(timeout=3)[0]
    except subprocess.TimeoutExpired:
        process.kill()
        output=process.communicate()[0]
    runtime_log=output.decode(errors='replace')
    (tmp/'built-level2-startup-output.txt').write_text(runtime_log,encoding='utf-8')
    if 'RUNNING:' not in runtime_log or 'error' in runtime_log.lower() or 'program too large' in runtime_log or 'out of memory' in runtime_log:
        raise SystemExit('Build rejected: compiled second-level startup failed. Previous game preserved.\n'+runtime_log)
publish={src/('carts/'+name+'.p8'):candidate.read_bytes() for name in ('Gravity Lab','level2_preview','level3_preview','level5_preview')}
def fixture_lua(code, init):
    a=code.index('function _init()')
    b=code.index('function '+short.get('start_round','start_round')+'()',a)
    pieces=re.split(r'("(?:\\.|[^"\\])*")',init)
    init=''.join(p if i%2 else re.sub(r'\b[A-Za-z_]\w*\b',lambda m:short.get(m[0],identifiers.get(m[0],m[0])),p) for i,p in enumerate(pieces))
    return code[:a]+init+code[b:]
from assembler import debug_init
collector_body='start_round() run.collect=true start_fifth() fifth_story=nil run.seen.fifth_intro=true'
bridge_body='start_round() start_lab() lab_complete()'
for filename,body in [('collector_preview',collector_body),('level23_bridge_preview',bridge_body)]:
    preview=head+debug_init(lua,body,fixture_lua,short)+'\n'+art+'\n'+audio
    (tmp/(filename+'-build.p8')).write_text(preview,encoding='utf-8')
    publish[src/'carts'/(filename+'.p8')]=preview.encode('utf-8')
smoke="""
function _init()
 start_round() _draw() start_lab() brief_page=nil update_lab() _draw()
 printh("PASS: full cart and lab briefing render") extcmd("shutdown")
end
"""
(tmp/'industrial-test.p8').write_text(head+fixture_lua(lua,smoke)+'\n'+art+'\n'+audio,encoding='utf-8')
capture='''
function _init()
 start_round() deposited=40 player.x=80
 _draw()
 for y=0,127 do
  local row=""
  for x=0,127 do row=row..sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh(row,"screen.txt",y==0)
 end
 extcmd("shutdown")
end
'''
(tmp/'industrial-capture.p8').write_text(head+fixture_lua(lua,capture)+'\n'+art+'\n'+audio,encoding='utf-8')
for name,age in [('explosion',100),('reverse',360),('fade',435),('spin',480),('title',555)]:
    shot=capture.replace('start_round() deposited=40 player.x=80','start_round() tutorial=nil deposited=100 begin_accident()\n for i=1,'+str(age)+' do update_accident() end').replace('"screen.txt"','"'+name+'.txt"')
    (tmp/(name+'-capture.p8')).write_text(head+fixture_lua(lua,shot)+'\n'+art+'\n'+audio,encoding='utf-8')
# Publish only after every entry and preview has been generated successfully.
if '--candidate-only' not in sys.argv:
    for path,data in publish.items():
        staged=path.with_suffix(path.suffix+'.building')
        staged.write_bytes(data)
        staged.replace(path)
print(f'Built game and native regression/capture carts: {tokens}/8192 tokens, {characters}/65535 characters.')
