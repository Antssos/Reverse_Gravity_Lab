-- Independent third level. Coordinates and collisions use map pixels.
third={width=256,height=192,gap=28,moving_width=32,fixed_width=40,target=200,
 wall=4,left_inset=24,birth_x=24,birth_width=56,birth_wall_x=76,left_floor_width=80,birth_y=146,low_y=164,
 ceiling_width=56,mover_lo=112,mover_hi=184,lower_lo=112,lower_hi=184,upper_mover_y=0,lower_mover_y=122,right_x=216,right_y=48,
 left_drone_y=80,right_drone_x=164,right_drone_lo=0,right_drone_hi=154,
 eva_y=52,eva_lo=28,eva_hi=206,eva_interval=30}

function start_third(seed)
 local gap=third.gap local fixed=third.fixed_width local moving=third.moving_width
 local birth_y=third.birth_y local low_y=third.low_y
 srand(seed or 31415)
 state="play" stage=3 frame=0 gravity=1 charge=0 deposited=0 third.target=200
 batteries={} bombs={} flashes={} sparks={} radio=nil
 player=new_player(third.birth_x+6,birth_y-level.robot_size) player.immune=0
 jump_before=false flip_before=false f_before=true p_before=false
 flip_cooldown=0 dialog=nil eva=nil
 slots={{age=0,next=60},{age=0,next=90}}
 for i=1,2 do slots[i].craft=new_quad(i) end
 platforms={{x=third.birth_x,y=birth_y,w=third.birth_width,h=4},
 {x=136,y=low_y,w=32,h=4},
 {x=third.right_x,y=third.right_y,w=fixed,h=4},
 {x=third.left_inset,y=0,w=third.ceiling_width,h=4,ceiling_only=true},
 {x=third.right_x,y=0,w=fixed,h=4,ceiling_only=true},{x=4,y=0,w=20,h=4,ceiling_only=true}}
 movers={{x=third.mover_lo,y=third.upper_mover_y,w=moving,h=4,axis="x",lo=third.mover_lo,hi=third.mover_hi,dir=1,speed=1,ceiling_only=true,is_mover=true},
 {x=third.lower_lo,y=third.lower_mover_y,w=moving,h=4,axis="x",lo=third.lower_lo,hi=third.lower_hi,dir=1,speed=1,is_mover=true},
 {x=80,y=168,w=moving,h=4,axis="y",lo=0,hi=168,dir=-1,speed=1,wait=60,hold=60,clock=0,is_mover=true}}
 structures={{x=third.birth_x,y=4,w=4,h=birth_y-4},
 {x=third.birth_wall_x,y=birth_y,w=4,h=188-birth_y,flip=true},
 {x=136,y=low_y,w=4,h=188-low_y},
 {x=third.right_x,y=third.right_y,w=4,h=low_y+4-third.right_y}}
 walls={{x=0,y=0,w=third.wall,h=third.height},
 {x=third.width-third.wall,y=0,w=third.wall,h=third.height},
 {x=0,y=third.height-third.wall,w=third.left_floor_width,h=third.wall},
 {x=136,y=third.height-third.wall,w=third.width-136,h=third.wall},
 {x=24,y=150,w=52,h=38,hidden=true},{x=140,y=168,w=112,h=20,hidden=true}}
 rebuild_third_solids()
 shredder={x=168,y=low_y,w=48,h=4}
 blades={shredder,{x=4,y=0,w=248,h=4},{x=4,y=188,w=248,h=4}}
 gate={x=228,y=third.right_y-20,w=16,h=20}
 cam_x=0 cam_y=64
 if not bridge_age then music(0,0,7) end bridge_age=nil
 quad_phase(slots[1].craft,0)
 exit_floor=platforms[3] warehouse_talk(1,3)
end

function quad_phase(c,clock)
 local phase=(clock+60)%456
 c.dir=phase<228 and 1 or -1
 local travel=phase<228 and phase or 456-phase
 c.x=c.lo+(c.hi-c.lo)*travel/228
end

function new_quad(i)
 if stage==4 and i>=3 then return fourth_quad(i) end
 if i==1 then
  return {x=third.birth_x+4,y=third.left_drone_y,w=12,h=6,axis="x",lo=third.birth_x+4,hi=204,dir=1}
 end
 return {x=third.right_drone_x,y=third.right_drone_lo,w=12,h=6,
  axis="y",lo=third.right_drone_lo,hi=third.right_drone_hi,dir=1,launch_dir=-1}
