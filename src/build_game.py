from pathlib import Path
import re
import subprocess
from check_cart import token_count
from build_small_robot import build_small_robot
build_small_robot()
ROOT=Path(__file__).resolve().parents[1]
src=ROOT/'src'; tmp=ROOT/'tmp'
cinematic=(src/'cinematic.lua').read_text(encoding='utf-8-sig')
cinematic=cinematic[:cinematic.index('-- Native scanline polygons')]+cinematic[cinematic.index('function title_robot_position'):]
cinematic=cinematic[:cinematic.index(' else\n  title_lab()')]+''' else
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
 end
end
function cache_titles()
 decode_frame(title_frames[1],0x8000,0x2000)
 decode_frame(title_frames[2],0xa000,0x2000)
end
function decode_frame(data,dest,size)
 local pos=0 memset(dest,0,size)
 for i=1,#data,2 do
  local byte=tonum("0x"..sub(data,i,i+1))
  local count=flr(byte/16)+1 local c=byte%16
  for j=1,count do
   local addr=dest+flr(pos/2)
   poke(addr,bor(peek(addr),shl(c,pos%2*4))) pos+=1
  end
 end
end
'''
# Bake fixed REVERSE letter pixels instead of constructing four glyph tables.
reverse_glyphs={'r':['11110','10001','10001','11110','10100','10010','10001'],
'e':['11111','10000','10000','11110','10000','10000','11111'],
'v':['10001','10001','10001','10001','10001','01010','00100'],
's':['01111','10000','10000','01110','00001','00001','11110']}
points=''.join(f'{(i*6+x)*8+y:03x}' for i,ch in enumerate('reverse')
 for y,row in enumerate(reverse_glyphs[ch]) for x,bit in enumerate(row) if bit=='1')
cinematic='function init_reverse()\n reverse_pixels={}\n local data="'+points+'"\n for i=1,#data,3 do\n local p=tonum("0x"..sub(data,i,i+2))\n add(reverse_pixels,{flr(p/8),p%8})\n end\nend\n'+cinematic[cinematic.index('function reverse_text'):]
assets=(src/'assets.lua').read_text(encoding='utf-8-sig')
used={'floor','floor_cap','underside','fan','machine','emitter_fire','emitter_idle',
      'battery_1','battery_2','battery_3','spark0','spark1','spark2','spark3'}
assets=re.sub(r'^ (\w+)=\{[^\n]+\},?\n',lambda m:m[0] if m[1] in used else '',assets,flags=re.M)
assets=re.sub(r'(\w+)=\{(\d+),[^\n]+\}',r'\1=\2',assets)
assets=assets[:assets.index('function draw_asset')]+'''function draw_asset(name,x,y,flip)
 local a=asset[name] local size=a>=80 and a<=92 and 2 or 1
 if a<=86 then palt(0,false) end
 spr(a,x,y,size,size,flip) palt()
end
'''
first=(src/'level1.lua').read_text(encoding='utf-8-sig')
# Disabled legacy exit helpers and unused industrial lettering options stay in source.
first=first[:first.index('function image(')]+first[first.index('function robot_pose()'):]
first=first.replace('a[1]%16','a%16').replace('a[1]/16','a/16')
first=first[:first.index('function tutorial_key(')]+"""function draw_tutorial()
 local key=tutorial_page+(tutorial=="delivery" and 6 or 0)
 if tutorial_cached!=key then decode_frame(tutorial_frames[key],0xc000,3584) tutorial_cached=key end
 memcpy(0x6000+72*64,0xc000,3584)
end
"""+first[first.index('function ui_text('):]

