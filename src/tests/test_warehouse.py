"""Native warehouse dialogue, branch, corridor and checkpoint regressions."""
from pathlib import Path
import sys,subprocess
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'src/tools'))
from build_level3 import build,runtime
PRELUDE='''
keys={} local realstat=stat
stat=function(n,k) if n==49 then return -1 end if n==28 then return keys[k] or false end return realstat(n,k) end
btnp=function() return false end
function press(key) keys[key]=true update_third() keys[key]=false update_third() end
'''
def run(name,fixture):
 text=build();lua,art=text.split('__gfx__',1)
 path=ROOT/'tmp'/('warehouse-'+name+'.p8');path.write_text(lua+PRELUDE+fixture+'\n__gfx__'+art)
 try:
  p=subprocess.run([str(runtime()),'-x',str(path)],cwd=ROOT/'tmp',capture_output=True,timeout=120)
  log=(p.stdout+p.stderr).decode(errors='replace')
 except subprocess.TimeoutExpired as e:log=(e.stdout or b'').decode(errors='replace')+' TIMEOUT'
 (ROOT/'tmp'/('warehouse-'+name+'.log')).write_text(log)
 print(log[-1800:]);assert 'PASS:' in log,name
STORY='''
function _init()
 start_third() assert(dialog_line==3)
 local x=movers[1].x
 keys[9]=true for i=1,8 do update_third() end
 assert(dialog_line==4 and frame==0 and movers[1].x==x)
 keys[9]=false update_third() press(9)
 keys[9]=true update_third() assert(not dialog) keys[9]=false
 frame=899 update_third() assert(eva and dialog_line==5 and frame==900)
 local n=#bombs for i=1,60 do update_third() end assert(frame==900 and #bombs==n)
 dialog=nil player.x=228 player.y=32 player.grounded=true charge=25 deposited=175
 local pending=#bombs third_interact() assert(state=="capture" and gate and dialog_line==10 and #bombs==pending)
 keys[7]=true for i=1,90 do update_third() end
 assert(dialog_line==10) press(9) for i=1,40 do update_third() if dialog then break end end
 assert(dialog_line==7 and gate) press(9) for i=1,160 do update_third() end assert(state=="choice")
 for i=1,10 do update_third() end assert(stage==3 and state=="choice")
 keys[7]=false update_third() keys[7]=true update_third()
 assert(stage==3 and choice==2) press(9)
 assert(stage==4 and #slots==4 and checkpoint.charge==0)
 local cp=checkpoint
 charge=15 deposited=60 gravity=-1 opened=true player.x=7 player.y=164
 third_fail("test") start_fourth(true)
 assert(checkpoint==cp and charge==0 and deposited==0 and gravity==cp.gravity and not opened)
 assert(player.x==cp.x and player.y==cp.y and gate.x==5 and #break_walls==2)
 state="choice" choice_ready=true
 draw_third()
 for y=0,20 do for x=0,127 do assert(pget(x,y)==0,"choice must hide the world and HUD") end end
 keys={} keys[4]=true warehouse_scene() assert(state=="choice" and choice==1) warehouse_scene(true)
 assert(state=="normal_end") keys={}
 checkpoint={x=140,y=40,charge=13,gravity=-1} start_fourth(true)
 assert(charge==13 and gravity==-1 and player.x==228 and player.y==32)
 printh("PASS: story pause, Eva entry, capture, held-key filtering and checkpoint reset") extcmd("shutdown")
end
'''
RULES='''
function _init()
 checkpoint={x=228,y=28,charge=7,gravity=1} start_fourth(true)
 local c=slots[4].craft destroy_craft(c) assert(charge==7 and slots[4].age==300)
 c=slots[3].craft destroy_craft(c,true) assert(charge==7)
 destroy_craft(c,true) assert(charge==7)
 slots[3].age=1 aircraft_update() assert(slots[3].craft.y==166 and slots[3].craft.dir==-1)
 local b={x=100,y=100,w=6,h=9,vx=0,vy=0} bombs={b} third_flip() assert(b.counter and b.vy==0)
 player.x=144 player.y=168 player.vx=0 player.vy=0
 for g in all({1,-1}) do
  gravity=g
  for i=1,20 do third_move() assert(state=="play" and player.y==168 and player.grounded) end
 end
 player.x=144 player.y=168 fourth_route()
 assert(opened and #structures==2)
 local n=#flashes fourth_route() assert(#flashes==n)
 gravity=-1 player.x=6 player.y=4 player.grounded=true
 for i=1,4 do charge=25 fourth_unload() end
 assert(deposited==100 and state=="fourth_end")
 fourth_unload() assert(deposited==100)
 local clock=frame keys[9]=true
 for i=1,90 do update_third() end
 assert(frame==clock and not dialog and stage==4 and #bombs==0)
 draw_third()
 for y=0,127 do for x=0,127 do assert(pget(x,y)==0,"completion must be black") end end
 printh("PASS: credited kills only, capacity, respawn, 16px dual-face corridor, one-shot walls and four deposits") extcmd("shutdown")
end
'''
RENDER='''
function _init()
 checkpoint={x=228,y=28,charge=7,gravity=1} start_fourth(true)
 local peak=0
 for i=1,600 do
  player.immune=30000 local before=stat(1)
  update_third() draw_third()
  if i>2 then peak=max(peak,stat(1)-before) end
 end
 assert(peak<1,"fourth frame CPU")
 warehouse_talk(1,3) draw_third() assert(pget(0,72)==8)
 dialog=nil state="normal_end" draw_third()
 state="fourth_end" draw_third()
 for y=0,127 do for x=0,127 do assert(pget(x,y)==0) end end
 printh("PASS: fourth steady CPU "..peak..", reused portraits and branch screens") extcmd("shutdown")
end
'''
NATURAL='''
function _init()
 checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(true)
 function tick(n)
  for i=1,n do update_third() assert(state=="play","route death "..frame.." energy "..charge) end
 end
 function to_x(x)
  for i=1,120 do
   keys[4]=player.x>x+1 keys[7]=player.x<x-1
   if not keys[4] and not keys[7] then break end
   tick(1)
  end
  keys={} tick(4)
 end
 tick(32) to_x(50) press(26)
 for attempt=1,8 do
  for i=1,3000 do if charge==25 and not slots[3].craft and slots[3].age>150 then break end tick(1) end
  assert(charge==25,"natural kill supply")
  press(26) tick(85) press(26)
  to_x(6)
  for i=1,90 do if player.grounded and player.y==4 then break end tick(1) end
  assert(player.y==4 and gravity==-1)
  if charge==25 then
   local before=deposited keys[9]=true update_third() keys[9]=false
   assert(deposited==before+25,"full-pack delivery")
  end
  if state=="fourth_end" then break end
  update_third() press(26) tick(32) to_x(50) press(26)
 end
 assert(state=="fourth_end")
 printh("PASS: input-only natural 100-energy route, four deliveries, frame "..frame) extcmd("shutdown")
end
'''
if __name__=='__main__':
 run('story',STORY);run('rules',RULES);run('render',RENDER)
 if '--natural' in sys.argv:run('natural',NATURAL)
