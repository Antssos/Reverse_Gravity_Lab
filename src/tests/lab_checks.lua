-- Native checks for the revised layout and energy-based reversal.
function render_lab_briefing() brief_page=nil end
function draw_lab_briefing() end
function _init()
 local realstat=stat local keys={} local calls=0
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 music=function() calls+=1 end sfx=function() end
 btn=function() return false end btnp=function() return false end
 start_lab()
 ports=lab.ports
 for kind=1,3 do
  local first=fire(kind,1) local second=lab_fire(kind,1)
  assert(first.vx==second.vx and first.vy==second.vy and first.w==second.w and first.h==second.h)
  integrate(first,0,level.battery_g,0.25) integrate(second,0,level.battery_g,0.25)
  assert(first.x==second.x and first.y==second.y and first.vy==second.vy,"identical inputs produce identical physics in both levels")
 end
 assert(lab.platforms[6].y==76 and lab.platforms[3].y==148)
 assert(lab.mover.y==126)
 local bottom=lab.lift_bottom local top=lab.lift_top
 lab.lift_travel+=10 lab_layout()
 assert(lab.lift_bottom==bottom+10 and lab.lift_top==top and lab.platforms[1].y==202)
 lab.lift_travel-=10 start_lab()
 for side=1,2 do for kind=1,3 do for g in all({1,-1}) do
  start_lab() gravity=g player.x=90 player.y=100
  local b=lab_fire(kind,side) local y=b.y
  assert(b.vy==0 and b.vx*lab.ports[side].dir>0)
  assert(lab.ports[side].y==lab.platforms[side].y,"nozzle center aligns with platform collision surface")
  lab_batteries()
  assert(b.vy*g>0 and (b.y-y)*g>0,"battery acceleration follows robot gravity")
 end end end
 start_lab() has_device=true charge=0
 assert(lab_flip() and charge==0 and gravity==-1)
 assert(not lab_flip(),"cooldown prevents repeated reversal")
 charge=20
 for i=1,10 do
  flip_cooldown=0 assert(lab_flip() and charge==20)
 end
 assert(lab.platforms[2].x==8)
 -- Pickup supply is restored at ten seconds, without stacking unclaimed batteries.
 start_lab() player.x=20 player.y=88 player.grounded=true
 lab_batteries() assert(charge==5)
 player.x=80 player.y=176 player.grounded=true frame=298 keys={}
 update_lab() assert(#batteries==0)
 update_lab() assert(#batteries==2)
 lab_refill() assert(#batteries==2)
 -- Inverted robot catches the rising stream beneath the lower ledge.
 for kind=1,3 do
  start_lab() batteries={} gravity=-1 player.x=40 player.y=180 player.grounded=true
  lab_fire(kind,1)
  for i=1,60 do lab_batteries() end
  assert(charge==types[kind].value,"shared trajectory remains collectable beside emitter")
 end
 -- Small-battery left-entry boundary is measured with native fixed-point substeps.
 for edge=67,68 do
  start_lab() batteries={}
  local b=lab_fire(1,1) local collided=false
  local box={x=edge,y=lab.platforms[1].y,w=100-edge,h=4}
  for i=1,220 do
   integrate(b,0,level.battery_g,0.25)
   if touch(b,box) then collided=true end
  end
  assert(collided==(edge==67),"68 is the smallest safe left edge")
 end
 -- Both new and old movers carry normal and inverted riders with the same function.
 for index=1,2 do for g in all({1,-1}) do
  start_lab() gravity=g frame=90 lab_transport()
  local m=index==1 and lab.platforms[3] or lab.mover
  local x=m.x player.x=x+4 player.y=g==1 and m.y-16 or m.y+4 player.grounded=true
  for i=91,270 do frame=i lab_transport() end
  assert(player.x==140 and touch(player,m))
 end end
 -- A projectile already in flight keeps velocity but reverses acceleration.
 start_lab() batteries={} player.x=64 player.y=50
 local b=lab_fire(1,1) lab_batteries() local vy=b.vy
 gravity=-1 lab_batteries() assert(b.vy<vy)
 assert(lab.height==213 and lab.ports[1].y==192)
 -- Test the actual jump from the high L to grey and then the raised mover.
 start_lab() frame=90 lab_transport() player.x=112 player.y=154 player.grounded=true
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
 start_lab() player.x=60 player.y=176 player.grounded=true
 hop(20,154)
 start_lab() frame=140 lab_transport() player.x=8 player.y=154 player.grounded=true
 hop(56,132)
 start_lab() frame=0 lab_transport() player.x=72 player.y=132 player.grounded=true
 hop(104,110)
 -- Startup batteries stay on the shelf until the real jump collects them.
 start_lab() frame=90 lab_transport() player.x=64 player.y=110 player.grounded=true
 hop(20,88)
 for i=1,8 do keys={[4]=true} update_lab() end
 assert(charge==5,"large and medium startup batteries give five cells")
 for i=1,4 do keys={[7]=true} update_lab() end
 assert(charge==5,"startup batteries collect only once")
 start_lab() frame=270 lab_transport() player.x=124 player.y=110 player.grounded=true
 hop(164,88)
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
 start_lab() has_device=true gravity=-1 charge=3 lab.interval=99999 frame=1
 player.x=126 player.y=58 player.grounded=true keys={} jump_before=false
 hop(72,80)
 for i=1,40 do
  keys={}
  if player.x>24 then keys[4]=true end
  update_lab()
 end
 assert(player.grounded and player.y==14 and touch(player,lab.pod),"inverted route reaches visible outlet roof")
 local delivery=charge keys={[9]=true} update_lab() assert(deposited==delivery and charge==0) lab.interval=18
 -- Both normal and inverted riders travel all the way to the map margins.
 for g in all({1,-1}) do
  start_lab() gravity=g
  frame=90 lab_transport() assert(lab.mover.x==56)
  player.x=64 player.y=g==1 and 110 or 130 player.grounded=true
  for i=91,270 do frame=i lab_transport() end
  assert(lab.mover.x==136 and player.x==144 and touch(player,lab.mover))
 end
 start_lab() charge=3 player.x=166 player.y=88 player.grounded=true
 assert(lab_use_lift() and charge==2)
 has_device=true assert(lab_flip() and charge==2)
 player.x=20 player.y=20 player.grounded=true lab_unload()
 assert(deposited==2)
 charge=20 lab_unload() assert(deposited==22 and charge==0)
 deposited=80 charge=20 lab_unload() assert(state=="lab_clear")
 for y in all({20,80,132,192}) do
  start_lab() player.y=y lab_camera() draw_lab()
 end
 assert(calls==0)
 printh("PASS: lower horizontal nozzles, reversing projectile gravity, energy reversal, raised jump route, startup shelf, shorter lift and revised mover, paid lift, delivery and BGM continuity")
 extcmd("shutdown")
end
