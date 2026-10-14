pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- Reused player, dialogue and lab geometry snapshot.
function crusher_box(h)
 return {x=h.x+1,y=h.y or 113,w=h.w-2,h=h.h or 8}
end
-- level 1: battery recycling workshop (30 fps)
-- positions use top-left corners; sizes are full lengths.
level={target=50,capacity=25,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
 width=192,left=8,right=184,ceiling=16,floor=108,
 speed=3.2,accel=0.8,jump=0,robot_size=16,substeps=4}
level.jump_height=level.robot_size*2
level.jump=sqrt(2*level.player_g*(level.jump_height+0.05))

types={{mass=1,value=1,w=6,h=9},{mass=2,value=2,w=7,h=11},
 {mass=4,value=3,w=8,h=13}}
-- Read buffered taps as well as held state, so sub-frame F presses are retained.
function key_pressed(key,field)
 local tapped=false
 if key==9 then
  while stat(30) do
   local ch=stat(31) tapped=tapped or ch=="f" or ch=="F"
  end
 end
 local down=stat(28,key)
 local edge=(down or tapped) and not _ENV[field]
 _ENV[field]=down return edge
end
function f_pressed(field) return key_pressed(9,field) end

function overlap(a,b)
 return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end

function contact_hurt()
 if state!="play" and state!="lab" or player.immune>0 then return end
 charge-=10
 if charge<0 then
  if stage==1 then die() elseif stage==2 then lab_fail("walle destroyed") else third_fail("walle destroyed") end
 else player.immune=30 sfx(21,3) end
end
function check_blades(list)
 for h in all(list) do
  if overlap(player,crusher_box(h)) then
   contact_hurt()
   player.y=(h.y>180 or stage==3 and h==shredder or h.y>0 and gravity>0) and h.y-player.h or h.y+(h.h or 8)
   player.vy=player.y<h.y and -level.jump or level.jump player.ride=nil player.grounded=false player.falling_pit=nil
   return true
  end
 end
end

death_lines={"was destroyed.","was chopped up.","was shredded to bits."}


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
 return {x=x,y=y,w=level.robot_size,h=level.robot_size,vx=0,vy=0,grounded=true,tread=0,jump_age=0,land_age=0,immune=0}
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
 add(batteries,b) cell_budget()
 return b
