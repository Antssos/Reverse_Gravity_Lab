pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- Generated assets; color 0 is transparent.
asset={
 floor=64,
 floor_cap=65,
 underside=69,
 fan=80,
 machine=84,
 emitter_idle=88,
 emitter_fire=92,
 battery_1=112,
 battery_2=113,
 battery_3=114,
 spark0=119,
 spark1=120,
 spark2=121,
 spark3=122,
}
function draw_asset(name,x,y,flip)
 local a=asset[name] local size=a>=80 and a<=92 and 2 or 1
 if a<=86 then palt(0,false) end
 spr(a,x,y,size,size,flip) palt()
end

-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={target=100,capacity=20,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
 width=192,left=8,right=184,ceiling=16,floor=108,
 speed=3.2,accel=0.8,jump=4,substeps=4}
types={{mass=1,value=1,w=6,h=9},{mass=2,value=2,w=7,h=11},
 {mass=4,value=3,w=8,h=13}}
ports={{x=16,y=26,dir=1},{x=176,y=36,dir=-1}}
pits={{x=40,w=24},{x=128,w=24}}
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}

-- Shared by the renderer and collision, so danger follows the visible drums.
function crusher_box(h)
 return {x=h.x+1,y=113,w=h.w-2,h=8}
end

function check_crushers()
 for h in all(pits) do
  if touch(player,crusher_box(h)) then die() return true end
 end
 return false
end

-- A track can rest on either rim; fully unsupported bodies fall through.
function floor_gap(b)
 for h in all(pits) do
  if b.x>=h.x and b.x+b.w<=h.x+h.w then return h end
 end
end

function die()
 if state=="dead" then return end
 death_line=death_lines[flr(rnd(3))+1]
 state="dead" player.grounded=false dialog=nil dialog_queue={}
 music(-1,300)
end

function _init()
 poke(0x5f2d,1)
 start_round()
 if stat(6)=="cinematic" then
  tutorial=nil delivery_unlocked=true collection_guidance=true
  deposited=100 milestones=5 finish()
 elseif stat(6)=="level2" then
  start_lab() music(7,0,7)
 end
end

function start_round()
 stage=1
 player={x=80,y=92,w=16,h=16,vx=0,vy=0,grounded=true,tread=0,jump_age=0,land_age=0}
 -- First-level exit disabled; retain its placement for later use.
 -- door={x=148,y=76,w=32,h=32}
 batteries={} sparks={}
 charge=0 deposited=0 interact_before=false p_before=false jump_before=false deposit_notice=0
 recycler={x=84,y=80,w=24,h=28}
 frame=0 next_port=1 cam_x=0 cam_y=0 facing_left=false
 update_camera()
 drone={x=player.x+26,y=player.y-18}
 state="play" message=0 death_line=nil
 dialog_queue={} dialog=nil dialog_age=0 dialog_line=1 milestones=0
 accident_age=0 crack_x=44 roof_blast_width=104 debris={} smoke={} fade=0
 reverse_origin_x=nil reverse_origin_y=nil
 tutorial="intro" tutorial_page=1 delivery_unlocked=false
 collection_guidance=false f_before=stat(28,9)
 init_reverse()
 cache_titles()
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

function finish()
 if state!="play" then return end
 state="delivery_wait" delivery_wait=30
end

function begin_accident()
 state="accident" accident_age=0
 sparks={} player.vx=0
 music(-1,1200)
end

function update_approach()
 frame+=1
 if player.falling_pit then
  integrate(player,0,level.player_g,1)
  update_camera()
  check_crushers()
  return
 end
 local goal=recycler.x+recycler.w/2-player.w/2
 local old_x=player.x
 player.x+=mid(-2,goal-player.x,2)
 player.vx=player.x-old_x
 player.tread=(player.tread+player.vx)%6
 player.y+=player.vy+level.player_g/2
 player.vy+=level.player_g
 if player.y+player.h>=level.floor then
  player.y=level.floor-player.h player.vy=0 player.grounded=true
 end
 update_camera()
 if abs(player.x-goal)<1 and player.grounded then begin_accident() end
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
 cam_y=state=="accident" and min(0,player.y-70) or 0
end

function move_player()
 local p=player local dir=0
 local was_grounded=p.grounded local old_x=p.x
 p.land_age=max(0,p.land_age-1)
 if stat(28,4) then dir-=1 end -- A
 if stat(28,7) then dir+=1 end -- D
 local goal=dir*level.speed
 p.vx+=mid(-level.accel,goal-p.vx,level.accel)
 local jump_down=stat(28,44) -- Space
 if (jump_down and not jump_before) and p.grounded then
  p.vy=-level.jump p.grounded=false p.jump_age=0 sfx(17,3)
 end
 jump_before=jump_down
 local g=level.player_g
 local dt=1/level.substeps
 for i=1,level.substeps do
  local old_bottom=p.y+p.h
  integrate(p,0,g,dt)
  if p.x<level.left then p.x=level.left p.vx=0 end
  if p.x+p.w>level.right then p.x=level.right-p.w p.vx=0 end
  if p.y<level.ceiling then p.y=level.ceiling p.vy=max(0,p.vy) end
  p.grounded=false
  if p.y+p.h>=level.floor and p.vy>=0 then
   local gap=floor_gap(p)
   if not p.falling_pit and not gap and old_bottom<=level.floor then
    p.y=level.floor-p.h p.vy=0 p.grounded=true
   elseif gap then
    p.falling_pit=gap
   end
  end
  if p.falling_pit then
   local h=p.falling_pit local old=p.x
   p.x=mid(h.x,p.x,h.x+h.w-p.w)
   if p.x!=old then p.vx=0 end
  end
  if check_crushers() then break end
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
   if touch(player,b) and charge<level.capacity then
    charge=min(level.capacity,charge+b.value) message=18
    sfx(16,3) del(batteries,b) break
   elseif (b.y+b.h>=level.floor and not floor_gap(b)) or b.y>=140 or b.y<=level.ceiling
    or b.x<=level.left or b.x+b.w>=level.right then
    burst(b) del(batteries,b) break
   end
  end
 end
end

function _update()
 if state=="lab" or state=="lab_dead" or state=="lab_clear" then update_lab() return end
 if tutorial then update_tutorial() return end
 if state=="dead" then
  if btnp(5) then start_round() end
  return
 end
 if drone then update_drone() end
 if state=="delivery_wait" then
  frame+=1 move_player() delivery_wait-=1
  if state=="dead" then return end
  if delivery_wait<=0 then state="approach" end
  return
 end
 if state=="approach" then update_approach() return end
 -- Test shortcut: prepare the final delivery without skipping its transition.
 local p_down=stat(28,19)
 if state=="play" and p_down and not p_before then
  deposited=level.target-1 charge=0 milestones=4
  dialog_queue={} dialog=nil dialog_age=0 dialog_line=1
 end
 p_before=p_down
 if state=="title" then
  frame+=1
  if btnp(5) then start_lab() end
  return
 end
 if state=="accident" then update_accident() return end
 if state!="play" then return end
 frame+=1
 move_player()
 if state=="dead" then return end
 if frame%level.interval==1 then
  fire(choose_type(rnd()),next_port)
  next_port=3-next_port
 end
 move_batteries()
 if charge>=level.capacity and not collection_guidance then
  collection_guidance=true tutorial="delivery" tutorial_page=1
  f_before=stat(28,9) player.vx=0
  return
 end
 for p in all(sparks) do
  p.x+=p.vx p.y+=p.vy p.vy+=0.08 p.life-=1
  if p.life<=0 then del(sparks,p) end
 end
 message=max(0,message-1)
 -- Exit contact is disabled for the first level.
 -- if charge>=level.target and touch(player,door) then finish() end
 local e=stat(28,9)
 if e and not interact_before then deposit() end
 interact_before=e
 deposit_notice=max(0,deposit_notice-1)
 update_dialog()
end

function near_recycler()
 return player.grounded and touch(player,recycler)
end

function deposit()
 if tutorial or not delivery_unlocked or state!="play" or not near_recycler() or charge<level.capacity then return end
 deposited=min(level.target,deposited+charge)
 charge=0 deposit_notice=30
 sfx(16,3)
 while milestones<5 and deposited>=(milestones+1)*20 do
  milestones+=1 add(dialog_queue,milestones)
 end
end

