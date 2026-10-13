pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={target=100,capacity=20,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
 width=192,left=8,right=184,ceiling=16,floor=108,
 speed=3.2,accel=0.8,jump=0,robot_size=16,substeps=4}
level.jump_height=level.robot_size*2
level.jump=sqrt(2*level.player_g*(level.jump_height+0.05))

types={{mass=1,value=1,w=6,h=9},{mass=2,value=2,w=7,h=11},
 {mass=4,value=3,w=8,h=13}}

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
  p.vy=-direction*level.jump p.grounded=false p.jump_age=0 sfx(60,3)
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

function touch(a,b)
 return a.x<=b.x+b.w and a.x+a.w>=b.x
 and a.y<=b.y+b.h and a.y+a.h>=b.y
end

function choose_type(n)
 if n<0.5 then return 1 end
 if n<0.8 then return 2 end
 return 3
end

function integrate(b,ax,ay,dt)
 b.x+=b.vx*dt+ax*dt*dt/2
 b.vx+=ax*dt
 integrate_y(b,ay,dt)
end

function integrate_y(b,ay,dt)
 b.y+=b.vy*dt+ay*dt*dt/2
 b.vy+=ay*dt
end

function fill_box(b,c)
 rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,c)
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

-- Independent third level. Coordinates and collisions use map pixels.
third={width=256,height=192,gap=28,moving_width=32,fixed_width=40,target=200,
 wall=4,left_inset=24,birth_x=24,birth_width=56,birth_wall_x=76,left_floor_width=76,birth_y=146,low_y=164,
 ceiling_width=56,mover_lo=80,mover_hi=154,lower_lo=112,lower_hi=172,upper_mover_y=0,lower_mover_y=122,right_x=216,right_y=48,
 left_drone_y=80,right_drone_x=204,right_drone_lo=0,right_drone_hi=160,
 missile_x=28,missile_y=8}

function start_third(seed)
 local gap=third.gap local fixed=third.fixed_width local moving=third.moving_width
 local birth_y=third.birth_y local low_y=third.low_y
 srand(seed or 31415)
 state="play" stage=3 frame=0 gravity=1 charge=0 deposited=0
 batteries={} bombs={} missiles={} flashes={} radio=nil
 player=new_player(third.birth_x+6,birth_y-level.robot_size) player.immune=0
 jump_before=false flip_before=false f_before=true p_before=false
 flip_cooldown=0 dialog=nil eva=nil missile_active=false missile_next=nil
 slots={{age=0,next=60},{age=0,next=90}}
 for i=1,2 do slots[i].craft=new_quad(i) end
 platforms={{x=third.birth_x,y=birth_y,w=third.birth_width,h=4},
 {x=140,y=low_y,w=third.right_x-140,h=4},
 {x=third.right_x,y=third.right_y,w=fixed,h=4},
 {x=third.left_inset,y=0,w=third.ceiling_width,h=4,ceiling_only=true}}
 movers={{x=third.mover_lo,y=third.upper_mover_y,w=moving,h=4,axis="x",lo=third.mover_lo,hi=third.mover_hi,dir=1,speed=0.5,ceiling_only=true,is_mover=true},
 {x=third.lower_lo,y=third.lower_mover_y,w=moving,h=4,axis="x",lo=third.lower_lo,hi=third.lower_hi,dir=1,is_mover=true},
 {x=third.mover_lo,y=168,w=moving,h=4,axis="y",lo=20,hi=168,dir=-1,speed=0.5,is_mover=true}}
 structures={{x=third.birth_x,y=4,w=4,h=birth_y-4},
 {x=third.birth_wall_x,y=birth_y,w=4,h=188-birth_y},
 {x=136,y=low_y,w=4,h=188-low_y},
 {x=third.right_x,y=third.right_y,w=4,h=low_y+4-third.right_y}}
 walls={{x=0,y=0,w=third.wall,h=third.height},
 {x=third.width-third.wall,y=0,w=third.wall,h=third.height},
 {x=0,y=third.height-third.wall,w=third.left_floor_width,h=third.wall},
 {x=136,y=third.height-third.wall,w=third.width-136,h=third.wall}}
 rebuild_third_solids()
 shredder={x=168,y=low_y-4,w=48,h=4}
 gate={x=228,y=third.right_y-20,w=16,h=20}
 cam_x=0 cam_y=64
 music(0,0,7)
