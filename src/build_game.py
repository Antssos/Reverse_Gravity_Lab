from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1]
src=ROOT/'src'; tmp=ROOT/'tmp'
cinematic=(src/'cinematic.lua').read_text(encoding='utf-8-sig')
cinematic=cinematic[:cinematic.index('-- Native scanline polygons')]+cinematic[cinematic.index('function title_robot_position'):]
cinematic=cinematic[:cinematic.index(' else\n  title_lab()')]+''' else
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
 end
end
function cache_titles()
 for k=1,2 do
  local dest=0x8000+(k-1)*0x2000 local pos=0
  memset(dest,0,0x2000)
  local data=title_frames[k]
  for i=1,#data,2 do
   local count=tonum("0x"..sub(data,i,i))+1
   local c=tonum("0x"..sub(data,i+1,i+1))
   for j=1,count do
    local addr=dest+flr(pos/2)
    poke(addr,bor(peek(addr),shl(c,pos%2*4))) pos+=1
   end
  end
 end
end
'''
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
cinematic=cinematic.replace('local shear=industrial and (3-p[2])*0.65 or 0','local shear=0').replace('local stroke=industrial and scale-0.3 or scale-1','local stroke=scale-1')
cinematic=cinematic.replace('  local shear=0\n','').replace('p[1]-20+shear','p[1]-20').replace('  local stroke=scale-1\n','').replace('max(0,stroke)','max(0,scale-1)')
first=first.replace(' reverse_y=58 reverse_vy=0 reverse_origin_x=nil reverse_origin_y=nil',' reverse_origin_x=nil reverse_origin_y=nil')
first=first.replace(' if t>=270 and t<450 then\n  reverse_vy-=0.015\n  reverse_y=reverse_y+reverse_vy\n end\n','')
# Both levels share the robot renderer; retain the standalone lab helper in source.
first=first.replace('2,2,facing_left)\n','2,2,facing_left,stage==2 and gravity<0)\n')
second=(src/'level2.lua').read_text()
second=second[:second.index('function lab_robot()')]+second[second.index('function draw_lab()'):]
second=second.replace(' lab_robot() camera()', ' robot() camera()')
lua='\n'.join([assets,first,(src/'title_frames.lua').read_text(),cinematic,second])
art=(src/'art.p8data').read_text()
audio=(src/'audio.p8data').read_text()
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
(src/'practice.p8').write_text(head+lua+'\n'+art+'\n'+audio,encoding='utf-8')
def fixture_lua(code, init):
    a=code.index('function _init()')
    b=code.index('function start_round()',a)
    return code[:a]+init+code[b:]
smoke="""
function _init()
 start_round() _draw()
 tutorial=nil state="title"
 btnp=function(n) return n==5 end
 _update() assert(state=="lab") _draw()
 printh("PASS: full cart starts, title enters lab, lab renders") extcmd("shutdown")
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
print('Built game and native regression/capture carts.')
