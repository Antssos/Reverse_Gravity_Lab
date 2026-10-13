-- Native checks drive the actual update loop, with real keys and random batteries.
function render_lab_briefing() brief_page=nil end
function draw_lab_briefing() end
function _init()
 local realstat=stat local realmusic=music local keys={} local confirm=false
 local music_calls=0
 music=function() music_calls+=1 end sfx=function() end
 btn=function() return false end btnp=function(n) return confirm and n==5 end
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 function tick(n,k)
  keys=k or {} for i=1,n do update_lab() end
 end
 function aim(x,jump)
  local k={}
  if abs(x-player.x)>2 then k[x>player.x and 7 or 4]=true end
  if jump then k[44]=true end
  tick(1,k)
 end
 function walk(x)
  for i=1,30 do aim(x) end
  assert(state=="lab","walking route must remain alive")
 end
 function hop(x,y,label)
  aim(x,true)
  for i=1,40 do
   aim(x)
   if i>8 and player.grounded then break end
  end
  assert(state=="lab" and player.grounded and player.y==y,label)
 end
 function wait_mover(lo,hi)
  for i=1,180 do
   if lab.mover.x>=lo and lab.mover.x<=hi then return end
   tick(1)
  end
  assert(false,"moving platform must arrive within one cycle")
 end
 function fill_bag()
  for i=1,650 do
   if charge==20 then return end
   tick(1)
   assert(state=="lab","collecting must remain alive")
  end
  assert(false,"natural battery stream must fill the bag")
 end
 function return_to_lower()
  walk(52) hop(90,40,"pod to upper-left underside")
  walk(94) hop(126,58,"upper-left to instrument underside")
  walk(140) hop(166,77,"instrument to lift underside")
  for i=1,420 do
   if lab.lift.y==134 then break end
   tick(1)
  end
  assert(player.y==139 and player.grounded and flips==4,"paid round trip carries inverted rider")
  wait_mover(122,124)
  hop(130,157,"lift to moving platform underside")
  walk(124) hop(108,178,"moving platform to grey underside")
  walk(108) fill_bag()
  wait_mover(116,124)
  walk(128) tick(12)
  assert(player.y==157 and player.grounded,"grey to moving platform return")
  walk(166) tick(15)
  assert(player.y==139 and touch(player,lab.lift),"moving platform back to lift")
 end
 -- All six flat throws reach the matching L ledge before hitting the ground.
 for side=1,2 do for kind=1,3 do
  start_lab() player.x=side==1 and 64 or 146
  player.y=side==1 and 192 or 176
  local b=lab_fire(kind,side)
  assert(b.vy==0 and b.vx*lab.ports[side].dir>0,"no upward launch component")
  for i=1,50 do lab_batteries() if #batteries==0 then break end end
  assert(charge==types[kind].value,"all sizes are catchable at nozzle height")
 end end
 -- Empty bag refuses the ride; no device means W cannot reverse and S does nothing.
 start_lab() player.x=166 player.y=118 player.grounded=true
 tick(1,{[9]=true})
 assert(charge==0 and lift_dir==0 and lab.lift.y==134)
 start_lab() tick(1,{[26]=true,[22]=true})
 assert(gravity==1 and player.y==192 and flips==5)
 -- Full run: natural batteries, six paid rides, one reversal, 100 delivered before 180s.
 srand(42) start_lab() fill_bag()
 walk(120) hop(146,176,"low L to high L")
 walk(128) hop(100,158,"high L to grey") walk(78)
 wait_mover(96,100)
 hop(lab.mover.x+6,138,"grey to moving yellow")
 local ridden_x=player.x
 wait_mover(122,124)
 assert(player.x>ridden_x+10,"yellow carries rider horizontally")
 hop(154,118,"rightmost yellow to elevator landing")
 assert(touch(player,lab.platforms[4]),"land on the fixed lift access ledge")
 walk(166) tick(1,{[9]=true})
 assert(charge==19 and lift_dir==-1,"one cell buys entire round trip")
 tick(31)
 assert(lab.lift.y==72 and player.y==56 and player.grounded)
 hop(126,38,"lift to upper-right ledge")
 assert(has_device,"device is picked up on the actual route")
 hop(94,20,"upper-right to upper-left broken ledge")
 walk(70) tick(1,{[26]=true}) walk(24) tick(10)
 assert(gravity==-1 and flips==4 and touch(player,lab.pod))
 tick(1,{[9]=true}) assert(deposited==19 and charge==0)
 for cycle=1,5 do
  return_to_lower()
  tick(1,{[9]=true}) assert(charge==19 and lift_dir==-1)
  tick(31) tick(38,{[4]=true}) walk(24) tick(5)
  assert(player.y==20 and touch(player,lab.pod),"return delivery reaches pod")
  tick(1,{[9]=true})
  assert(deposited==min(100,19*(cycle+1)),"paid delivery amount")
 end
 assert(state=="lab_clear" and flips==4 and lab_time<5400)
 printh("100-cell route finished in "..tostr(lab_time/30).." seconds")
 -- Charged system powers future rides without reducing delivered energy.
 keys={} start_lab() deposited=100 player.x=166 player.y=118 player.grounded=true
 tick(1,{[9]=true}) assert(lift_dir==-1 and charge==0 and deposited==100)
 -- Normal and inverted riders both follow the moving platform.
 for direction in all({1,-1}) do
  start_lab() gravity=direction
  player.x=100 player.y=direction==1 and 138 or 157 player.grounded=true
  tick(8)
  assert(player.grounded and player.x!=100 and touch(player,lab.mover))
 end
 start_lab() gravity=-1 player.x=100 player.y=1 player.vy=-3 lab_move()
 assert(state=="lab_dead")
 start_lab() player.x=12 player.y=250 player.vy=5 lab_move()
 assert(state=="lab_dead")
 confirm=true update_lab() confirm=false
 assert(state=="lab" and charge==0 and deposited==0 and lab.lift.y==134)
 lab_time=5399 update_lab() assert(state=="lab_dead" and lab_reason=="time expired")
 for y in all({20,80,138,192}) do
  start_lab() player.y=y lab_camera() draw_lab()
  gravity=-1 draw_lab()
 end
 lab_fail("test") draw_lab() state="lab_clear" draw_lab()
 assert(music_calls==0)
 stat=realstat music=realmusic
 printh("PASS: flat throws, raised L, grey/yellow/lift parkour, upper ledges, full 100-cell route, gravity, fees, hazards, timer and uninterrupted music")
 extcmd("shutdown")
end
