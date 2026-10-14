pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function unpack_text(data)
 local parts=split(data,"~",false) data=parts[1]
 for i=2,#parts do
  local p=parts[i] local start=#data-tonum("0x"..sub(p,1,3))+1
  data..=sub(data,start,start+tonum("0x"..sub(p,4,5))-1)..sub(p,6)
 end
 return data
end
function decode_frame(data,dest,size,delta)
 data=unpack_text(data) local pos=0
 if not delta then memset(dest,0,size) end
 for i=1,#data,2 do
  local byte=tonum("0x"..sub(data,i,i+1)) local count=flr(byte/16)+1 local c=byte%16
  for j=1,count do
   local addr=dest+flr(pos/2)
   poke(addr,bxor(peek(addr),shl(c,pos%2*4))) pos+=1
  end
 end
end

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

function crusher_box(h)
 return {x=h.x+1,y=h.y or 113,w=h.w-2,h=h.h or 8}
end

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
 palt(0,false) palt(15,true)
 for x=b.x,b.x+b.w-1,8 do
  local w=min(8,b.x+b.w-x)
  sspr(96,16,w,8,x,b.y,w,8)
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

-- Artwork only: the existing aircraft body hitboxes and flight routes stay authoritative.
function third_explosion(b)
 add(flashes,{x=b.x+b.w/2,y=b.y+b.h/2,life=12})
 burst(b)
end

function third_aircraft(c)
 palt(0,false) palt(15,true)
 if c==eva then
  sspr(96,96,16,24,flr(c.x)-3,flr(c.y)-7,16,24,c.dir<0)
 else
  -- Twice the first-level drone, with non-damaging rotors around its body.
  local size=c.vertical_fire and 1 or 2
  sspr(64,frame%4<2 and 96 or 112,18,12,flr(c.x+c.w/2)-9*size,flr(c.y+c.h/2)-6*size,18*size,12*size,c.dir<0)
 end
 palt()
end

function third_robot()
 local pose=robot_pose()
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 palt(0,false) palt(15,true)
 spr(id,flr(player.x),flr(player.y),2,2,player.vx<0,gravity<0)
 palt()
end

function third_art_world()
 pal(2,133,1) pal(3,134,1)
 palt(0,false) map(0,0,0,0,32,24) palt()
 for b in all(platforms) do industrial_slab(b,false) end
 for b in all(movers) do industrial_slab(b,true) end
 for b in all(structures) do
  fill_box(b,5) rectfill(b.x+1,b.y,b.x+b.w-2,b.y+b.h-1,0)
  for y=b.y+3,b.y+b.h-1,16 do pset(b.x,y,6) end
 end
 for b in all(walls) do fill_box(b,5) end
 draw_crusher({x=shredder.x-1,y=shredder.y,w=shredder.w+2,h=shredder.h})
 palt(0,false)
 if gate then sspr(0,96,24,28,gate.x,gate.y,gate.w,gate.h) end
 palt(15,true)
 for b in all(batteries) do sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
 for b in all(bombs) do
  sspr(112,96,b.w,b.h,b.x,b.y,b.w,b.h)
  if b.age%8<4 then pset(b.x+2,b.y+4,8) end
 end
 palt()
 for f in all(flashes) do
  local r=(12-f.life)/2+1
  circ(f.x,f.y,r,9)
  if f.life>8 then circfill(f.x,f.y,max(1,f.life-8),f.life>10 and 7 or 10) end
 end
 for p in all(sparks) do pset(p.x,p.y,p.life>8 and 7 or p.life>4 and 10 or 9) end
 for c in all(craft_list()) do third_aircraft(c) end
 if state=="capture" and eva then
  for i=1,3 do
   pal(9,8) palt(0,false) palt(15,true)
   spr(0,max(eva.x+12,min(256,280+i*18-scene_age*2)),eva.y+8+(i-1)*8,2,2) palt() pal(9,9)
  end
 end
 if player.immune==0 or frame%4<2 then third_robot() end
end

