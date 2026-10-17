from pathlib import Path
import subprocess
root=Path.cwd()
helper=(root/'src/game/ui_prompts.lua').read_text(encoding='utf8').split('function key_hint',1)[0]
fixture='''
function _init()
 batteries={} sparks={} spark_colors=split("9,9,9,9,10,10,10,10,7,7,7,7")
 for i=1,24 do add(sparks,{x=i*7-16.5,y=i*4-5.5,life=i%12+1,c=10}) end
 for i=1,25 do local v=(i-1)%3+1 add(batteries,{x=(i%8)*21-7.5,y=flr(i/8)*29-4.25,w=v+5,h=v*2+7,value=v}) end
 for kind=1,3 do
  for offset=0,2 do
   camera(offset*32,offset*16) cls(0) palt(0,false) palt(15,true)
   for b in all(batteries) do
    if kind==1 then sspr((b.value-1)*8,56,b.w,b.h,flr(b.x),flr(b.y),b.w,b.h)
    elseif kind==2 then sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h)
    else sspr((b.w-6)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
   end
   memcpy(0x8000,0x6000,8192) cls(0) draw_cells()
   for address=0,8191 do assert(peek(0x8000+address)==peek(0x6000+address),"cell pixels changed") end
  end
 end
 for scale in all({0.5,1,2,4,10}) do
  for battery in all(batteries) do battery.value=(battery.w-5)*scale end
  camera(32,16) cls(0) palt(0,false) palt(15,true)
  for battery in all(batteries) do sspr((battery.w-6)*8,56,battery.w,battery.h,battery.x,battery.y,battery.w,battery.h) end
  memcpy(0x8000,0x6000,8192) cls(0) draw_cells()
  for address=0,8191 do assert(peek(0x8000+address)==peek(0x6000+address),"EVE multiplier changed sprite") end
 end
 printh("PASS all five EVE multipliers preserve battery artwork")
 for mode=1,4 do
  stage=mode camera(32,16) cls(0)
  for p in all(sparks) do
   if mode==1 then spr(119+mid(0,flr((12-p.life)/3),3),p.x-4,p.y-4)
   elseif mode==2 then pset(p.x,p.y,p.c)
   else pset(p.x,p.y,spark_colors[p.life]) end
  end
  memcpy(0x8000,0x6000,8192) cls(0) draw_sparks()
  for address=0,8191 do assert(peek(0x8000+address)==peek(0x6000+address),"spark pixels changed") end
 end
 printh("PASS spark rendering identical across four levels")
 printh("PASS cell rendering identical across three renderers and three cameras") extcmd("shutdown")
end
'''
path=root/'tmp/audit-cell-pixels.p8'
path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+helper+fixture+(root/'src/data/art.p8data').read_text(encoding='utf8'),encoding='utf8')
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(path)],capture_output=True,timeout=30,creationflags=0x08000000)
log=(r.stdout+r.stderr).decode(errors='replace');print(log)
(root/'tmp/audit-cell-pixels.log').write_text(log,encoding='utf8')
assert 'PASS cell rendering identical' in log