end

function new_quad(i)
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

function overlap(a,b)
 return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end

function third_transport()
 for m in all(movers) do
  local old=m[m.axis] local old_dir=m.dir m.old_y=m.y
  local rider=player.ride==m or (player.grounded and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
   and (gravity==1 and abs(player.y+player.h-m.y)<0.1 or gravity==-1 and abs(player.y-m.y-m.h)<0.1)
  )
  m[m.axis]+=m.dir*(m.speed or 0.6)
  if m[m.axis]>=m.hi then m[m.axis]=m.hi m.dir=-1 end
  if m[m.axis]<=m.lo then m[m.axis]=m.lo m.dir=1 end
  local delta=m[m.axis]-old local blocked=false
  if rider then
   player[m.axis]+=delta
   for s in all(third_solids()) do if s!=m and overlap(player,s) then blocked=true break end end
   if blocked then player[m.axis]-=delta end
  elseif overlap(player,m) then blocked=true end
  if blocked then m[m.axis]=old m.dir=old_dir
  elseif rider then
   player.vy=0
   if player.y<0 or player.y+player.h>third.height then third_fail("crushed out of map") end
  end
 end
end

function third_flip()
 if flip_cooldown>0 then return end
 gravity=-gravity flip_cooldown=30 player.grounded=false sfx(61,3)
end

function third_move()
 local p=player local was=p.grounded local old_x=p.x
 player_input(gravity)
 local solids=third_solids() local dt=1/level.substeps
 for i=1,level.substeps do
  local ox=p.x local oy=p.y
  p.x+=p.vx*dt
  for b in all(solids) do
   if overlap(p,b) then
    if ox+p.w<=b.x then p.x=b.x-p.w p.vx=0
    elseif ox>=b.x+b.w then p.x=b.x+b.w p.vx=0 end
   end
  end
  integrate_y(p,level.player_g*gravity,dt)
  p.vy=mid(-8,p.vy,8) p.grounded=false p.ride=nil local landed=false
  for b in all(solids) do
   if p.x<b.x+b.w and p.x+p.w>b.x then
    if p.vy>=0 and not b.ceiling_only and oy+p.h<=max(b.y,b.old_y or b.y)+0.01 and p.y+p.h>=b.y then
     p.y=b.y-p.h p.vy=0 p.grounded=gravity==1
     if p.grounded and not landed then p.ride=b.is_mover and b or nil landed=true end
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h-0.01 and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=gravity==-1
     if p.grounded and not landed then p.ride=b.is_mover and b or nil landed=true end
    end
   end
  end
 end
 player_animation(old_x,was)
 -- Integer camera coordinates prevent half-pixel scrolling from looking like frame loss.
 cam_x=flr(mid(0,p.x+8-64,128)) cam_y=flr(mid(0,p.y+8-64,64))
 if overlap(p,shredder) then third_fail("shredded") end
 if p.y<0 or p.y+p.h>192 then third_fail("lost in space") end
end

function third_fail(reason)
 if state!="play" then return end
 state="dead" fail_reason=reason music(-1,200) sfx(62,3)
end

function third_hurt()
 if state!="play" or player.immune>0 then return end
 charge-=3
 if charge<0 then third_fail("walle destroyed")
 else player.immune=30 sfx(62,3) end
end

