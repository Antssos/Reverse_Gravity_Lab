-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={target=100,capacity=20,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
 width=192,left=8,right=184,ceiling=16,floor=108,
 speed=3.2,accel=0.8,jump=0,robot_size=16,substeps=4}
level.jump_height=level.robot_size*1.5
level.jump=sqrt(2*level.player_g*(level.jump_height+0.05))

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
 player=new_player(80,92)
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
 reverse_y=58 reverse_vy=0 reverse_origin_x=nil reverse_origin_y=nil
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

function new_player(x,y)
 return {x=x,y=y,w=level.robot_size,h=level.robot_size,vx=0,vy=0,grounded=true,tread=0,jump_age=0,land_age=0}
end

-- Both levels use the same controls; only jump direction differs.
function player_input(direction)
 local p=player local dir=0
 if stat(28,4) then dir-=1 end
 if stat(28,7) then dir+=1 end
 p.vx+=mid(-level.accel,dir*level.speed-p.vx,level.accel)
 local down=stat(28,44)
 if down and not jump_before and p.grounded then
  p.vy=-direction*level.jump p.grounded=false p.jump_age=0 sfx(17,3)
 end
 jump_before=down p.land_age=max(0,p.land_age-1)
end

function player_animation(old_x,was_grounded)
 local p=player
 p.tread=(p.tread+p.x-old_x)%6
 if not p.grounded then p.jump_age+=1 end
 if p.grounded and not was_grounded then p.land_age=5 end
end

function spawn_battery(kind,p)
 local t=types[kind]
 local speed=sqrt(2*level.energy/t.mass)
 local b={x=p.x-t.w/2,y=p.y-t.h/2,w=t.w,h=t.h,
 vx=p.dir*speed,vy=0,value=t.value}
 add(batteries,b)
 return b
end

function fire(kind,side)
 return spawn_battery(kind,ports[side])
end

function burst(b)
 for i=1,6 do
  add(sparks,{x=b.x+b.w/2,y=b.y+b.h/2,
   vx=rnd(2)-1,vy=-rnd(2),life=12,c=10})
 end
end

-- Preserve the original position-first particle update in both levels and the explosion.
function step_particles(list,g)
 for p in all(list) do
  p.x+=p.vx p.y+=p.vy p.vy+=g p.life-=1
  if p.life<=0 then del(list,p) end
 end
end

function fill_box(b,c)
 rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,c)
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
 b.vx+=ax*dt
 integrate_y(b,ay,dt)
end

function integrate_y(b,ay,dt)
 b.y+=b.vy*dt+ay*dt*dt/2
 b.vy+=ay*dt
end

function update_camera()
 cam_x=mid(0,player.x+player.w/2-64,level.width-128)
 cam_y=state=="accident" and min(0,player.y-70) or 0
end

function move_player()
 local p=player
 local was_grounded=p.grounded local old_x=p.x
 player_input(1)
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
 player_animation(old_x,was_grounded)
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
 local p_down=stat(28,19)
 if state=="play" and p_down and not p_before then
  tutorial=nil deposited=level.target charge=0 milestones=5
  dialog_queue={} dialog=5 dialog_age=0 dialog_line=1
  player.x=recycler.x+recycler.w/2-player.w/2
  player.y=level.floor-player.h player.vy=0 player.grounded=true player.falling_pit=nil
  begin_accident() update_camera() p_before=true return
 end
 p_before=p_down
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
 step_particles(sparks,0.08)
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
 step_particles(debris,0.12)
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
 if t>=270 and t<450 then
  reverse_vy-=0.015
  reverse_y=reverse_y+reverse_vy
 end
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

function image(name,x,y,w,h,flip)
 local a=asset[name]
 sspr((a[1]%16)*8,flr(a[1]/16)*8,a[2]*8,a[3]*8,x,y,w,h,flip)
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
 spr(id,flr(p.x),flr(p.y),2,2,facing_left)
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
 rectfill(8,0,183,13,1)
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
  rectfill(0,-420,7,11,5) rectfill(184,-420,191,11,5)
  line(7,-420,7,11,6) line(184,-420,184,11,6)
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
 rectfill(8,27,183,29,0) line(8,28,183,28,5)
 rectfill(119,31,123,140,0) line(120,31,120,140,5)
 for y=39,95,18 do
  rectfill(117,y-2,125,y+2,9)
  line(117,y-2,125,y-2,10)
  line(119,y+2,123,y+2,4)
  pset(118,y,6) pset(124,y,6)
 end
 draw_asset("fan",20,34)
 draw_asset("machine",153,86)
 rectfill(144,43,183,48,0)
 line(144,43,183,43,5) line(144,47,183,47,5)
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
 rectfill(0,14,191,22,0)
 line(0,15,191,15,5) line(0,22,191,22,9)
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
 rect(3,2,49,10,7)
 rectfill(50,4,51,8,7)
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
  sspr((a[1]%16)*8,flr(a[1]/16)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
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
 draw_charge()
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
 rectfill(0,72,127,127,0) rect(0,72,127,127,8)
 line(1,74,126,74,5) drone_portrait(4,83)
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
