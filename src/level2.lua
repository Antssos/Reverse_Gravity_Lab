-- Prototype geometry; replace the drawing helpers when lab artwork arrives.
lab={width=192,height=256,target=100,capacity=20,seconds=180,
 player_g=0.36,battery_g=0.025,interval=18,
 -- Walking route: L ledge -> grey -> moving yellow -> lift landing -> upper ledges.
 -- Each upward step is 16-20 pixels, below the 22.2-pixel jump apex.
 platforms={{x=32,y=208,w=104,h=48},{x=136,y=192,w=32,h=64},
 {x=72,y=174,w=44,h=4},{x=152,y=134,w=8,h=5},
 {x=112,y=54,w=40,h=4},{x=8,y=16,w=64,h=4},
 {x=80,y=36,w=24,h=4}},
 walls={{x=6,y=16,w=2,h=240},{x=184,y=16,w=2,h=240}},
 -- Each horizontal nozzle is aligned to the robot's body on its own L ledge.
 ports={{x=12,y=198,dir=1},{x=180,y=182,dir=-1}},
 device={x=130,y=42,w=8,h=10},pod={x=10,y=22,w=24,h=28}}

function start_lab()
 state="lab" tutorial=nil stage=2 frame=0 lab_time=0 gravity=1
 has_device=false flips=5 flip_cooldown=0
 reverse_before=false jump_before=false interact_before=false p_before=stat(28,19)
 charge=0 deposited=0 batteries={} sparks={} next_port=1
 death_line=nil lab_hint="collect 1 cell / f: lift"
 player={x=64,y=192,w=16,h=16,vx=0,vy=0,grounded=true,
 tread=0,jump_age=0,land_age=0}
 lab.lift={x=160,y=134,w=24,h=5}
 lift_dir=0 lift_wait=0
 lab.mover={x=96,y=154,w=24,h=3}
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
 add(out,lab.lift) add(out,lab.mover)
 return out
end

function lab_transport()
 local m=lab.mover local old=m.x
 local rider=player.grounded and touch(player,m)
 m.x=96+flr(28*(1+sin(frame/180))/2)
 if rider then player.x+=m.x-old end
 local l=lab.lift
 if lift_wait>0 then lift_wait-=1
  if lift_wait==0 then lift_dir=1 end
 end
 if lift_dir!=0 then
  local old_y=l.y
  l.y=mid(72,l.y+lift_dir*2,134)
  if player.grounded and touch(player,{x=l.x,y=old_y,w=l.w,h=l.h}) then
   player.y+=l.y-old_y player.vy=0
  end
  if l.y==72 then lift_dir=0 lift_wait=360 end
  if l.y==134 then lift_dir=0 end
 end
end

function lab_use_lift()
 local l=lab.lift
 if not player.grounded or not touch(player,l) or lift_dir!=0 then return false end
 if l.y==134 then
  if charge==0 and deposited<lab.target then lab_hint="lift needs 1 cell" return true end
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
 local b={x=port.x-t.w/2,y=port.y-t.h/2,w=t.w,h=t.h,
 vx=port.dir*3.2,vy=0,value=t.value}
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
 lab_transport()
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
 rectfill(80,0,183,15,0)
 for b in all(lab_solids()) do
  rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,5)
  line(b.x,b.y,b.x+b.w-1,b.y,6)
 end
 local l=lab.lift local m=lab.mover
 rectfill(l.x,l.y,l.x+l.w-1,l.y+l.h-1,13)
 rectfill(m.x,m.y,m.x+m.w-1,m.y+m.h-1,9)
 line(172,72,172,134,5)
 if not has_device then
  local d=lab.device
  rectfill(d.x,d.y,d.x+d.w-1,d.y+d.h-1,12)
  print("g",d.x+2,d.y+2,0)
 end
 local pod=lab.pod
 rect(pod.x,pod.y,pod.x+pod.w,pod.y+pod.h,10)
 print("f",pod.x+9,pod.y+12,11)
 print(deposited.."/"..lab.target,pod.x,pod.y+pod.h+4,10)
 for side=1,2 do local port=lab.ports[side]
  rectfill(port.x-3,port.y-4,port.x+3,port.y+4,9)
 end
 for b in all(batteries) do rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,9) end
 for p in all(sparks) do pset(p.x,p.y,p.c) end
 lab_robot() camera() rectfill(0,0,127,23,0) draw_charge()
 local seconds=max(0,ceil(lab.seconds-lab_time/30))
 print(seconds.."s",98,3,seconds<=10 and 8 or 7)
 print((gravity<0 and "up" or "down").." w:"..(has_device and flips or "--"),3,16,12)
 rectfill(0,119,127,127,0)
 local hint=not has_device and "collect cell / f: lift to g" or lab_hint
 if touch(player,lab.pod) and gravity<0 then hint="f:unload at pod" end
 if charge==lab.capacity then hint="bag full / f at pod" end
 print(hint,3,122,7)
 if brief_page then draw_lab_briefing() end
end