end

function rebuild_third_solids()
 solid_cache={}
 for group in all({platforms,movers,structures,walls}) do
  for b in all(group) do add(solid_cache,b) end
 end
end

function third_solids() return solid_cache end

function third_transport()
 player.carried=0
 local start_x,start_dir,player_x,horizontal_blocked,horizontal_rider=movers[1].x,movers[1].dir,player.x,false,false
 for m in all(movers) do
  m.old_y,m.dx=m.y,0
  if (m.wait or 0)>0 then m.wait-=1 m.clock=((m.clock or 0)+1)%456
  else
  local old,old_dir=m[m.axis],m.dir
  local rider=player.ride==m
  m[m.axis]+=m.dir*m.speed
  if m[m.axis]>=m.hi then m[m.axis]=m.hi m.dir=-1 end
  if m[m.axis]<=m.lo then m[m.axis]=m.lo m.dir=1 end
  local delta,blocked=m[m.axis]-old,false
  if m.axis=="x" then m.dx=delta end
  if rider then
   if m.axis=="x" then horizontal_rider=true end
   player[m.axis]+=delta
   if gravity==1 and player.y<4 then blocked=true old_dir=1 end
   for s in all(third_solids()) do if s!=m and overlap(player,s) then blocked=true break end end
   if blocked then player[m.axis]-=delta end
  elseif overlap(player,m) then blocked=true end
  if blocked then
   if m.axis=="x" then horizontal_blocked=true end
   m[m.axis]=old m.dir=old_dir m.dx=0
  elseif rider then
   player.vy=0
   if m.axis=="x" then
    player.carried=delta player.vx+=delta-player.carry player.carry=delta
   end

  end
  if not blocked and m.dir!=old_dir then m.wait=m.hold or 0 end
  if not blocked then m.clock=((m.clock or 0)+1)%456 end
  end
 end
 if horizontal_blocked then
  movers[1].x=start_x movers[2].x=start_x
  movers[1].dir=start_dir movers[2].dir=start_dir movers[1].dx=0 movers[2].dx=0
  if horizontal_rider then player.x=player_x player.vx-=player.carried player.carried=0 player.carry=0 end
 end
end

function third_flip()
 if flip_cooldown>0 then return end
 gravity=-gravity flip_cooldown=30 player.grounded=false player.ride=nil sfx(18,3)
 for b in all(bombs or {}) do b.counter=true end
 return true
end

function third_move()
 local p=player local was,old_x=p.grounded,p.x
 player_input(gravity)
 local solids=third_solids() local dt=1/level.substeps
 for i=1,level.substeps do
  local ox,oy=p.x,p.y
  p.x+=(p.vx-p.carried)*dt
  for b in all(solids) do
   if overlap(p,b) then
    if ox+p.w<=b.x then p.x=b.x-p.w p.vx=0 p.carried=0
    elseif ox>=b.x+b.w then p.x=b.x+b.w p.vx=0 p.carried=0 end
   end
  end
  integrate_y(p,level.player_g*gravity,dt)
  p.vy=mid(-8,p.vy,8) p.grounded=false p.ride=nil
  for b in all(solids) do
   if p.x<b.x+b.w and p.x+p.w>b.x then
    if p.vy>=0 and not b.ceiling_only and oy+p.h<=max(b.y,b.old_y or b.y)+0.01 and p.y+p.h>=b.y then
     p.y=b.y-p.h p.vy=0 p.grounded=p.grounded or gravity==1
     if p.grounded and (not p.ride or b.is_mover) then p.ride=b.is_mover and b or nil p.carry=b.dx or 0 end
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h-0.01 and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=p.grounded or gravity==-1
     if p.grounded and (not p.ride or b.is_mover) then p.ride=b.is_mover and b or nil p.carry=b.dx or 0 end
    end
   end
  end
 end
 player_animation(old_x,was)
 -- Integer camera coordinates prevent half-pixel scrolling from looking like frame loss.
 cam_x=flr(mid(0,p.x+8-64,128)) cam_y=flr(mid(0,p.y+8-64,64))
 check_blades(blades)
end