function warehouse_panel(speaker,text,c,portrait)
 if not warehouse_portraits then decode_frame("fffff0f0f5f5ffffffffb0065706b005f0d005ffffbf19da191f8006b70680050068f05~024116006f7066~0440d3f7519d0191f5006f717065~024194006f737064~02413101a501a10191f3006579057063~02e21200637f037062~02e2517f016101~03225100617f020150017061005009770970~03a093035~13408100607402c702c40070610051075204810751~03a1b300c270c500c270c3~0420d0088~0400a9f301410d~03c094c504~0340b400630087e1830063~03a19~07618500610c81006400~22208~03e0b17302c702c3~12409600600c80006~2580b01410d~18a093~1880970e86~1160974d95~1de1170183026301~02c11~238107018201607162~0300d1411341a103530393~2a00f7018204~03621~31c0c~03419034da143f9006970690058008302630087~02e1550071600069706001607500580c~0320b7~02e1f90a88~02e17100677061~02e09a0889005ffff1f303510d910~0321d5~0321c200657062~0320b15085~0360b153035347035101~03a19~3a80a~03412c0063706c~0280e015101510555035301fd0061706d~02a21f0f005f05068~3e8081f1055109f551~0240b~09a0b~02011~59208",0xc000,2048) warehouse_portraits=true end
 rectfill(0,72,127,127,0) rect(0,72,127,127,c)
 ui_text(speaker,41,78,c)
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(portrait,0,32,32,4,84,32,32) palt() poke(0x5f54,0)
 local y=89
 for row in all(split(text,"\n",false)) do ui_text(row,41,y,7) y+=7 end
end

-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","Damn it, WALLE!\nYou wrecked my lab!",8,64,0},
 {"Dr.Red","Drones! Bomb that\nscrap heap!",8,64,1},
 {"Dr.Red","Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.",8,64,1},
 {"Eva","WALLE! Batteries\nincoming!",12,32,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,32,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,32,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0},
 {"Dr.Red","You came back?\nMeet me in the lab!",8,64,0}}

function warehouse_talk(first,last)
 dialog=warehouse_pages dialog_line=first dialog_last=last f_before=stat(28,9)