function launch_bomb(c)
 -- The shared battery constructor supplies mass, launch energy and dimensions.
 local b=spawn_battery(1,{x=c.x+c.w/2,y=c.y+c.h+6,dir=c.launch_dir or c.dir})
 del(batteries,b) b.owner=c b.life=360 b.age=0 add(bombs,b)
end

function destroy_craft(c)
 if eva==c then third_fail("eva destroyed") eva=nil return end
 for s in all(slots) do
  if s.craft==c then s.craft=nil s.age=300 end
 end
 add(flashes,{x=c.x,y=c.y,life=12})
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
   -- Direct hit resolution precedes map destruction; no splash damage.
   if touch(player,b) then
    if harm then third_hurt() removed=true
    elseif charge<level.capacity then charge=min(level.capacity,charge+b.value) removed=true sfx(59,3) end
   end
   if harm then
    for c in all(craft_list()) do
     if (c!=b.owner or b.age>6) and touch(b,c) then destroy_craft(c) removed=true break end
    end
   end
   for s in all(solids) do if overlap(b,s) then removed=true break end end
   if b.x<0 or b.x+b.w>third.width or b.y<0 or b.y>third.height or b.life<=0 then removed=true end
   if removed then del(list,b) break end
  end
 end
end

function spawn_missile()
 local x=third.missile_x local y=third.missile_y
 local angle=atan2(player.x+8-x,player.y+8-y)
 add(missiles,{x=x,y=y,w=4,h=4,angle=angle,life=120,age=0})
end

function step_missiles()
 for b in all(missiles) do
  b.age+=1
  local target=atan2(player.x+8-b.x,player.y+8-b.y)
  local delta=(target-b.angle+0.5)%1-0.5
  b.angle+=mid(-1/120,delta,1/120)
  local speed=level.speed*0.9
  local gone=false
  for i=1,level.substeps do
   b.x+=cos(b.angle)*speed/level.substeps b.y+=sin(b.angle)*speed/level.substeps
   if touch(b,player) then third_hurt() gone=true end
   for c in all(craft_list()) do
    if b.age>6 and touch(b,c) then destroy_craft(c) gone=true end
   end
   for s in all(third_solids()) do if overlap(b,s) then gone=true end end
   if gone then break end
  end
  b.life-=1 if gone or b.life<=0 then del(missiles,b) end
 end
end

function third_dialog(lines)
 dialog=lines dialog_line=1
end

function aircraft_update()
 if frame==585 then radio={text="missiles online",life=60,x=170,y=24} end
 if frame==885 then radio={text="eva approaching",life=60,x=78,y=48} end
 for i=1,2 do
  local s=slots[i] local c=s.craft
  if c then
   local axis=c.axis
   c[axis]+=c.dir*0.45
   if c[axis]<c.lo then c[axis]=c.lo c.dir=1 end
   if c[axis]>c.hi then c[axis]=c.hi c.dir=-1 end
   if frame>=s.next then launch_bomb(c) s.next=frame+60 end
  else
   s.age-=1
   if s.age<=0 then s.craft=new_quad(i) s.next=frame+60 end
  end
 end
 if frame==600 then
  missile_active=true missile_next=frame+150
  third_dialog({"missile launcher online","warning: keep moving"})
 end
 if missile_active and frame>=missile_next then spawn_missile() missile_next=frame+150 end
 if frame==900 then
  eva={x=78,y=60,w=10,h=6,dir=1,next=frame+30,route="patrol"}
  third_dialog({"eva: batteries incoming","collect 20. f: deliver","200 opens the high gate"})
 end
 if eva then eva_update() end
 for c in all(craft_list()) do if c!=eva and touch(c,player) then third_hurt() end end
end

