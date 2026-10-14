"""Native choice confirmation, restored platform controls, Eva jets and drone spawn."""
from verify_token_cart import run

run('newchoicecontrols', '''
keys={} local realstat=stat
stat=function(n,k) if n==49 then return -1 end if n==28 then return keys[k] or false end return realstat(n,k) end
function press(k) keys[k]=true update_third() keys[k]=false update_third() end
function injury()
 warehouse_capture() press(9) for i=1,40 do update_third() if dialog then break end end assert(dialog_line==7)
end
function capture(n)
 draw_third()
 for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,"newchoice"..n..".txt",y==0) end
end
function _init()
 start_third() dialog=nil injury() capture(3)
 assert(pget(0,72)==12,"Eva settlement must use the shared cyan dialogue frame")
 keys[4]=true keys[9]=true update_third() keys[9]=false update_third()
 for i=1,160 do update_third() end
 assert(state=="choice" and not choice,"held movement from the dialogue cannot select")
 keys[4]=false update_third() press(9) assert(state=="choice" and not choice)
 capture(0)
 assert(pget(10,46)==7 and pget(11,47)==7 and pget(12,48)==0)
 assert(pget(68,46)==7 and pget(69,47)==7 and pget(70,48)==0)
 assert(pget(23,101)==7 and pget(31,101)==7 and pget(80,101)==7,"A/D/F key icons")
 for y=0,20 do for x=0,127 do assert(pget(x,y)==0,"choice must hide the world and HUD") end end
 local clock=frame press(4) assert(state=="choice" and choice==1 and frame==clock)
 capture(1) assert(pget(10,46)==10 and pget(11,47)==10 and pget(68,46)==7)
 press(9) assert(state=="normal_end","F confirms GET OUT")
 keys={} start_third() dialog=nil injury() press(9) for i=1,161 do update_third() end
 press(7) assert(state=="choice" and stage==3 and choice==2)
 capture(2) assert(pget(10,46)==7 and pget(68,46)==10 and pget(69,47)==10)
 press(4) assert(choice==1 and stage==3) press(7) assert(choice==2)
 press(9) assert(stage==4 and dialog_line==8,"F confirms RETURN")
 printh("PASS: 2px boxes, yellow A/D selection, F confirmation, held-key guard, keyboard icons and Eva dialogue")
 extcmd("shutdown")
end
''', 'third')

run('legacyplatforms', '''
keys={} local realstat=stat
stat=function(n,k) if n==49 then return -1 end if n==28 then return keys[k] or false end return realstat(n,k) end
function _init()
 start_third() dialog=nil slots={}
 local m=movers[1] gravity=-1 player.x=m.x+8 player.y=4 player.grounded=true player.ride=m
 for i=1,320 do
  local x=player.x local mx=m.x third_transport() third_move()
  assert(player.ride==m and player.vx==0 and abs(player.x-x-(m.x-mx))<0.01,"legacy carry changes position only")
 end
 player.grounded=false player.ride=nil player.vx=2 player_input(gravity)
 assert(abs(player.vx-1.2)<0.01,"legacy air deceleration")
 start_third() dialog=nil slots={} player.immune=30000 keys[26]=true
 update_third() local g=gravity for i=1,60 do update_third() assert(gravity==g,"no held-W automatic flips") end
 keys[26]=false update_third() keys[26]=true update_third() assert(gravity==-g)
 checkpoint={x=228,y=32,charge=0,gravity=1} start_fourth(true)
 local c=slots[3].craft assert(c.x==7 and c.y==166 and c.dir==-1)
 aircraft_update() assert(c.y<166,"left drone starts low and moves upward")
 destroy_craft(c,true) slots[3].age=1 aircraft_update()
 assert(slots[3].craft.y==166 and slots[3].craft.dir==-1,"respawn uses the same lower endpoint")
 for dir in all({1,-1}) do
  camera() cls(0) frame=0 eva={x=35,y=36,w=10,h=6,dir=dir} third_aircraft(eva)
  local tail=0 local nose=0
  for y=37,39 do for x=15,26 do
   if pget(x,y)==12 then if dir==1 then tail+=1 else nose+=1 end end
   if pget(80-x,y)==12 then if dir==-1 then tail+=1 else nose+=1 end end
  end end
  assert(tail>0 and nose==0,"Eva exhaust stays behind the tail in both orientations")
 end
 start_third() dialog=nil slots={} player.x=228 player.y=32 radio={text="eva approaching",x=40,y=40,life=60}
 local white=0 local progress=""
 print=function(t,x,y,c) if c==7 then white+=1 progress=t assert(x==gate.x+gate.w/2-#t*2 and y==gate.y-7,"progress stays above bay") end end
 deposited=75 draw_third() assert(white==1 and progress=="75/200","only collection progress near third-level bay")
 white=0 player.x=30 player.y=130 draw_third() assert(white==0,"hide progress away from bay")
 printh("PASS: original platform physics and W edges, lower drone birth/respawn, both jet directions and only bay collection progress")
 extcmd("shutdown")
end
''', 'third')