end
function warehouse_advance(edge)
 if not dialog then return false end
 if edge then
  dialog_line+=1
  if dialog_line>(dialog_last or #dialog) then
   dialog=nil dialog_last=nil
   if state=="capture" then state="choice" choice_ready=false end
   if state=="summon" then warehouse_enter_boss() end
  end
 end
 return true
end
function warehouse_enter_boss()
 if start_lab then start_lab() brief_page=nil stage=5 end
 state="boss_entry"
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture" scene_age=0 dialog=nil radio=nil bombs={} batteries={}
 del(platforms,exit_floor) gate=nil rebuild_third_solids()
 third_explosion({x=228,y=48,w=24,h=4})
 if not eva then eva={x=206,y=52,w=10,h=6,dir=1} end
 music(-1,300)
end
function warehouse_scene()
 scene_age+=1
 if state=="capture" and not dialog then
  eva.x+=mid(-2,224-eva.x,2) eva.y+=mid(-1,62-eva.y,1)
  cam_x=128 cam_y=0
  if scene_age>=90 then warehouse_talk(6,6) end
 elseif state=="choice" then
  local a=stat(28,4) local d=stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and (a or d) then
   choice_ready=false
   if a then state="normal_end" music(-1,300)
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth(false)
   end
  end
 elseif state=="summon" and scene_age==60 then warehouse_talk(8,8) end
end
function warehouse_overlay()
 if dialog then
  local page=dialog[dialog_line]
  if type(page)=="string" then
   rectfill(0,72,127,127,0) print(page,4,90,7)
  else
   warehouse_panel(page[1],page[2],page[3],page[4])
   if page[5]==1 then
    palt(0,false) palt(15,true)
    sspr(64,96,18,12,86,42,36,24) sspr(112,96,6,9,112,58,6,9) palt()
   elseif page[5]==2 then spr(112,100,48)
   elseif page[5]==3 and gate then
    print("top right bay",65,40,11) print("20 / trip   200 total",30,52,7)
   end
  end
  print("f: next",96,121,6)
 elseif state=="choice" then
  warehouse_panel("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 elseif state=="boss_entry" then
  camera() cls(0)
  if draw_lab then draw_lab() camera() else
   palt(0,false) map(32,0,-32,-96,24,29) palt()
   industrial_slab({x=38,y=108,w=52,h=4},false)
   palt(0,false) palt(15,true) spr(0,56,92,2,2) palt()
  end
  rectfill(96,0,127,9,0) rectfill(0,35,127,84,0) print("gravity lab",42,45,10)
  print("dr.red awaits",40,61,8) print("boss encounter pending",22,78,6)
 end
end

-- The fourth level opens the reserved warehouse corridors.
function start_fourth(retry)
 local entry=checkpoint
 start_third()
 stage=4 third.target=100 eva=nil dialog=nil radio=nil
 charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
 player.vx=0 player.vy=0 player.grounded=false player.ride=nil
 gate={x=5,y=8,w=18,h=20} del(platforms,exit_floor)
 add(platforms,{x=4,y=0,w=20,h=4,ceiling_only=true})
 walls[3].y=184 walls[3].h=8 walls[3].w=256 del(walls,walls[4])
 slots={{age=0,next=60},{age=0,next=90},{age=0,next=150},{age=0,next=120}}
 for i=1,4 do slots[i].craft=new_quad(i) end
 quad_phase(slots[1].craft,movers[3].clock)
 structures[2].h=22
 add(structures,{x=76,y=168,w=4,h=16})
 break_walls={structures[3],structures[2],structures[#structures]}
 opened=false fog={} scene_age=0 rebuild_third_solids() fourth_route()
 if not retry then warehouse_talk(7,7) end
 cam_x=flr(mid(0,player.x-56,128)) cam_y=flr(mid(0,player.y-56,64))
end
function fourth_quad(i)
 if i==3 then return {x=7,y=4,w=12,h=6,axis="y",lo=4,hi=166,dir=1,speed=0.3,vertical_fire=true} end
 return {x=104,y=94,w=12,h=6,axis="x",lo=96,hi=204,dir=1,speed=0.45}
end
function fourth_route()
 if not opened and player.x<=152 and player.y>=168 then
  opened=true
  for wall in all(break_walls) do third_explosion(wall) del(structures,wall) end
  rebuild_third_solids()
 end
 local cx=flr((player.x+8)/8) local cy=flr((player.y+8)/8)
 for y=max(0,cy-3),min(23,cy+3) do
  for x=max(0,cx-3),min(31,cx+3) do
   if abs(x-cx)+abs(y-cy)<=4 then fog[y*32+x]=true end
  end
 end
end
function fourth_fog()
 for y=flr(cam_y/8),min(23,flr((cam_y+127)/8)) do for x=flr(cam_x/8),min(31,flr((cam_x+127)/8)) do
  if (x<3 or x>=27 or y>=21) and not fog[y*32+x] then
   rectfill(x*8,y*8,x*8+7,y*8+7,0)
  end
 end end
end
function fourth_unload()
 if state!="play" then return end
 if near(gate) and player.grounded and gravity<0 and charge==20 then
  charge=0 deposited+=20 sfx(63,3)
  if deposited>=100 then
   state="summon" scene_age=0 bombs={} batteries={} music(-1,300)
  end
 end
end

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
 {x=140,y=low_y,w=third.right_x-140,h=4},
 {x=third.right_x,y=third.right_y,w=fixed,h=4},
 {x=third.left_inset,y=0,w=third.ceiling_width,h=4,ceiling_only=true},
 {x=third.right_x,y=0,w=fixed,h=4,ceiling_only=true}}
 movers={{x=third.mover_lo,y=third.upper_mover_y,w=moving,h=4,axis="x",lo=third.mover_lo,hi=third.mover_hi,dir=1,speed=1,ceiling_only=true,is_mover=true},
 {x=third.lower_lo,y=third.lower_mover_y,w=moving,h=4,axis="x",lo=third.lower_lo,hi=third.lower_hi,dir=1,speed=1,is_mover=true},
 {x=80,y=168,w=moving,h=4,axis="y",lo=0,hi=168,dir=-1,speed=1,wait=60,hold=60,clock=0,is_mover=true}}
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

function overlap(a,b)
 return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end

function third_transport()
 local start_x=movers[1].x local start_dir=movers[1].dir
 local player_x=player.x local horizontal_blocked=false local horizontal_rider=false
 for m in all(movers) do
  m.old_y=m.y
  if (m.wait or 0)>0 then m.wait-=1 m.clock=((m.clock or 0)+1)%456
  else
  local old=m[m.axis] local old_dir=m.dir m.old_y=m.y
  local rider=player.ride==m or (player.grounded and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
   and (gravity==1 and abs(player.y+player.h-m.y)<0.1 or gravity==-1 and abs(player.y-m.y-m.h)<0.1)
  )
  m[m.axis]+=m.dir*m.speed
  if m[m.axis]>=m.hi then m[m.axis]=m.hi m.dir=-1 end
  if m[m.axis]<=m.lo then m[m.axis]=m.lo m.dir=1 end
  local delta=m[m.axis]-old local blocked=false
  if rider then
   if m.axis=="x" then horizontal_rider=true end
   player[m.axis]+=delta
   if gravity==1 and player.y<0 then blocked=true end
   for s in all(third_solids()) do if s!=m and overlap(player,s) then blocked=true break end end
   if blocked then player[m.axis]-=delta end
  elseif overlap(player,m) then blocked=true end
  if blocked then
   if m.axis=="x" then horizontal_blocked=true end
   m[m.axis]=old m.dir=old_dir
  elseif rider then
   player.vy=0
   if player.y<0 or player.y+player.h>third.height then third_fail("crushed out of map") end
  end
  if not blocked and m.dir!=old_dir then m.wait=m.hold or 0 end
  if not blocked then m.clock=((m.clock or 0)+1)%456 end
  end
 end
 if horizontal_blocked then
  movers[1].x=start_x movers[2].x=start_x
  movers[1].dir=start_dir movers[2].dir=start_dir
  if horizontal_rider then player.x=player_x end
 end
end

function third_flip()
 if flip_cooldown>0 then return end
 gravity=-gravity flip_cooldown=30 player.grounded=false sfx(61,3)
 for b in all(bombs or {}) do b.counter=true end
 return true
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
     p.y=b.y-p.h p.vy=0 p.grounded=p.grounded or gravity==1
     if p.grounded and not landed then p.ride=b.is_mover and b or nil landed=true end
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h-0.01 and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=p.grounded or gravity==-1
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
    sfx(60,3) del(list,b) break
   end
   -- Direct hit resolution precedes map destruction; no splash damage.
   if touch(player,b) then
    if harm then third_hurt() removed=true
    elseif charge<level.capacity then charge=min(level.capacity,charge+b.value) removed=true sfx(59,3) end
   end
   if harm then
    for c in all(craft_list()) do
     if (c!=b.owner or b.age>6) and touch(b,c) then destroy_craft(c,b.counter) removed=true break end
    end
   end
   for s in all(solids) do if overlap(b,s) then removed=true break end end
   if b.x<0 or b.x+b.w>third.width or b.y<0 or b.y>third.height or b.life<=0 then removed=true end
   if removed then
    if harm then third_explosion(b) sfx(60,3) end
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
    if overlap(c,solid) then destroy_craft(c) sfx(60,3) break end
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
 if stage==4 then fourth_unload() return end
 if near(gate) and player.grounded and charge==20 then
  charge=0 deposited=min(third.target,deposited+20) sfx(63,3)
  if deposited>=third.target then warehouse_capture() end
 end
end

function update_third()
 local f=stat(28,9) local edge=f and not f_before f_before=f
 if btnp(5) then if stage>=4 then start_fourth(true) else start_third() end return end
 if warehouse_advance(edge) then return end
 if state=="capture" or state=="choice" or state=="summon" then warehouse_scene() return end
 if state!="play" then return end
 -- PICO-8 numbers wrap after 32767; keep all absolute fire deadlines coherent.
 if frame==30000 then
  frame=15000
  for s in all(slots) do s.next-=15000 end
  if eva then eva.next-=15000 end
 end
 frame+=1 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
 local w=stat(28,26) if w and not flip_before then third_flip() end flip_before=w
 local p=stat(28,19) if p and not p_before then deposited=third.target end p_before=p
 third_transport() third_move()
 if stage==4 then fourth_route() end
 aircraft_update()
 step_projectiles(batteries,false) step_projectiles(bombs,true)
 -- Damage is always processed before the door interaction in the same frame.
 if edge then third_interact() end
 for b in all(flashes) do b.life-=1 if b.life<=0 then del(flashes,b) end end
 step_particles(sparks,0.08)
end

function draw_third()
 camera() pal() cls(0)
 if state=="boss_entry" or state=="normal_end" then warehouse_overlay() return end
 camera(cam_x,cam_y)
 third_art_world()
 if stage==4 then fourth_fog() end
 for s in all(slots) do
  if not s.craft and s.age<=30 then print("!",s==slots[1] and 20 or 228,20,8)
  elseif s.craft and s.next-frame<=15 then print("!",s.craft.x,s.craft.y-6,10) end
 end
 if radio then print(radio.text,radio.x,radio.y,7) end
 if gate and near(gate) then
  print(deposited.."/"..third.target,gate.x-8,gate.y-14,7)
  print(charge==20 and "f: deliver 20" or deposited>=third.target and "f: exit" or "need 20 cells",gate.x-20,gate.y-7,7)
  print("w: reverse",player.x-8,player.y-8,7)
 end
 camera() draw_charge()
 warehouse_overlay()
 if state=="dead" then rectfill(2,45,125,76,1) print(fail_reason,6,52,8) print("x: restart",6,66,7) end
end

function _init()
 poke(0x5f2d,1) start_third()
 if stat(6)=="level4" then checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(false) end
end
function _update() update_third() end
function _draw() draw_third() end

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
ffffffffffffffff5000000522222222222222222222222205000222000000005500005525222222222222222222225555555522222222520000000000000000
ffffff9aaaaaaa9f5000000525555555555555555555555205000555000000005500005525222222222222222222225565555522222222529000000000909000
ff5555900000009f5000000525000000000000000000005205000000000000005050050525222222222222222222225555555522222222520900000009000900
ff555590a000a09f5000000525222222222222222222225205000222000000005050050525222222222222222222225555555522222222520099000990000099
ff555590a000a09f5000000525222222222222222222225205000222000000005050050525222222222222222222225205000222222222520000909000000000
ff00559aaaaaaa9f5000000525222222222222222222225205000222000000005005500525222222222222222222225205000222222222520000090000000000
fffff0040fffffff5000000525222222222222222222225205000222000000000000000000000000000000000000000000000000000000009999999999999999
ffffff040fffffff5000000525222222222222222222225205000222000000005555555555555555555555555555555555555555555555555000000525222222
ff44449999999fff0000000000000000000000000000000000000000000000000000000000000000000000000000000055000055252222220022222222222200
ff4144a0550099ff0000009090000000009090000000009090000000009090000000009000909000000000909000000055000055252222002222222222222222
ff4044aaaaaaa4ff0000090009000000090009000000090009000000090009000000090009000900000009000900000050500505252200222222222222222222
ff4444aaaaaaa4ff0009900000990009900000990009900000990009900000990009900090000099000990000099000950500505252022222222222222222222
ff00559999990fff9090000000009090000000009090000000009090000000009090000000000000909000000000909050500505252222222222222222222222
ff500544000550ff0900000000000900000000000900000000000900000000000900000000000000090000000000090050055005252222222222222222222222
f0505055005500ff9999999999999999999999999999999999999999999999999999999999999999999999999999999950055005255555555555555555555555
ff05550fff5550ff2200222222220022222222520500022222002222500000052222225222002222222200222222225250055005222222222222222222222222
66666666666666666550000566666666666666665555555522222255555555222222225250055005999999992522222222222222222222520500022299999999
aaa0000a5666666665500005aaa0000a555555550000000000222255655555000022225250055005959999992522222222222222222222520500022295999999
aa0000aa5555555565500005aa0000aa655000050550055022002255555555222200225250055005999999992522222222222222222222520500022299999999
a0000aaa5000000065500005a0000aaa655000050550055022220255555555222222025250500505500000052522222222222222222222520500022250000005
55555555500000506550000555555555655000050550055022222252050002222222225250500505500000052522222222222222222222520500022250000005
00000000500000006550000500000000655000050550055022222252050002222222225250500505500000052522222222222222222222520500022250000005
00000050555555556550000500000050655000050550000055555552050005555555555255000055500000052522222222222222222222520500022250000050
00000000500000006550000500000000655000050550000022222222050002222222222255000055500000052522222222222222222222520500022250000500
55555555555555552222222250000500000000000000000000050222222222220000000000000000000000000000000000000000000000002500000000000000
50000000000000052222222250000500055555555555555000050022222222226666666666650000666666666665000066666666666500002522222222222222
50000055550000052222222250000050050000000000005000550000222222225111111111150000511111111115000051111111111500002522222222222222
50005555505500052222222250000005050555550500005055005500022222225111111111150000511111111115000051111111111500002522222222222222
500505555000500522222222500000050505000505009050220000500002222251ddddddd115000051ddddddd115000051ddddddd11500002522222222222222
500500550005500555222222500000050505555505000050222200055005552251d11111d199990051d11111d199990051d11111d19999002520222222222222
505000550555550500522222500000050505000505000050222220000550005251d11111d191110051d11111d191110051d11111d191aaaa2522002222222222
50550006655555050005222250000005050555550500a050222222200500000551d11c11d191110051d11c11d191c10051d11c11d191aaa72522220022222222
505555566000550500000055555555000505000505000050000000520500000551d11111d191110051d11111d191110051d11111d191aaaa0000005200000000
505555505500050522222255655555220505555505000050222222522500000551d11111d191110051d11111d191110051d11111d191aaaa2222225200000000
500550005500500522222255555555220500000005000050222222522250005051ddddddd199990051ddddddd199990051ddddddd19999002222225205555550
50050005555050052222225555555522050000000500005022222252222555005111111111150000511111111115000051111111111500000222225205dddd50
50005505555500052222225205000222050000000500005022222252222000505111111111150000511111111115000051111111111500000222225205d77d50
50000055550000052222025205000222050000000500005022220252222200505111111111150000511111111115000051111111111500000222025295dddd59
50000000000000052200225205000022055555555555555022002252222200505555555555550000555555555555000055555555555500000000225205dddd50
55555555555555550022225205000200000000000000000000222252222200050000000000000000000000000000000000000000000000000022225205deed50
ff66fffffff66ffffff66fff00222222222222002222200500022252000000000000000000000000000000000500022222222205000505525500005505dddd50
f0560fffff056fffff0560ff220022222222002222220000500222520a0700800a0000800a0000800a0000000500020022222222500052525500005505555550
056650fff05660fff056650f22220222222022222220220050022252000700000007000000000000000000000500002222222222255552525050050500555500
09aa90ff0599950f05699650222220022002222220022200500022520aaaaa0000aaa00000000000000000000500022222222222222205525050050500000000
09a790ff09aaa90f09aaaa9022222220022222220222220005552252000700000007000000000000000000000500022222222222222222526666666600000000
09a790ff09a7a90f09a77a902222200220022222200222205000525200070000000000000000000000000000050002222222222222222252aaa0000a00000000
09aa90ff09a7a90f09a7aa9022220222222022222220222500000552080000a0080000a0080000a008000000050005555555555555555552aa0000aa00000000
056650ff09aaa90f09a7aa902200222222220022222200250050055200000000000000000000000000000000050002222222222222222222a0000aaa00000000
f0990fff0599950f09aaaa9025222222222222222222225555555522222222522222225255000055555555555000005050000000000000050500000505500550
fffffffff05660ff09aaaa9025222222222222222222225565555522222222522222225255000055000000005000000050000000000000050000000505500550
ffffffffff990fff0569965025222222222222222222225555555522222222522222225250500505000000505555555550000000000000055555555505500000
fffffffffffffffff056650f25222222222222222222225555555522222222522222225250500505000000005000000050000000000000050000000505500000
ffffffffffffffffff0990ff6666666666666666a66a66a6050002226a66a66a66666666a66a66a6555555555555555550000000000000055555555566666666
ffffffffffffffffffffffffaaa0000aaaa0000a5a66a66a0500022266a66a65aaa0000a5a66a66a0000000000000000500000000000000500000000aaa0000a
ffffffffffffffffffffffffaa0000aaaa0000aa555555550500022255555555aa0000aa555555550550055005500550500000000000000505500550aa0000aa
ffffffffffffffffffffffffa0000aaaa0000aaa500000000500022200000005a0000aaa500000000550055005500550500000000000000505500550a0000aaa
05500550055005500550055005500550055005500550055022500000052222222222225522550000552222222222222522500550052222220500000000999999
05500550055005500550055005500550055005500550055055500000055555552222225522550000552222222222222522500550052222220500022222959999
05500000055000000550000005500000055000000550000000500000050000002222225522505005052222222222222522500550052222220500022222999999
05500000055000000550000005500000055000000550000022500000052222222222225522505005052222222222222522505005052222220500022222500000
a66a66a66a66a66a5050050525222222222222222222225222500000052222222222225222505005052222222222222222505005052222220500022222500000
5a66a66a66a66a655005500525222222222222222222225222500000052222222222225222500550052222222222222222505005052222220500022222500000
55555555555555555005500525555555555555555555555222500000052222222222225222500550052222222222222222550000552222220500002222500000
50000000000000055005500522222222222222222222222222500000052222222222225222500550052222222222222222550000552222220500020022500000
99000000050000000050000005222200050002000055000055222200002222255555550022500550052222222222222222999999992222222222250022222252
99222222050002222250000005220022050000222255000055222222222222256555552255500550055555552222222222959999992222222222250022222252
99222222050002222250000005202222050002222250500505222222222222255555552200500550050000002222222222999999992222222222225022222252
05222222050002222250000005022222050002222250500505222222222222255555552222505005052222222222222222500000052222222222222502222252
05222222050002222250000005222222050002222250500505222222222222220500022222505005052222222222222222500000052222222222222200022252
05222222050002222250000005022222050002222250055005222222222222220500022222505005052222222222222522500000052222222222222250055552
05222222050002222250000005202222050002225550055005555555555555550500055522550000552222222222225022500000052222222222222205500052
05222222050002222250000005220022050000222250055005222222222222220500022222550000552222222222250022500000052222222222222205000005
22500000052222220500000555555500005500005500000000000005555555002222200500000222005005500522220022222255000505220099999999222200
22500000052222222500000565555522225500005522222222222225655555222222200050000222225005500522002200222252500052002295999999222222
22500000052222222250005055555522225050050522222222222225555555222222220050000222225005500520222222002252055550222299999999222222
22500000052222222225550005555522225050050522222222222225555555222222220050000222225050050502222222220252050005222250000005222222
22500000052222222220005005000222225050050522222222222222050002222222220005550222225050050522222222222252050002522250000005222222
22500000052222222222005005000222225005500522222222222222050002222222225050005222225050050502222222222252050002222250000005222222
22500000052222222200005000000022225005500522222222222222050002222222225500000522225500005520222255555552050005555550000005555555
22500000052222220022000500000200225005500522222222222222050002222222225500500522225500005522002222222222050002222250000005222222
0000000000000000000000000500020066666666666666666666666666666666fffffffffffffffffffffffffffffffffffff666666fffffffafffffffffffff
00000000000000000000000005000222a505a505ffffffffffffffffa505a505ffffffffffffffffffffffffffffffffffff66777766fffffff9ffffffffffff
055555500000000005555550050002225a505a50ffffffffffffffff5a505a50f7fffffffffffffff7fffffffffffffffff6777777776ffff0000fffffffffff
050000000bbbbbb000000050050002225555555fffffffffffffffff5555555ff66fffff888fffff66ffffffffffffffff677777777776ff500005ffffffffff
05600000000000000000065005000222555f555fffffffffffffffff555f555ffff66ffe8888ff66fffffffffffffffff67770000007776f508005ffffffffff
05000000000000000000005005000222555f5f5fffffffffffffffff555f5f5ffffff628070826fffffffffffffffffff67707000070776f500005ffffffffff
050002222222222222200050050005555f5f5f5fffffffffffffffff5f5f5f5fffffff2800082ffffffffffffffffffff670ccc00ccc076f509905ffffffffff
050702333333333333207050050002225f5fff5fffffffffffffffff5f5fff5fffffff2288822ffffffffffffffffffff67000000000076ff6666fffffffffff
050b0222222222222220b050222222005f5fff5fffffffffffffffff5f5fff5ffffffff22222ffffffffffffffffffffff670000000076fffff5ffffffffffff
050b0222222222222220b05022222200ff5fff5fffffffffffffffffff5fff5fffffffff222ffffffffffffffffffffffff6700000076fffffffffffffffffff
050b022222222b222220b05022222200ff5fffffffffffffffffffffff5fffffffffffffffffffffffffffffffffffffffff66777766ffffffffffffffffffff
050b02222222bb222220b05022222200fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff655556fffffffffffffffffffff
050b02222222bb222220b05022222200fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff6f6777777776f6fffffffffffffffff
050b0222222bbbbbb220b05022222200fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff6f6777777776f6fffffffffffffffff
050b0222222bbbbb2220b05022222200fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff6f6677777776f6fffffffffffffffff
050b022222bbbbb22220b05022222200ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff6fff67777776fff6ffffffffffffffff
050b02222222bb222220b0500000000000000000000002220000000052222222ffffffffffffffffffffffffffffffff6fff67777776fff6ffffffffffffffff
050b02222222bb222220b0505555555555555500000002222222220052222222ffffffffffffffffffffffffffffffff6fff66777776fff6ffffffffffffffff
050b0222222bb2222220b0505222222222222500000002222222220052222222ffffffffffffffffffffffffffffffff7fff66777776fff7ffffffffffffffff
050b0222222b22222220b0505202222222222500000002222222220052222222ffffffff888ffffffffffffffffffffffffff667776fffffffffffffffffffff
050b022222b222222220b0505220222222222500000002222222220052222222fffffffe8888fffffffffffffffffffffffff666766fffffffffffffffffffff
050b0222222222222220b0505222022222222500000002222222020052222222ffffff2807082fffffffffffffffffffffffff6666ffffffffffffffffffffff
0500022222222222222000505222202222222500000002222200220052222222ffff66280008266fffffffffffffffffffffffccccffffffffffffffffffffff
0560000000000000000006505222220022222500000002220022220052222222f766ff2288822ff667fffffffffffffffffffff7ffffffffffffffffffffffff
0500000000000000000000500222250000000000522222222222250000000200f6fffff22222fffff6ffffffffffffffffffffffffffffffffffffffffffffff
0555bbbbbbbbbbbbbbbb55502022250000000222522222222222250000000022ffffffff222fffffffffffffffffffffffffffffffffffffffffffffffffffff
0000033333333333333000002202250000000222522222222222250000000222ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
0555555555555555555555502220250000000222522222222222250000000222ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
0000000000000000000000002222250000000222522222222222250000000222ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
0000000000000000000000002222250000000222522222222222250000000222ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
0000000000000000000000002222250000000222555555555555550000000222ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
0000000000000000000000002222250000000222000000000000000000000022ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
2223242425269697252324242523242625222424252324232424252696972522222324242526969725232424252324262522242425232422000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c4b4c4c9886999a4d3c3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c4b4c4c4d4e9c9d4d49494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f5e5f5f669e9fa0664a4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
224b73744d4ea2a34d4b73744d4b73a44d2273744d4b734b73744d4ea2a34d22224b73744d4ea2a34d4b73744d4b73a44d2273744d4b7322000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3d3e3f4647a5a6483c3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
492324242526a9aa2523242425232426254924242523242324242526a9aa2549492324242526a9aa25232424252324262549242425232449000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a4bab524d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4bab524d4eacad4d4a4a4bab524d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
224bae56af4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c4bae56af4eb0b14d22224bae56af4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c5e5f5fb2b3b4b5665e5f5f665eb6b7663c5f5f665e5f5e5f5fb2b3b4b5663c3c5e5f5fb2b3b4b5665e5f5f665eb6b7663c5f5f665e5f3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
494b7374b8b9babb4d4b73744d4b73a44d4973744d4b734b7374b8b9babb4d49494b7374b8b9babb4d4b73744d4b73a44d4973744d4b7349000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a3d3e3fbcbdbebf483d3e3f483d3ec3484a3e3f483d3e3d3e3fbcbdbebf484a4a3d3e3fbcbdbebf483d3e3f483d3ec3484a3e3f483d3e4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2223242425269697252324242523242625222424252324232424252696972522222324242526969725232424252324262522242425232422000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c4b4c4c9886999a4d3c3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c4b4c4c4d4e9c9d4d49494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f5e5f5f669e9fa0664a4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
224b73744d4ea2a34d4b73744d4b73a44d2273744d4b734b73744d4ea2a34d22224b73744d4ea2a34d4b73744d4b73a44d2273744d4b7322000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3d3e3f4647a5a6483c3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
492324242526a9aa2523242425232426254924242523242324242526a9aa2549492324242526a9aa25232424252324262549242425232449000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a4b4c4c4d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4b4c4c4d4eacad4d4a4a4b4c4c4d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
224b4c4c4d4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c4b4c4c4d4eb0b14d22224b4c4c4d4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c5e5f5f6263b4b5665e5f5f665eb6b7663c5f5f665e5f5e5f5f6263b4b5663c3c5e5f5f6263b4b5665e5f5f665eb6b7663c5f5f665e5f3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
494b73744d4ebabb4d4b73744d4b73a44d4973744d4b734b73744d4ebabb4d49494b73744d4ebabb4d4b73744d4b73a44d4973744d4b7349000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a3d3e3f487bbebf483d3e3f483d3ec3484a3e3f483d3e3d3e3f487bbebf484a4a3d3e3f487bbebf483d3e3f483d3ec3484a3e3f483d3e4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000222324242526969725232424252324262522242425232422000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000003c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000494b4c4c4d4e9c9dd3e3e4e3e4e3e4e54d494c4c4d4b4c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000004a5e5f5f669e9fa0e6e7f3e7f3e7f3f4664a5f5f665e5f4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000224b73744d4ea2a3d3f5f6f5f6f5f6f74d2273744d4b7322000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
