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
 local edge=tapped and not down or down and not _ENV[field]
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
 key_hint("F","Next",96,118)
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
 rectfill(3,2,right,10,0)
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
 key_hint("F","Restart",44,75)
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
