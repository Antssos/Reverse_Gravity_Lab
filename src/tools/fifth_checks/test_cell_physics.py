from pathlib import Path
import subprocess
root=Path.cwd()
old=subprocess.check_output(['git','show','dea901d:src/game/progression.lua']).decode('utf8')
new=(root/'src/game/progression.lua').read_text(encoding='utf8')
def function(text,name):
 a=text.index('function cell_step(');b=text.index('function deploy_update(',a)
 return text[a:b].replace('function cell_step(', 'function '+name+'(',1)
fixture='''
function overlap(a,b) return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y end
function cell_solids() return solids end
function crusher_box(b) return b end
function collect_cell() return false end
function burst() lost+=1 end
function setup(seed,g)
 srand(seed) stage=5 gravity=g level={battery_g=0.012} lab={height=256,pits={{x=0,y=248,w=192,h=8}}} bombs={}
 solids={{x=0,y=0,w=8,h=256},{x=184,y=0,w=8,h=256},{x=10,y=45,w=60,h=4},{x=86,y=85,w=80,h=4},{x=32,y=150,w=80,h=4,previous_x=31},{x=30,y=200,w=100,h=4,previous_y=199}}
 batteries={} lost=0
 for i=1,25 do local size=i%3+1 add(batteries,{x=8+rnd(168),y=8+rnd(220),w=size+5,h=size*2+7,value=size,vx=rnd(8)-4,vy=rnd(8)-4,safe=i%2*60}) end
end
function _init()
 for g=-1,1,2 do for seed=1,4 do
  setup(seed,g) for tick=1,120 do old_step() end
  local reference=batteries local removed=lost
  setup(seed,g) for tick=1,120 do new_step() end
  assert(lost==removed and #batteries==#reference,"cell lifetime mismatch")
  for i=1,#batteries do local a=batteries[i] local b=reference[i] assert(a.x==b.x and a.y==b.y and a.vx==b.vx and a.vy==b.vy and a.safe==b.safe,"cell collision mismatch") end
 end end
 printh("PASS 8 seeded collision cases, 120 frames each, exact fixed-point parity") extcmd("shutdown")
end
'''
path=root/'tmp/audit-cell-physics.p8'
path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+function(old,'old_step')+function(new,'new_step')+fixture,encoding='utf8')
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(path)],capture_output=True,timeout=30,creationflags=0x08000000)
log=(r.stdout+r.stderr).decode(errors='replace');print(log)
(root/'tmp/audit-cell-physics.log').write_text(log,encoding='utf8');assert 'PASS 8 seeded' in log
