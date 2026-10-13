-- Native checks for the revised layout and energy-based reversal.
function render_lab_briefing() brief_page=nil end
function draw_lab_briefing() end
function _init()
 local realstat=stat local keys={} local calls=0
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 music=function() calls+=1 end sfx=function() end
 btn=function() return false end btnp=function() return false end
 start_lab()
 assert(lab.platforms[7].y==44 and lab.platforms[3].y==170)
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
 -- Test the actual jump from the high L to grey and then the raised mover.
 start_lab() player.x=136 player.y=176 player.grounded=true
 function hop(x,y)
  keys={[44]=true,[x>player.x and 7 or 4]=true} update_lab()
  for i=1,45 do
   keys={}
   if abs(x-player.x)>1 then keys[x>player.x and 7 or 4]=true end
   update_lab()
   if i>8 and player.grounded then break end
  end
  assert(state=="lab" and player.grounded and player.y==y,"jump route remains reachable")
 end
 hop(104,154)
 frame=170 lab_transport() hop(100,132)
 -- Both normal and inverted riders travel all the way to the map margins.
 for g in all({1,-1}) do
  start_lab() gravity=g
  frame=90 lab_transport() assert(lab.mover.x==8)
  player.x=12 player.y=g==1 and 132 or 151 player.grounded=true
  for i=91,270 do frame=i lab_transport() end
  assert(lab.mover.x==160 and player.x==164 and touch(player,lab.mover))
 end
 start_lab() charge=3 player.x=166 player.y=118 player.grounded=true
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
 printh("PASS: lower horizontal nozzles, downward battery gravity, energy reversal, raised jump route, full-width mover, paid lift, delivery and BGM continuity")
 extcmd("shutdown")
end
