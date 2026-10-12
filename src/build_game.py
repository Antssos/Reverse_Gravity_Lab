from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1]
src=ROOT/'src'; tmp=ROOT/'tmp'
lua='\n'.join((src/name).read_text(encoding='utf-8-sig') for name in ('assets.lua','level1.lua','cinematic.lua'))
art=(src/'art.p8data').read_text()
audio=(src/'audio.p8data').read_text()
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
(src/'practice.p8').write_text(head+lua+'\n'+art+'\n'+audio,encoding='utf-8')
fixture=src/'tests/robot_legacy.lua'
if not fixture.exists():
    fixture.parent.mkdir(exist_ok=True)
    old=(tmp/'robot-before.lua').read_text()
    reference=old[old.index('robot_reference={'):old.index('function robot_pose()')]
    old_robot=old[old.index('function robot()'):old.index('function workshop()')].replace('function robot()','function robot_old()')
    fixture.write_text(reference+old_robot,encoding='utf-8')
old=fixture.read_text()
reference=old[:old.index('function robot_old()')]
old_robot=old[old.index('function robot_old()'):]
test='''
function _init()
 music=function() end sfx=function() end
 btn=function() return false end btnp=btn
 local realstat=stat
 stat=function(n,k) if n==28 then return false end return realstat(n,k) end
 start_round()
 local cases={{true,0,0,0,0},{true,1,0,0,0},{true,1,0,0,1},
  {true,1,0,0,2},{true,0,1,0,0},{false,0,0,1,0},
  {false,0,0,8,-1},{false,0,0,8,1},{false,0,0,8,0}}
 local checks=0
 for bg in all({1,5,10}) do
  for flip in all({false,true}) do
   for case in all(cases) do
    player={x=32.4,y=40.8,w=16,h=16,grounded=case[1],vx=case[2],
     land_age=case[3],jump_age=case[4],tread=case[5],vy=case[5]}
    if case[2]!=0 then player.vx=flip and -1 or 1 end
    facing_left=flip
    cls(bg) robot_old()
    local expected={}
    for y=40,55 do for x=32,47 do add(expected,pget(x,y)) end end
    cls(bg) robot()
    local i=1
    for y=40,55 do for x=32,47 do assert(pget(x,y)==expected[i],"robot mismatch") i+=1 end end
    checks+=1
   end
  end
 end
 -- Graphics benchmark, identical 100 draw calls in each renderer.
 player.vx=1 player.grounded=true player.land_age=0
 local t0=stat(1)
 for i=1,100 do robot_old() end
 local oldcost=stat(1)-t0
 t0=stat(1)
 for i=1,100 do robot() end
 local newcost=stat(1)-t0
 printh("robot pixel cases: "..checks.." old cpu:"..oldcost.." new cpu:"..newcost,"results.txt",true)
 assert(newcost<oldcost)
 start_round() player.x=88 charge=18 deposit()
 assert(deposited==18 and #dialog_queue==0)
 charge=3 deposit() assert(deposited==21 and #dialog_queue==1)
 update_dialog() assert(dialog==1)
 for i=1,89 do update_dialog() end
 assert(dialog_line==1)
 update_dialog() assert(dialog_line==2)
 charge=20 deposit() assert(#dialog_queue==1 and dialog==1)
 for i=1,180 do update_dialog() end
 assert(dialog==2 and dialog_line==1)
 -- Exactly five groups, E cannot bypass any of them.
 start_round() player.x=88
 for i=1,5 do charge=20 deposit() end
 assert(state=="play" and milestones==5 and #dialog_queue==5)
 update_dialog()
 for i=1,1079 do update_dialog() end
 assert(state=="play" and dialog==4 and dialog_line==3)
 update_dialog() assert(state=="delivery_wait")
 for i=1,31 do _update() end
 assert(state=="accident")
 player.vy=1
 local b=fire(2,1) b.vy=0.7
 for i=1,269 do update_accident() end
 assert(accident_age==269 and player.vy==1 and b.vy==0.7)
 update_accident() assert(player.vy<1 and b.vy<0.7)
 for i=1,285 do update_accident() end
 assert(state=="title" and #batteries==0 and charge==0)
 -- 180-degree sprite is an exact spatial inversion of the upright robot.
 for y=0,15 do for x=0,15 do
  assert(sget(64+x,16+y)==sget(15-x,15-y))
 end end
 start_round() charge=19
 local b=fire(2,1) b.x=player.x b.y=player.y
 move_batteries() assert(charge==19 and #batteries==1)
 start_round() player.x=170 update_camera() assert(cam_x==64)
 -- Original six trajectories still cross reachable standing-height band.
 for side=1,2 do for kind=1,3 do
  start_round() local b=fire(kind,side) local reachable=false
  for i=1,700 do
   integrate(b,0,level.battery_g,0.25)
   if b.y+b.h>=100 and b.y+b.h<108 then reachable=true end
   if b.x<=8 or b.x+b.w>=184 or b.y+b.h>=108 then break end
  end
  assert(reachable)
 end end
 -- A complete cutscene draws cleanly at every phase and reaches its opening.
 start_round() begin_accident()
 local crossed=false
 for i=1,555 do
  update_accident()
  _draw()
  if player.y+player.h<level.ceiling then crossed=true end
 end
 assert(crossed and state=="title")
 btnp=function(n) return n==5 end
 _update() assert(state=="second")
 btnp=btn
 start_round() _draw()
 printh("PASS: robot equality/performance, dialog thresholds/queue/timing, cutscene, capacity, camera, trajectories","results.txt")
 extcmd("shutdown")
end
'''
(tmp/'industrial-test.p8').write_text(head+lua+'\n'+reference+old_robot+test+'\n'+art+'\n'+audio)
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
(tmp/'industrial-capture.p8').write_text(head+lua+capture+'\n'+art+'\n'+audio)
for name,age in [('explosion',100),('reverse',360),('fade',435),('spin',480),('title',555)]:
    shot=capture.replace('start_round() deposited=40 player.x=80','start_round() deposited=100 begin_accident()\n for i=1,'+str(age)+' do update_accident() end').replace('"screen.txt"','"'+name+'.txt"')
    (tmp/(name+'-capture.p8')).write_text(head+lua+shot+'\n'+art+'\n'+audio)
print('Built game and native regression/capture carts.')
