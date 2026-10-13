-- Prototype geometry; replace the drawing helpers when lab artwork arrives.
lab={width=192,target=100,capacity=20,seconds=180,
 interval=18,lift_travel=28}

function start_lab()
 lab_layout()
 state="lab" tutorial=nil stage=2 frame=0 lab_time=0 gravity=1
 has_device=false flip_cooldown=0
 reverse_before=false jump_before=false interact_before=false p_before=stat(28,19)
 charge=0 deposited=0 batteries={} sparks={} next_port=1
 death_line=nil
 player=new_player(80,lab.platforms[1].y-16)
 lab.lift={x=160,y=lab.lift_bottom,w=24,h=4}
 lift_dir=0 lift_wait=0
 lab.mover={x=56,y=lab.lift_bottom+platform_gap,w=24,h=4}
 lab_refill()
 facing_left=false dialog=nil dialog_queue={} drone=nil
 lab_camera()
 brief_page=1 interact_before=stat(28,9) render_lab_briefing()
end

function lab_layout()
 platform_gap=flr(level.jump^2/(2*level.player_g))
 local top=10 local instrument=top+2*platform_gap
 lab.lift_top=instrument+platform_gap
 lab.lift_bottom=lab.lift_top+lab.lift_travel
 local low=lab.lift_bottom+4*platform_gap
 lab.height=low+21
 lab.platforms={{x=68,y=low,w=32,h=4},{x=8,y=low-platform_gap,w=24,h=4},
 {x=8,y=low-2*platform_gap,w=28,h=4},
 {x=112,y=instrument,w=40,h=4},{x=8,y=top,w=64,h=4},
 {x=52,y=instrument+platform_gap,w=40,h=4},{x=8,y=lab.lift_bottom,w=32,h=4}}
 lab.walls={{x=6,y=10,w=2,h=lab.height-10},{x=184,y=10,w=2,h=lab.height-10}}
 lab.ports={{x=12,y=low,dir=1},{x=180,y=low-platform_gap,dir=-1}}
 lab.device={x=130,y=instrument-12,w=8,h=10}
 lab.pod={x=10,y=top+4,w=24,h=28}
end

function lab_refill()
 for b in all(batteries) do if b.rest then del(batteries,b) end end
 for kind=2,3 do
  local b=spawn_battery(kind,{x=kind==3 and 20 or 32,y=lab.lift_bottom-types[kind].h/2,dir=0})
  b.rest=true
 end
end

function lab_camera()
 cam_x=mid(0,player.x+8-64,lab.width-128)
 cam_y=mid(0,player.y+8-72,lab.height-128)
end

function lab_solids()
 local out={}
 for b in all(lab.walls) do add(out,b) end
 for b in all(lab.platforms) do add(out,b) end
 add(out,lab.lift) add(out,lab.mover)
 return out
end

function lab_transport()
 for m in all({lab.platforms[3],lab.mover}) do
  local old=m.x local rider=player.grounded and touch(player,m)
  local left=m==lab.mover and 56 or 8
  m.x=left+flr((136-left)*(1+sin(frame/360))/2)
  if rider then player.x+=m.x-old end
 end
 local l=lab.lift
 if lift_wait>0 then lift_wait-=1
  if lift_wait==0 then lift_dir=1 end
 end
 if lift_dir!=0 then
  local old_y=l.y
  l.y=mid(lab.lift_top,l.y+lift_dir*2,lab.lift_bottom)
  if player.grounded and touch(player,{x=l.x,y=old_y,w=l.w,h=l.h}) then
   player.y+=l.y-old_y player.vy=0
  end
  if l.y==lab.lift_top then lift_dir=0 lift_wait=360 end
  if l.y==lab.lift_bottom then lift_dir=0 end
 end
end

function lab_use_lift()
 local l=lab.lift
 if not player.grounded or not touch(player,l) or lift_dir!=0 then return false end
 if l.y==lab.lift_bottom then
  if charge==0 and deposited<lab.target then return true end
  if deposited<lab.target then charge-=1 end
  lift_dir=-1
 end
 return true
end

function lab_fail(reason)
 state="lab_dead" lab_reason=reason
 death_line=death_lines[flr(rnd(3))+1] sfx(21,3)
end

function lab_flip()
 if not has_device then return false end
 if flip_cooldown>0 then return false end
 gravity=-gravity flip_cooldown=30 player.grounded=false
 sfx(18,3) return true
end