function eva_step(tx,ty)
 local c=eva local dx=tx-c.x local dy=ty-c.y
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
 local c=eva local target_y=gravity==1 and 60 or 176
 local crossing=false
 for m in all(movers) do
  if m.axis=="x" and c.y<m.y+m.h and c.y+c.h>m.y then crossing=true end
 end
 if crossing then target_y=c.transit_y or target_y else c.transit_y=target_y end
 -- x=82 is a real open corridor; no teleport or collision exemption.
 if abs(c.y-target_y)>1.3 then
  if abs(c.x-82)>1.3 and c.route!="transit" then
   if eva_step(82,c.y) then c.route="transit" end
  else c.route="transit" eva_step(82,target_y) end
 else
  c.route="patrol"
  eva_step(c.dir==1 and 146 or 78,target_y)
  if c.x>=145 then c.dir=-1 end if c.x<=79 then c.dir=1 end
 end
 if frame>=c.next then
  local kind=choose_type(rnd())
  spawn_battery(kind,{x=c.x+c.w/2,y=c.y+(gravity==1 and c.h+8 or -1),dir=c.dir})
  c.next=frame+30
 end
end

function near(b)
 return abs(player.x+8-b.x-b.w/2)<26 and abs(player.y+8-b.y-b.h/2)<26
end

function third_interact()
 if state!="play" then return end
 if near(gate) and player.grounded and charge==20 then
  charge=0 deposited=min(third.target,deposited+20) sfx(63,3)
 elseif near(gate) and player.grounded and deposited>=third.target then
  state="end" bombs={} missiles={} batteries={} music(-1,400)
 end
end

function update_third()
 local f=stat(28,9) local edge=f and not f_before f_before=f
 if btnp(5) then start_third() return end
 if state!="play" then return end
 if dialog then
  if edge then dialog_line+=1 if dialog_line>#dialog then dialog=nil end end
  return
 end
 -- PICO-8 numbers wrap after 32767; keep all absolute fire deadlines coherent.
 if frame==30000 then
  frame=15000
  for s in all(slots) do s.next-=15000 end
  if missile_next then missile_next-=15000 end
  if eva then eva.next-=15000 end
 end
 frame+=1 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
 local w=stat(28,26) if w and not flip_before then third_flip() end flip_before=w
 local p=stat(28,19) if p and not p_before then deposited=third.target end p_before=p
 third_transport() third_move() aircraft_update()
 step_projectiles(batteries,false) step_projectiles(bombs,true) step_missiles()
 -- Damage is always processed before the door interaction in the same frame.
 if edge then third_interact() end
 for b in all(flashes) do b.life-=1 if b.life<=0 then del(flashes,b) end end
end

function draw_third()
 cls(1)
 if state=="end" then cls(0) print("end",58,60,7) return end
 camera(cam_x,cam_y)
 for s in all(platforms) do fill_box(s,5) line(s.x,s.y,s.x+s.w-1,s.y,6) end
 for s in all(walls) do fill_box(s,5) end
 for m in all(movers) do fill_box(m,10) end
 for s in all(structures) do fill_box(s,5) end
 fill_box(shredder,8)
 fill_box(gate,11)
 for b in all(batteries) do fill_box(b,10) end
 for b in all(bombs) do fill_box(b,8) end
 for b in all(missiles) do fill_box(b,8) end
 for c in all(craft_list()) do fill_box(c,c==eva and 11 or 8) end
 if player.immune==0 or frame%4<2 then fill_box(player,9) end
 for s in all(slots) do
  if not s.craft and s.age<=30 then print("!",s==slots[1] and 20 or 228,20,8)
  elseif s.craft and s.next-frame<=15 then print("!",s.craft.x,s.craft.y-6,10) end
 end
 if missile_active and missile_next-frame<=15 then print("missile!",third.missile_x-28,third.missile_y+8,8) end
 if eva and eva.waiting then print("wait",eva.x,eva.y-6,11) end
 if radio then print(radio.text,radio.x,radio.y,7) end
 if near(gate) then
  print(deposited.."/200",gate.x-8,gate.y-14,7)
  print(charge==20 and "f: deliver 20" or deposited>=200 and "f: exit" or "need 20 cells",gate.x-20,gate.y-7,7)
  print("w: reverse",player.x-8,player.y-8,7)
 end
 camera() draw_charge()
 if dialog then rectfill(2,36,125,70,1) print(dialog[dialog_line],6,42,7) print("f: next",6,60,7) end
 if state=="dead" then rectfill(2,45,125,76,1) print(fail_reason,6,52,8) print("x: restart",6,66,7) end
