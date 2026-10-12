-- Native acceptance checks use real movement and battery updates.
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
 function motion(n,k)
  keys=k or {} for i=1,n do frame+=1 lab_transport() lab_move() end
 end
 start_lab()
 assert(player.y==220 and gravity==1 and charge==0 and not has_device)
 assert(lab.width==192 and lab.height==256 and #lab.platforms==7)
 -- The three battery sizes are catchable before the paid lift ride.
 tick(180)
 assert(charge>0,"starter batteries must supply the lift fare")
 assert(not has_device and music_calls==0)
 for side=1,2 do for kind=1,3 do
  start_lab() player.x=84 player.y=220
  lab_fire(kind,side)
  for i=1,50 do lab_batteries() if #batteries==0 then break end end
  assert(charge==types[kind].value,"every battery size reaches starter route")
 end end
 -- Bottom stairs, moving platform, and lift can be reached with real keys.
 start_lab()
 motion(12,{[7]=true}) motion(1,{[7]=true,[44]=true})
 motion(12,{[7]=true}) motion(12)
 assert(player.grounded and player.y==202)
 motion(1,{[4]=true,[44]=true}) motion(12,{[4]=true}) motion(12)
 assert(player.grounded and player.y==182)
 motion(28) motion(1,{[4]=true,[44]=true})
 motion(8,{[4]=true}) motion(16) motion(25) motion(40)
 assert(player.grounded and player.y==162)
 motion(5,{[7]=true}) motion(1,{[7]=true,[44]=true})
 motion(12,{[7]=true}) motion(12)
 assert(player.grounded and player.y==156 and touch(player,lab.lift))
 -- Empty bag cannot start the lift; one cell pays for the ascent.
 keys={[9]=true} update_lab()
 assert(lift_dir==0 and lab.lift.y==172)
 keys={} update_lab() charge=2 keys={[9]=true} update_lab()
 assert(charge==1 and lift_dir==-1)
 tick(62)
 assert(lab.lift.y==58 and player.y==42 and player.grounded)
 tick(1,{[4]=true,[44]=true}) tick(10,{[4]=true}) tick(12)
 tick(5,{[4]=true})
 assert(has_device and player.grounded and player.y==24)
 -- Walk off the instrument ledge before reversing, then reach the pod.
 tick(12,{[4]=true}) tick(9) tick(1,{[26]=true,[4]=true}) tick(26,{[4]=true}) tick(10)
 assert(gravity==-1 and flips==4 and player.y==20 and touch(player,lab.pod))
 charge=20 keys={[9]=true} update_lab()
 assert(deposited==20 and charge==0)
 keys={} update_lab()
 for i=1,4 do charge=20 lab_unload() end
 assert(deposited==100 and state=="lab_clear")
 -- An entire charged round trip needs no new reversal.
 start_lab() gravity=-1 has_device=true flips=4
 player.x=162 player.y=177 player.grounded=true charge=20
 tick(1,{[9]=true}) tick(62)
 tick(16,{[4]=true}) tick(25,{[4]=true}) tick(25)
 assert(player.y==20 and touch(player,lab.pod))
 tick(1,{[9]=true}) assert(deposited==19 and charge==0)
 tick(8,{[7]=true})
 tick(1,{[7]=true,[44]=true}) tick(12,{[7]=true}) tick(12)
 tick(5,{[7]=true}) tick(4)
 tick(1,{[7]=true,[44]=true}) tick(10,{[7]=true}) tick(12)
 tick(6,{[7]=true}) tick(4)
 tick(1,{[7]=true,[44]=true}) tick(8,{[7]=true}) tick(12)
 tick(200)
 assert(lab.lift.y==172 and player.grounded and player.y==177 and flips==4)
 for kind=1,3 do
  start_lab() gravity=-1 has_device=true
  player.x=156 player.y=177 player.grounded=true
  lab_fire(kind,2)
  tick(1,{[4]=true,[44]=true}) tick(5,{[4]=true})
  tick(12,{[7]=true}) tick(12)
  assert(charge==types[kind].value and player.y==177)
 end
 -- A charged lab powers future rides with an empty bag.
 start_lab() deposited=100 player.x=160 player.y=156 player.grounded=true
 lab.lift.y=172 charge=0
 assert(lab_use_lift() and lift_dir==-1 and charge==0)
 -- The new moving platform carries the player; ceiling outside the exit kills.
 start_lab() player.x=70 player.y=162 player.grounded=true
 lab.mover.x=50 frame=140 lab_transport()
 assert(player.x!=70)
 start_lab() gravity=-1 player.x=100 player.y=1 player.vy=-3 lab_move()
 assert(state=="lab_dead")
 start_lab() player.x=12 player.y=250 player.vy=5 lab_move()
 assert(state=="lab_dead")
 confirm=true update_lab() confirm=false
 assert(state=="lab" and charge==0 and deposited==0 and lab.lift.y==172)
 lab_time=5399 update_lab() assert(state=="lab_dead" and lab_reason=="time expired")
 for y in all({20,80,162,220}) do
  start_lab() player.y=y lab_camera() draw_lab()
  gravity=-1 draw_lab()
 end
 lab_fail("test") draw_lab() state="lab_clear" draw_lab()
 assert(music_calls==0)
 stat=realstat music=realmusic
 printh("PASS: paid lift, free charged lift, stairs, moving platform, device, pod, gravity, batteries, hazards, timer and music")
 extcmd("shutdown")
end



