pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={seconds=60,target=20,interval=36,battery_g=0.012,player_g=0.36,energy=1.62,
 width=256,left=8,right=248,ceiling=16,floor=108,
 speed=2.4,accel=0.6,jump=4,substeps=4}
types={{mass=1,value=1,w=4,h=6},{mass=2,value=2,w=6,h=8},
 {mass=4,value=3,w=8,h=10}}
ports={{x=16,y=26,dir=1},{x=240,y=36,dir=-1}}

function _init()
 poke(0x5f2d,1)
 cartdata("gamejam_ants_workshop_v1")
 best={dget(0),dget(1),dget(2)}
 r_before=false
 start_round()
end

function start_round()
 player={x=110,y=96,w=10,h=12,vx=0,vy=0,grounded=true}
 door={x=228,y=90,w=12,h=18}
 batteries={} sparks={}
 charge=0 frame=0 next_port=1 cam_x=0
 update_camera()
 state="play" message=0 clear_notice=0
 music(0,300,7)
end

function touch(a,b)
 return a.x<=b.x+b.w and a.x+a.w>=b.x
 and a.y<=b.y+b.h and a.y+a.h>=b.y
end

function choose_type(n)
 if n<0.5 then return 1 end
 if n<0.8 then return 2 end
 return 3
end

function fire(kind,side)
 local t=types[kind]
 local p=ports[side]
 local b={x=p.x-t.w/2,y=p.y-t.h/2,w=t.w,h=t.h,
 vx=p.dir*sqrt(2*level.energy/t.mass),vy=0,value=t.value}
 add(batteries,b)
 return b
end

function burst(b)
 for i=1,6 do
  add(sparks,{x=b.x+b.w/2,y=b.y+b.h/2,
   vx=rnd(2)-1,vy=-rnd(2),life=12,c=10})
 end
end

function finish(won)
 if state!="play" then return end
 state=won and "win" or "timeout"
 music(-1,400)
 sfx(won and 20 or 21,3)
 if won then
  for i=1,3 do
   if charge>=best[i] then
    add(best,charge,i) deli(best,4)
    break
   end
  end
  for i=1,3 do dset(i-1,best[i]) end
 end
end

-- Exact constant-acceleration integration at fixed 30 Hz.
-- Four substeps resolve collisions before fast bodies can pass through.
function integrate(b,ax,ay,dt)
 b.x+=b.vx*dt+ax*dt*dt/2
 b.y+=b.vy*dt+ay*dt*dt/2
 b.vx+=ax*dt b.vy+=ay*dt
end

function update_camera()
 cam_x=mid(0,player.x+player.w/2-64,level.width-128)
end

function move_player()
 local p=player local dir=0
 if btn(0) then dir-=1 end
 if btn(1) then dir+=1 end
 local goal=dir*level.speed
 p.vx+=mid(-level.accel,goal-p.vx,level.accel)
 if (btnp(2) or btnp(4)) and p.grounded then
  p.vy=-level.jump p.grounded=false sfx(17,3)
 end
 -- Down adds force rather than replacing the existing velocity.
 local g=level.player_g
 if btn(3) and not p.grounded then g*=1.8 end
 local dt=1/level.substeps
 for i=1,level.substeps do
  integrate(p,0,g,dt)
  if p.x<level.left then p.x=level.left p.vx=0 end
  if p.x+p.w>level.right then p.x=level.right-p.w p.vx=0 end
  if p.y<level.ceiling then p.y=level.ceiling p.vy=max(0,p.vy) end
  p.grounded=false
  if p.y+p.h>=level.floor then
   p.y=level.floor-p.h p.vy=0 p.grounded=true
  end
 end
 update_camera()
end

function move_batteries()
 local dt=1/level.substeps
 for b in all(batteries) do
  for i=1,level.substeps do
   integrate(b,0,level.battery_g,dt)
   if touch(player,b) then
    charge+=b.value message=18
    sfx(16,3) del(batteries,b) break
   elseif b.y+b.h>=level.floor or b.y<=level.ceiling
    or b.x<=level.left or b.x+b.w>=level.right then
    burst(b) del(batteries,b) break
   end
  end
 end
end

function _update()
 local r=stat(28,21)
 if state!="play" and r and not r_before then
  best={0,0,0}
  for i=0,2 do dset(i,0) end
  clear_notice=60
 end
 r_before=r
 if state!="play" then
  clear_notice=max(0,clear_notice-1)
  if btnp(5) then start_round() end
  return
 end
 frame+=1
 if frame>=level.seconds*30 then finish(false) return end
 move_player()
 if frame%level.interval==1 then
  fire(choose_type(rnd()),next_port)
  next_port=3-next_port
 end
 move_batteries()
 for p in all(sparks) do
  p.x+=p.vx p.y+=p.vy p.vy+=0.08 p.life-=1
  if p.life<=0 then del(sparks,p) end
 end
 message=max(0,message-1)
 if charge>=level.target and touch(player,door) then finish(true) end
end