function third_fail(reason)
 if state!="play" then return end
 fail_reason=reason die() sfx(21,3)
end

function launch_bomb(c)
 -- The shared battery constructor supplies mass, launch energy and dimensions.
 local b=spawn_battery(1,{x=c.x+c.w/2,y=c.y+c.h+6,dir=c.launch_dir or c.dir})
 if c.axis=="y" then b.x=c.x-b.w-2 b.y=c.y+c.h/2-b.h/2 end
 if c.vertical_fire then b.x=c.x+(c.w-b.w)/2 b.y=c.y+c.h+2 b.vy=abs(b.vx) b.vx=0 end
 b.counter=gravity<0
 del(batteries,b) b.owner=c b.life=360 b.age=0 add(bombs,b)
end

function destroy_craft(c,credited)
 if eva==c then return end
 for s in all(slots) do
  if s.craft==c then
   s.craft=nil s.age=300
   if state=="play" and (stage==3 or credited) then charge=min(level.capacity,charge+5) end
   third_explosion(c)
   return
  end
 end
end

function craft_list()
 local out={}
 for s in all(slots) do if s.craft then add(out,s.craft) end end
 if eva then add(out,eva) end
 return out
end

function step_projectiles(list,harm)
 local solids=third_solids() local dt=1/level.substeps
 for b in all(list) do
  b.life=(b.life or 600)-1 b.age=(b.age or 0)+1
  local removed=false
  for j=1,level.substeps do
   integrate(b,0,level.battery_g*gravity,dt)
   -- Eva contact consumes the bomb before any same-substep player damage.
   if harm and eva and touch(b,eva) then
    third_explosion(b)
    sfx(17,3) del(list,b) break
   end
   -- Direct hit resolution precedes map destruction; no splash damage.
   if touch(player,b) then
    if harm then contact_hurt() removed=true
    elseif charge<level.capacity then charge=min(level.capacity,charge+b.value) removed=true sfx(16,3) end
   end
   if harm then
    for c in all(craft_list()) do
     if (c!=b.owner or b.age>6) and touch(b,c) then destroy_craft(c,b.counter) removed=true break end
    end
   end
   for s in all(solids) do if overlap(b,s) then removed=true break end end
   if b.x<0 or b.x+b.w>third.width or b.y<0 or b.y>third.height or b.life<=0 then removed=true end
   if removed then
    if harm then third_explosion(b) sfx(17,3) end
    del(list,b) break
   end
  end
 end
end

function third_dialog(lines)
 dialog=lines dialog_line=1
end

function aircraft_update()
 if stage==3 and frame==885 then radio={text="eva approaching",life=60,x=78,y=48} end
 for i=1,#slots do
  local s=slots[i] local c=s.craft
  if c then
   local axis=c.axis
   if axis=="x" and i==1 then quad_phase(c,movers[3].clock)
   else
    c[axis]+=c.dir*(c.speed or 0.45)
    if c[axis]<c.lo then c[axis]=c.lo c.dir=1 end
    if c[axis]>c.hi then c[axis]=c.hi c.dir=-1 end
   end
  else
   s.age-=1
   if s.age<=0 then
    s.craft=new_quad(i) s.next=frame+60
    if i==1 then quad_phase(s.craft,movers[3].clock) end
   end
  end
  c=s.craft
  if c then
   for solid in all(third_solids()) do
    if overlap(c,solid) then destroy_craft(c) sfx(17,3) break end
   end
   if s.craft and frame>=s.next then launch_bomb(c) s.next=frame+60 end
  end
 end
 if stage==3 and frame==900 then
  eva={x=third.eva_lo,y=third.eva_y,w=10,h=6,dir=1,next=frame+third.eva_interval}
  warehouse_talk(4,5)
 end
 if eva then
  eva_update()
  for s in all(slots) do
   if s.craft and touch(eva,s.craft) then destroy_craft(s.craft) end
  end
 end
 for c in all(craft_list()) do if c!=eva and touch(c,player) then contact_hurt() end end
end