function draw_recycler()
 local r=recycler
 rectfill(r.x,r.y,r.x+r.w-1,r.y+r.h-1,0)
 spr(192,r.x,r.y,3,3.5)
 local lit=deposit_notice>0
 rectfill(r.x+6,r.y+4,r.x+17,r.y+5,lit and 7 or 11)
 pset(r.x+20,r.y+3,lit and 7 or 11)
 if lit then
  line(r.x+6,r.y+8,r.x+17,r.y+8+frame%3,11)
 end
 if not tutorial and near_recycler() and state=="play" then
  if delivery_unlocked and charge>=level.capacity then
   ui_text("Press F: Deliver",r.x+r.w/2-32,r.y-15,11)
  end
  local progress="["..deposited.."/"..level.target.."]"
  ui_text(progress,r.x+r.w/2-#progress*2,r.y-8,6)
 end
end

-- Native font uses English equivalents of the planner's three-line groups.
dialog_groups={
 {"Twenty units.","City's unwanted cells.","All yours."},
 {"Break those tracks?","Repairs go on your bill.","Move faster."},
 {"Old parts still move.","Keep working.","Rest request denied."},
 {"Ignore the noise above.","Looking up won't help.","You don't belong there."},
 {"God, there's a fucking bomb here--","Oh no! The Gravity Lab!","reverse!"}
}
function update_dialog()
 if dialog then
  dialog_age+=1
  if dialog_age>=90 then
   dialog_age=0 dialog_line+=1
   if dialog_line>#dialog_groups[dialog] then dialog=nil end
  end
 end
 if not dialog and #dialog_queue>0 then
  dialog=deli(dialog_queue,1) dialog_line=1 dialog_age=0
  if dialog==5 then finish() end
 end
end
function update_drone()
 local side=facing_left and -10 or player.w+10
 local tx=mid(12,player.x+side,level.width-12)
 if state=="accident" and accident_age>=150 and accident_age<270 then
  tx=cam_x+64
 end
 local ty=player.y-15+sin(frame/25)*3
 if state!="accident" then ty=mid(26,ty,103) end
 drone.x+=(tx-drone.x)*0.16
 drone.y+=(ty-drone.y)*0.12
end

function draw_drone()
 local x=flr(drone.x-cam_x) local y=flr(drone.y-cam_y)
 local flap=frame%4<2 and -3 or 2
 line(x-3,y-1,x-8,y+flap,6)
 line(x+3,y-1,x+8,y+flap,6)
 pset(x-8,y+flap-1,7) pset(x+8,y+flap-1,7)
 circfill(x,y,3,2) circfill(x,y-1,2,8)
 rectfill(x-1,y-1,x+1,y,0)
 pset(x,y-1,7) pset(x-2,y-2,14)
end

function speaker_layout(a,b)
 local w=min(122,max(#a,b and #b or 0)*4+8)
 local dx=drone.x-cam_x
 local x=mid(2,dx-w/2,126-w)
 local y=mid(16,drone.y-cam_y-(b and 30 or 23),90)
 local h=b and 23 or 16
 return x,y,w,h
end

function speaker_box(a,b,omit_text)
 local x,y,w,h=speaker_layout(a,b)
 local dx=drone.x-cam_x
 rectfill(x,y,x+w,y+h,0) rect(x,y,x+w,y+h,8)
 -- Short red signal faults decorate the frame without displacing text.
 local glitch=frame%75<5
 if glitch then
  local cut=x+8+(frame*7)%max(1,w-16)
  line(cut,y,cut+5,y,0)
  line(cut+2,y-1,cut+8,y-1,8)
  line(x+w,y+3,x+w,y+7,0)
  line(x+w+1,y+5,x+w+1,y+9,8)
  pset(x+2,y+h-2,14) pset(x+w-3,y+2,8)
 end
 if frame%30<2 then
  line(x+2,y+h-2,x+w-2,y+h-2,2)
 end
 local tail=mid(x+5,dx,x+w-5)
 line(tail-2,y+h,dx,drone.y-cam_y-4,8)
 line(tail+2,y+h,dx,drone.y-cam_y-4,8)
 -- Red transmitter badge identifies the speaker at the panel edge.
 circfill(x+4,y+4,2,8)
 if not omit_text then
  ui_text(a,x+4,y+8,8)
  if b then ui_text(b,x+4,y+15,8) end
 end
 return x,y
end

function draw_dialog()
 if not dialog then return end
 speaker_box(dialog_groups[dialog][dialog_line])
end

function update_accident()
 accident_age+=1 frame+=1
 local t=accident_age
 if t==270 then
  local x,y=speaker_layout("reverse!")
  reverse_origin_x=x+20+cam_x
  reverse_origin_y=y+11+cam_y
 end
 -- Fade from the lone spinning word to the full title/subtitle at t=330.
 if t==450 then
  title_entry_x=player.x+8-cam_x
  title_entry_y=player.y-cam_y-25
  robot_entry_x=player.x-cam_x
  robot_entry_y=player.y-cam_y
 end
 if t==180 then music(7,1200,7) end
 if t==90 then
  for i=1,24 do
   add(smoke,{x=crack_x+rnd(roof_blast_width),y=18+rnd(8),
    vx=rnd(0.5)-0.25,vy=-rnd(0.18),age=0,life=160,r=8+rnd(7)})
  end
  sfx(60,3)
  for i=1,64 do
   add(debris,{x=crack_x+rnd(roof_blast_width),y=18,vx=rnd(5)-2.5,
    vy=rnd(2),life=110,c=i%3==0 and 10 or 5})
  end
 end
 for p in all(smoke) do
  p.x+=p.vx p.y+=p.vy p.age+=1
  if p.age>=p.life then del(smoke,p) end
 end
 for p in all(debris) do
  p.x+=p.vx p.y+=p.vy p.vy+=0.12 p.life-=1
  if p.life<=0 then del(debris,p) end
 end
 if t<270 then
  -- Move to directly below the crack while preserving vertical momentum.
  player.x+=mid(-2,recycler.x+recycler.w/2-player.w/2-player.x,2)
 elseif t<450 then
  integrate(player,0,-0.018,1)
  player.grounded=false player.jump_age+=1
 end
 if t>=270 and t<450 then
  for b in all(batteries) do
   integrate(b,0,-level.battery_g,1)
   if b.y<-16 then del(batteries,b) end
  end
 end
 update_camera()
 fade=mid(0,flr((t-420)/6),5)
 if t>=555 then
  batteries={} sparks={} debris={} smoke={} dialog_queue={} dialog=nil charge=0
  state="title"
 end
end
function draw_accident()
 local t=accident_age
 if t<90 then
  if t%6<3 then line(crack_x,15,crack_x+roof_blast_width-1,15,10) end
 else
  rectfill(crack_x,0,crack_x+roof_blast_width-1,20,0)
  palt(0,false) palt(15,true)
  for x=crack_x,crack_x+roof_blast_width-1,32 do
   spr(196,x,12,4,2)
  end
  palt()
  for p in all(smoke) do
   local radius=p.r+p.age*0.035
   local c=p.age<100 and 5 or 1
   circfill(p.x,p.y,radius,c)
  end
  if t<130 then
   local r=max(1,42-(t-90)*0.8)
   for x=crack_x+8,crack_x+roof_blast_width-8,20 do
    circfill(x,17,r,9) circfill(x,17,r/2,10)
   end
  end
  for p in all(debris) do
   rectfill(p.x,p.y,p.x+3,p.y+4,p.c)
  end
 end
end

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

-- Prebaked exact copies of the former per-pixel renderer.
function robot()
 local p=player local pose=robot_pose()
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(p.tread)%3*2 end
 if state=="accident" and accident_age>=270 then
  local angle=reverse_angle(accident_age)
  local ca=cos(angle) local sa=sin(angle)
  for y=-11,11 do for x=-11,11 do
   local sx=flr(x*ca+y*sa+8)
   local sy=flr(-x*sa+y*ca+8)
   if sx>=0 and sx<16 and sy>=0 and sy<16 then
    local c=sget(sx,sy)
    if c!=15 then pset(flr(p.x)+8+x,flr(p.y)+8+y,c) end
   end
  end end
  return
 end
 palt(0,false) palt(15,true)
 spr(id,flr(p.x),flr(p.y),2,2,facing_left,stage==2 and gravity<0)
 palt()
end

-- Horizontal crusher drums: teeth roll around the axle, rather than spin flat.
function draw_crusher(h)
 local b=crusher_box(h)
 local x=b.x+1 local right=b.x+b.w-2 local y=b.y+4
 rectfill(x-1,y-4,right+1,y+3,0)
 line(x,y-3,right,y-3,5) line(x,y+3,right,y+3,5)
 rectfill(x,y-2,right,y+2,1)
 for i=0,3 do
  local angle=frame/18+i/4+h.x/96
  if cos(angle)>=0 then
   local row=flr(y+sin(angle)*3)
   for tooth=x+1+i%2,right-1,4 do
    line(tooth,row,tooth+2,row,6)
    pset(tooth,row-1,7)
    pset(tooth+2,row+1,5)
   end
  end
 end
 rectfill(x-1,y-2,x,y+2,5) rectfill(right,y-2,right+1,y+2,5)
 pset(x,y-1,6) pset(right,y-1,6)
end

function workshop()
 -- Large recessed steel panels, not a wallpaper of tiny tiles.
 cls(0)
 if fade==0 then pal(1,2) end
 -- Tall shaft above the original workshop ceiling at y=12.
 if cam_y<0 then
  rectfill(8,-420,183,11,1)
  for y=-400,-20,40 do
   rect(12,y,179,y+32,5)
   line(20,y+4,171,y+4,0)
   rectfill(16,y+10,24,y+17,9)
   line(16,y+10,24,y+10,10)
   rectfill(165,y+10,173,y+17,9)
  end
  paint("1,0,-420,7,11,5;1,184,-420,191,11,5;3,7,-420,7,11,6;3,184,-420,184,11,6")

 end
 for x=8,level.width-9,36 do
  rectfill(x,24,x+33,140,1)
  rect(x,24,x+33,140,5)
  line(x+1,25,x+32,25,0)
  line(x+1,76,x+32,76,0)
  line(x+1,77,x+32,77,5)
  line(x+3,81,x+30,103,0)
  line(x+30,81,x+3,103,0)
  pset(x+2,27,6) pset(x+31,74,5)
 end
 -- Rear pipes, large fan and maintenance equipment remain decorative.
 paint("1,8,27,183,29,0;3,8,28,183,28,5;1,119,31,123,140,0;3,120,31,120,140,5")

 for y=39,95,18 do
  rectfill(117,y-2,125,y+2,9)
  line(117,y-2,125,y-2,10)
  line(119,y+2,123,y+2,4)
  pset(118,y,6) pset(124,y,6)
 end
 draw_asset("fan",20,34)
 draw_asset("machine",153,86)
 paint("1,144,43,183,48,0;3,144,43,183,43,5;3,144,47,183,47,5")

 for x=151,179,14 do line(x,43,x,48,9) end
 -- Lamps cast restrained amber, dithered cones onto the recessed wall.
 for x=34,160,63 do
  line(x,25,x,32,5)
  for y=37,76 do
   local w=flr((y-37)/3)+2
   fillp(y<48 and 0 or 0x5a5a)
   line(x-w,y,x+w,y,3)
  end
  fillp()
  rectfill(x-3,32,x+3,34,0)
  line(x-3,34,x+3,34,9) line(x-2,35,x+2,35,10)
 end
 -- Cross-braced columns with riveted hazard collars.
 for x=8,184,44 do
  rectfill(x,16,x+6,140,0)
  line(x,16,x,140,5) line(x+6,16,x+6,140,5)
  for y=26,136,14 do
   line(x+1,y,x+5,y+10,5) line(x+5,y,x+1,y+10,5)
  end
  for y=23,95,36 do
   rectfill(x,y,x+6,y+2,9)
   pset(x+1,y+1,10) pset(x+5,y+1,0)
  end
 end
 -- Roof truss and steel floor with two open maintenance shafts.
 paint("1,0,14,191,22,0;3,0,15,191,15,5;3,0,22,191,22,9")

 for x=0,191,12 do
  line(x,17,x+5,21,9) line(x+5,21,x+10,17,9)
 end
 for x=0,191,8 do
  if not floor_gap({x=x,w=8}) then
   draw_asset("floor",x,108)
   draw_asset("underside",x,116)
  end
 end
 for h in all(pits) do
  -- Keep the rear wall visible through the opening; shade only its depth.
  fillp(0x5a5a)
  rectfill(h.x+1,112,h.x+h.w-2,127,0)
  fillp()
  line(h.x,112,h.x,127,5)
  line(h.x+h.w-1,112,h.x+h.w-1,127,5)
  draw_asset("floor_cap",h.x-8,108)
  draw_asset("floor_cap",h.x+h.w,108,true)
  for x=h.x-8,h.x+h.w+7,3 do
   if x<h.x or x>=h.x+h.w then
    line(x,108,x+1,109,10)
   end
  end
  draw_crusher(h)
 end
 pal(1,fade>0 and 0 or 1)
 draw_recycler()
 for i=1,2 do
  local p=ports[i]
  local phase=(frame-1)%level.interval
  local name=i==3-next_port and phase<6 and "emitter_fire" or "emitter_idle"
  draw_asset(name,p.x-(i==1 and 13 or 2),p.y-8,i==2)
 end
 -- image("pod_ready",door.x,door.y,door.w,door.h)
end

function charge_bars(n)
 return mid(0,flr(n*5/level.capacity),5)
end

function draw_charge()
 paint("2,3,2,49,10,7;1,50,4,51,8,7")

 local full=charge_bars(charge)
 for i=1,5 do
  local x=5+(i-1)*9
  rectfill(x,4,x+6,8,i<=full and 11 or 5)
 end
end

function _draw()
 if state=="lab" or state=="lab_dead" or state=="lab_clear" then draw_lab() return end
 pal(2,133,1) pal(3,134,1)
 if state=="dead" then
  camera() cls(0)
  ui_text("WALL-E",52,35,8)
  ui_text(death_line,64-#death_line*2,54,8)
  ui_text("X: Restart",44,77,7)
  return
 end
 if state=="title" then camera() reverse_title(555) return end
 if state=="accident" and accident_age>=450 then
  camera() reverse_title(accident_age) return
 end
 if state=="third" then
  camera() cls(0) ui_text("third",54,61,7)
  return
 end
 local shake=state=="accident" and accident_age>=90 and accident_age<115 and (frame%3-1) or 0
 if state=="accident" then dim_workshop() end
 camera(flr(cam_x)+shake,flr(cam_y))
 workshop()
 palt(0,false) palt(15,true)
 for b in all(batteries) do
  local a=asset["battery_"..b.value]
  local sw=b.w local sh=b.h
  sspr((a%16)*8,flr(a/16)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
 end
 palt()
 for p in all(sparks) do
  draw_asset("spark"..mid(0,flr((12-p.life)/3),3),p.x-4,p.y-4)
 end
 if state=="accident" then draw_accident() end
 robot()
 camera()
 pal()
 pal(2,133,1) pal(3,134,1)
 draw_drone()
 rectfill(0,0,127,13,0)
 draw_charge()
 -- World overview: endpoints, exit and player stay visible in the HUD.
 line(58,11,80,11,5)
 pset(58+player.x/level.width*22,11,10)
 if state=="play" then
  if tutorial then draw_tutorial() else draw_dialog() end
 elseif state=="delivery_wait" or state=="approach" then
  draw_dialog()
 elseif state=="accident" then
  accident_dialog()
 end
end


-- Modal drone briefings: one physical F press advances exactly one page.
function update_tutorial()
 local f=stat(28,9)
 if f and not f_before then
  tutorial_page+=1
  local count=tutorial=="intro" and 6 or 3
  if tutorial_page>count then
   if tutorial=="delivery" then delivery_unlocked=true end
   tutorial=nil interact_before=stat(28,9) jump_before=stat(28,44)
  end
 end
 f_before=f
end

function tutorial_key(k,x,y)
 local w=#k*4+6
 rectfill(x,y,x+w-1,y+9,5) rect(x,y,x+w-1,y+9,6)
 line(x+1,y+8,x+w-2,y+8,0) ui_text(k,x+3,y+2,7)
end

function drone_portrait(x,y)
 palt(0,false) sspr(96,96,32,32,x,y,32,32) palt()
end

function draw_tutorial()
 paint("1,0,72,127,127,0;2,0,72,127,127,8;3,1,74,126,74,5")
 drone_portrait(4,83)
 ui_text("Dr.red",41,78,8)
 local page=tutorial_page
 if tutorial=="intro" then
  local lines={
   {"Hey."},{"WALL-E!"},
   {"Move it. Or do you","want to end up in","that shredder?"},
   {"Use"},{"Go collect those","scrap batteries."},
   {"Move, move!"}}
  for i=1,#lines[page] do ui_text(lines[page][i],41,89+(i-1)*7,7) end
  if page==4 then
   tutorial_key("A",63,94) tutorial_key("D",85,94)
   tutorial_key("SPACE",63,106) ui_text("Jump",94,109,7)
  elseif page==5 then
   palt(0,false) palt(15,true) sspr(8,56,7,11,111,104,7,11) palt()
  end
 else
  if page==1 then ui_text("Got them all, huh?",41,89,7)
  elseif page==2 then
   ui_text("Take them to the",41,89,7)
   ui_text("charging station.",41,96,7)
   palt(0,false) sspr(0,96,24,28,97,104,12,14) palt()
  else
   ui_text("Press F to deliver",41,89,7)
   ui_text("at the station.",41,96,7)
   tutorial_key("F",75,105)
  end
 end
 ui_text("F: Next",96,121,6)
end

-- Mixed-case 3x5 text at the native four-pixel character advance.
function ui_text(text,x,y,c)
 local glyphs={0x077d,0x49ae,0x0723,0x12eb,0x0573,0x35d2,0x0759,0x49ad,0x2092,0x106a,0x4bad,0x6493,0x0ded,0x0d6d,0x056a,0x0d74,0x0759,0x0724,0x078e,0x2e93,0x0b6b,0x0b6a,0x0b7a,0x0a95,0x0b59,0x0e57}
 text=tostr(text)
 for i=1,#text do
  local ch=sub(text,i,i) local code=ord(ch)
  local px=x+(i-1)*4
  if code>=97 and code<=122 then
   local g=glyphs[code-96]
   for n=0,14 do if band(shr(g,14-n),1)==1 then pset(px+n%3,y+flr(n/3),c) end end
  else
   if code>=65 and code<=90 then ch=chr(code+32) end
   print(ch,px,y,c)
  end
 end
end

title_frames={"f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00af0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0200af959f0f0400df0f050f9590a600af0f0f0900df0f0f0a00a800af0f0f0800df0f0f0900aa00a30ba30fa3a608a0d8a10ba40ca10eac00a10ca20fa3a609a0d7a10ca30ca10eae00a007a094a107a09aa1d100900aa0d1a094a1d7a094a206a094a1d7a094a1de0ea10ca0d5a0d40aa0d6a1d00da10ca1d00ca1df0fada0d5a0d30ba0d6a1dfa00ca1dda1df05a403a0d5a8d5a0d30ba8d471a403a0d5a8d005a8df0004a404a0d4a9d5a0d205a0d4a5d37002a070a404a0d4a9d004a9df0004a403a1d4a1d705a0d106a0d4a1d1017401a170a403a0d5a1d804a1df070ea0dda105a0d105a0d6a0d173a101a07ba0dca20daf010da1dca205a0d005a1d5a174a200a07ba0dda20caf020da1dca1d005a0d005a1d3a170a0d4a1d0007ca0dea10ca1df000da0d00ba1d105a0d5a1d001a172a0d3a1d17da0dea10ba1df000ca2dca1d10ba2d1a074a0d3a0d0700ca2d00faba1df000aa4d4a8d20ba1d00172a6d1710aa4d00da0d4a8df010aa2d103a9d20aa1d00073a5d171d10aa2d306d5a0d3a9df000ca204a1da09a2d074a1d101740ca505d5a0d4a1df080ca204a0db09a0d17004a0d00170d50cab05a0d4a0df0905a006a105a007a203a003a1d07102a371a0d4a005a006a204a007a0d5a007af0003a100d6a103a107a301a103a2d570a102a0d3a103a100d6a103a107a1d3a107af0003a000a1d00aa009a1d100a005a1d203a004a0d3a0d3a000a1d006a002a009a0d3a009a1de04a1d00fa5a1d206a1d309a0d2a1d4a1d10fa4a1dda1df04a1d0a10fa3a1d205a2d309a0d2a1d4a1d20fa3a1dda1df0004d0a20fd4d406d50dd104d30fd4d10dd000df03d0a40fd3d405d60dd104d40fd3d10dd100df0001af0f0f0400df0f0f0601dd00af0f0f0600af0f0f0800db00af0f0f0700df0f0f0900d900af0f0f0800df0f0f0a00df0f0f0f0200df0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f5f5f5f5f5f5f5f5f0f0f0f0f0f0f0f039303930393039303930393039303930393039303930393039303930393039f0f0f0f0f0f0f0f04005f020050022f0100510020002f040020002900590220005f02022300510053005d0050022f0100510020002f040020002900510056022000500fd7d000510053005d0050022f0100510020002f040020002900510056022000500fd7d0005005905f9091211f929020002113900b9110200021139005905491112490df141390a4905c90a291211e90a2902000211f959113900190a2905491112090a290d1106f111090a79051a078a491211291a077a49020059f02059000749052a191112490d2106f101390005000119051a078a090005002211291a078a0005002930fa6a30290005000a052a1911220005001d3106f10d00051005000119051a078a090005002211291a078a000509104af0604a100905000a052a1911220005001d4106e10d00051005000119051a078a090005002211291a078a0009100af0f0000a1009400a1911220005001d11052106d10d00051005000119051a078a090005096a091a078a000509104af0604a100905490a1911220005001d2105f1010d00051005000109151a077a350960091a078a00050029109750a710290005400a1911220005001d3105f10d0005100500010900150a077a3509000a200a00091a078a000500011259f020590a070a0005400a1911220005001d4105e10d000510050001191005077a3509000a200a00091a078a000500012211891526155911291a070a0005000a052a1911220005001df1410d00051005000119000a00156a1015096a091a078a000500012211291a070a1510261015012211291a070a0005000a052a1911220005001df1410d00051005000119001a10056a092004000211291a078a000500012211291a151019261910151211291a070a0005000a052a1911220005001d41260126810d00050059001a070a00154a290004000211291a077a49221129260019200a2019260211291a0749052a191112490d41060106210681390a49001a071a10052a34891a077a090a29221129260920150a1520260511291a07090a29052a191112090a290d41060106012681090a79001a071a000a00150a0401140a001510291a077a4922111905261015120a121500260005011940193075490d410601060106a13900050001191035001a10050400146a04091a078a000500012211190500091005320a3205100900050119701a201911220005001d41260126810d00051005000119603a00346a04091a078a000500012211090500091005420a420510090005195005002a200925120005001df1410d000510050001190530050015000a1015006900091a078a000500012211090500090005520a520500090005195005004a2025020005001df1410d0005100500011905800a051015143015001a078a0005000122110500091005520a520510090005095005004a0520250005001d110dd10d210d000510050001190560150005000500252015101a078a00050001221105000900054240420500090005095005004a2500250005001d1105d105210d000510050001193570252005020125001a078a000500012211260005424042050026191a070a0005004a650005001d01020512a1020512010d000510050001291a07600500151002001501291a078a00050001221126691007106926191a070a0005004a0045020005001d01020512a1020512010d000510050001291a072a90022005291a078a000500012211260005424042050026191a070a0005004a102500020005001d01020512110d71020512010d000510050001291a072a60350002010015091a078a00050001221105000900054240420500090005191a070a0005004a50020005001d01020512110571020512010d000500691a075a80021110051a077a4922110500091005520a520510090005191a07493a50490d01020512010205125102051201390a591a075a6005001500190015077a090a292211090500090005520a520500090005291a07090a293a50090a290d01020512010205125102051201090a891a078a801920057a492211090500091005420a420510090005291a07493a50490d0102051201020512110d21020512013900050001291a078a6035a01a0005000122111905260005320a320526000501291a070a0005004a50020005001d0102051201020512110521020512010d000510050001291a078a090005807d101a0005000122111905261015120a12150026000501291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900056005000d471d101a00050001221129260920150a1520260511291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900050012507d101a000500012211290a051019200a201910050211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900050012507d101a000500012211291a151019261910151211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a090005002211c01a000500012211291a070a1510261015012211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a090005002211c01a000500012211291a070a008a00012211291a070af005001d01020512010205e00510050001f9000500221129802900050001221169a0012211691009351009351005001d010205120102050009351009351005f0f0f0f0f0f0f0f00005005500550055005500550055005500550055005500550055005500550055005500550055000a00193100510021090a090009122100319029220021100900590059000910210021090a10050009052005000905000a00193d003d00051009051005100905000a09000900193500550025290009122500458029220025f04025002519102509202509000900193d003d000500150910050015090019f0f0f0f0f0f0f0f03042005200320005005200520052000500320022f040220032000500520042204200520052003200050002005200520052005200520052005200520052005200520052005200520052005200520052f0f0f0f0f0f0f0f0003a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a101a29103910391039103910391039103910391039103910391039103910391039103910391039103910391029f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f23205f24205f24205f24205f24205f2f26205f24205f24205f24205f24205f232f0200512f0200512f0200512f0200512f0200512f0000200f50500051200f50500051200f50500051200f50500051200f50500051200f5020005d001050005120005d001050005120005d001050005120005d001050005120005d001050005120005d001020005c00100050005120005c00100050005120005c00100050005120005c00100050005120005c00100050005120005c0010002000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a090110020005208920050005120005208920050005120005208920050005120005208920050005120005208920050005120005208920020005208920050005120005208920050005120005208920050005120005208920050005120005208920050005120005208920020005208920050005120005208910fdfdfd4d1089200500051200052089200200055001700500051200055001600df0f0f0200d4001700500051200055001700200054001800500051200054001700df0f0f0200d3001800500051200054001800200053001900500051200053001800d30070007901710170017102700270017100700070027300d2001900500051200053001900200051011a00500051200051011900d300700071007500720070007000700071007200710070007000700070007500d0011a00500051200051011a00200050001c00500051200050001b00d4007900720070007000700071007200710070007000700070017400d01c00500051200050001c002000501d005000512000501c00d300700071007500720070007000700071007200710070007000700070007500dd005000512000501d00200f50500051200e50d300700079017001710070007100710270007000710170027300de500051200f5f23205f2120df0f0f0200df205f2f26205f212fdfdfd4df205f2f26205f24205f24205f24205f24205f222","f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00af0f0f0f0f0f0f0e00df0f0f0f0f0f0f0e00df0f0f0f0200af959f0f0400df0f050f9590a600af0f0f0900df0f0f0a00a800af0f0f0800df0f0f0900aa00a30ba30fa3a608a0d8a10ba40ca10eac00a10ca20fa3a609a0d7a10ca30ca10eae00a007a094a107a09aa1d100900aa0d1a094a1d7a094a206a094a1d7a094a1de0ea10ca0d5a0d40aa0d6a1d00da10ca1d00ca1df0fada0d5a0d30ba0d6a1dfa00ca1dda1df05a403a0d5a8d5a0d30ba8d471a403a0d5a8d005a8df0004a404a0d4a9d5a0d205a0d4a5d37002a070a404a0d4a9d004a9df0004a403a1d4a1d705a0d106a0d4a1d1017401a170a403a0d5a1d804a1df070ea0dda105a0d105a0d6a0d173a101a07ba0dca20daf010da1dca205a0d005a1d5a174a200a07ba0dda20caf020da1dca1d005a0d005a1d3a170a0d4a1d0007ca0dea10ca1df000da0d00ba1d105a0d5a1d001a172a0d3a1d17da0dea10ba1df000ca2dca1d10ba2d1a074a0d3a0d0700ca2d00faba1df000aa4d4a8d20ba1d00172a6d1710aa4d00da0d4a8df010aa2d103a9d20aa1d00073a5d171d10aa2d306d5a0d3a9df000ca204a1da09a2d074a1d101740ca505d5a0d4a1df080ca204a0db09a0d17004a0d00170d50cab05a0d4a0df0905a006a105a007a203a003a1d07102a371a0d4a005a006a204a007a0d5a007af0003a100d6a103a107a301a103a2d570a102a0d3a103a100d6a103a107a1d3a107af0003a000a1d00aa009a1d100a005a1d203a004a0d3a0d3a000a1d006a002a009a0d3a009a1de04a1d00fa5a1d206a1d309a0d2a1d4a1d10fa4a1dda1df04a1d0a10fa3a1d205a2d309a0d2a1d4a1d20fa3a1dda1df0004d0a20fd4d406d50dd104d30fd4d10dd000df03d0a40fd3d405d60dd104d40fd3d10dd100df0001af0f0f0400df0f0f0601dd00af0f0f0600af0f0f0800db00af0f0f0700df0f0f0900d900af0f0f0800df0f0f0a00df0f0f0f0200df0f0f0f0f0f0f0f0f0f0f0f0c00af0f0f0f0f0f0300df0900ac01740274027400700074027402740070007800760274027800df0900ab007600700074007000740070007500760075007000780076007000740070007800df000850a753007601750274007000750076007502780076027401710750d85f0000ab00700074007000740070007402750076007700780076007000740070007800df0900ab027400700074007000750075027500750278027400700074027800df0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0c0f5f5f5f5f5f5f5f5f0f0f0f0f0f0f0f039303930393039303930393039303930393039303930393039303930393039f0f0f0f0f0f0f0f04005f020050022f0100510020002f040020002900590220005f02022300510053005d0050022f0100510020002f040020002900510056022000500fd7d000510053005d0050022f0100510020002f040020002900510056022000500fd7d0005005905f9091211f929020002113900b9110200021139005905491112490df141390a4905c90a291211e90a2902000211f959113900190a2905491112090a290d1106f111090a79051a078a491211291a077a49020059f02059000749052a191112490d2106f101390005000119051a078a090005002211291a078a0005002930fa6a30290005000a052a1911220005001d3106f10d00051005000119051a078a090005002211291a078a000509104af0604a100905000a052a1911220005001d4106e10d00051005000119051a078a090005002211291a078a0009100af0f0000a1009400a1911220005001d11052106d10d00051005000119051a078a090005096a091a078a000509104af0604a100905490a1911220005001d2105f1010d00051005000109151a077a350960091a078a00050029109750a710290005400a1911220005001d3105f10d0005100500010900150a077a3509000a200a00091a078a000500011259f020590a070a0005400a1911220005001d4105e10d000510050001191005077a3509000a200a00091a078a000500012211891526155911291a070a0005000a052a1911220005001df1410d00051005000119000a00156a1015096a091a078a000500012211291a070a1510261015012211291a070a0005000a052a1911220005001df1410d00051005000119001a10056a092004000211291a078a000500012211291a151019261910151211291a070a0005000a052a1911220005001d41260126810d00050059001a070a00154a290004000211291a077a49221129260019200a2019260211291a0749052a191112490d41060106210681390a49001a071a10052a34891a077a090a29221129260920150a1520260511291a07090a29052a191112090a290d41060106012681090a79001a071a000a00150a0401140a001510291a077a4922111905261015120a121500260005011940193075490d410601060106a13900050001191035001a10050400146a04091a078a000500012211190500091005320a3205100900050119701a201911220005001d41260126810d00051005000119603a00346a04091a078a000500012211090500091005420a420510090005195005002a200925120005001df1410d000510050001190530050015000a1015006900091a078a000500012211090500090005520a520500090005195005004a2025020005001df1410d0005100500011905800a051015143015001a078a0005000122110500091005520a520510090005095005004a0520250005001d110dd10d210d000510050001190560150005000500252015101a078a00050001221105000900054240420500090005095005004a2500250005001d1105d105210d000510050001193570252005020125001a078a000500012211260005424042050026191a070a0005004a650005001d01020512a1020512010d000510050001291a07600500151002001501291a078a00050001221126691007106926191a070a0005004a0045020005001d01020512a1020512010d000510050001291a072a90022005291a078a000500012211260005424042050026191a070a0005004a102500020005001d01020512110d71020512010d000510050001291a072a60350002010015091a078a00050001221105000900054240420500090005191a070a0005004a50020005001d01020512110571020512010d000500691a075a80021110051a077a4922110500091005520a520510090005191a07493a50490d01020512010205125102051201390a591a075a6005001500190015077a090a292211090500090005520a520500090005291a07090a293a50090a290d01020512010205125102051201090a891a078a801920057a492211090500091005420a420510090005291a07493a50490d0102051201020512110d21020512013900050001291a078a6035a01a0005000122111905260005320a320526000501291a070a0005004a50020005001d0102051201020512110521020512010d000510050001291a078a090005807d101a0005000122111905261015120a12150026000501291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900056005000d471d101a00050001221129260920150a1520260511291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900050012507d101a000500012211290a051019200a201910050211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a0900050012507d101a000500012211291a151019261910151211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a090005002211c01a000500012211291a070a1510261015012211291a070a0005004a50020005001d01020512010205120102051201020512010d000510050001291a078a090005002211c01a000500012211291a070a008a00012211291a070af005001d01020512010205e00510050001f9000500221129802900050001221169a0012211691009351009351005001d010205120102050009351009351005f0f0f0f0f0f0f0f00005005500550055005500550055005500550055005500550055005500550055005500550055000a00193100510021090a090009122100319029220021100900590059000910210021090a10050009052005000905000a00193d003d00051009051005100905000a09000900193500550025290009122500458029220025f04025002519102509202509000900193d003d000500150910050015090019f0f0f0f0f0f0f0f03042005200320005005200520052000500320022f040220032000500520042204200520052003200050002005200520052005200520052005200520052005200520052005200520052005200520052f0f0f0f0f0f0f0f0003a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a103a101a29103910391039103910391039103910391039103910391039103910391039103910391039103910391029f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f23205f24205f24205f24205f24205f2f26205f24205f24205f24205f24205f232f0200512f0200512f0200512f0200512f0200512f0000200f50500051200f50500051200f50500051200f50500051200f50500051200f5020005d001050005120005d001050005120005d001050005120005d001050005120005d001050005120005d001020005c00100050005120005c00100050005120005c00100050005120005c00100050005120005c00100050005120005c0010002000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a09011005000512000520096a090110020005208920050005120005208920050005120005208920050005120005208920050005120005208920050005120005208920020005208920050005120005208920050005120005208920050005120005208920050005120005208920050005120005208920020005208920050005120005208910fdfdfd4d1089200500051200052089200200055001700500051200055001600df0f0f0200d4001700500051200055001700200054001800500051200054001700df0f0f0200d3001800500051200054001800200053001900500051200053001800d30070007901710170017102700270017100700070027300d2001900500051200053001900200051011a00500051200051011900d300700071007500720070007000700071007200710070007000700070007500d0011a00500051200051011a00200050001c00500051200050001b00d4007900720070007000700071007200710070007000700070017400d01c00500051200050001c002000501d005000512000501c00d300700071007500720070007000700071007200710070007000700070007500dd005000512000501d00200f50500051200e50d300700079017001710070007100710270007000710170027300de500051200f5f23205f2120df0f0f0200df205f2f26205f212fdfdfd4df205f2f26205f24205f24205f24205f24205f222"}

-- REVERSE lettering is cached once, then transformed as chunky pixels.
function init_reverse()
 reverse_pixels={}
 local glyph={
 r={"11110","10001","10001","11110","10100","10010","10001"},
 e={"11111","10000","10000","11110","10000","10000","11111"},
 v={"10001","10001","10001","10001","10001","01010","00100"},
 s={"01111","10000","10000","01110","00001","00001","11110"}}
 local word="reverse"
 for i=1,#word do
  local g=glyph[sub(word,i,i)]
  for y=1,7 do for x=1,5 do
   if sub(g[y],x,x)=="1" then add(reverse_pixels,{(i-1)*6+x-1,y-1}) end
  end end
 end
end

function reverse_text(cx,cy,scale,angle,c,shout,industrial)
 local ca=cos(angle) local sa=sin(angle)
 for p in all(reverse_pixels) do
  local dx=(p[1]-20)*scale local dy=(p[2]-3)*scale
  local x=cx+dx*ca-dy*sa local y=cy+dx*sa+dy*ca
  rectfill(x,y,x+max(0,scale-1),y+max(0,scale-1),c)
 end
 if shout then
  local dx=23*scale
  for y=-3,3 do
   if y!=1 then
    local px=cx+dx*ca-y*scale*sa
    local py=cy+dx*sa+y*scale*ca
    rectfill(px,py,px+max(0,scale-1),py+max(0,scale-1),c)
   end
  end
 end
end

function dim_workshop()
 local f=fade
 if f<=0 then return end
 pal(5,f>=2 and 0 or 1)
 pal(13,f>=2 and 0 or 5) pal(6,f>=3 and 0 or 5)
 pal(1,0) pal(2,0) pal(4,f>=4 and 0 or 1)
 pal(3,0)
 pal(9,f>=4 and 0 or 4) pal(10,f>=5 and 0 or 9)
 pal(7,f>=5 and 0 or 6)
end

function reverse_angle(t)
 local u=max(0,t-270)
 if u<60 then return 0.5*(u/60) end
 if u<120 then return 0.5 end
 return 0.5+0.5*min(1,(u-120)/60)
end

function accident_dialog()
 local t=accident_age
 if t<270 then
  local a,b
  if t<90 then a="god, there's a fucking" b="bomb here"
  elseif t<180 then a="oh no!" b="the gravity lab!"
  else a="reverse!" end
  if t<90 then b=b.."--" end
  if t>=180 then
   local x,y=speaker_box(a,b,true)
   reverse_text(x+20,y+11,0.7,0,8,true)
  else speaker_box(a,b) end
 else
  local u=t-270 local blend=min(1,u/30)
  local wx=(reverse_origin_x or player.x+8)*(1-blend)+(player.x+8)*blend
  local wy=(reverse_origin_y or player.y-25)*(1-blend)+(player.y-25)*blend
  local c=u<10 and 8 or (u<20 and 9 or 10)
  reverse_text(wx-cam_x,wy-cam_y,0.7+0.3*blend,reverse_angle(t),c,true)
 end
end

function title_robot_position(t)
 local dt=max(0,t-450)
 -- Settle at stair height first, then glide left after the turn is complete.
 local settle=min(1,dt/20)
 local left=min(1,max(0,(dt-20)/45))
 local sx=robot_entry_x or 56
 local sy=robot_entry_y or 70
 return sx+(16-sx)*left,sy+(66-sy)*settle,left
end

function reverse_title(t)
 if t>=515 and not title_building then
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
  return
 end
 cls(0)
 local dt=max(0,t-450)
 local angle=1+min(1,dt/65)
 local scale=1+min(1,dt/65)*1.65
 local blend=min(1,dt/65)
 local cy=(title_entry_y or 45)*(1-blend)+26*blend
 local cx=(title_entry_x or 64)*(1-blend)+64*blend
 if dt<65 then
  reverse_text(cx,cy,scale,angle,10,false)
  -- The moving robot settles precisely onto its counterpart in the title.
  local rx,ry=title_robot_position(t)
  palt(0,false) palt(15,true) spr(0,rx,ry,2,2) palt()
 else
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
 end
end
function cache_titles()
 for k=1,2 do
  local dest=0x8000+(k-1)*0x2000 local pos=0
  memset(dest,0,0x2000)
  local data=title_frames[k]
  for i=1,#data,2 do
   local count=tonum("0x"..sub(data,i,i))+1
   local c=tonum("0x"..sub(data,i+1,i+1))
   for j=1,count do
    local addr=dest+flr(pos/2)
    poke(addr,bor(peek(addr),shl(c,pos%2*4))) pos+=1
   end
  end
 end
end

-- Prototype geometry; replace the drawing helpers when lab artwork arrives.
lab={width=192,height=256,target=100,capacity=20,seconds=180,
 player_g=0.36,battery_g=0.08,interval=36,
 platforms={{x=44,y=192,w=76,h=6},{x=124,y=174,w=24,h=6},
 {x=84,y=156,w=24,h=6},{x=124,y=138,w=24,h=6},
 {x=84,y=120,w=24,h=6},{x=124,y=102,w=24,h=6},
 {x=76,y=96,w=24,h=6},{x=48,y=72,w=32,h=6},{x=128,y=72,w=48,h=6},{x=40,y=38,w=16,h=6},
 {x=8,y=54,w=16,h=6}},
 walls={{x=6,y=16,w=2,h=240},{x=184,y=16,w=2,h=240},
 {x=8,y=22,w=32,h=2}},
 ports={{x=12,y=192,dir=1},{x=180,y=192,dir=-1}},
 launch={{{2,4},{1.6,2.8},{1,1.8}},{{1.2,4.5},{0.9,4.8},{0.7,4.2}}},
 device={x=84,y=82,w=8,h=10},pod={x=10,y=26,w=24,h=28}}

function start_lab()
 state="lab" tutorial=nil stage=2 frame=0 lab_time=0 gravity=1
 has_device=false flips=5 flip_cooldown=0
 reverse_before=false jump_before=false interact_before=false
 charge=0 deposited=0 batteries={} sparks={} next_port=1
 death_line=nil lab_hint="space: jump to device"
 player={x=84,y=176,w=16,h=16,vx=0,vy=0,grounded=true,
 tread=0,jump_age=0,land_age=0}
 facing_left=false dialog=nil dialog_queue={} drone=nil
 lab_camera()
 brief_page=1 interact_before=stat(28,9) render_lab_briefing()
end

function lab_camera()
 cam_x=mid(0,player.x+8-64,lab.width-128)
 cam_y=mid(0,player.y+8-72,lab.height-128)
end

function lab_solids()
 local out={}
 for b in all(lab.walls) do add(out,b) end
 for b in all(lab.platforms) do add(out,b) end
 return out
end

function lab_fail(reason)
 state="lab_dead" lab_reason=reason
 death_line=death_lines[flr(rnd(3))+1] sfx(21,3)
end

function lab_flip()
 if not has_device then lab_hint="get the device first" return false end
 if flip_cooldown>0 or flips<=0 then return false end
 gravity=-gravity flips-=1 flip_cooldown=30 player.grounded=false
 lab_hint=gravity<0 and "gravity up / reach pod" or "gravity down"
 sfx(18,3) return true
end

function lab_move()
 local p=player local dir=0 local old_x=p.x local landed=p.grounded
 if stat(28,4) then dir-=1 end
 if stat(28,7) then dir+=1 end
 p.vx+=mid(-level.accel,dir*level.speed-p.vx,level.accel)
 local jump_down=stat(28,44)
 if (jump_down and not jump_before) and p.grounded then
  p.vy=-gravity*level.jump p.grounded=false p.jump_age=0 sfx(17,3)
 end
 jump_before=jump_down p.land_age=max(0,p.land_age-1)
 local g=lab.player_g*gravity
 local solids=lab_solids() local dt=1/level.substeps
 for i=1,level.substeps do
  local ox=p.x local oy=p.y
  p.x+=p.vx*dt
  for b in all(solids) do
   if p.y<b.y+b.h and p.y+p.h>b.y and p.x<b.x+b.w and p.x+p.w>b.x then
    if ox+p.w<=b.x then p.x=b.x-p.w
    elseif ox>=b.x+b.w then p.x=b.x+b.w end
    p.vx=0
   end
  end
  p.y+=p.vy*dt+g*dt*dt/2 p.vy=mid(-8,p.vy+g*dt,8) p.grounded=false
  for b in all(solids) do
   if p.x<b.x+b.w and p.x+p.w>b.x then
    if p.vy>=0 and oy+p.h<=b.y and p.y+p.h>=b.y then
     p.y=b.y-p.h p.vy=0 p.grounded=gravity>0
    elseif p.vy<=0 and oy>=b.y+b.h and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=gravity<0
    end
   end
  end
 end
 p.tread=(p.tread+p.x-old_x)%6
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 if not p.grounded then p.jump_age+=1 end
 if p.grounded and not landed then p.land_age=5 end
 lab_camera()
 if p.y+p.h>=lab.height then lab_fail("fell out of the lab") end
 if p.y<=0 then lab_fail("fell into the upper abyss") end
end

function lab_fire(kind,side)
 local t=types[kind] local port=lab.ports[side]
 local launch=lab.launch[side][kind]
 local b={x=port.x-t.w/2,y=port.y-t.h/2,w=t.w,h=t.h,
 vx=port.dir*launch[1],vy=gravity*launch[2],value=t.value,side=side}
 add(batteries,b) sfx(side==1 and 19 or 22,3) return b
end

function lab_batteries()
 local solids=lab_solids() local dt=1/level.substeps
 for b in all(batteries) do
  for i=1,level.substeps do
   integrate(b,0,lab.battery_g*gravity,dt)
   local hit=false
   for wall in all(solids) do if touch(b,wall) then hit=true break end end
   if hit or b.y+b.h>=lab.height or b.y+b.h<=0 or b.x<8 or b.x+b.w>184 then
    burst(b) del(batteries,b) break
   elseif touch(player,b) and charge+b.value<=lab.capacity then
    charge+=b.value sfx(16,3) del(batteries,b) break
   end
  end
 end
end

function lab_unload()
 if gravity>=0 or not player.grounded or not touch(player,lab.pod) then return end
 if charge==0 then lab_hint="collect batteries first" return end
 deposited=min(lab.target,deposited+charge) charge=0
 lab_hint="charge delivered" sfx(23,3)
 if deposited>=lab.target then state="lab_clear" end
end

function update_lab()
 if brief_page then update_lab_briefing() return end
 if state=="lab_dead" then
  if btnp(5) then start_lab() end return
 elseif state=="lab_clear" then
  if btnp(5) then state="third" end return
 end
 lab_time+=1 frame+=1 flip_cooldown=max(0,flip_cooldown-1)
 local reverse_down=stat(28,26)
 if reverse_down and not reverse_before then lab_flip() end reverse_before=reverse_down
 lab_move()
 if state!="lab" then return end
 if not has_device and touch(player,lab.device) then
  has_device=true lab_hint="w: reverse / 5 uses" sfx(20,3)
 end
 if frame%lab.interval==1 then
  lab_fire(choose_type(rnd()),next_port) next_port=3-next_port
 end
 lab_batteries()
 for p in all(sparks) do
  p.x+=p.vx p.y+=p.vy p.life-=1
  if p.life<=0 then del(sparks,p) end
 end
 local interact_down=stat(28,9)
 if interact_down and not interact_before then lab_unload() end interact_before=interact_down
 if state=="lab" and lab_time>=lab.seconds*30 then lab_fail("time expired") end
end

function draw_lab()
 camera() pal()
 if state=="lab_dead" then
  cls(0) ui_text("WALL-E",52,30,8)
  ui_text(death_line,64-#death_line*2,49,8)
  print(lab_reason,64-#lab_reason*2,63,6)
  print("x: restart level 2",28,83,7) return
 elseif state=="lab_clear" then
  cls(0) print("lab charged",42,45,10)
  print(deposited.."/"..lab.target,50,60,11)
  print("x: continue",42,80,7) return
 end
 camera(flr(cam_x),flr(cam_y)) cls(1)
 paint("1,40,0,183,21,0;3,40,24,183,24,8")

 for x=8,183,32 do for y=16,255,32 do
  rect(x+2,y+2,x+29,y+29,5) line(x+5,y+5,x+25,y+25,0)
 end end
 for b in all(lab_solids()) do
  rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,5)
  line(b.x,b.y,b.x+b.w-1,b.y,6)
  for x=b.x,b.x+b.w-2,6 do pset(x,b.y+b.h-1,9) end
 end
 if not has_device then
  local d=lab.device
  rectfill(d.x,d.y,d.x+d.w-1,d.y+d.h-1,12)
  rect(d.x+1,d.y+1,d.x+6,d.y+8,7)
  print("w",d.x+2,d.y+3,0)
 end
 local pod=lab.pod
 rect(pod.x,pod.y,pod.x+pod.w,pod.y+pod.h,10)
 rectfill(pod.x+3,pod.y+2,pod.x+pod.w-3,pod.y+4,9)
 print("f",pod.x+9,pod.y+12,charge>0 and 11 or 6)
 local text=deposited.."/"..lab.target
 print(text,pod.x+pod.w/2-#text*2,pod.y+pod.h+4,10)
 for side=1,2 do local port=lab.ports[side]
  rectfill(port.x-3,port.y-4,port.x+3,port.y+4,9) pset(port.x,port.y,10)
 end
 for b in all(batteries) do
  rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,9)
  rect(b.x,b.y,b.x+b.w-1,b.y+b.h-1,10)
 end
 for p in all(sparks) do pset(p.x,p.y,p.c) end
 robot() camera() rectfill(0,0,127,23,0) draw_charge()
 local seconds=max(0,ceil(lab.seconds-lab_time/30))
 print(seconds.."s",98,3,seconds<=10 and 8 or 7)
 print((gravity<0 and "up" or "down").." w:"..(has_device and flips or "--"),3,16,12)
 if flip_cooldown>0 then print("wait",73,16,8) end
 rectfill(0,119,127,127,0)
 local hint=not has_device and "space: jump to device" or lab_hint
 if touch(player,lab.pod) and gravity<0 then hint="f:unload at pod" end
 if charge==lab.capacity then hint="bag full / f at pod" end
 print(hint,3,122,7)
 if brief_page then draw_lab_briefing() end
end

lab_pages={{"WALLE","Alert! Gravity sensor error.\nComponents damaged.",10,0},
{"WALLE","Wrong location! Where am I?",10,0},
{"Eva","Silly robot, your gravity\nsensor is fine. That\nexplosion scrambled the\nforce field here.",12,0},
{"WALLE","What do I do? I need to get\nback to work as soon as\npossible.",10,0},
{"Eva","Forget those scrap\nbatteries. You are just one\nstep away from escaping this\njunkyard!",12,0},
{"WALLE","Escaping?",10,0},
{"Eva","Yes. Go find...",12,0},
{"Eva","Oh no, he is coming. I have\nto cut the connection.\nListen on port 42. I sent\nyou the key.",12,0},
{"WALLE","Radio?",10,0},
{"SIGNAL","[Radio static]",6,3},
{"Dr.Red","Damn it! The whole gravity\nlab force field is a mess.",8,0},
{"Dr.Red","First, find the gravity\nsensor.",8,1},
{"Dr.Red","Then restore the power\nsupply.",8,2},
{"SIGNAL","[Radio static]",6,3}}

-- Speech advances on F; the two radio interruptions last 1.5 seconds.
function render_lab_briefing()
 brief_age=0
 if lab_pages[brief_page][4]==3 then sfx(4,3) end
end
function update_lab_briefing()
 brief_age+=1
 local f=stat(28,9) local radio=lab_pages[brief_page][4]==3
 if (radio and brief_age>=45) or (not radio and f and not interact_before) then
  brief_page+=1
  if brief_page>#lab_pages then
   brief_page=nil jump_before=stat(28,44) reverse_before=stat(28,26)
  else render_lab_briefing() end
 end
 interact_before=f
end
function draw_lab_briefing()
 local p=lab_pages[brief_page]
 rectfill(0,72,127,127,0) rect(0,72,127,127,p[3])
 ui_text(p[1],6,78,p[3])
 local y=89
 for row in all(split(p[2],"\n",false)) do ui_text(row,6,y,7) y+=7 end
 if p[4]==1 then
  paint("1,108,104,115,115,12;2,109,105,114,114,7")
 print("w",110,108,0)
 elseif p[4]==2 then
  palt(0,false) sspr(0,96,24,28,102,104,12,14) palt()
 elseif p[4]==3 then
  for i=1,5 do
   local y=74+(brief_age*7+i*13)%44
   line(2,y,125,y,i%2==0 and 5 or 0)
  end
 end
 if p[4]!=3 then ui_text("F: Next",96,121,6) end
end

paint_ops={rectfill,rect,line,pset}
function paint(data)
 for row in all(split(data,";")) do
  local p=split(row) paint_ops[p[1]](p[2],p[3],p[4],p[5],p[6])
 end
end

__gfx__
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9aaaaaaa9fffffff9aaaaaaa9fffffffffffffffff
ffffff9aaaaaaa9fffffff9aaaaaaa9fffffff9aaaaaaa9fffffff9aaaaaaa9fffffffffffffffffff5555900000009fff5555900000009fffffffffffffffff
ff5555900000009fff5555900000009fff5555900000009fff5555900000009fffffff9aaaaaaa9fff555590a000a09fff555590a000a09fffffff9aaaaaaa9f
ff555590a000a09fff555590a000a09fff555590a000a09fff555590a000a09fff5555900000009fff555590a000a09fff555590a000a09fff5555900000009f
ff555590a000a09fff555590a000a09fff555590a000a09fff555590a000a09fff555590a000a09fff00559aaaaaaa9fff00559aaaaaaa9fff555590a000a09f
ff00559aaaaaaa9fff00559aaaaaaa9fff00559aaaaaaa9fff00559aaaaaaa9fff555590a000a09ffffff0040fffffffffffffffffffffffff555590a000a09f
fffff0040ffffffffffff0040ffffffffffff0040ffffffffffff0040fffffffff00559aaaaaaa9fffffff040ffffffffffff0040fffffffff0050040aaaaa9f
ffffff040fffffffffffff040fffffffffffff040fffffffffffff040ffffffffffff0040fffffffff44449999999fffffffff040fffffffffffff040fffffff
ff44449999999fffff44449999999fffff44449999999fffff44449999999fffffffff040fffffffff4144a0550099ffff44449999999fffff44449999999fff
ff4144a0550099ffff4144a0550099ffff4144a0550099ffff4144a0550099ffff44449999999fffff4044aaaaaaa4ffff4144a0550099ffff4144a0550099ff
ff4044aaaaaaa4ffff4044aaaaaaa4ffff4044aaaaaaa4ffff4044aaaaaaa4ffff4144a0550099ffff4444aaaaaaa4ffff4044aaaaaaa4ffff4044aaaaaaa4ff
ff4444aaaaaaa4ffff4444aaaaaaa4ffff4444aaaaaaa4ffff4444aaaaaaa4ffff4444aaaaaaa4ffffffffffffffffffff4444aaaaaaa4ffff4444aaaaaaa4ff
f0055099999990fff0065099999990fff0055099999990fff0056099999990fff0055099999990ffff00559999990fffff00559999990fffff00559999990fff
f50055440000550ff50056440000550ff60065440000560ff50055440000650ff50055440000550fff500544000550ffff500544000550ffff500544000550ff
050505550005500f060505560005500f050605650005600f050506550006500f050505550005500ff0505055005500fff0505055005500fff0505055005500ff
f05550fffff5550ff05650fffff5650ff06550fffff6550ff05560fffff5560ff05550fffff5550fff05550fff5550ffff05550fff5550ffff05550fff5550ff
ffffffffffffffffffffffa009fffffffffffffffffffffffffffff0555ffffff0555fffff05550f00000a000000000000000a000000000000000a0000000000
ffffff9aaaaaaa9ffffffa0aa09ffffff99999fffffff000ffffff49900ffffff005500055505050000005000000000000000500000000000000050000000000
ff5555900000009fffffa000aaaffffffa000afff9440505fffff4aa9900fffff05500004455005f000005000000000000000500000000000000050000000000
ff555590a000a09ffffa0000aafffffffa0aaaff99aa9555fffff9aaa9905fffff0999999905500f000049a7aaaaa940000049a7aaaaa940000049a7aaaaa940
ff555590a000a09fff90aa0aaff9fffffa000aff90aa9055ffff990aaa994500ff4aaaaaaa4444ff000a999100000010000a999100000010000a999100000010
ff00559aaaaaaa9fff590aaaff9994fffa000aff90aa900ff9aff990aaa99555ff4aaaaaaa4404ff000a999117117110000a999111111110000a999111111110
fffff0040ffffffff5559aa0f990aa4ffa000aff95aa900f90aaff995aaa0055ff9900550a4414ff000999911711711000099991191191100009999111111110
ffffff040fffffff55555940990aaa90fa0aaa0095aa900f0aaaaff990a44550fff99999994444ff000049911111111000004991111111100000499111111110
ff44449999999fff5555500995aaa995fa000a4490aa945f0a00aa0499444450fffffff040ffffff0000444aaaaaaa400000444aaaaaaa400000444aaaaaaa40
ff4144a0550099fff500ff490aaa9905f99999009aaa945fa0000aa404440040fffffff0400fffff000000055500000000000005550000000000000555000000
ff4044aaaaaaa4ffff0ff444aaa99005ff55550f44440550fa00a0a90f4414fff9aaaaaaa95500ff0000997aaa9459900000997aaa9459900000997aaa945990
ff4444aaaaaaa4ffffff44444a9900ffff5555ff44445505ffa000955ff44ffff90a000a095555ff0565656aaa5400000565656aaa5400000565656aaa540000
ff00559999990fffffff410440940fffff5550ff41045055fffa095550fffffff90a000a095555ff51d11d15449555d051d11d15449555d051d11d15449555d0
ff500544000550fffffff4045055ffffff5550ff44440005ffff9555500ffffff9000000095555ff5d6dd6d5545116155d6dd6d5545116155d6dd6d554511615
f0505055005500ffffffff455550ffffffffffffffff0550ffffff5555fffffff9aaaaaaa9ffffff51d11d150055555551d11d150055555551d11d1500555555
ff05550fff5550ffffffff000550ffffffffffffffffff0ffffffff55fffffffffffffffffffffff05d5d5d5005d555005d5d5d5005d555005d5d5d5005d5550
66666666666666666550000566666666666666665555555555555551555555515555555100000000000550000005500055555555000000000000000005555550
aaa0000a5666666665500005aaa0000a55555555000000005d5555515d5555515d55555100000000000550000005500050000005000000000000000005000050
aa0000aa5555555565500005aa0000aa65500005055005505555555155555551555555510000000000055000000550005055550555555555555555550500a050
a0000aaa5000000065500005a0000aaa6550000505500550555555515555115155555551555555550005500055555555500000055aaaaaa55999999505000050
55555555500000506550000555555555655000050550055055555551555555515555555155555555000550005555555550555505577777755aaaaaa505009050
00000000500000006550000500000000655000050550055055555551555555515555555100000000000550000000000050000005555555555555555505000050
00000050555555556550000500000050655000050550000055555551555555515555555100000000000550000000000050555505000000000000000005555550
00000000500000006550000500000000655000050550000011111111111111111111111100000000000550000000000055555555000000000000000005555550
55555555555555550000000000000000000000000000000000000555555000000000000000000000000000000000000000000000000000000000000000000000
50000000000000050000000000000000055555555555555000000555555000006666666666650000666666666665000066666666666500000000000000000000
50000055550000050000000a00000000050000000000005000000555555000005111111111150000511111111115000051111111111500000000000000000000
5000555550550005000000aaa0000000050555550500005000000555595000005111111111150000511111111115000051111111111500000000000000000000
500505555000500500000aaaaa0000000505000505009050000005555950000051ddddddd115000051ddddddd115000051ddddddd11500000000000000000000
50050055000550050000aaa0aaa000000505555505000050000005555950000051d11111d199990051d11111d199990051d11111d19999000000000000000000
5050005505555505000aaa00aaaa00000505000505000050000005555950000051d11111d191110051d11111d191110051d11111d191aaaa0000000000000000
50550006655555050000000000000000050555550500a050000005555950000051d11c11d191110051d11c11d191c10051d11c11d191aaa70000000000000000
50555556600055050aaaaa0000aaa0000505000505000050000005555950000051d11111d191110051d11111d191110051d11111d191aaaa0000000000000000
50555550550005050aaaa000000aa0000505555505000050000005555950000051d11111d191110051d11111d191110051d11111d191aaaa0000000000000000
50055000550050050aaaaaa0aaaaa0000500000005000050000005555950000051ddddddd199990051ddddddd199990051ddddddd19999000000000000000000
50050005555050050aaaaaa0aaaaaa00050000000500005000000555595000005111111111150000511111111115000051111111111500000000000000000000
50005505555500050aaaaaa0aaaaaa00050000000500005000000555595000005111111111150000511111111115000051111111111500000000000000000000
50000055550000050000000000000000050000000500005000000555555000005111111111150000511111111115000051111111111500000000000000000000
50000000000000050000000000000000055555555555555000000555555000005555555555550000555555555555000055555555555500000000000000000000
55555555555555550000000000000000000000000000000000000555555000000000000000000000000000000000000000000000000000000000000000000000
ff66fffffff66ffffff66fff00000000000c00000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000
f0560fffff056fffff0560ff00000000000c000000077000000700000a0700800a0000800a0000800a0000000a0700c00a0000c00a0000c00a00000000000000
056650fff05660fff056650f9999999000cc0c000077777000777000000700000007000000000000000000000007000000070000000000000000000000000000
09aa90ff0599950f056996509aaaaa900c0c00c007777770077777000aaaaa0000aaa00000000000000000000aaaaa0000aaa000000000000000000000000000
09a790ff09aaa90f09aaaa909aaaaa990c0000c00077777077777770000700000007000000000000000000000007000000070000000000000000000000000000
09a790ff09a7a90f09a77a909aaaaa9000c00c000007700000777000000700000000000000000000000000000007000000000000000000000000000000000000
09aa90ff09a7a90f09a7aa9099999990000cc0000000700000777000080000a0080000a0080000a0080000000c0000a00c0000a00c0000a00c00000000000000
056650ff09aaa90f09a7aa9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f0990fff0599950f09aaaa9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fffffffff05660ff09aaaa9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
ffffffffff990fff0569965000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fffffffffffffffff056650f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
ffffffffffffffffff0990ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
ffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
ffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
ffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000008888000000000000cccc00000000000088880000000000008888000000000000cccc000000000008000000000000000800000000000000080000000000
0000008888000000000000cccc00000000000088880000000000008888000000000000cccc000000000000000000000000000000000000000000000000000000
00555555555555000055555555555500005555555555550000555555555555000055555555555500080007000800000008000000080000000800000008000000
00566666666665000056666666666500005666666666650000566666666665000056666666666500000007000000000000000700000000000000000000000000
00d1111111111d0000d1111111111d0000d1111111111d0000d1111111111d0000d1111111111d00000007000000000000000700000000000000000000000000
00d1999999991d0000d1999999991d0000d1999999991d0000d1999999991d0000d1999999991d0000aaaaaaa0000000000aaaaa000000000000000000000000
00d1944444491d0000d19aaaaaa91d0000d1911111191d0000d1911111191d0000d19aaaaaa91d00900007000000000090000700000000009000000000000000
00d1944444491d0000d19aaaaaa91d0000d1911111191d0000d1911111191d0000d19aaaaaa91d00000007000000000000000700000000000000000000000000
00d1944444491d0000d19aaaaaa91d0000d1911111191d0000d1911111191d0000d19aaaaaa91d00000007000090000000000000009000000000000000900000
08d1944444491de008d19aaa4aa91de008d1911111191de008d1911111191de008d19aaa4aa91de0008000000000000000800000000000000080000000000000
00d1944444491d0000d19aa4aaa91d0000d191a111191d0000d191a111191d0000d19aa4aaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aa4aaa91d0000d19497aaa91d0000d19497aaa91d0000d19aa4aaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19a4aaaa91d0000d1999111191d0000d1999111191d0000d19a4aaaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19a4444a91d0000d1999111111d0000d1999111111d0000d19a4444a91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aaa4aa91d0000d1999111111d0000d1999111111d0000d19aaa4aa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aaa4aa91d0000d1944aaaaa1d0000d1944aaaaa1d0000d19aaa4aa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aa4aaa91d0000d1911551191d0000d1911551191d0000d19aa4aaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aaaaaa91d0000d1a19aa5491d0000d1a19aa5491d0000d19aaaaaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aaaaaa91d0000d1665aa9491d0000d1665aa9491d0000d19aaaaaa91d00000000000000000000000000000000000000000000000000
00d1944444491d0000d19aaaaaa91d0000d5d1d549551d0000d5d1d549551d0000d19aaaaaa91d00000000000000000000000000000000000000000000000000
00d1999999991d0000d1999999991d0000d5d1d595555d0000d5d1d595555d0000d1999999991d00000000000000000000000000000000000000000000000000
666666666666666666666666666666666666dd5565d566666666dd5565d566666666666666666666000009000000000000000000000000000000000000000000
55555555555555555555555555555555555555555555555555555555555555555555555555555555000000000000000000000000000000000000000000000000
55555555555555555555555555555555555555555555555555555555555555555555555555555555000000000000000000000000000000000000000000000000
00000000000000000000000000000000666666666666666666666666666666660000000000000000000000000000000055555555555555555555555555555555
00000000000000000000000000000000a505a505ffffffffffffffffa505a5050000000000000000000000000000000050000000000000000000000000000005
056555555555555555555650000000005a505a50ffffffffffffffff5a505a500000000000000000000000000000000050888888800000000000000000000005
050000000000000000000050000000005555555fffffffffffffffff5555555f0000000000000000000000000000000050000000000000000000000000000005
050bbbbbbbbbbbbbbbbbb05000000000555f555fffffffffffffffff555f555f0000000000000000000000000000000050000000000000000000000000000005
050bb00000000000000bb05000000000555f5f5fffffffffffffffff555f5f5f0000000000000000000000000000000050000000000000000000000000000005
050bb00000000000000bb050000000005f5f5f5fffffffffffffffff5f5f5f5f0000000000000000000000000000000050000000000000000000000000000005
050bbbbbbbbbbbbbbbbbb050000000005f5fff5fffffffffffffffff5f5fff5f0000000000000000000000000000000050000000000000000000000000000005
050bbbbbbbbbbbbbbbbbb050000000005f5fff5fffffffffffffffff5f5fff5f0000000000000000000000000000000050000000000000000000000000000005
050bbbbbbbbbbbbbbbbbb05000000000ff5fff5fffffffffffffffffff5fff5f0000000000000000000000000000000050777777777700000000777777777705
05000000000000000000005000000000ff5fffffffffffffffffffffff5fffff0000000000000000000000000000000050055555555000888880055555555005
050b0000000bb0000000b05000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000050055555555088888888855555555005
050b111111bb11111111b05000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000500000600008eeeeeeee880000600005
050b11111bbbbbb11111b05000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000050000006008888888888888006000005
050b155555bbb55b5551b05000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000050000000608888888888888060000005
050b11111bbb1111b111b05000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000050000000088888888888888800000005
050b11111b111111b111b05000000000000000000000000000000000000000000000000000000000000000000000000050000000088000066600008800000005
050b1111b111111b1111b05000000000000000000000000000000000000000000000000000000000000000000000000050000000088000667660008800000005
050b15555b55555b5551b05000000000000000000000000000000000000000000000000000000000000000000000000050000000088000666660008800000005
050b111111b111bb1111b05000000000000000000000000000000000000000000000000000000000000000000000000050000000088000666660008800000005
050b1111111bbb111111b05000000000000000000000000000000000000000000000000000000000000000000000000050000000008000066600008000000005
056b1111111111111111b65000000000000000000000000000000000000000000000000000000000000000000000000050000000008888888888888000000005
050b1555555555555551b05000000000000000000000000000000000000000000000000000000000000000000000000050000000000888888888880000000005
050b0000000000000000b05000000000000000000000000000000000000000000000000000000000000000000000000050000000000088888888800000000005
05b000bbb000bbb000bbb05000000000000000000000000000000000000000000000000000000000000000000000000050000000000055555555500000000005
05000bbb000bbb000bbb005000000000000000000000000000000000000000000000000000000000000000000000000050000000000055855555500000000005
05555555555555555555555000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000005
66666666666666666666666600000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000888888805
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000055555555555555555555555555555555
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4343434343434343434343434343434343434343434343434343434343434343000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
42464e46464646464e46464646464e46464646464e46464646464e4646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4249494949494949494949494949494949494949494949494949494949494942000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
424646464c4646464646464c4646464646464c4646464646464c464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
424646464c4646464646464c4646464646464c4646464646464c464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4246464646464646464646464646464646464646464646464646464646464642000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4040404040404040404040404040404040404040404040404040404040404040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4545454545454545454545454545454545454545454545454545454545454545000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4545454545454545454545454545454545454545454545454545454545454545000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__label__
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
66666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d6551111d
11111111111111101111111011111110111111101111111011111111111111101111111011111110111111101111111011111111111111101111111011111110
11111111151111101511111015111110151111101511111011111111151111101511111015111110151111101511111011111111151111101511111015111110
55555555111111101111111011111110111111101111111055555555111111101111111011111110111111101111111055555555111111101111111011111110
58888885111111101111111011111110111111101111111058888885111111101111111011111110111111101111111058888885111111101111111011111110
5eeeeee511111110111111101111111011111110111111105eeeeee511111110111111101111111011111110111111105eeeeee5111111101111111011111110
55555555111111101111111011111110111111101111111055555555111111101111111011111110111111101111111055555555111111101111111011111110
11111111111111101111111011111110111111101111111011111111111111101111111011111110111111101111111011111111111111101111111011111110
11111111000000000000000000000000000000000000000011111111000000000000000000000000000000000000000011111111000000000000000000000000
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
15111110151111101511111015111110151111101511111015111110151111101511111015111110151111101511111015111110151111101511111015111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
15111110151111101511111015111110151111101511111015111110151111101511111015111110151111101511111015111110151111101511111015111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
55555555555555551111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
51111111111111151111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
511111dddd1111151111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
5111555551dd11150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
511d1555511151151111111055555555111111101111111011111110111111101111111011111110555555551111111011111110111111101111111011111110
511d1155111551151511111051111115151111101511111015111110151111101511111015111110511111151511111015111110151111101511111015111110
51d1115515555d151111111051dddd1511111110111111101111111011111110111111101111111051dddd151111111011111110111111101111111011111110
51d5111665555d151111111051111115111111101111111011111110111111101111111011111110511111151111111011111110111111101111111011111110
51d5555661115d151111111051dddd15111111101111111011111110111111101111111011111110111111111111111111111110111111101111111011111110
51d5555155111d151111111051111115111111101111111011111110111111101111111011111110111111111111111111111110111111101111111011111110
511551115511d1151111111051dddd151111111011111110111111101111111011111110111111101111111c1111111111111110111111101111111011111110
511511155551d1150000000055555555000000000000000000000000000000000000000000000000111111ccc111111100000000000000000000000000000000
5111dd1555551115111111105555555511111110199991101111111011111110111111101111111011111ccccc11111111111110111111101111111011111110
511111dddd11111515111110511111151511111099999910151111101511111015111110151111101111ccc1ccc1111115111110151111101511111015111110
51111111111111151111111051dddd151111111097aaa91011111110111111101111111011111110111ccc11cccc111111111110111111101111111011111110
55555555555555551111111051111115111111109aa4a91011111110111111101111111011111110111111111111111111111110111111101111111011111110
11111110111111101111111051dddd15111111109a4aa910111111101111111011111110111111101ccccc1111ccc11111111110111111101111111011111110
11111110111111101111111051111115111111109a44a910111111101111111011111110111111101cccc111111cc11111111110111111101111111011111110
11111110111111101111111051dddd15111111109aaaa910111111101111111011111110111111101cccccc1ccccc11111111110111111101111111011111110
000000000000000000000000555555550000000099999900000000000000000000000000000000001cccccc1cccccc1100000000000000000000000000000000
111111101111111019911110111111101111111011111110111111101111111011111110111111101cccccc1cccccc1111111110111111101111111011111110
15111110151111109999111015111110151111101511111015111110151111101511111015111110111111111111111115111110151111101511111015111110
111111101111111097a9111011111110111111101111111011111110111111101111111011111110111111111111111111111110111111101111111011111110
11111110111111109aa9111011111110111111101111111011111110111111101111111011111110111111111111111111111110111111101111111011111110
11111110111111109aa9111011111110111111101111111011111110111111101999999011111110111111101111111011111110111111101111111011111110
11111110111111109999111011111110111111101111111011111110111111109999999911111110111111101111111011111110111111101111111011111110
111111101111111011111110111111101111111011111110111111101111111097aaaaa911111110111111101111111011111110111111101111111011111110
00000000000000000000000000000000000000000000000000000000000000009aaa4aa900000000000000000000000000000000000000000000000000000000
11111110111111101111111011111110111111101111111011111110111111109aaa4aa911111110111111101111111011111110111111101111111011111110
15111110151111101511111015111110151111101511111015111110151111109aa4aaa915111110151111101511111015111110151111101511111015111110
11111110111111101111111011111110111111101111111011111110111111109aa4aaa911111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111109aa44aa911111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111109aaaaaa911111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111109999999911111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110111111101111111011111110
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
111111101111111011111110111111101111111011111110a1111110111111101111111011111110111111101111111011111110111111101111111011111110
15111110151111101511111015111110151111101511111055111110151111101511111015111110151111101511111015111110151111101511111015111110
1111111011111110111111101111111011111110111111149a7aaaaa941111101111111011111110111111101111111011111110111111101111111011111110
1111111011111110111111101111111011111110111111a999111110111111101111111011111110111111101111111011111110111111101111111011111110
1111111011111110111111101111111011111110111111a999117117111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111119999117117111111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111111499111111111111101111111011111110111111101111111011111110111111101111111011111110
00000000000000000000000000000000000000000000000444aaaaaaa40000000000000000000000000000000000000000000000000000000000000000000000
11111110111111101111111011111110111111101111111011555110111111101111111011111110111111101111111011111110111111101111111011111110
15111110151111101511111015111110151111101511111997aaa940151111101511111015111110151111101511111015111110151111101511111015111110
111111101111111011111110111111101111111011111aa09aaaa545991111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101111565656aaa940111111101111111011111110111111101111111011111110111111101111111011111110
111111101111111011111110111111101111111011151d11d15449555d1111101111111011111110111111101111111011111110111111101111111011111110
11111110111111101111111011111110111111101115d6dd6d554511615111101111111011111110111111101111111011111110111111101111111011111110
111111101111111011111110111111101111111011151d11d1511555555111101111111011111110111111101111111011111110111111101111111011111110
000000000000000000000000000000000000000000005d5d5d5005d5550000000000000000000000000000000000000000000000000000000000000000000000
66666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666
66666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
11111151111111511111115111111151111111511111115111111151111111511111115111111151111111511111115111111151111111511111115111111151
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1
15511111155111111551111115511111155111111551111115511111155111111551111115511111155111111551111115511111155111111551111115511111
15511111155111111551111115511111155111111551111115511111155111111551111115511111155111111551111115511111155111111551111115511111
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1
15511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd115511dd1

__sfx__
000108001807014070100700c06008050050400202000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010c00206601d6601b65018650166401464012630106300e6200c6200a610006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010500316402e6302a6202861000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000096501f6200e6502863007640186200c63024610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000243452b345303453734500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00030000140411a031200210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000c251132511a2612125128231000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000200001904020030190200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00060000183501c3501f3502434000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0008000018340133300c3200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000240401d030240200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00050000183501c3501f3502434000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000f00002101021010210102101021010210102101021010210102101021010210102101021010210102101021010210102101021010210102101021010210102102021220212202122021225212202122021220
000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018a13000000000000000
000f00000000000000000000000000000000000000000000000000000000000000000000000000160101601500000000000000000000000000000000000000000000013020130250000000000000000000000000
000f00002122521220212202122021225212202122021220212250922509200092250920009235092250923509225092000923509200092350922509200092350923509225092000922509200092350922509235
000f000018a1300000000000000018a1300000000000000018a130000018a13000001893300000188430000018a13000001884300000189330000018a1300000188430000018a130000018933000001884300000
000f18000000000000000001502015025000000000000000000000000000000000000000018020180250000000000000000000000000000001601016015000000000000000000000000000000000000000000000
000f18000922509200092350920009235092250920009235092350922509200092250920009235092250923509225092000923509200092350922509200092350000000000000000000000000000000000000000
000f180018a13000001884300000189330000018a1300000188430000018a13000001893300000188430000018a13000001884300000189330000018a13000000000000000000000000000000000000000000000
000f00000000000000000001502015025000000000000000000000000000000180201802500000000000000000000000000000000000000000000013020130250000000000000000000000000000000000000000
000f00000923509225092000922509200092350922509235092250920009235092000923509225092000923509235092250920009225092000923509225092350922509200092350920009235092250920009235
000f0000188430000018a23000001894300000188530000018a23000001885300000189430000018a2300000188530000018a23000001894300000188530000018a23000001885300000189430000018a2300000
000f00000000000000000001502015025000000000000000000000000016010160150000000000000000000000000000000000018020180250000000000000000000000000000001302013025000000000000000
000f0000188530000018a23000001894300000188530000018a23000001885300000189430000018a2300000188530000018a23000001894300000188530000018a23000001885300000189430000018a2300000
000f00000000000000000001502015025000000000000000000000000000000180201802500000000000000000000000000000000000160201602500000000000000000000000000000015020150250000000000
000f19000000000000000001302013025000000000000000000000000016010160150000000000000000000000000000001502015025000000000000000100201002500000000000000000000000000000000000
000f19000923509225092000922509200092350922509235092250920009235092000923509225092000923509235092250920009225092000923509225092350922500000000000000000000000000000000000
000f1900188530000018a23000001894300000188530000018a23000001885300000189430000018a2300000188530000018a23000001894300000188530000018a2300000000000000000000000000000000000
001500000404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040
0015000020035200352303523035230352303523035230352303523035230352303520035230352303522035230352303523035230352303523035230352303522035220351e0352003520035220352203523035
001500002a5202a5202a520275202752027520275202a5202a5202a5202a5202a5202a5202a5202a5202a5202a520255202552027520275202752027520275202752027520275202c52027520275202c5202c520
001500000404008040080400804008040080400804008040080400804008040080400804008040080400804008040080400804008040080400804008040080400804008040080400804008040080400804008040
001500002303520035200352003520035230352303523035230351e0351e035200351e0352303523035220352203522035220352203522035230352303522035220351e0351e0352003523035220352203523035
001500002c5202c5202c5202752027520275202752027520275202752027520275202752027520275202c5202c520255202552027520275202752027520275202752027520275202752027520275202752027520
001500000804004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040040400404004040
001500002303520035230352303523035230352303522035220352303522035200352003523035230352203522035220352203523035230352303523035220352203522035220352003520035220352203523035
001500002c5202c5202c5202752027520275202752027520275202752027520275202752027520275202752027520255202552027520275202752027520275202752027520275202752027520275202752025520
001500000404008040080400804008040080400803008030080300803008030080300803008030080300803008030080300803008030080300803008030080300803008030080300803008030080300803008030
00150000230352003523035270352303520035220352703520035270351e035270352003527035220352703520035270351e035250352003527035220352703520035270351e0352703520035250352203527035
0015000025520255202552027520275102751000500005002c2142c21400202002022721427214002022a2122a2122a21200202002022e2122e2122a212002022c2222c222002022c22227222272220020200202
001500000803008030080300803008030080300803008030060300603006030060300603006030060300603006030060300603006030060300603006030060300803008030080300803008030080300803008030
0015000020035270351e03527035200352603522035270351e0352503520035270351e0352503522035270351e035250352003527035220352703520035250352003527035220352703520035250351e03525035
001500002a2222a2220020226222272222722200202002022e2222e22200202002022c2222c22200202272222a2222a2220020200202272222722226222002022e2222e2222c2122c2122a2152a2150020200202
001510000404004040040400404004040040400404004040040400404004040040400404004040040400404000000000000000000000000000000000000000000000000000000000000000000000000000000000
001510002003523035270352303520035230352503523035200352303522035200351e03520035230351e03500000000000000000000000000000000000000000000000000000000000000000000000000000000
001510002c5142c514005002a5202a5202a520005002752027520275202a5202a5202a5202a520005000050000000000000000000000000000000000000000000000000000000000000000000000000000000000
000900002c6751c67109071020710c660086600666004660036500665001650036500064002640006400464000630016300063008630006200262000620066200062000610046100061000610006100061500600
00150e000404004040040400404004040040400404004040040400404004040040400404004040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00150e0023035230352303523035230352303522035220351e0352003520035220352203523035000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00150e002552027520275202752027520275202752027520275202c52027520275202c5202c520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__music__
00 18191a43
00 1b1c1d43
00 1e1f2043
01 21222343
00 24222543
00 26222543
02 27282943
01 2a2b2c43
00 2d2e2f43
00 30313243
00 33343543
00 36373843
02 393a3b43
00 3d3e3f43
00 2d2e2f43
00 30313243
00 33343543
00 36373843
02 393a3b43
