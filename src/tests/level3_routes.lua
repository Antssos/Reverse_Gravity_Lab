function walk(x,n)
 for i=1,n do
  keys={} if abs(player.x-x)>1 then keys[player.x<x and 7 or 4]=true end
  third_transport() third_move()
 end
end
function hop_to(x,n)
 keys={[44]=true,[player.x<x and 7 or 4]=true} third_move()
 walk(x,n)
end
function _init()
 start_third() player.x=10
 hop_to(54,35) check(player.grounded and player.y==104,"birth to horizontal mover")
 start_third() movers[1].x=140 movers[1].dir=-1
 player.x=146 player.y=104 player.grounded=true
 hop_to(182,35) check(player.grounded and player.y==92,"horizontal limit to charger")
 start_third()
 hop_to(104,35) check(player.grounded and player.y==148,"birth to low rooftop")
 walk(182,60) printh("ramp arrives "..player.x..","..player.y)
 check(player.grounded and player.y==92,"continuous ramp to charger")
 charge=20 third_interact() check(charge==0 and deposited==20,"charger delivery")
 movers[3].x=142 movers[3].dir=-1
 hop_to(148,30) check(player.grounded and player.y==64,"charger to moving auxiliary")
 hop_to(184,30) check(player.grounded and player.y==36,"moving auxiliary to high gate")
 deposited=200 third_interact() check(state=="end","gate route ends")
 for g in all({1,-1}) do
  start_third() gravity=g local m=movers[3]
  player.x=m.x+4 player.y=g==1 and m.y-16 or m.y+4 player.grounded=true
  keys={} for i=1,40 do third_transport() third_move() end
  check(player.grounded and abs(player.x-m.x-4)<0.1,"new auxiliary rider")
  start_third() gravity=g local m=movers[1]
  player.x=m.x+4 player.y=g==1 and m.y-16 or m.y+4 player.grounded=true
  walk(player.x+10,8)
  check(player.grounded and abs(player.y-(g==1 and m.y-16 or m.y+4))<0.01,"horizontal rider")
  local m=movers[2]
  player.x=m.x+4 player.y=g==1 and m.y-16 or m.y+4 player.grounded=true
  keys={} for i=1,40 do third_transport() third_move() end
  check(player.grounded and abs(player.y-(g==1 and m.y-16 or m.y+4))<0.01,"vertical rider")
 end
 start_third() player.x=20 player.y=40 player.grounded=false
 third_flip() keys={} for i=1,30 do third_move() end
 check(player.grounded and player.y==12,"inverted ceiling route")
 start_third() frame=900 aircraft_update() dialog=nil
 third_flip() local lastx=eva.x local lasty=eva.y
 for i=1,240 do
  frame+=1 third_transport() eva_update()
  check(abs(eva.x-lastx)<=1.21 and abs(eva.y-lasty)<=1.21,"eva continuous movement")
  for b in all(third_solids()) do check(not overlap(eva,b),"eva obeys obstacles") end
  lastx=eva.x lasty=eva.y
 end
 check(abs(eva.y-176)<1.3,"eva bottom transit")
 flip_cooldown=0 third_flip()
 for i=1,240 do frame+=1 third_transport() eva_update() end
 check(abs(eva.y-60)<1.3,"eva upper transit")
 eva.x=82 eva.y=114 eva.route="transit" gravity=-1 movers[1].x=78
 local x=eva.x local y=eva.y eva_update()
 check(eva.waiting and eva.x==x and eva.y==y,"eva waits at blocking mover")
 for i=1,90 do third_transport() eva_update() end
 check(eva.y>120,"eva resumes through cleared gap")
 printh("PASS: native map routes") extcmd("shutdown")
end