function eva_step(tx,ty)
 local c=eva local dx,dy=tx-c.x,ty-c.y
 local d=max(1,sqrt(dx*dx+dy*dy)) local step=min(1.2,d)
 local next={x=c.x+dx/d*step,y=c.y+dy/d*step,w=c.w,h=c.h}
 for s in all(third_solids()) do if overlap(next,s) then c.waiting=true return false end end
 -- Reserve enough crossing time so a moving slab cannot sweep into Eva.
 for m in all(movers) do
  local sweep={x=m.x,y=m.y,w=m.w,h=m.h}
  sweep[m.axis]-=7.2
  if m.axis=="x" then sweep.w+=14.4 else sweep.h+=14.4 end
  local crossing=m.axis=="x" and c.y<m.y+m.h and c.y+c.h>m.y
   or m.axis=="y" and c.x<m.x+m.w and c.x+c.w>m.x
  if not crossing and overlap(next,sweep) then c.waiting=true return false end
 end
 c.x=next.x c.y=next.y c.waiting=false
 return abs(dx)<1.3 and abs(dy)<1.3
end

function eva_update()
 local c=eva
 if eva_step(c.dir==1 and third.eva_hi or third.eva_lo,third.eva_y) then
  c.dir=-c.dir
 end
 if frame>=c.next then
  local kind=choose_type(rnd())
  spawn_battery(kind,{x=c.x+c.w+4,y=c.y+c.h/2,dir=1})
  c.next=frame+third.eva_interval
 end
end

function near(b)
 return abs(player.x+8-b.x-b.w/2)<26 and abs(player.y+8-b.y-b.h/2)<26
end

function third_interact()
 if state!="play" then return end
 if near(gate) and player.grounded and charge==level.capacity and (stage==3 or gravity<0) then
  charge=0 deposited=min(third.target,deposited+level.capacity) sfx(23,3)
  if deposited>=third.target then
   if stage==3 then warehouse_capture()
   else fourth_complete() end
  end
 end
end

function update_third()
 local edge=f_pressed("f_before")
 if state=="dead" and edge then if stage>=4 then start_fourth(true) else start_third() end return end
 if key_pressed(19,"p_before") then
  if stage==3 then warehouse_capture() elseif state=="play" then fourth_complete() end
  return
 end
 if warehouse_advance(edge) then return end
 if state=="capture" or state=="choice" then warehouse_scene() return end
 if state!="play" then return end
 -- PICO-8 numbers wrap after 32767; keep all absolute fire deadlines coherent.
 if frame==30000 then
  frame=15000
  for s in all(slots) do s.next-=15000 end
  if eva then eva.next-=15000 end
 end
 frame+=1 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
 -- A fresh W press stays immediate; held repeats wait for a full flight before a mover turns.
 local w,ride=stat(28,26),player.ride
 if w and (not flip_before or player.grounded and ride and ride.axis=="x" and ride.x>ride.lo+26 and ride.x<ride.hi-26) then third_flip() end
 flip_before=w
 third_transport() third_move()
 if stage==4 then fourth_route() end
 aircraft_update()
 step_projectiles(batteries,false) step_projectiles(bombs,true)
 -- Damage is always processed before the door interaction in the same frame.
 if edge then third_interact() end
 for b in all(flashes) do b.life=max(0,b.life-1) if b.life<=0 and not b.scar then del(flashes,b) end end
 step_particles(sparks,0.08)
end

function draw_third()
 camera() pal() cls(0)
 if state=="dead" then draw_death() return end
 if state=="fourth_end" then return end
 if state=="normal_end" or state=="choice" or state=="capture" then warehouse_overlay() return end
 camera(cam_x,cam_y)
 third_art_world()
 for s in all(slots) do
  if not s.craft and s.age<=30 then print("!",s==slots[1] and 20 or 228,20,8)
  elseif s.craft and s.next-frame<=15 then print("!",s.craft.x,s.craft.y-6,10) end
 end
 if radio then print(radio.text,radio.x,radio.y,7) end
 if gate and near(gate) then
  print(deposited.."/"..third.target,gate.x-8,gate.y-14,7)
  print(charge==level.capacity and "f: deliver 25" or deposited>=third.target and "f: exit" or "need 25 cells",gate.x-20,gate.y-7,7)
  print("w: reverse",player.x-8,player.y-8,7)
 end
 camera() draw_charge()
 warehouse_overlay()
end

function _init()
 poke(0x5f2d,1) start_third()
 if stat(6)=="level4" then checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(false) end
end
function _update() update_third() end
function _draw() draw_third() end
