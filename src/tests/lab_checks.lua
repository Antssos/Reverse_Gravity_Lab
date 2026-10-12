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
 -- Native input route: walk to the right edge, then make the two jumps.
 keys={[7]=true} for i=1,12 do update_lab() end
 keys[44]=true update_lab() keys[44]=false
 for i=1,12 do update_lab() end keys={}
 for i=1,10 do update_lab() end
 assert(player.grounded and player.y==158,"first jump reaches middle platform")
 assert(not has_device and charge==0)
 keys={[4]=true,[44]=true} update_lab() keys[44]=false
 for i=1,12 do update_lab() end keys={}
 for i=1,12 do update_lab() end
 assert(has_device and player.grounded and player.y==140,"second jump gets device")
 -- Reversal keeps velocity, affects old batteries, and does not repeat on hold.
 local b=lab_fire(1,1) b.vy=0.6 local vx=player.vx local vy=player.vy
 assert(lab_flip() and gravity==-1 and flips==4)
 assert(player.vx==vx and player.vy==vy and b.vy==0.6)
 assert(not lab_flip() and flips==4,"cooldown must not consume uses")
 local bv=b.vy lab_batteries() assert(b.vy<bv,"existing battery reverses acceleration")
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
 -- Every initial trajectory remains inside the physically sealed side shafts.
 for side=1,2 do for kind=1,3 do
  start_lab() local cell=lab_fire(kind,side)
  for i=1,80 do
   lab_batteries()
   if #batteries==0 then break end
   assert(side==1 and cell.x+cell.w<=32 or side==2 and cell.x>=160)
  end
  assert(#batteries==0,"initial cells eventually hit the boundary")
 end end
 -- The right large cell hits its upper blocker unless two extra flips intervene.
 start_lab() has_device=true gravity=-1 local big=lab_fire(3,2)
 for i=1,60 do lab_batteries() end
 assert(#batteries==0,"right large default must hit top platform")
 start_lab() has_device=true gravity=-1 big=lab_fire(3,2)
 for i=1,30 do lab_batteries() end
 gravity=1 for i=1,45 do lab_batteries() end
 gravity=-1 for i=1,35 do lab_batteries() end
 assert(#batteries==1 and big.x+big.w<164 and big.y>94,"extra flip route clears blocker")
 player.x=big.x player.y=big.y charge=0 lab_batteries()
 assert(charge==3,"optional large cell is collectible")
 -- Direct movement from the instrument to the upper collection surface and pod.
 start_lab() player.x=85.6 player.y=140 has_device=true lab_flip()
 for i=1,55 do lab_move() end
 assert(player.grounded and player.y==78,"platform underside supports inverted robot")
 keys={[4]=true} for i=1,19 do lab_move() end keys={}
 for i=1,45 do lab_move() end
 assert(state=="lab" and player.grounded and player.y==24,"upper ceiling reachable")
 assert(touch(player,lab.pod),"pod reachable after reversal")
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
 -- A ordinary route can finish by collecting left-side cells without the large-cell puzzle.
 start_lab() has_device=true lab_flip() player.x=24 player.y=24 player.grounded=true
 for i=1,5399 do
  if state!="lab" then break end
  update_lab()
  if charge>=18 then lab_unload() end
 end
 assert(state=="lab_clear","ordinary collection route must finish in 180 seconds")
 assert(flips==4,"ordinary route needs only the first reversal")
 -- Render both camera extremes, both orientations, failure and finish.
 for y in all({16,78,140,176,230}) do
  start_lab() player.y=y lab_camera() draw_lab()
  gravity=-1 draw_lab()
 end
 lab_fail("test") draw_lab() state="lab_clear" draw_lab()
 assert(music_calls==0,"updates and restart must preserve part2 playback")
 stat=realstat music=realmusic
 printh("PASS: two jumps, inversion, 5 uses, cooldown, battery isolation, optional challenge, pod, capacity, timer, restart, 180s completion, rendering and continuous BGM")
 extcmd("shutdown")
end
