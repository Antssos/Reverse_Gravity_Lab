-- Isolated physics fixture skips the separately developed modal briefing.
function render_lab_briefing() brief_page=nil end
function _init()
 local realstat=stat local realmusic=music local keys={} local confirm=false
 local music_calls=0
 music=function() music_calls+=1 end sfx=function() end
 btn=function() return false end btnp=function(n) return confirm and n==5 end
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 start_lab()
 assert(lab_time==0 and gravity==1 and not has_device and charge==0)
 assert(music_calls==0,"enter lab must not restart music")
 keys={[26]=true} update_lab()
 assert(gravity==1 and flips==5 and player.grounded,"W does not jump or reverse before device")
 keys={[22]=true} player.y=210 player.vy=0 player.grounded=false lab_move()
 local accelerated=player.vy
 keys={} player.y=210 player.vy=0 player.grounded=false lab_move()
 assert(player.vy==accelerated,"S has no effect")
 start_lab() has_device=true gravity=-1 player.x=24 player.y=24 player.grounded=true charge=20
 keys={[8]=true} update_lab() assert(deposited==0 and charge==20,"old E no longer interacts")
 keys={[9]=true} update_lab() assert(deposited==20 and charge==0 and flips==5,"F delivers without reversing")
 keys={} start_lab()
 -- Six jumps using real key input, including the central device ledge.
 function step(n,k)
  keys=k or {} for i=1,n do update_lab() end
 end
 function edge(dir,target)
  keys={[dir]=true}
  for i=1,30 do update_lab()
   if dir==4 and player.x<=target or dir==7 and player.x>=target then break end
  end step(4)
 end
 function jump(dir) step(1,{[dir]=true,[44]=true}) step(8,{[dir]=true}) step(16) end
 step(12,{[7]=true}) step(1,{[7]=true,[44]=true}) step(12,{[7]=true}) step(10)
 assert(player.grounded and player.y==158)
 edge(4,121) jump(4) assert(player.grounded and player.y==140 and not has_device)
 edge(7,98) jump(7) assert(player.grounded and player.y==122 and not has_device)
 edge(4,121) jump(4) assert(player.grounded and player.y==104 and not has_device)
 edge(7,98) jump(7) assert(player.grounded and player.y==86 and not has_device)
 edge(4,121) jump(4) assert(has_device and player.grounded and player.y==80,"six jumps reach instrument")
 -- Reversal keeps velocity, affects old batteries, and does not repeat on hold.
 local b=lab_fire(1,1) b.vy=0.6 local vx=player.vx local vy=player.vy
 assert(lab_flip() and gravity==-1 and flips==4)
 assert(player.vx==vx and player.vy==vy and b.vy==0.6)
 assert(not lab_flip() and flips==4,"cooldown must not consume uses")
 local bv=b.vy lab_batteries() assert(b.vy<bv,"existing battery reverses acceleration")
 player.x=24 player.y=24 player.vy=0 player.vx=0 player.grounded=true
 reverse_before=true keys={[26]=true}
 for i=1,35 do update_lab() end
 assert(flips==4,"held W must not retrigger")
 keys={} update_lab() keys={[26]=true} update_lab()
 assert(flips==3 and gravity==1)
 keys={}
 start_lab() has_device=true
 for i=1,5 do flip_cooldown=0 assert(lab_flip()) end
 assert(flips==0 and gravity==-1)
 flip_cooldown=0 assert(not lab_flip() and gravity==-1)
 -- All six new upward trajectories hit the two collection ledges, never the roof.
 for side=1,2 do for kind=1,3 do
  start_lab() gravity=-1 player.x=0 player.y=220
  local cell=lab_fire(kind,side)
  for i=1,100 do lab_batteries() if #batteries==0 then break end end
  assert(#batteries==0)
  assert(touch(cell,lab.platforms[side+7]),"cell reaches its collection platform")
 end end
 -- Lower area has no baffles; only the exit area is solid at the ceiling.
 assert(#lab.walls==3 and #lab.platforms==11)
 start_lab() gravity=-1 player.x=100 player.y=1 player.vy=-3 lab_move()
 assert(state=="lab_dead" and lab_reason=="fell into the upper abyss")
 start_lab() gravity=-1 player.x=20 player.y=30 player.vy=-3
 for i=1,20 do lab_move() end
 assert(state=="lab" and player.grounded and player.y==24)
 -- Walk left while ascending from the device ledge to the safe pod.
 start_lab() player.x=84 player.y=80 has_device=true
 keys={[4]=true} for i=1,13 do lab_move() end
 lab_flip() for i=1,35 do lab_move() end
 keys={[7]=true} for i=1,8 do lab_move() end keys={}
 for i=1,4 do lab_move() end
 keys={[4]=true} for i=1,8 do lab_move() end keys={}
 for i=1,25 do lab_move() end
 for i=1,4 do lab_move() end
 assert(state=="lab" and player.grounded and player.y==24,"pod path avoids abyss")
 assert(touch(player,lab.pod))
 -- Three inverted jumps return from the pod without spending another flip.
 player.x=24 player.y=24 player.vx=0 player.vy=0
 step(1,{[7]=true,[44]=true}) step(12,{[7]=true}) step(18)
 assert(player.grounded and player.y==44)
 step(4,{[4]=true}) step(1,{[4]=true,[44]=true}) step(12,{[4]=true}) step(18)
 assert(player.grounded and player.y==60)
 step(1,{[7]=true,[44]=true}) step(16,{[7]=true}) step(18)
 assert(player.grounded and player.y==78 and flips==4,"return route saves reversal uses")
 player.x=24 player.y=24 player.grounded=true
 for i=1,5 do charge=20 lab_unload() end
 assert(deposited==100 and charge==0 and state=="lab_clear")
 confirm=true update_lab() confirm=false assert(state=="third")
 start_lab() has_device=true player.x=64 player.y=210 player.vy=3
 lab_move() assert(state=="lab","being below the visible area is not death")
 for i=1,30 do if state=="lab" then lab_move() end end
 assert(state=="lab_dead","world bottom is death")
 charge=20 deposited=60 flips=0 gravity=-1
 confirm=true update_lab() confirm=false
 assert(state=="lab" and charge==0 and deposited==0 and lab_time==0 and flips==5 and gravity==1 and not has_device)
 lab_time=5399 update_lab() assert(state=="lab_dead" and lab_reason=="time expired")
 -- The left collection ledge supplies enough charge before the 180 second limit.
 start_lab() gravity=-1 has_device=true player.x=45 player.y=78 player.grounded=true
 local total=0
 for i=1,4800 do
  update_lab()
  if charge>=18 then total+=charge charge=0 end
  if total>=100 then break end
 end
 assert(total>=100 and state=="lab","normal batteries supply the target in time")
 -- Render both camera extremes, both orientations, failure and finish.
 for y in all({16,78,140,176,230}) do
  start_lab() player.y=y lab_camera() draw_lab()
  gravity=-1 draw_lab()
 end
 lab_fail("test") draw_lab() state="lab_clear" draw_lab()
 assert(music_calls==0,"updates and restart must preserve part2 playback")
 stat=realstat music=realmusic
 printh("PASS: six jumps, device, split platforms, all 6 battery trajectories, ceiling abyss, safe pod, controls, capacity, timer, restart, charge supply, rendering and continuous BGM")
 extcmd("shutdown")
end