function robot()
 local p=player local x=flr(p.x) local y=flr(p.y)
 rectfill(x+1,y+2,x+8,y+9,10)
 rectfill(x+2,y+3,x+7,y+6,1)
 pset(x+3,y+4,12) pset(x+6,y+4,12)
 line(x+4,y,x+4,y+1,6)
 rectfill(x,y+10,x+9,y+11,5)
 if p.grounded and (btn(0) or btn(1)) then
  pset(x+(frame%4)*2,y+11,7)
 end
end

function workshop()
 cls(1)
 -- recessed panels and pipework: decorations have no collision.
 for x=16,level.width-24,20 do
  rect(x,22,x+15,84,2)
  line(x+2,25,x+12,25,5)
  line(x+2,28,x+8,28,5)
 end
 line(20,34,level.width-20,34,5) line(20,35,level.width-20,35,2)
 for x=24,level.width-24,24 do
  circ(x,77,7,5) line(x-4,73,x+4,81,2)
  line(x-4,81,x+4,73,2)
 end
 print("recycling / 01",32,21,5)
 rectfill(0,14,level.width-1,16,5)
 rectfill(0,17,7,107,5) rectfill(level.right,17,level.width-1,107,5)
 line(7,17,7,107,12) line(level.right,17,level.right,107,12)
 rectfill(0,108,level.width-1,127,5) line(0,108,level.width-1,108,12)
 for x=0,level.width-1,16 do
  line(x,112,x+8,120,1) line(x+8,112,x+16,120,1)
 end
 for p in all(ports) do
  rectfill(p.x-4,p.y-6,p.x+4,p.y+6,1)
  rect(p.x-4,p.y-6,p.x+4,p.y+6,12)
  line(p.x-2,p.y,p.x+2,p.y,7)
  pset(p.x+p.dir*3,p.y,11)
 end
 local c=charge>=level.target and 11 or 5
 rectfill(door.x,door.y,door.x+11,107,1)
 rect(door.x,door.y,door.x+11,107,c)
 line(door.x+4,door.y+3,door.x+7,door.y+3,10)
 line(door.x+7,door.y+3,door.x+4,door.y+9,10)
 print("exit",door.x-2,84,c)
end

function draw_timer()
 -- World overview: endpoints, exit and player stay visible in the HUD.
 line(3,11,80,11,5)
 pset(3+player.x/level.width*77,11,10)
 pset(3+door.x/level.width*77,11,11)
 local seconds=max(0,ceil(level.seconds-frame/30))
 if seconds<=10 and state=="play" then
  local c=frame%12<6 and 8 or 2
  print("\^w\^t"..seconds.."s",89,2+sin(frame/15)*2,c)
 else print(seconds.."s",109,4,7) end
end

function _draw()
 camera(flr(cam_x),0)
 workshop()
 for b in all(batteries) do
  local x=flr(b.x) local y=flr(b.y)
  rectfill(x,y,x+b.w-1,y+b.h-1,10)
  rect(x,y,x+b.w-1,y+b.h-1,9)
  line(x+1,y+2,x+b.w-2,y+2,7)
  line(x+1,y+b.h-3,x+b.w-2,y+b.h-3,1)
 end
 for p in all(sparks) do pset(p.x,p.y,p.life>6 and 10 or 8) end
 robot()
 camera()
 rectfill(0,0,127,13,0)
 print("power "..charge.."/"..level.target,3,4,message>0 and 11 or 10)
 draw_timer()
 -- World overview: endpoints, exit and player stay visible in the HUD.
 line(3,11,80,11,5)
 pset(3+player.x/level.width*77,11,10)
 pset(3+door.x/level.width*77,11,11)
 rectfill(0,121,127,127,0)
 print(charge>=level.target and "power ready! go to exit >" or "arrows:move  up/z:jump",3,122,7)
 if state!="play" then
  rectfill(13,32,114,99,0) rect(13,32,114,99,state=="win" and 11 or 8)
  print(state=="win" and "workshop cleared!" or "time up / invalid",20,39,state=="win" and 11 or 8)
  print("this run: "..charge.." power",20,51,10)
  for i=1,3 do print(i..". "..best[i],28,59+i*7,7) end
  print("x:retry  r:clear",20,91,6)
  if clear_notice>0 then print("history cleared",25,84,11) end
 end
end

__sfx__
0008000024045240452404524045270452704527045270452b0452b0452b0452b0452e0452e0452e0452e0452b0452b0452b0452b04527045270452704527045260452604526045260452b0452b0452b0452b045
000800000c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c2050c2350c2050c2050c205
000800001462514605146051460514625146051460514605146251460514605146051462514605146051460514625146051460514605146251460514605146051462514605146051460514625146051460514605
00080000290452904529045290452c0452c0452c0452c0453004530045300453004533045330453304533045300453004530045300452c0452c0452c0452c0452b0452b0452b0452b04526045260452604526045
000800001123511205112051120511235112051120511205112351120511205112051123511205112051120511235112051120511205112351120511205112051123511205112051120511235112051120511205
000800001462514605146051460514625146051460514605146251460514605146051462514605146051460514625146051460514605146251460514605146051462514605146051460514625146051460514605
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000243452b345303453734500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00030000140411a031200210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00060000183501c3501f3502434000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0008000018340133300c3200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__music__
01 00010243
02 03040543