end
function burst(b)
 b.burst_x=b.x+b.w/2 b.burst_y=b.y+b.h/2
 for i=1,6 do
  add(sparks,{x=b.burst_x,y=b.burst_y,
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
function integrate(b,ax,ay,dt)
 b.x+=b.vx*dt+ax*dt*dt/2
 b.vx+=ax*dt
 integrate_y(b,ay,dt)
end
function integrate_y(b,ay,dt)
 b.y+=b.vy*dt+ay*dt*dt/2
 b.vy+=ay*dt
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

-- The final warning is the only first-level story dialogue.
function draw_portrait(portrait)
 local w=portrait==0 and 16 or 32
 palt(0,false) palt(15,true)
 sspr(portrait,portrait==0 and 0 or 96,w,w,4,84,32,32) palt()
end
function draw_speech(speaker,text,c,portrait)
 rectfill(0,72,127,127,0) rect(0,72,127,127,c)
 ui_text(speaker,41,78,c)
 if portrait then draw_portrait(portrait) end
 local y=89
 for row in all(split(text,"\n",false)) do ui_text(row,41,y,7) y+=7 end
end
function dialogue_page(page)
 draw_speech(page[1],page[2],page[3],page[4])
 ui_text("F: Next",96,121,6)
end
function blast(x,y,r)
 circfill(x,y,r,9) circfill(x,y,r/2,10)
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
function draw_crusher(h)
 local b=crusher_box(h)
 local x=b.x+1 local right=b.x+b.w-2 local y=b.y+b.h/2
 local r=b.h/2-1
 rectfill(x-1,b.y,right+1,b.y+b.h-1,0)
 line(x,y-r,right,y-r,5) line(x,y+r,right,y+r,5)
 rectfill(x,y-r+1,right,y+r-1,1)
 for i=0,3 do
  local angle=frame/18+i/4+h.x/96
  if cos(angle)>=0 then
   local row=flr(y+sin(angle)*r)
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
function draw_charge()
 local count=level.capacity/5 local right=4+count*9
 rect(3,2,right,10,7) rectfill(right+1,4,right+2,8,7)
 for i=1,count do
  local x=5+(i-1)*9
  rectfill(x,4,x+6,8,i<=charge/5 and 11 or 5)
 end
end
function draw_death()
 camera() cls(0)
 ui_text("WALL-E",52,35,8)
 ui_text(death_line,64-#death_line*2,54,8)
 ui_text("F: Restart",44,77,7)
end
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
function lab_layout()
 platform_gap=28
 local top=0 local instrument=8+2*platform_gap
 lab.lift_top=instrument+platform_gap
 lab.lift_bottom=lab.lift_top+lab.lift_travel
 local low=lab.lift_bottom+3*platform_gap
 lab.height=low+21
 lab.platforms={{x=70,y=low,w=52,h=4},{x=10,y=low-platform_gap,w=lab.fixed_width,h=4},
 {x=64,y=low-2*platform_gap,w=lab.platform_width,h=4},
 {x=96,y=instrument,w=lab.fixed_width,h=4},{x=8,y=top,w=50,h=8},
 {x=58,y=instrument+platform_gap,w=lab.fixed_width,h=4},{x=10,y=lab.lift_bottom,w=lab.fixed_width,h=4},{x=136,y=top,w=48,h=8}}
 lab.walls={{x=0,y=0,w=8,h=lab.height},{x=184,y=0,w=8,h=lab.height},{x=70,y=low+4,w=52,h=17},{x=70,y=low,w=4,h=21},{x=118,y=low,w=4,h=21,flip=true}}
 lab.ports={{x=14,y=low,dir=1},{x=178,y=low,dir=-1}}
 lab.vertical_top=instrument
 lab.vertical_bottom=lab.platforms[3].y-16
 lab.device={x=94,y=instrument-29,w=8,h=10}
 lab.pod={x=10,y=top+8,w=24,h=28}
end
function lab_camera()
 cam_x=mid(0,player.x+8-64,lab.width-128)
 cam_y=mid(0,player.y+8-72,lab.height-128)
end
function lab_solids()
 local out={}
 for b in all(lab.walls) do add(out,b) end
 for b in all(lab.platforms) do add(out,b) end
 add(out,lab.lift)
 return out
end
function lab_transport()
 for m in all({lab.platforms[3]}) do
  local old,rider=m.x,player.grounded and touch(player,m)
  local left=64
  local right=lab.lift.x-lab.platform_width
  m.x=left+flr((right-left)*(1+sin(frame/360))/2)
  if rider then player.x+=m.x-old end
 end
 local l=lab.lift local old_y=l.y l.old_y=old_y
 l.y=lab.vertical_top+(lab.vertical_bottom-lab.vertical_top)*(1+sin(frame/360))/2
 if player.grounded and touch(player,{x=l.x,y=old_y,w=l.w,h=l.h}) then
  player.y+=l.y-old_y player.vy=0
 end
end
function lab_move()
 if deployed then deployed_move() return end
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
    if p.vy>=0 and oy+p.h<=max(b.y,b.old_y or b.y) and p.y+p.h>=b.y then
     p.y=b.y-p.h p.vy=0 p.grounded=gravity>0
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=gravity<0
    end
   end
  end
 end
 player_animation(old_x,landed)
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 lab_camera()
 check_blades(lab.pits)
end
function lab_robot()
 local pose=robot_pose()
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 palt(0,false) palt(15,true)
 spr(id,flr(player.x),flr(player.y),2,2,facing_left,gravity<0) palt()
end

function explosion_start(y,sound)
 smoke={} debris={}
  for i=1,12 do
   add(smoke,{x=crack_x+rnd(roof_blast_width),y=y+rnd(8),
    vx=rnd(0.5)-0.25,vy=-rnd(0.18),life=160,r=8+rnd(7)})
  end
  sfx(sound or (stage>=3 and 58 or 60),3)
  for i=1,32 do
   add(debris,{x=crack_x+rnd(roof_blast_width),y=y,vx=rnd(5)-2.5,
    vy=rnd(2),life=110,c=i%3==0 and 10 or 5})
  end
end

function draw_explosion(y,t,spacing)
  for p in all(smoke) do
   circfill(p.x,p.y,p.r+(160-p.life)*0.035,p.life>60 and 5 or 1)
  end
  if t<40 then
   local r=max(1,42-t*0.8)
   for x=crack_x+8,crack_x+roof_blast_width-8,spacing do
    blast(x,y,r)
   end
  end
  for p in all(debris) do
   rectfill(p.x,p.y,p.x+3,p.y+4,p.c)
  end
end

-- Mixed-case 3x5 text at the native four-pixel character advance.

-- Shared native materials used by both levels.
function industrial_lamp(x,y)
 for dy=1,22 do
  local w=flr(dy/3)+1
  fillp(0x5a5a) line(x-w,y+dy,x+w,y+dy,3)
 end
 fillp()
 rectfill(x-3,y-2,x+3,y,0)
 line(x-3,y,x+3,y,9) line(x-2,y,x+2,y,10)
end

function industrial_scene(page,height)
 cls(0) palt(0,false)
 map(page*24,0,0,0,24,ceil(height/8))
 if cam_y<0 then
  for y=-432,-144,144 do map(0,0,0,y,24,18) end
 end
 palt()
end

function industrial_slab(b,moving)
 if b.hidden then return end
 palt(0,false)
 if b.w==4 then
  for x=0,3 do sspr(16,16+x,1,1,b.x+(b.flip and 3-x or x),b.y,1,b.h) end
  line(b.x,b.y,b.x+3,b.y,6)
 else
  sspr(16,16,8,4,b.x,b.y,b.w,b.h)
 end
 palt()
 if moving then
  for x=b.x+5,b.x+b.w-5,b.w-10 do
   rectfill(x-1,b.y+4,x+1,b.y+5,5)
   line(x,b.y+6,x,b.y+9+frame%2,12)
   pset(x,b.y+6,7)
  end
 end
end

function industrial_pod(p,inverted)
 palt(0,false)
 sspr(0,96,24,28,p.x,p.y,24,28,false,inverted)
 palt()
end

-- Generated assets; color 0 is transparent.
asset={
 robot_idle0={0,2,2},
 robot_idle1={0,2,2},
 robot_run0={2,2,2},
 robot_run1={4,2,2},
 robot_run2={6,2,2},
 robot_run3={2,2,2},
 robot_rise={12,2,2},
 robot_apex={32,2,2},
 robot_fall={14,2,2},
 robot_land0={8,2,2},
 robot_land1={8,2,2},
 robot_launch={10,2,2},
 robot_invert0={34,2,2},
 robot_invert1={36,2,2},
 robot_invert2={38,2,2},
 robot_invert3={40,2,2},
 floor={64,1,1},
 floor_cap={65,1,1},
 wall={66,1,1},
 ceiling={67,1,1},
 corner={68,1,1},
 underside={69,1,1},
 panel={70,1,1},
 panel_alt={71,1,1},
 seam={72,1,1},
 pipe_h={73,1,1},
 pipe_v={74,1,1},
 pipe_elbow={75,1,1},
 vent={76,1,1},
 lamp_cyan={77,1,1},
 lamp_pink={78,1,1},
 cabinet={79,1,1},
 fan={80,2,2},
 recycle={82,2,2},
 machine={84,2,2},
 column={86,2,2},
 emitter_idle={88,2,2},
 emitter_ready={90,2,2},
 emitter_fire={92,2,2},
 battery_1={112,1,2},
 battery_2={113,1,2},
 battery_3={114,1,2},
 battery_icon={115,1,1},
 power_icon={116,1,1},
 arrow_left={117,1,1},
 arrow_up={118,1,1},
 spark0={119,1,1},
 spark1={120,1,1},
 spark2={121,1,1},
 spark3={122,1,1},
 pickup0={123,1,1},
 pickup1={124,1,1},
 pickup2={125,1,1},
 pickup3={126,1,1},
 pod_locked={144,2,3},
 pod_ready={146,2,3},
 pod_enter={148,2,3},
 pod_charge={150,2,3},
 pod_done={152,2,3},
 loss_large0={154,2,2},
 loss_large1={156,2,2},
 loss_large2={158,2,2},
 loss_large3={186,2,2},
 recycler={192,3,3.5},
 ceiling_break={196,4,2}
}
function draw_asset(name,x,y,flip)
 local a=asset[name]
 local robot=sub(name,1,6)=="robot_"
 local opaque=robot or (a[1]>=64 and a[1]<=86)
 if opaque then palt(0,false) end
 if robot then palt(0,false) palt(15,true) end
 spr(a[1],x,y,a[2],a[3],flip)
 if opaque then palt() end
end

-- Compatible helpers from the 1014 progression snapshot.
function choice_boxes(selected,left,right)
 for i=1,2 do
  local x=10+(i-1)*58 local c=selected==i and 10 or 7
  rect(x,46,x+50,82,c) rect(x+1,47,x+49,81,c)
  local label=i==1 and left or right
  ui_text(label,x+25-#label*2,62,c)
 end
end
function draw_gift(x,y,size)
 rectfill(x,y,x+size,y+size,9) rect(x,y,x+size,y+size,7)
 line(x+size/2,y,x+size/2,y+size,8) line(x,y+size/3,x+size,y+size/3,8)
end
function collect_cell(who,b)
 if level.capacity<=charge or not touch(who,b) then return false end
 charge=min(level.capacity,charge+b.value) del(batteries,b) sfx(stage==3 and 59 or 16,3) return true
end
function cell_budget()
 if not run.bounce then return end
 local total=0
 for b in all(batteries) do total+=b.value end
 while total>25 do local b=batteries[1] total-=b.value del(batteries,b) end
end
function collector_step()
 if not collector or charge>=level.capacity then return end
 local target,nearest=nil,32767
 for b in all(batteries) do
  local dx,dy=b.x+b.w/2-collector.x-3,b.y+b.h/2-collector.y-3
  local distance=fifth_distance(dx,dy)
  if distance<nearest then target=b nearest=distance end
 end
 if not target then return end
 local dx,dy=target.x+target.w/2-collector.x-3,target.y+target.h/2-collector.y-3
 local d=max(1,fifth_distance(dx,dy)) local speed=min(1.6,d)
 collector.x+=dx/d*speed collector.y+=dy/d*speed collect_cell(collector,target)
end
function draw_collector()
 if not collector then return end
 local saved=drone drone={x=collector.x+3,y=collector.y+3}
 pal(8,10) pal(14,9) draw_drone() pal() drone=saved
end

-- Fifth-level adapters use the 1014 run fields and shared collection rules.
function fifth_distance(dx,dy)
 return sqrt((dx/4)^2+(dy/4)^2)*4
end
function fifth_solids()
 return lab_solids()
end

function fifth_support()
 for b in all(fifth_solids()) do
  if player.x<b.x+b.w and player.x+player.w>b.x and
   (abs(player.y+player.h-b.y)<0.2 or abs(player.y-b.y-b.h)<0.2) then return b end
 end
end

function fifth_deploy(edge)
 if deployed then
  local valid=false
  for b in all(fifth_solids()) do if b==deployed then valid=true end end
  if edge or not valid then deployed=nil return end
 elseif edge and run.deploy and player.grounded then
  deployed=fifth_support()
  if deployed then deploy_x=player.x-deployed.x deploy_y=player.y-deployed.y end
 end
end

function deployed_move()
 player.x=deployed.x+deploy_x player.y=deployed.y+deploy_y
 player.vx=0 player.vy=0 player.grounded=true
end

function fifth_flip()
 if flip_cooldown>0 then return false end
 gravity=-gravity flip_cooldown=30
 if not deployed then player.grounded=false end
 for b in all(bombs) do b.counter=true end
 sfx(18,3) return true
end

-- Resolve the same four substeps and reflect in the surface's reference frame.
function fifth_cells()
 local solids=fifth_solids()
 for b in all(batteries) do
  b.life=(b.life or 240)-1
  if not run.bounce and b.life<=0 then burst(b) del(batteries,b)
  else
   for step=1,4 do
    local ox,oy=b.x,b.y local hit=false
    b.x+=b.vx/4
    for s in all(solids) do
     if overlap(b,s) then
      if ox+b.w<=s.x+0.01 then b.x=s.x-b.w
      elseif ox>=s.x+s.w-0.01 then b.x=s.x+s.w
      else b.x=ox+b.w/2<s.x+s.w/2 and s.x-b.w or s.x+s.w end
      if run.bounce then b.vx=2*(s.x-(s.previous_x or s.x))-b.vx else hit=true end
      break
     end
    end
    integrate_y(b,level.battery_g*gravity,0.25)
    for s in all(solids) do
     if overlap(b,s) then
      if oy+b.h<=max(s.y,s.previous_y or s.y)+0.01 then b.y=s.y-b.h
      elseif oy>=min(s.y,s.previous_y or s.y)+s.h-0.01 then b.y=s.y+s.h
      else b.y=oy+b.h/2<s.y+s.h/2 and s.y-b.h or s.y+s.h end
      if run.bounce then b.vy=2*(s.y-(s.previous_y or s.y))-b.vy else hit=true end
      break
     end
    end
    if b.x<8 or b.x+b.w>184 then
     b.x=mid(8,b.x,184-b.w) if run.bounce then b.vx=-b.vx else hit=true end
    end
    if b.y<0 or b.y+b.h>lab.height then
     b.y=mid(0,b.y,lab.height-b.h) if run.bounce then b.vy=-b.vy else hit=true end
    end
    for h in all(lab.pits) do if overlap(b,crusher_box(h)) then hit=true end end
    for bomb in all(bombs) do if overlap(b,bomb) then hit=true end end
    if collect_cell(player,b) then break end
    if hit then burst(b) del(batteries,b) break end
   end
  end
 end
end

function fifth_reward_update(e,a,d,f)
 if not reward_open then
  if not e or run.pending!=4 then return false end
  reward_open=true reward_choice=nil reward_ready=false
  return true
 end
 if not a and not d then reward_ready=true end
 if reward_ready and a!=d then reward_choice=a and 1 or 2 end
 if f and reward_choice then
  run.picked[4]=reward_choice run.pending=nil reward_open=false
  if reward_choice==1 then
   run.half[5]=true
   local damage=boss.max_hp-boss.hp
   boss.max_hp=fifth_config.hp/2 boss.hp=max(0,boss.max_hp-damage)
   if boss.hp==0 then fifth_victory() end
  else
   run.collect=true collector={x=player.x,y=player.y,w=6,h=6}
  end
 end
 return true
end

function fifth_feed()
 if not player.grounded or not touch(player,turret) or charge<=0 then return 0 end
 local n=min(charge,fifth_config.tank-turret.energy)
 if n<=0 then return 0 end
 turret.energy+=n charge-=n sfx(23,3)
 return n
end

-- Portable fourth-to-fifth checkpoint for separate PICO-8 cartridges.
fifth_handoff_id="reverse_gravity_lab_level5_v1"
fifth_seen_names={"intro","delivery","gifts","accident","lab","bridge","fifth_intro","fifth_rescue"}
function fifth_store_open()
 if not fifth_store_ready then cartdata(fifth_handoff_id) fifth_store_ready=true end
end

function fifth_flags(tab,n)
 local bits=0
 for i=1,n do if tab and tab[i] then bits=bor(bits,shl(1,i-1)) end end
 return bits
end
function fifth_unpack_flags(bits,n)
 local tab={}
 for i=1,n do if band(bits,shl(1,i-1))!=0 then tab[i]=true end end
 return tab
end

function fifth_checkpoint_write(entry)
 local r=entry.run
 if not r or not r.done or not r.done[4] then return false end
 fifth_store_open()
 dset(0,0) dset(1,1)
 dset(2,r.capacity or 25) dset(3,mid(0,entry.charge or 0,r.capacity or 25))
 dset(4,entry.gravity or 1)
 dset(5,r.bounce and 1 or 0) dset(6,r.deploy and 1 or 0) dset(7,r.collect and 1 or 0)
 dset(8,fifth_flags(r.done,5)) dset(9,fifth_flags(r.expired,4)) dset(10,fifth_flags(r.half,5))
 for i=1,4 do dset(10+i,r.picked and r.picked[i] or 0) end
 local seen=0
 for i=1,#fifth_seen_names do
  if r.seen and r.seen[fifth_seen_names[i]] then seen=bor(seen,shl(1,i-1)) end
 end
 dset(15,seen) dset(16,fifth_flags(r.seen,16))
 dset(0,5150) return true
end

function fifth_checkpoint_read()
 fifth_store_open()
 if dget(0)!=5150 or dget(1)!=1 then return end
 local capacity=dget(2) local direction=dget(4)
 if capacity!=25 and capacity!=50 or direction!=1 and direction!=-1 then return end
 local r={capacity=capacity,bounce=dget(5)==1,deploy=dget(6)==1,collect=dget(7)==1,
  done=fifth_unpack_flags(dget(8),5),expired=fifth_unpack_flags(dget(9),4),
  half=fifth_unpack_flags(dget(10),5),picked={},seen=fifth_unpack_flags(dget(16),16)}
 for i=1,4 do if dget(10+i)>0 then r.picked[i]=dget(10+i) end end
 for i=1,#fifth_seen_names do
  if band(dget(15),shl(1,i-1))!=0 then r.seen[fifth_seen_names[i]]=true end
 end
 dset(0,0)
 return {run=r,charge=mid(0,dget(3),capacity),gravity=direction}
end

function fifth_handoff(entry,cart_path)
 if not fifth_checkpoint_write(entry) then return false end
 load(cart_path,"","handoff") return true
end

-- Standalone fifth level. All provisional balance values live in one table.
fifth_config={hp=200,tank=50,shot_interval=12,damage=2,
 supply_interval=24,bomb_interval=90,laser_interval=210,laser_warn=45,
 blast_frames=160}

function fifth_default_run(profile)
 local abilities=profile!="half"
 return {done={true,true,true,true},picked={abilities and 2 or 1,abilities and 2 or 1,abilities and 2 or 1},
  expired={},half={[2]=not abilities,[3]=not abilities,[4]=not abilities},seen={},capacity=abilities and 50 or 25,
  bounce=abilities,deploy=abilities,pending=4}
end

-- Integration entry: preserve the caller's run table; snapshot entry inventory.
function start_fifth(entry)
 entry=entry or {}
 run=entry.run or fifth_default_run(entry.profile)
 run.done=run.done or {} run.picked=run.picked or {} run.half=run.half or {}
 run.seen=run.seen or {} run.expired=run.expired or {}
 if run.pending and run.pending!=4 then run.expired[run.pending]=true run.pending=nil end
 if run.done[4] and not run.picked[4] and not run.expired[4] then run.pending=4 end
 fifth_entry={charge=entry.charge or 0,gravity=entry.gravity or 1,x=entry.x or 80,y=entry.y}
 fifth_reset()
end

function fifth_reset()
 stage=5 state="play" frame=0 gravity=fifth_entry.gravity
 lab={width=192,platform_width=32,fixed_width=40,lift_travel=28}
 level.capacity=run.capacity or 25 lab.capacity=level.capacity
 lab_layout() lab.lift={x=150,y=92,w=32,h=4}
 lab.pits={{x=8,y=lab.height-8,w=176,h=8},{x=8,y=0,w=176,h=8}}
 lab.ports={{x=60,y=180,dir=1},{x=132,y=180,dir=-1}}
 pits=lab.pits bombs={} batteries={} sparks={} smoke={} debris={}
 player=new_player(fifth_entry.x,fifth_entry.y or lab.platforms[1].y-16)
 charge=min(level.capacity,fifth_entry.charge) deposited=0
 turret={x=89,y=188,w=24,h=16,energy=0,cooldown=0,beam=0}
 boss={x=82,y=36,w=28,h=24,max_hp=fifth_config.hp/(run.half[5] and 2 or 1),phase=1,hit=0}
 boss.hp=boss.max_hp laser=nil deployed=nil
 collector=run.collect and {x=player.x,y=player.y,w=6,h=6} or nil
 reward_open=false reward_choice=nil jump_before=stat(28,44)
 flip_cooldown=0 facing_left=false death_line=nil
 fifth_keys={} for k in all({4,7,8,9,19,22,26}) do fifth_keys[k]=stat(28,k) end
 next_port=1 supply_clock=0 bomb_clock=0 attack_clock=0
 lab_camera() music(7,1200,7)
 if not run.seen.fifth_intro then fifth_talk("intro") end
end

function fifth_talk(kind)
 fifth_story=kind fifth_page=1
 local pages={
  intro={{"Dr.Red","Back in my lab?\nYou brought a\nscrap heap to war.",8,96},
   {"WALLE","Eva. I'm here.\nI'll shut him down.",10,0},
   {"SYSTEM","Feed the turret: F.\nW reverses gravity.\nE opens your gift.\nWatch the red aim!",11,0}},
  rescue={{"Eva","You came back...\nYou really came back.",12,64},
   {"WALLE","We leave together.\nNo more quotas.",10,0}}
 }
 fifth_pages=pages[kind]
end

function fifth_fail(reason)
 if state!="play" then return end
 state="dead" death_line=reason or "was destroyed."
 deployed=nil reward_open=false sfx(21,3)
end
function third_fail(reason) fifth_fail("was destroyed.") end

function fifth_hurt()
 if state!="play" or player.immune>0 then return end
 charge-=10 player.immune=30 sfx(21,3)
 if charge<0 then fifth_fail() end
end

function fifth_bomb()
 local b={x=boss.x+11,y=boss.y+boss.h,w=6,h=9,vx=0,vy=0,life=240,counter=false}
 add(bombs,b) sfx(19,3)
end

function fifth_projectiles()
 for b in all(bombs) do
  b.life-=1 local removed=false
  for step=1,4 do
   integrate(b,0,level.battery_g*gravity,0.25)
   if b.counter and overlap(b,boss) then
    del(bombs,b) b.value=3 b.life=240 b.counter=nil
    b.x+=(b.w-types[3].w)/2 b.y+=(b.h-types[3].h)/2
    b.w=types[3].w b.h=types[3].h
    add(batteries,b) cell_budget() sfx(16,3) removed=true break
   elseif overlap(player,b) then fifth_hurt() burst(b) del(bombs,b) removed=true break
   else
    for s in all(fifth_solids()) do
     if overlap(b,s) then burst(b) del(bombs,b) removed=true break end
    end
   end
   if removed then break end
  end
  if not removed and (b.life<=0 or b.y<0 or b.y>lab.height) then del(bombs,b) end
 end
end

function fifth_aim_hit(l)
 local px,py=player.x+8-l.x,player.y+8-l.y
 local dot=px*l.dx+py*l.dy
 return dot>=0 and dot<=320 and abs(px*l.dy-py*l.dx)<9
end

function fifth_attacks()
 local t=frame/180
 boss.x=82+cos(t)*38 boss.y=42+sin(t/2)*14
 boss.hit=max(0,boss.hit-1)
 boss.phase=boss.hp<=boss.max_hp/2 and 2 or 1
 bomb_clock+=1 attack_clock+=1
 local interval=boss.phase==2 and 60 or fifth_config.bomb_interval
 if bomb_clock>=interval then bomb_clock=0 fifth_bomb() end
 if not laser and attack_clock>=fifth_config.laser_interval then
  attack_clock=0
  local x,y=boss.x+14,boss.y+12
  local dx,dy=player.x+8-x,player.y+8-y local d=max(1,fifth_distance(dx,dy))
  laser={x=x,y=y,dx=dx/d,dy=dy/d,age=0}
 end
 if laser then
  laser.age+=1
  if laser.age==fifth_config.laser_warn then sfx(20,3) end
  if laser.age>=fifth_config.laser_warn and fifth_aim_hit(laser) then fifth_hurt() end
  if laser.age>=fifth_config.laser_warn+12 then laser=nil end
 end
 if overlap(player,boss) then fifth_hurt() end
end

function fifth_turret()
 turret.beam=max(0,turret.beam-1) turret.cooldown=max(0,turret.cooldown-1)
 if turret.energy<=0 or turret.cooldown>0 then return end
 turret.energy-=1 turret.cooldown=fifth_config.shot_interval turret.beam=4
 boss.hp=max(0,boss.hp-fifth_config.damage) boss.hit=4 sfx(22,3)
 if boss.hp==0 then fifth_victory() end
end

function fifth_victory()
 if state!="play" then return end
 state="boss_pan" deployed=nil laser=nil bombs={}
 boss.hp=0
 blast_cam_x=mid(0,boss.x+14-64,lab.width-128)
 blast_cam_y=mid(0,boss.y+12-60,lab.height-128)
end

function fifth_blast_start()
 state="boss_blast"
 blast_age=0 crack_x=boss.x-12 roof_blast_width=48
 -- Original first-level audio bank: the large explosion is sound 60.
 music(-1) explosion_start(boss.y+12,60)
end

function fifth_key(k)
 local down=stat(28,k) local edge=down and not fifth_keys[k]
 fifth_keys[k]=down return edge
end

function fifth_update()
 local a,d=fifth_key(4),fifth_key(7)
 local e,f,s,w,p=fifth_key(8),fifth_key(9),fifth_key(22),fifth_key(26),fifth_key(19)
 if state=="dead" then if f then fifth_reset() end return end
 if state=="true_end" then if f then start_fifth({profile=stat(6)}) end return end
 if fifth_story then
  if f then
   fifth_page+=1
   if fifth_page>#fifth_pages then
    run.seen["fifth_"..fifth_story]=true
    if fifth_story=="rescue" then
     if run.pending==4 then run.expired[4]=true run.pending=nil end
     run.done[5]=true state="true_end" music(7,1200,7)
     if fifth_on_complete then fifth_on_complete(run) end
    end
    fifth_story=nil jump_before=stat(28,44)
   end
  end
  return
 end
 if state=="boss_pan" then
  cam_x=mid(cam_x-4,blast_cam_x,cam_x+4)
  cam_y=mid(cam_y-4,blast_cam_y,cam_y+4)
  if cam_x==blast_cam_x and cam_y==blast_cam_y then fifth_blast_start() end
  return
 end
 if state=="boss_blast" then
  blast_age+=1 step_particles(smoke,0) step_particles(debris,0.12)
  if blast_age>=fifth_config.blast_frames then state="rescue" fifth_talk("rescue") end
  return
 end
 if fifth_reward_update(e,stat(28,4),stat(28,7),f) then return end
 if p then fifth_victory() return end
 frame+=1
 for b in all(fifth_solids()) do b.previous_x=b.x b.previous_y=b.y end
 lab_transport() fifth_deploy(s)
 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if w then fifth_flip() end
 lab_move() if state!="play" then return end
 if f then fifth_feed() end
 fifth_turret() if state!="play" then return end
 fifth_attacks() if state!="play" then return end
 fifth_projectiles() if state!="play" then return end
 supply_clock+=1
 if supply_clock>=fifth_config.supply_interval then
  supply_clock=0
  local b=spawn_battery(choose_type(rnd()),lab.ports[next_port])
  b.vy=0.2 next_port=3-next_port
 end
 fifth_cells() collector_step() step_particles(sparks,0)
 fifth_deploy(false) lab_camera()
end

function _init()
 poke(0x5f2d,1) srand(515)
 local entry=stat(6)=="handoff" and fifth_checkpoint_read()
 start_fifth(entry or {profile=stat(6)})
end
function _update() fifth_update() end

function fifth_swarm()
 if state=="boss_blast" or state=="rescue" or state=="true_end" then return end
 local old=drone
 camera()
 for i=1,12 do
  local a=i/12+frame/240
  drone={x=boss.x+14+cos(a)*16,y=boss.y+12+sin(a)*12}
  if boss.hit>0 then pal(8,10) end
  draw_drone() pal(8,8)
 end
 drone={x=boss.x+14,y=boss.y+12} draw_drone()
 drone=old camera(flr(cam_x),flr(cam_y))
end

function fifth_cannon_draw()
 local x,y=turret.x,turret.y
 rectfill(x,y+9,x+23,y+15,5) line(x,y+9,x+23,y+9,6)
 circfill(x+12,y+7,7,0) circ(x+12,y+7,7,turret.energy>0 and 10 or 5)
 line(x+12,y+5,x+12,y-5,10) line(x+13,y+5,x+13,y-5,9)
 rectfill(x+3,y+12,x+20,y+13,0)
 rectfill(x+3,y+12,x+3+flr(17*turret.energy/fifth_config.tank),y+13,11)
 if turret.beam>0 then
  line(x+12,y-5,boss.x+14,boss.y+12,10)
  line(x+13,y-5,boss.x+15,boss.y+12,7)
 end
 if player.grounded and touch(player,turret) then
  print(charge>0 and "f: feed turret" or "collect cells",x-17,y-15,7)
 end
end

function fifth_world()
 camera(flr(cam_x),flr(cam_y))
 industrial_scene(1,lab.height)
 for h in all(lab.pits) do draw_crusher(h) end
 circfill(98,40,23,0) circ(98,40,23,9)
 circfill(98,40,16,2) circ(98,40,16,10)
 line(87,40,109,40,9) line(98,29,98,51,9)
 industrial_lamp(86,98) industrial_lamp(160,10)
 fill_box(lab.walls[3],5)
 for b in all(lab.platforms) do industrial_slab(b,b==lab.platforms[3]) end
 for i=4,5 do industrial_slab(lab.walls[i]) end
 industrial_slab(lab.lift,true)
 local pod=lab.pod industrial_pod(pod,true)
 if state=="rescue" then
  palt(0,false) palt(15,true) sspr(64,96,32,32,pod.x-2,pod.y+25,24,24) palt()
 end
 for i=1,2 do
  local port=lab.ports[i]
  draw_asset("emitter_idle",port.x-(i==1 and 13 or 2),port.y-8,i==2)
 end
 fifth_cannon_draw() fifth_swarm()
 if laser then
  local l=laser local live=l.age>=fifth_config.laser_warn
  if live or frame%4<2 then
   line(l.x,l.y,l.x+l.dx*320,l.y+l.dy*320,live and 10 or 8)
   if live then line(l.x+1,l.y,l.x+l.dx*320+1,l.y+l.dy*320,7) end
  end
 end
 palt(0,false) palt(15,true)
 for b in all(batteries) do sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
 for b in all(bombs) do sspr(112,112,6,9,b.x,b.y,6,9) end
 palt()
 for b in all(sparks) do pset(b.x,b.y,b.c) end
 if player.immune==0 or frame%4<2 then lab_robot() end
 camera() draw_collector() camera(flr(cam_x),flr(cam_y))
 if state=="boss_blast" then
  draw_explosion(boss.y+12,blast_age,8)
 end
end

function fifth_full_map()
 local x,y=cam_x,cam_y
 for i=0,3 do
  cam_x=i%2*128 cam_y=flr(i/2)*128
  fifth_world() memcpy(0x8000+i*0x2000,0x6000,0x2000)
 end
 cam_x=x cam_y=y camera() cls(0) palt(0,false)
 local scale=96/lab.height local left=(128-lab.width*scale)/2
 for i=0,3 do
  local sx,sy=i%2*128,flr(i/2)*128
  local w,h=min(128,lab.width-sx),min(128,lab.height-sy)
  poke(0x5f54,0x80+i*0x20)
  sspr(0,0,w,h,left+sx*scale,27+sy*scale,w*scale,h*scale)
 end
 poke(0x5f54,0) palt()
 print("s: exit deployment",25,123,6)
end

function fifth_hud()
 camera()
 rectfill(0,0,127,23,0)
 print("DR.RED",2,0,8) print(boss.hp.."/"..boss.max_hp,91,0,7)
 rect(2,7,125,10,5)
 if boss.hp>0 then rectfill(3,8,3+flr(121*boss.hp/boss.max_hp),9,boss.phase==2 and 9 or 8) end
 camera(0,-12) draw_charge() camera()
 if run.pending==4 then draw_gift(113,14,7+sin(frame/30)) print("e",124,15,7) end
 if not deployed then print("turret "..turret.energy.."/"..fifth_config.tank,2,26,11) end
end

function fifth_draw()
 camera() pal() pal(2,133,1) pal(3,134,1)
 if state=="dead" then draw_death() return end
 if state=="true_end" then
  cls(0) ui_text("TRUE END",48,32,11)
  palt(0,false) palt(15,true) spr(0,35,56,2,2) sspr(64,96,32,32,72,52,24,24) palt()
  ui_text("We leave together.",30,88,7)
  ui_text("F: Play again",38,108,6) return
 end
 if reward_open then
  cls(0) ui_text("YOUR FINAL GIFT",34,20,7)
  choice_boxes(reward_choice,"HALF BOSS HP","COLLECTOR")
  ui_text("A/D: SELECT  F: CHOOSE",20,103,7) return
 end
 if deployed then fifth_full_map() else fifth_world() end
 fifth_hud()
 if fifth_story then dialogue_page(fifth_pages[fifth_page]) end
end
function _draw() fifth_draw() end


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
ffffffffffffffff6666666650000005222222222222222222222222050002225500005525222222222222222222225555555522222222522222222500000000
ffffff9aaaaaaa9f5555555550000005255555555555555555555552050005555500005525222222222222222222225565555522222222522222222590000000
ff5555900000009f5555555550000005250000000000000000000052050000005050050525222222222222222222225555555522222222522222222509000000
ff555590a000a09f0000000050000005252222222222222222222252050002225050050525222222222222222222225555555522222222522222222500990009
ff555590a000a09f0000000050000005252222222222222222222252050002225050050525222222222222222222225205000222222222522222222200009090
ff00559aaaaaaa9f0000000050000005252222222222222222222252050002225005500525222222222222222222225205000222222222522222222200000900
fffff0040fffffff0000000050000005252222222222222222222252050002220000000000000000000000000000000000000000000000000000000099999999
ffffff040fffffff0000000050000005252222222222222222222252050002225555555555555555555555555555555555555555555555555555555555000055
ff44449999999fff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999925000000
ff4144a0550099ff0090900000000090900000000090900000000090009090000000009090000000009090009000000090000000000000909599999925222222
ff4044aaaaaaa4ff0900090000000900090000000900090000000900090009000000090009000000090009000900000009000000000009009999999925222222
ff4444aaaaaaa4ff9000009900099000009900099000009900099000900000990009900000990009900000990099000900990009000990005000000525222222
ff00559999990fff0000000090900000000090900000000090900000000000009090000000009090000000000000909000009090909000005000000525222222
ff500544000550ff0000000009000000000009000000000009000000000000000900000000000900000000000000090000000900090000005000000525202222
f0505055005500ff9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999995000000525220022
ff05550fff5550ff2522222222222222222222222222225205000222550000552222225225222222222222222222225205000222550000555000000525222200
66666666666666660000000000000052050000005555555505000000252222220022222222222200222222520500022205000200550000552522222200222222
aaa0000a566666662222222222222252050002220000000005000222252222222200222222220022222222520500022205000022550000552522220022222222
aa0000aa555555552222222222222252050002220550055005000222252222222222022222202222222222520500022205000222505005052522002222222222
a0000aaa500000002222222222222252050002220550055005000222252222222222200220022222222222520500022205000222505005052520222222222222
55555555500000502222222222222252050002220550055005000222252222222222222002222222222222520500022205000222505005052522222222222222
00000000500000002222222222220252050002220550055005000222252222222222200220022222222222520500022205000222500550052522222222222222
00000050555555552222222222002252050000220550000005000222252222222222022222202222222222520500022205000222500550052555555555555555
00000000500000002222222200222252050002000550000005000222252222222200222222220022222222520500022205000022500550052222222222222222
55555555555555552222220022222255000000000000000055555522222222520000000000000000000000000000000000000000000000000022222555555500
50000000000000052222222200222255055555555555555065555500002222526666666666650000666666666665000066666666666500002222222565555522
50000055550000052222222222002255050000000000005055555522220022525111111111150000511111111115000051111111111500002222222555555522
50005555505500052222222222220255050555550500005055555522222202525111111111150000511111111115000051111111111500002222222555555522
500505555000500522222222222222520505000505009050050002222222225251ddddddd115000051ddddddd115000051ddddddd11500002222222205000222
500500550005500522222222222222520505555505000050050002222222225251d11111d199990051d11111d199990051d11111d19999002222222205000222
505000550555550555555555555555520505000505000050050005555555555251d11111d191110051d11111d191110051d11111d191aaaa5555555505000555
50550006655555052222222222222222050555550500a050050002222222222251d11c11d191110051d11c11d191c10051d11c11d191aaa72222222205000222
505555566000550550055005222222220505000505000050999999992222222251d11111d191110051d11111d191110051d11111d191aaaa5000050000000000
505555505500050550055005222222220505555505000050959999992222222251d11111d191110051d11111d191110051d11111d191aaaa5000050000000000
500550005500500550055005222222220500000005000050999999992222222251ddddddd199990051ddddddd199990051ddddddd19999005000005005555550
50050005555050055050050522222222050000000500005050000005222222225111111111150000511111111115000051111111111500005000000505dddd50
50005505555500055050050522222222050000000500005050000005222222225111111111150000511111111115000051111111111500005000000505d77d50
50000055550000055050050522222222050000000500005050000005552222225111111111150000511111111115000051111111111500005000000595dddd59
50000000000000055500005522222222055555555555555050000050005222225555555555550000555555555555000055555555555500005000000505dddd50
55555555555555555500005522222222000000000000000050000500000522220000000000000000000000000000000000000000000000005000000505deed50
ff66fffffff66ffffff66fff00050222222222220000005555555500000000000000000000000000000000000000000555555500050000050000005205dddd50
f0560fffff056fffff0560ff000500222222222222222255655555220a0700800a0000800a0000800a0000002222222565555522250000052222225205555550
056650fff05660fff056650f00550000222222222222225555555522000700000007000000000000000000002222222555555522225000502222225200555500
09aa90ff0599950f05699650550055000222222222222255555555220aaaaa0000aaa00000000000000000002222222555555522222555000222225200000000
09a790ff09aaa90f09aaaa9022000050000222222222225205000222000700000007000000000000000000002222222205000222222000500222225200000000
09a790ff09a7a90f09a77a9022220005500555222222025205000222000700000000000000000000000000002222222205000222222200500222025200000000
09aa90ff09a7a90f09a7aa9022222000055000522200225205000022080000a0080000a0080000a0080000002222222205000222222200500000225200000000
056650ff09aaa90f09a7aa9022222220050000050022225205000200000000000000000000000000000000002222222205000222222200050022225200000000
f0990fff0599950f09aaaa9022222005000222520500022205000200222222050005055255000055252222222222222222222255555555222222225222222252
fffffffff05660ff09aaaa9022220000500222520500020005000222222222225000525255000055252222222222222222222255655555222222225222222252
ffffffffff990fff0569965022202200500222520500002205000222222222222555525250500505252222222222222222222255555555222222225222222252
fffffffffffffffff056650f20022200500022520500022205000222222222222222055250500505252222222222222222222255555555222222225222222252
ffffffffffffffffff0990ff022222000555225205000222050002222222222222222252666666666666666666666666a66a66a6050002226a66a66a66666666
ffffffffffffffffffffffff200222205000525205000222050002222222222222222252aaa0000aaaa0000aaaa0000a5a66a66a0500022266a66a65aaa0000a
ffffffffffffffffffffffff222022250000055205000555050005555555555555555552aa0000aaaa0000aaaa0000aa555555550500022255555555aa0000aa
ffffffffffffffffffffffff222200250050055205000222050002222222222222222222a0000aaaa0000aaaa0000aaa500000000500022200000005a0000aaa
22222225555555222222222255555555500000505000000000000000000000050500000505500550055005500550055005500550055005502250000005222222
22222225655555222222222200000000500000005000000000000000000000050000000505500550055005500550055005500550055005505550000005555555
22222225555555222222222200000050555555555000000000000000000000055555555505500000055000000550000005500000055000000050000005000000
22222225555555222222222200000000500000005000000000000000000000050000000505500000055000000550000005500000055000002250000005222222
66666666a66a66a66a66a66a55555555555555555000000000000000000000055555555550000005252222222222222222222252050002222250000005222222
aaa0000a5a66a66a66a66a6500000000000000005000000000000000000000050000000050000005252022222222222222220252050002222250000005222222
aa0000aa555555555555555505500550055005505000000000000000000000050550055050000005252200222222222222002252050002222250000005222222
a0000aaa500000000000000505500550055005505000000000000000000000050550055050000005252222002222222200222252050002222250000005222222
22222255225500005522222222222225225005500522222200999999990000000050000005222200005500005522220022500550052222222222222222999999
22222255225500005522222222222225225005500522222222959999992222222250000005220022225500005522222255500550055555552222222222959999
22222255225050050522222222222225225005500522222222999999992222222250000005202222225050050522222200500550050000002222222222999999
22222255225050050522222222222225225050050522222222500000052222222250000005022222225050050522222222505005052222222222222222500000
22222252225050050522222222222222225050050522222222500000052222222250000005222222225050050522222222505005052222222222222222500000
22222252225005500522222222222222225050050522222222500000052222222250000005022222225005500522222222505005052222222222222522500000
22222252225005500522222222222222225500005522222222500000052222222250000005202222555005500555555522550000552222222222225022500000
22222252225005500522222222222222225500005522222222500000052222222250000005220022225005500522222222550000552222222222250022500000
99222222222225002222225222500000052222220500000555555500005500005500000022222005000002220050055005222200222222550005052200999999
99222222222225002222225222500000052222222500000565555522225500005522222222222000500002222250055005220022002222525000520022959999
99222222222222502222225222500000052222222250005055555522225050050522222222222200500002222250055005202222220022520555502222999999
05222222222222250222225222500000052222222225550005555522225050050522222222222200500002222250500505022222222202520500052222500000
05222222222222220002225222500000052222222220005005000222225050050522222222222200055502222250500505222222222222520500025222500000
05222222222222225005555222500000052222222222005005000222225005500522222222222250500052222250500505022222222222520500022222500000
05222222222222220550005222500000052222222200005000000022225005500522222222222255000005222255000055202222555555520500055555500000
05222222222222220500000522500000052222220022000500000200225005500522222222222255005005222255000055220022222222220500022222500000
00000000000000000000000099222200666666666666666666666666666666660000000000000000000000000000000055555555555555555555555555555555
00000000000000000000000099222222a505a505ffffffffffffffffa505a5050000000000006777777600000000000050000000000000000000000000000005
055555500000000005555550992222225a505a50ffffffffffffffff5a505a500000000006777777777777600000000050888888800000000000000000000005
050000000bbbbbb000000050052222225555555fffffffffffffffff5555555f0000000677777777777777776000000050000000000000000000000000000005
05600000000000000000065005222222555f555fffffffffffffffff555f555f0000006777777777777777777600000050000000000000000000000000000005
05000000000000000000005005222222555f5f5fffffffffffffffff555f5f5f0000067777777777777777777760000050000000000000000000000000000005
050002222222222222200050055555555f5f5f5fffffffffffffffff5f5f5f5f0000677777700000000007777776000050000000000000000000000000000005
050702333333333333207050052222225f5fff5fffffffffffffffff5f5fff5f0006777700000000000000007777600050000000000000000000000000000005
050b0222222222222220b050222222005f5fff5fffffffffffffffff5f5fff5f0006770000000000000000660077600050000000000000000000000000000005
050b0222222222222220b05022222200ff5fff5fffffffffffffffffff5fff5f0067700000000000000000005507760050777777777700000000777777777705
050b022222222b222220b05022222200ff5fffffffffffffffffffffff5fffff006700000ccc00000000ccc00000760050055555555000888880055555555005
050b02222222bb222220b05022222200ffffffffffffffffffffffffffffffff00670000c777c000000c777c0000760050055555555088888888855555555005
050b02222222bb222220b05022222200ffffffffffffffffffffffffffffffff00670000ccccc000000ccccc00007600500000600008eeeeeeee880000600005
050b0222222bbbbbb220b05022222200ffffffffffffffffffffffffffffffff00670000c777c000000c777c0000760050000006008888888888888006000005
050b0222222bbbbb2220b05022222200ffffffffffffffffffffffffffffffff006770000ccc00000000ccc00007760050000000608888888888888060000005
050b022222bbbbb22220b05022222200ffffffffffffffffffffffffffffffff0006770000000000000000000077600050000000088888888888888800000005
050b02222222bb222220b05000000000000000000000022200000000522222220006777700000000000000007777600050000000088000066600008800000005
050b02222222bb222220b05055555555555555000000022222222200522222220000677777700000000007777776000050000000088000667660008800000005
050b0222222bb2222220b05052222222222225000000022222222200522222220000067777777777777777777760000050000000088000666660008800000005
050b0222222b22222220b05052022222222225000000022222222200522222220000000677777777777777776000000050000000088000666660008800000005
050b022222b222222220b05052202222222225000000022222222200522222220000000000677777777776000000000050000000008000066600008000000005
050b0222222222222220b05052220222222225000000022222220200522222220000007660677777777776066700000050000000008888888888888000000005
05000222222222222220005052222022222225000000022222002200522222220000007660677777777776066700000050000000000888888888880000000005
05600000000000000000065052222200222225000000022200222200522222220000007660067777777760066700000050000000000088888888800000000005
05000000000000000000005002222500000000005222222222222500000002000000007660067777777760066700000050000000000055555555500000000005
0555bbbbbbbbbbbbbbbb555020222500000002225222222222222500000000220000007660006777777600066700000050000000000055855555500000000005
00000333333333333330000022022500000002225222222222222500000002220000007660006777777600066700000050000000000000000000000000000005
05555555555555555555555022202500000002225222222222222500000002220000000000000677776000000000000050000000000000000000000000000005
00000000000000000000000022222500000002225222222222222500000002220000000000000067760000000000000050000000000000000000000000000005
00000000000000000000000022222500000002225222222222222500000002220000000000000000000000000000000050000000000000000000000888888805
00000000000000000000000022222500000002225555555555555500000002220000000000000000000000000000000050000000000000000000000000000005
00000000000000000000000022222500000002220000000000000000000000220000000000000000000000000000000055555555555555555555555555555555
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
2324252526272523262425252624252726232525262425232324252526279e9f262425252624252726232525262425237d35552526279e9f26242525262425272623252526242524252526279e9f2623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
28292a2a2b2c2a282d292a2a2d292e2c2d282a2a2d292a284d476363a08da1a24a4763634a47a38d4a4d63634a47634d87926663a08da1a24a4763634a47a38d4a4d63634a4763476363a08da1a24a4d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2f3233343536343738393a333b32333c353d343a38393a3d624763634a4ba4a54a4763634a47634b4a6263634a4763627f5485634a4ba4a54a4763634a47634b4a6263634a47634763634a4ba4a54a62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e3f42424344423e433f4242433f4246433e4242433f423e3e3f42424344a6a7433f4242433f4246433e4242433f423edb8991424344a6a7433f4242433f4246433e4242433f423f42424344a6a7433e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234748494a4b48234a4748494a47484c4a2348494a474823234748494a4ba8a94a4748494a47484c4a2348494a4748237d3659494a4ba8a94a4748494a47484c4a2348494a47484748494a4ba8a94a23000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d4e4f5253564f4d574e4f52574e5e5f574d4f52574e4f4d4d4e4f525356aaab574e4f52574e5e5f574d4f52574e4f4d878c65525356aaab574e4f52574e5e5f574d4f52574e4f4e4f525356aaab574d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
622425252627256226242525262425272662252526242562622425252627acad262425252624252726622525262425627f3732252627acad26242525262425272662252526242524252526387a517783000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e4763634a4b633e4a4763634a47634b4a6667634a47633e3e47ae674a4bafb04a4763634a47634b4a3e63634a47633ecf3a8f674a4bafb04a4763634a47634b4a3e63634a476347ae674a41973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234763634a4b63234a4763634a47634b4a6e73744a4763232347b173b24bb3b44a4763634a47634b4a2363634a4763237d365973b24bb3b44a4763634a47634b4a2363634a476347b173b23d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d3f42427576424d433f4242433f7b7c434d427d7e3f424d4d3f4242b5b6b7b8433f4242433f7b7c434d4242433f424d878c6542b5b6b7b8433f4242433f7b7c434d4242433f423f4242b58a60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
624748494a4b48624a4748494a47484c4a6248838447486262474849b9babbbc4a4748494a47484c4a6248494a4748627f373249b9babbbc4a4748494a47484c4a6248494a4748474849b92860372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e4e4f5257854f3e574e4f52574e4f86573e4f87884e4f3e3e4e4f52bdbebfc3574e4f52574e4f86573e4f52574e4f3ed33b8f52bdbebfc3574e4f52574e4f86573e4f52574e4f4e4f52bd2b973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2324252526272523262425252624252726232525262425232324252526279e9f262425252624252726232525262425237e29582526279e9f262425252624252726232525262425242525263d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
898a8b8b8c8d634d8e8a8b8b8f8a90914a4d63928f8a8b894d476363a08da1a24a4763634a47a38d4a4d63634a47634d878e2a63a08da1a24a4763634a47a38d4a4d63634a4763476363a08b60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
939393939495969798939393939393949596979893939393624763634a4ba4a54a4763634a47634b4a6263634a4763627f4532634a4ba4a54a4763634a47634b4a6263634a47634763634a3d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
999a9b9b9c9596979c9a9b9b9c9a9b9d9596979b9c9a9b993e3f42424344a6a7433f4242433f4246433e4242433f423ecf3a8f424344a6a7433f4242433f4246433e4242433f423f424243419c88939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234748494a4b48234a4748494a47484c4a2348494a474823234748494a4ba8a94a4748494a47484c4a2348494a4748237d3659494a4ba8a94a4748494a47484c4a2348494a47484748494a3d6034845c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d4e4f5253564f4d574e4f52574e5e5f574d4f52574e4f4d4d4e4f525356aaab574e4f52574e5e5f574d4f52574e4f4d878c65525356aaab574e4f52574e5e5f574d4f52574e4f4e4f52538b60402e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000622425252627acad262425252624252726622525262425627f37327876397950757425252624252726622525262425242525263d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003e4763634a4bafb04a4763634a47634b4a3e63634a47633ecf3a8f6d969693968f6c63634a47634b4a3e63634a47634763634a41973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000234763634a4bb3b44a4763634a47634b4a2363634a4763237d36596960602c5d596a63634a47634b4a2363634a47634763634a3d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004d3f42427576b7b8433f4242433f7b7c434d4242433f424d878c656960602e5b65684242433f7b7c43612e5b656960602e5b658b60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000624748494a4bbbbc4a4748494a47484c4a6248494a4748627f37326960602d2f326a48494a47484c4a642d2f326960602d2f323d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003e4e4f525785bfc3574e4f52574e4f86573e4f52574e4f3ecf3a8f6e99949a95906b4f52574e4f8657cb9898906f989b98989041973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000002324252526279e9f262425252624252726232525262425230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004d476363a08da1a24a4763634a47a38d4a4d63634a47634d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000624763634a4ba4a5d3e3e4e3e4e3e4e54a6263634a4763620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003e3f42424344a6a7e6e7f3e7f3e7f3f4433e4242433f423e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000234748494a4ba8a9d3f5f6f5f6f5f6f74a2348494a4748230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
00080000096501f6200e6502863007640186200c63024610096501f6200e6502863007640186200c63024610096501f6200e6502863007640186200c630246100000000000000000000000000000000000000000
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