end

function _init() poke(0x5f2d,1) start_third() end
function _update() update_third() end
function _draw() draw_third() end

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

__sfx__
0001080016070120700e0600a06006050030400002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010c001c6601966016650186401464012630106300e6200c6200a61008610006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010500306402d6302a6202861000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001200002e0302e0202703027020290302a0302a0202e0302e020270302702027020290302a0302c0302e0302e0202e02027030270202a0302c0302c0202e0302e0202e0202703027020290302a030310302e030
001200001b2351b2100f2350f2100f2350f2101b2351b2100f2100f2350f2350f2101b2351b2100f2350f21019235192100d2350d2100d2350d21019235192100d2100d2350d2350d21019235192100d2350d210
00120000188630000018a33000001895300000188630000018a3300000188630000018953000001886300000188630000018a33000001895300000188630000018a3300000188630000018953000001886300000
001200002e0202e0202703027020290302a0302a0202e0302e020270302702027020290302a0302c0302e0302c0302a03027030270202a0302c0302c0202e0302e0202e0202703027020290302a0302a0202e030
0012000017235172100b2350b2100b2350b21017235172100b2100b2350b2350b21017235172100b2350b21017235172100b2350b2100b2350b21017235172100b2100b2350b2350b21019235192100d2350d210
001200002e3202e3202e3202e320273302c3302c3202e3302e3202e3202e320313302e3302e3202c3302c3202c3202e3302e3202e3202e3202c3302c3202c320313302e3302e3202e3202e32035330333302e330
001200002e3202e3202e3202e3202e3202c3302c3202e3302e3202e3202e3202e3202e3202e3202c3302e3302e3202e3202e3202e3202e3202c3302e3302e320313302e330313303132031320313203533035320
00120000188630000018a33000001895300000188630000018a3300000188630000018953000001886300000188630000018a33000001895300000188630000018a3300000188630000018953189431895318933
0012000035320353202e3302e32027330273202732027320273202c3302e33031330313202e3302c3302a3302a3202e3302e3202e3202e3202c3302c3202c3202c3202e33031330313202e330353303333033320
001200001886318a2318a3318a231895318a231886318a2318a3318a231886318a231895318a231886318a231886318a2318a3318a231895318a231886318a2318a3318a231886318a231895318a231886318a23
00120000333202e3302e3202e3202e3202e3202e3202c3302c3202c3202e33031330313202e3302e3202e3202e3202e3202e3202e3202e3202c3302c3202e3303133031320313203132031320313203533033330
0012000033320333202e3302e32027330273202732027320273202e3302e32031330313202e3302e3202a3302a3202a3202e3302e3202e3202c3302c3202c320313303132031320313203533035320333302e330
001200002e3202e3202e3202e320273302c3302c3202c3202e3302e3202e3202e3202e3202e3202c3302e3302e3202e3202e3202e3202e3202c3302e3302c3303133031320313203132031320313203533033330
001200001886318a2318a3318a231895318a231886318a2318a3318a231886318a231895318a231886318a231886318a2318a3318a231895318a231886318a2318a3318a231886318a2318953189431895318933
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000243452b345303453734500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00030000140411a031200210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000c251132511a2612125128231000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0008000018340133300c3200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00050000183501c3501f3502434000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__music__
01 08090a43
00 0b0c0a43
00 0d090a43
00 0e0c0f43
00 10091143
00 120c1143
00 13091143
02 140c1543
