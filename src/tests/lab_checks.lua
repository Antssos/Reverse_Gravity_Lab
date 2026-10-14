function render_lab_briefing() brief_page=nil end
function draw_lab_briefing() end
function _init()
 local realstat=stat local keys={} local calls=0
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 music=function() calls+=1 end sfx=function() end
 btn=function() return false end btnp=function() return false end
 function tick(n) for i=1,n do update_lab() end end
 function hop(x,y)
  keys={[44]=true,[x>player.x and 7 or 4]=true} tick(1)
  for i=1,45 do
   keys={} if abs(x-player.x)>1 then keys[x>player.x and 7 or 4]=true end
   tick(1) if i>8 and player.grounded then break end
  end
  local target=type(y)=="table" and y.y-16 or y
  if not searching then printh("jump "..x.." actual "..player.y.." expected "..target) end
  local ok=state=="lab" and player.grounded and abs(player.y-target)<0.02
  if searching then return ok end
  assert(ok)
 end
 start_lab() assert(platform_gap==28)
 assert(lab.walls[1].x==0 and lab.walls[1].w==8 and lab.walls[2].x==184)
 -- Both visible edge pipes stop actual movement at their inner faces.
 player.x=12 player.y=140 keys={[4]=true} tick(8) assert(player.x==8)
 player.x=164 player.y=140 player.vx=0 keys={[7]=true} tick(8) assert(player.x==168)
 start_lab() keys={}
 local b={x=0,y=0,vx=0,vy=-level.jump} local peak=0
 for i=1,100 do integrate(b,0,level.player_g,0.25) peak=min(peak,b.y) end
 assert(-peak>32 and -peak<32.1)
 printh("measured jump height "..(-peak))
 ports=lab.ports
 for kind=1,3 do
  local a=fire(kind,1) local b=lab_fire(kind,1)
  assert(a.vx==b.vx and a.vy==b.vy)
 end
 start_lab() player.x=60 player.y=lab.platforms[1].y-16
 hop(20,lab.platforms[2].y-16)
 searching=true local reached=false
 for phase=100,180 do
  for x in all({8,16,24}) do
   start_lab() frame=phase lab_transport() player.x=x player.y=lab.platforms[2].y-16
   if hop(72,lab.platforms[3].y-16) then printh("moving jump phase "..phase.." from "..x) reached=true break end
  end
  if reached then break end
 end
 searching=false assert(reached,"24-pixel moving-platform transfer is reachable")
 -- Opposite directions at the same frame, and riders follow either orientation.
 for g in all({1,-1}) do
  start_lab() gravity=g frame=0 lab_transport()
  local m=lab.platforms[3] local old=m.x
  player.x=m.x+4 player.y=g==1 and m.y-16 or m.y+4 player.grounded=true
  frame=20 lab_transport()
  assert(player.x==m.x+4 and touch(player,m))
  assert(m.x<old)
 end
 -- The vertical platform moves continuously, requires no input or energy.
 for g in all({1,-1}) do
  start_lab() gravity=g charge=0 frame=270 lab_transport()
  player.x=166 player.y=g==1 and lab.lift.y-16 or lab.lift.y+4 player.grounded=true
  for i=271,450 do frame=i lab_transport() end
  assert(abs(lab.lift.y-lab.vertical_top)<0.02 and charge==0 and touch(player,lab.lift))
  for i=451,630 do frame=i lab_transport() end
  assert(abs(lab.lift.y-lab.vertical_bottom)<0.02 and charge==0 and touch(player,lab.lift))
 end
 start_lab() frame=270 lab_transport() player.x=124 player.y=lab.platforms[3].y-16
 assert(lab.lift.y==lab.platforms[3].y-16)
 assert(lab.platforms[3].x+lab.platforms[3].w==lab.lift.x)
 hop(164,lab.lift)
 -- Transfer while the lift is still rising; a jump at its ceiling peak hits the new drum.
 keys={} for i=frame+1,400 do frame=i-1 tick(1) end
 assert(player.grounded and touch(player,lab.lift))
 player.x=166 player.vx=0
 hop(110,lab.platforms[4].y-16)
 hop(98,lab.platforms[4].y-16)
 assert(has_device)
 start_lab() has_device=true gravity=-1 charge=3 frame=1 lab.interval=99999
 player.x=110 player.y=lab.platforms[4].y+4 player.grounded=true keys={}
 hop(88,lab.platforms[6].y+4)
 for i=1,60 do keys={} if player.x>24 then keys[4]=true end tick(1) end
 assert(player.grounded and player.y==lab.platforms[5].h and touch(player,lab.pod))
 local amount=charge keys={[9]=true} tick(1) assert(deposited==amount and charge==0)
 lab.interval=18
 start_lab() has_device=true charge=0 assert(lab_flip() and charge==0)
 start_lab() assert(#batteries==0)
 charge=24
 spawn_battery(3,{x=player.x+8,y=player.y+8,dir=1})
 lab_batteries() assert(charge==25 and #batteries==0,"partial capacity clamps pickup")
 assert(lab.ports[1].y==lab.ports[2].y and lab.platforms[1].w==52)
 for i=4,#lab.platforms do assert(lab.platforms[i].w==(i==5 and 50 or i==8 and 48 or lab.fixed_width)) end
 -- Small batteries clear both ends of the extended lowest platform in either gravity.
 for side=1,2 do for g in all({1,-1}) do
  local b=spawn_battery(1,lab.ports[side])
  for i=1,240 do
   integrate(b,0,level.battery_g*g,0.25)
   assert(not touch(b,lab.platforms[1]),"extended bottom clears symmetric small trajectories")
  end
 end end
 assert(lab.platforms[3].w==lab.lift.w and lab.mover==nil)
 assert(lab.platforms[2].x+lab.platforms[2].w==lab.platforms[7].x+lab.platforms[7].w)
 assert(lab.vertical_top==lab.platforms[4].y)
 assert(lab.platforms[5].y==0 and lab.platforms[8].y==0)
 assert(lab.platforms[6].x==58 and lab.platforms[4].x+lab.fixed_width==136)
 assert(lab.device.x+lab.device.w/2==98 and lab.device.y+lab.device.h/2==40)
 start_lab() player.x=80 player.y=6 lab_move()
 assert(state=="lab_dead" and lab_reason=="walle destroyed")
 start_lab()
 player.x=80 player.y=lab.platforms[1].y-16 keys={} frame=298 tick(2)
 for b in all(batteries) do assert(not b.rest,"no periodic starter supply") end
 assert(calls==0)
 draw_lab()
 printh("PASS: measured jump apex, larger spacing, opposing movers, automatic free vertical platform, ride/jump route, no starter supply and shared launch")
 extcmd("shutdown")
end