function lab_move()
 local p=player local old_x=p.x local landed=p.grounded
 player_input(gravity)
 local g=level.player_g*gravity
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
  integrate_y(p,g,dt) p.vy=mid(-8,p.vy,8) p.grounded=false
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
 player_animation(old_x,landed)
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 lab_camera()
 if p.y+p.h>=lab.height then lab_fail("fell out of the lab") end
 if p.y<=0 then lab_fail("fell into the upper abyss") end
end

function lab_fire(kind,side)
 local b=spawn_battery(kind,lab.ports[side])
 sfx(side==1 and 19 or 22,3) return b
end

function lab_batteries()
 local solids=lab_solids() local dt=1/level.substeps
 for b in all(batteries) do
  for i=1,level.substeps do
   local hit=false
   if not b.rest then
    integrate(b,0,level.battery_g*gravity,dt)
    for wall in all(solids) do if touch(b,wall) then hit=true break end end
   end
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
 if charge==0 then return end
 deposited=min(lab.target,deposited+charge) charge=0
 sfx(23,3)
 if deposited>=lab.target then state="lab_clear" end
end

function update_lab()
 local p_down=stat(28,19)
 if state=="lab" and p_down and not p_before then
  brief_page=nil deposited=lab.target charge=0 state="lab_clear"
  sfx(23,3) p_before=true return
 end
 p_before=p_down
 if brief_page then update_lab_briefing() return end
 if state=="lab_dead" then
  if btnp(5) then start_lab() end return
 elseif state=="lab_clear" then
  if btnp(5) then state="third" end return
 end
 lab_time+=1 frame+=1 flip_cooldown=max(0,flip_cooldown-1)
 if frame%300==0 then lab_refill() end
 lab_transport()
 local reverse_down=stat(28,26)
 if reverse_down and not reverse_before then lab_flip() end reverse_before=reverse_down
 lab_move()
 if state!="lab" then return end
 if not has_device and touch(player,lab.device) then
  has_device=true sfx(20,3)
 end
 if frame%lab.interval==1 then
  lab_fire(choose_type(rnd()),next_port) next_port=3-next_port
 end
 lab_batteries()
 step_particles(sparks,0)
 local interact_down=stat(28,9)
 if interact_down and not interact_before then
  if not lab_use_lift() then lab_unload() end
 end
 interact_before=interact_down
 if state=="lab" and lab_time>=lab.seconds*30 then lab_fail("time expired") end
end

function lab_robot()
 local pose=robot_pose()
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 palt(0,false) palt(15,true)
 spr(id,flr(player.x),flr(player.y),2,2,facing_left,gravity<0) palt()
end

function draw_lab()
 camera() pal()
 if state=="lab_dead" then
  cls(0) ui_text("WALL-E",52,30,8)
  ui_text(death_line,64-#death_line*2,49,8)
  print(lab_reason,64-#lab_reason*2,63,6)
  print("x: restart",40,83,7) return
 elseif state=="lab_clear" then
  cls(0) print("lab charged",42,45,10)
  print(deposited.."/"..lab.target,50,60,11)
  print("x: continue",42,80,7) return
 end
 camera(flr(cam_x),flr(cam_y)) cls(1)
 for b in all(lab_solids()) do
  fill_box(b,5)
  line(b.x,b.y,b.x+b.w-1,b.y,6)
  if b==lab.platforms[5] then line(b.x,b.y+b.h-1,b.x+b.w-1,b.y+b.h-1,6) end
 end
 local l=lab.lift local m=lab.mover
 fill_box(l,13) fill_box(m,9) fill_box(lab.platforms[3],9)
 line(172,lab.lift_top,172,lab.lift_bottom,5)
 if not has_device then
  local d=lab.device
  fill_box(d,12)
  print("g",d.x+2,d.y+2,0)
 end
 local pod=lab.pod
 rect(pod.x,pod.y,pod.x+pod.w,pod.y+pod.h,10)
 if touch(player,pod) then print("f: unload",pod.x,pod.y+12,11) end
 if touch(player,l) then print("f: lift 1",l.x-20,l.y-8,7) end
 if touch(player,lab.device) then print("w: reverse",lab.device.x-12,lab.device.y-8,7) end
 print(deposited.."/"..lab.target,pod.x,pod.y+pod.h+4,10)
 for side=1,2 do local port=lab.ports[side]
  rectfill(port.x-3,port.y-4,port.x+3,port.y+4,9)
 end
 for b in all(batteries) do fill_box(b,9) end
 for p in all(sparks) do pset(p.x,p.y,p.c) end
 lab_robot() camera() draw_charge()
 local seconds=max(0,ceil(lab.seconds-lab_time/30))
 print(seconds.."s",98,3,seconds<=10 and 8 or 7)
 if brief_page then draw_lab_briefing() end
end