first=re.sub(r'function charge_bars\(n\).*?\nend\n','',first,flags=re.S)
first=first.replace('charge_bars(charge)','mid(0,flr(charge*5/level.capacity),5)')
first=first.replace(' text=tostr(text)\n','')
first=first.replace(' message=0','').replace(' message=18','').replace(' message=max(0,message-1)\n','')
first=first.replace(' if n<0.5 then return 1 end\n if n<0.8 then return 2 end\n return 3',' return n<0.5 and 1 or (n<0.8 and 2 or 3)')
font_match=re.search(r'local glyphs=\{([^}]+)\}',first)
font_data=''.join(f'{int(v,16):04x}' for v in font_match[1].split(','))
first=first[:font_match.start()]+'local glyphs="'+font_data+'"'+first[font_match.end():]
first=first.replace('local g=glyphs[code-96]','local offset=(code-97)*4+1 local g=tonum("0x"..sub(glyphs,offset,offset+3))')
cinematic=cinematic.replace(' and not title_building','').replace('c,shout,industrial)','c,shout)')
cinematic=cinematic.replace('local shear=industrial and (3-p[2])*0.65 or 0','local shear=0').replace('local stroke=industrial and scale-0.3 or scale-1','local stroke=scale-1')
cinematic=cinematic.replace('  local shear=0\n','').replace('p[1]-20+shear','p[1]-20').replace('  local stroke=scale-1\n','').replace('max(0,stroke)','max(0,scale-1)')
first=first.replace(' reverse_y=58 reverse_vy=0 reverse_origin_x=nil reverse_origin_y=nil',' reverse_origin_x=nil reverse_origin_y=nil')
first=first.replace(' if t>=270 and t<450 then\n  reverse_vy-=0.015\n  reverse_y=reverse_y+reverse_vy\n end\n','')
# Both levels share the robot renderer; retain the standalone lab helper in source.
first=first.replace('2,2,facing_left)\n','2,2,facing_left,stage==2 and gravity<0)\n')
second=(src/'level2.lua').read_text()
second=second[:second.index('function lab_robot()')]+second[second.index('function draw_lab()'):]
second=second.replace(' lab_robot() camera()', ' robot() camera()')
second=second.replace(' lab_hint="space: jump to device"','')
# Dynamic geometry must retain Lua expressions; string packing would turn them into text.
lua='\n'.join([assets,first,(src/'title_frames.lua').read_text(),(src/'tutorial_frames.lua').read_text(),cinematic,second,
 (src/'lab_dialogue_data.lua').read_text(),(src/'lab_dialogue.lua').read_text()])
# Reuse the identical sprite transparency setup across character and dialogue draws.
lua=lua.replace("palt(0,false) palt(15,true)","opaque_sprites()")
lua+="\nfunction opaque_sprites() palt(0,false) palt(15,true) end\n"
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
lua=lua.replace('state=="lab" or state=="lab_dead" or state=="lab_clear"','sub(state,1,3)=="lab"')
lua=lua.replace(' stage=1',' stage=1 tutorial_cached=nil')
lua='\n'.join(line.strip() for line in lua.splitlines() if line.strip() and not line.lstrip().startswith('--'))
chunks=re.split(r'("(?:\\.|[^"\\])*")',lua)
lua=''.join(chunk if i%2 else re.sub(r'[ \t]*([=,{}()+*/<>])[ \t]*',r'\1',chunk) for i,chunk in enumerate(chunks))
art=(src/'art.p8data').read_text()
audio=(src/'audio.p8data').read_text()
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
candidate=tmp/'game-build.p8'
candidate.write_text(head+lua+'\n'+art+'\n'+audio,encoding='utf-8')
tokens,characters=token_count(candidate)
if tokens>8192 or characters>65535:
    raise SystemExit(f'Build rejected: {tokens}/8192 tokens, {characters}/65535 characters. Previous game preserved.')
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
if 'RUNNING:' not in runtime_log or 'error' in runtime_log.lower() or 'program too large' in runtime_log:
    raise SystemExit('Build rejected: compiled second-level startup failed. Previous game preserved.\n'+runtime_log)
(src/'practice.p8').write_bytes(candidate.read_bytes())
def fixture_lua(code, init):
    a=code.index('function _init()')
    b=code.index('function start_round()',a)
    return code[:a]+init+code[b:]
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
(tmp/'industrial-capture.p8').write_text(head+fixture_lua(lua,capture)+'\n'+art+'\n'+audio)
for name,age in [('explosion',100),('reverse',360),('fade',435),('spin',480),('title',555)]:
    shot=capture.replace('start_round() deposited=40 player.x=80','start_round() tutorial=nil deposited=100 begin_accident()\n for i=1,'+str(age)+' do update_accident() end').replace('"screen.txt"','"'+name+'.txt"')
    (tmp/(name+'-capture.p8')).write_text(head+fixture_lua(lua,shot)+'\n'+art+'\n'+audio)
print(f'Built game and native regression/capture carts: {tokens}/8192 tokens, {characters}/65535 characters.')
