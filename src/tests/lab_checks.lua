-- Native checks for the revised layout and energy-based reversal.
function render_lab_briefing() brief_page=nil end
function draw_lab_briefing() end
function _init()
 local realstat=stat local keys={} local calls=0
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 music=function() calls+=1 end sfx=function() end
 btn=function() return false end btnp=function() return false end
 start_lab()
 assert(lab.platforms[6].y==76 and lab.platforms[3].y==170)
 assert(lab.mover.y==148)
 for side=1,2 do for kind=1,3 do for g in all({1,-1}) do
  start_lab() gravity=g player.x=90 player.y=100
  local b=lab_fire(kind,side) local y=b.y
  assert(b.vy==0 and b.vx*lab.ports[side].dir>0)
  assert(b.y>208,"all battery art begins below the lowest ledge")
  lab_batteries()
  assert(b.vy>0 and b.y>y,"battery falls even when robot gravity is inverted")
 end end end
 start_lab() has_device=true charge=1
 assert(not lab_flip() and charge==1 and gravity==1)
 charge=20
 for i=1,10 do
  flip_cooldown=0 assert(lab_flip() and charge==20-i*2)
 end
 flip_cooldown=0 assert(not lab_flip() and charge==0)
 -- Pickup supply is restored at ten seconds, without stacking unclaimed batteries.
 start_lab() player.x=20 player.y=110 player.grounded=true
 lab_batteries() assert(charge==5)
 player.x=64 player.y=198 player.grounded=true frame=298 keys={}
 update_lab() assert(#batteries==0)
 update_lab() assert(#batteries==2)
 lab_refill() assert(#batteries==2)
 -- Every launch crosses beneath both thin L ledges instead of striking a solid wall.
 for side=1,2 do for kind=1,3 do
  start_lab() batteries={} player.x=64 player.y=100 gravity=-1
  local b=lab_fire(kind,side)
  for i=1,30 do lab_batteries() end
  assert(#batteries==1 and b.x>48 and b.x<152,"battery crosses the open channel below the ledges")
 end end
 -- Test the actual jump from the high L to grey and then the raised mover.
 start_lab() player.x=128 player.y=176 player.grounded=true
 function hop(x,y)
  keys={[44]=true,[x>player.x and 7 or 4]=true} update_lab()
  for i=1,45 do
   keys={}
   if abs(x-player.x)>1 then keys[x>player.x and 7 or 4]=true end
   update_lab()
   if i>8 and player.grounded then break end
  end
  printh("hop "..x.." target "..y.." actual "..player.x..","..player.y.." mover "..lab.mover.x)
  assert(state=="lab" and player.grounded and player.y==y,"jump route remains reachable")
 end
 start_lab() player.x=96 player.y=198 player.grounded=true
 hop(136,176)
 start_lab() player.x=128 player.y=176 player.grounded=true
 hop(96,154)
 frame=90 lab_transport() hop(70,132)
 -- Startup batteries stay on the shelf until the real jump collects them.
 start_lab() frame=90 lab_transport() player.x=64 player.y=132 player.grounded=true
 hop(20,110)
 for i=1,8 do keys={[4]=true} update_lab() end
 assert(charge==5,"large and medium startup batteries give five cells")
 for i=1,4 do keys={[7]=true} update_lab() end
 assert(charge==5,"startup batteries collect only once")
 start_lab() frame=270 lab_transport() player.x=124 player.y=132 player.grounded=true
 hop(164,110)
 for i=1,8 do keys={[7]=true} update_lab() end
 assert(touch(player,lab.lift),"right endpoint reaches elevator without a fixed access shelf")
 keys={[9]=true} update_lab() assert(lift_dir==0)
 charge=5 keys={} update_lab() keys={[9]=true} update_lab()
 assert(charge==4 and lift_dir==-1)
 keys={} for i=1,27 do update_lab() end
 assert(lab.lift.y==76 and player.grounded)
 hop(126,38)
 for i=1,6 do keys={[4]=true} update_lab() end
 assert(has_device,"shorter elevator still reaches gravity instrument")
 -- Inverted parkour follows the sketched right-to-lower-left arc.
 start_lab() has_device=true gravity=-1 charge=3
 player.x=126 player.y=58 player.grounded=true keys={} jump_before=false
 hop(72,80)
 for i=1,40 do
  keys={}
  if player.x>24 then keys[4]=true end
  update_lab()
 end
 assert(player.grounded and player.y==28 and touch(player,lab.pod),"inverted route reaches visible outlet roof")
 keys={[9]=true} update_lab() assert(deposited==3 and charge==0)
 -- Both normal and inverted riders travel all the way to the map margins.
 for g in all({1,-1}) do
  start_lab() gravity=g
  frame=90 lab_transport() assert(lab.mover.x==56)
  player.x=64 player.y=g==1 and 132 or 151 player.grounded=true
  for i=91,270 do frame=i lab_transport() end
  assert(lab.mover.x==136 and player.x==144 and touch(player,lab.mover))
 end
 start_lab() charge=3 player.x=166 player.y=110 player.grounded=true
 assert(lab_use_lift() and charge==2)
 has_device=true assert(lab_flip() and charge==0)
 player.x=20 player.y=20 player.grounded=true lab_unload()
 assert(deposited==0)
 charge=20 lab_unload() assert(deposited==20 and charge==0)
 deposited=80 charge=20 lab_unload() assert(state=="lab_clear")
 for y in all({20,80,132,192}) do
  start_lab() player.y=y lab_camera() draw_lab()
 end
 assert(calls==0)
 printh("PASS: lower horizontal nozzles, downward battery gravity, energy reversal, raised jump route, startup shelf, shorter lift and revised mover, paid lift, delivery and BGM continuity")
 extcmd("shutdown")
end
