-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={seconds=60,target=40,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
 width=192,left=8,right=184,ceiling=16,floor=108,
 speed=3.2,accel=0.8,jump=4,substeps=4}
types={{mass=1,value=1,w=3,h=4},{mass=2,value=2,w=5,h=6},
 {mass=4,value=3,w=8,h=8}}
ports={{x=16,y=26,dir=1},{x=176,y=36,dir=-1}}

function _init()
 poke(0x5f2d,1)
 cartdata("gamejam_ants_workshop_v1")
 best={dget(0),dget(1),dget(2)}
 r_before=false
 start_round()
end

function start_round()
 player={x=80,y=92,w=16,h=16,vx=0,vy=0,grounded=true,tread=0,jump_age=0,land_age=0}
 door={x=148,y=76,w=32,h=32}
 batteries={} sparks={}
 charge=0 frame=0 next_port=1 cam_x=0 facing_left=false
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
 local was_grounded=p.grounded local old_x=p.x
 p.land_age=max(0,p.land_age-1)
 if btn(0) then dir-=1 end
 if btn(1) then dir+=1 end
 local goal=dir*level.speed
 p.vx+=mid(-level.accel,goal-p.vx,level.accel)
 if (btnp(2) or btnp(4)) and p.grounded then
  p.vy=-level.jump p.grounded=false p.jump_age=0 sfx(17,3)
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
 p.tread=(p.tread+p.x-old_x)%6
 if not p.grounded then p.jump_age+=1 end
 if p.grounded and not was_grounded then p.land_age=5 end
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

function image(name,x,y,w,h,flip)
 local a=asset[name]
 sspr((a[1]%16)*8,flr(a[1]/16)*8,a[2]*8,a[3]*8,x,y,w,h,flip)
end

-- Black display, yellow eyes, box chassis and offset tracks.
-- Transparency uses "-" so black pixels remain opaque.
robot_reference={
 "--------------------------------",
 "-------------999999999999999----",
 "------------9aaaaaaaaaaaaaaa9---",
 "------5555559a0000000000000a9---",
 "----555555559a0000000000000a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a0000000000000a9---",
 "----000555559aaaaaaaaaaaaaaa9---",
 "-------000009999999999999999----",
 "----------00044000--------------",
 "-----------004400---------------",
 "-----------004400---------------",
 "----------00000000--------------",
 "----4444444499999999999999------",
 "---444444449aaaaaaaaaaaaa94-----",
 "---440144449a900555500009a94----",
 "---440144449a900555500009a94----",
 "---440044449aaaaaaaaaaaaa94-----",
 "---444444449aaaaaaaaaaaaa94-----",
 "---444444449aaaaaaaaaaaaa94-----",
 "---000000009aa9aaaaaaaaaa94-----",
 "--0005555000999999999999990-----",
 "-005555555000000000000000550----",
 "-0550000555044440000000555550---",
 "00550055055055550000055500550---",
 "00550555055055550000055055050---",
 "-0550000555000000000055000550---",
 "-00555555500---------05555500---",
 "--000000000-----------000000----"
}
function robot_pose()
 if player.land_age>0 then return "land" end
 if player.grounded then
  return abs(player.vx)>0.1 and "run" or "idle"
 end
 if player.jump_age<=3 then return "launch" end
 if player.vy<-0.5 then return "rise" end
 if player.vy>0.5 then return "fall" end
 return "apex"
end

function robot()
 local p=player local pose=robot_pose()
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 local phase=flr(p.tread)%3
 for y=1,32,2 do
  for x=1,32,2 do
   local pixel=sub(robot_reference[y],x,x)
   if pixel!="-" then
    local c=tonum("0x"..pixel)
    local dx=flr((x-1)/2) local dy=flr((y-1)/2)
    -- Moving teeth travel around the belt; hubs rotate with distance.
    if pose=="run" and dy>=12 then
     if dy==12 or dy==15 then
      if c==5 or c==6 then c=(dx+phase)%3==0 and 6 or 5 end
     elseif c==5 or c==6 then
      c=(dx+dy+phase)%3==0 and 6 or 5
     end
    end
    -- Art-only suspension and head tilt leave collision bounds intact.
    if dy<12 then
     if pose=="land" then dy=min(11,dy+1)
     elseif pose=="launch" then dy=max(0,dy-1)
     elseif pose=="rise" and dy<6 then dy=max(0,dy-1)
     elseif pose=="fall" and dy<6 then dy+=1 end
    elseif not p.grounded then
     -- Tuck the offset tracks inward during flight.
     if dx<6 then dx+=1 elseif dx>10 then dx-=1 end
    end
    pset(flr(p.x)+(facing_left and 15-dx or dx),flr(p.y)+dy,c)
   end
  end
 end
end

function workshop()
 cls(1)
 for x=0,level.width-1,8 do
  for y=20,100,8 do
   draw_asset((flr(x/8)+flr(y/8))%3==0 and "panel_alt" or "panel",x,y)
  end
  draw_asset("ceiling",x,12)
  draw_asset("floor",x,108)
  draw_asset("underside",x,116)
 end
 for y=20,100,8 do
  draw_asset("wall",0,y)
  draw_asset("wall",level.right,y)
 end
 for x=32,level.width-32,40 do
  draw_asset("pipe_h",x,48)
  draw_asset("fan",x,65)
  draw_asset("cabinet",x+16,88)
  draw_asset("lamp_cyan",x+8,22)
 end
 draw_asset("recycle",88,36)
 for i=1,2 do
  local p=ports[i]
  local phase=(frame-1)%level.interval
  local name=i==3-next_port and phase<6 and "emitter_fire" or "emitter_idle"
  draw_asset(name,p.x-(i==1 and 13 or 2),p.y-8,i==2)
 end
 image(charge>=level.target and "pod_ready" or "pod_locked",door.x,door.y,door.w,door.h)
end

function charge_bars(n)
 return mid(0,flr(n*5/level.target),5)
end

function draw_charge()
 rect(3,2,49,10,7)
 rectfill(50,4,51,8,7)
 local full=charge_bars(charge)
 for i=1,5 do
  local x=5+(i-1)*9
  rectfill(x,4,x+6,8,i<=full and 11 or 5)
 end
end

function draw_timer()
 -- World overview: endpoints, exit and player stay visible in the HUD.
 line(58,11,80,11,5)
 pset(58+player.x/level.width*22,11,10)
 pset(58+door.x/level.width*22,11,11)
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
  local a=asset["battery_"..b.value]
  local sw=2+b.value*2 local sh=4+b.value*2
  sspr((a[1]%16)*8,flr(a[1]/16)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
 end
 for p in all(sparks) do
  draw_asset("spark"..mid(0,flr((12-p.life)/3),3),p.x-4,p.y-4)
 end
 robot()
 camera()
 rectfill(0,0,127,13,0)
 draw_charge()
 draw_timer()
 -- World overview: endpoints, exit and player stay visible in the HUD.
 line(58,11,80,11,5)
 pset(58+player.x/level.width*22,11,10)
 pset(58+door.x/level.width*22,11,11)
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
