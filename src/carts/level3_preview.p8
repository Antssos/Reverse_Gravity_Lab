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
level={target=100,capacity=25,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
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
 else player.immune=30 sfx(62,3) end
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

function blast(x,y,r)
 circfill(x,y,r,9) circfill(x,y,r/2,10)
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

-- Artwork only: the existing aircraft body hitboxes and flight routes stay authoritative.
function third_explosion(b,scar)
 add(flashes,{x=b.x+b.w/2,y=b.y+b.h/2,life=12,scar=scar})
 burst(b)
end

function third_aircraft(c)
 palt(0,false) palt(15,true)
 if c==eva then
  for i=1,3 do
   local x=c.x+c.w/2+c.dir*(11+i*2)
   line(x,c.y+i,x+c.dir*(5+frame%3),c.y+i,12)
  end
  sspr(96,96,24,16,flr(c.x+c.w/2)-12,flr(c.y+c.h/2)-8,24,16,c.dir<0)
 else
  sspr(64,frame%4<2 and 96 or 112,18,12,flr(c.x+c.w/2)-9,flr(c.y+c.h/2)-6,18,12,c.dir<0)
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
 fourth_fog()
 for h in all(blades) do draw_crusher(h) end
 for b in all(solid_cache) do industrial_slab(b,b.is_mover) end
 palt(0,false)
 if gate then sspr(0,96,24,28,gate.x,gate.y,gate.w,gate.h) end
 palt(15,true)
 for b in all(batteries) do sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
 for b in all(bombs) do
  sspr(112,112,b.w,b.h,b.x,b.y,b.w,b.h)
  if b.age%8<4 then pset(b.x+2,b.y+4,8) end
 end
 palt()
 for f in all(flashes) do
  if f.life>0 then blast(f.x,f.y,max(1,14-(12-f.life)))
  else palt(0,false) palt(15,true) spr(196,f.x-16,f.y-8,4,2) palt() end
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

function draw_portrait(portrait)
 if not warehouse_portraits then decode_frame("fffff0f0f5f5ffffffffb0065706b005f0d005ffffbf19da191f8006b70680050068f05~024116006f7066~0440d3f7519d0191f5006f717065~024194006f737064~02413101a501a10191f3006579057063~02e21200637f037062~02e2517f016101~03225100617f020150017061005009770970~03a093035~13408100607402c702c40070610051075204810751~03a1b300c270c500c270c3~0420d0088~0400a9f301410d~03c094c504~0340b400630087e1830063~03a19~07618500610c81006400~22208~03e0b17302c702c3~12409600600c80006~2580b01410d~18a093~1880970e86~1160974d95~1de1170183026301~02c11~238107018201607162~0300d1411341a103530393~2a00f7018204~03621~31c0c~03419034da143f9006970690058008302630087~02e1550071600069706001607500580c~0320b7~02e1f90a88~02e17100677061~02e09a0889005ffff1f303510d910~0321d5~0321c200657062~0320b15085~0360b153035347035101~03a19~3a80a~03412c0063706c~0280e015101510555035301fd0061706d~02a21f0f005f05068~3e8081f1055109f551~0240b~09a0b~02011~59208",0xc000,2048) warehouse_portraits=true end
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(portrait==0 and 0 or portrait==64 and 32 or 64,0,32,32,4,84,32,32) palt() poke(0x5f54,0)
end

-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","Damn it, WALLE!\nYou wrecked my lab!",8,96,0},
 {"Dr.Red","Drones! Bomb that\nscrap heap!",8,96,1},
 {"Dr.Red","Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.",8,96,1},
 {"Eva","WALLE! Batteries\nincoming!",12,64,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,64,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,64,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0}}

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
  end
 end
 return true
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture" scene_age=0 dialog=nil radio=nil bombs={} batteries={}
 del(platforms,exit_floor) gate=nil rebuild_third_solids()
 third_explosion({x=228,y=48,w=24,h=4},true)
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
   if a then state="normal_end" music(-1,300)
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth(false)
   end
  end
 end
end
function warehouse_overlay()
 if dialog then
  local page=dialog[dialog_line]
   dialogue_page(page)
   if page[5]==1 then
    palt(0,false) palt(15,true)
    sspr(64,96,18,12,86,42,36,24) sspr(112,112,6,9,112,58,6,9) palt()
   elseif page[5]==2 then spr(112,100,48)
   elseif page[5]==3 and gate then
    print("top right bay",65,40,11) print("25 / trip   200 total",30,52,7)
   end
 elseif state=="choice" then
  draw_speech("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 end
end

-- The fourth level opens the reserved warehouse corridors.
function start_fourth(retry)
 local entry=checkpoint
 start_third()
 stage=4 third.target=100 eva=nil dialog=nil radio=nil
 charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
 player.vx=0 player.vy=0 player.grounded=false player.ride=nil
 walls[5]=nil walls[6]=nil
 gate={x=5,y=8,w=18,h=20} del(platforms,exit_floor)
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
  for wall in all(break_walls) do third_explosion(wall,true) del(structures,wall) end
  rebuild_third_solids()
 end
 local cx,cy=flr((player.x+8)/8),flr((player.y+8)/8)
 for y=max(0,cy-3),min(23,cy+3) do
  for x=max(0,cx-3),min(31,cx+3) do
   if abs(x-cx)+abs(y-cy)<=4 then fog[y*32+x]=true end
  end
 end
end
function fourth_fog()
 if stage==3 then
  rectfill(4,0,23,191,5) rectfill(220,52,251,191,5)
  rectfill(24,150,75,187,5) rectfill(140,168,215,187,5)
  return
 end
 for y=flr(cam_y/8),min(23,flr((cam_y+127)/8)) do for x=flr(cam_x/8),min(31,flr((cam_x+127)/8)) do
  if (x<3 or x>=27 or y>=21 or x<10 and y>18) and not fog[y*32+x] then
   rectfill(x*8,y*8,x*8+7,y*8+7,5)
  end
 end end
end
function fourth_unload() third_interact() end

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

function third_transport()
 local start_x,start_dir=movers[1].x,movers[1].dir
 local player_x,horizontal_blocked,horizontal_rider=player.x,false,false
 for m in all(movers) do
  m.old_y=m.y
  if (m.wait or 0)>0 then m.wait-=1 m.clock=((m.clock or 0)+1)%456
  else
  local old,old_dir=m[m.axis],m.dir
  local rider=player.ride==m or (player.grounded and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
   and (gravity==1 and abs(player.y+player.h-m.y)<0.1 or gravity==-1 and abs(player.y-m.y-m.h)<0.1)
  )
  m[m.axis]+=m.dir*m.speed
  if m[m.axis]>=m.hi then m[m.axis]=m.hi m.dir=-1 end
  if m[m.axis]<=m.lo then m[m.axis]=m.lo m.dir=1 end
  local delta,blocked=m[m.axis]-old,false
  if rider then
   if m.axis=="x" then horizontal_rider=true end
   player[m.axis]+=delta
   if gravity==1 and player.y<4 then blocked=true old_dir=1 end
   for s in all(third_solids()) do if s!=m and overlap(player,s) then blocked=true break end end
   if blocked then player[m.axis]-=delta end
  elseif overlap(player,m) then blocked=true end
  if blocked then
   if m.axis=="x" then horizontal_blocked=true end
   m[m.axis]=old m.dir=old_dir
  elseif rider then
   player.vy=0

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
 local p=player local was,old_x=p.grounded,p.x
 player_input(gravity)
 local solids=third_solids() local dt=1/level.substeps
 for i=1,level.substeps do
  local ox,oy=p.x,p.y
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
 check_blades(blades)
end

function third_fail(reason)
 if state!="play" then return end
 state="dead" fail_reason=reason music(-1,200) sfx(62,3)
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
    if harm then contact_hurt() removed=true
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
  charge=0 deposited=min(third.target,deposited+level.capacity) sfx(63,3)
  if deposited>=third.target then
   if stage==3 then warehouse_capture()
   else state="fourth_end" dialog=nil radio=nil bombs={} batteries={} music(-1) end
  end
 end
end

function update_third()
 local edge=f_pressed("f_before")
 if btnp(5) then if stage>=4 then start_fourth(true) else start_third() end return end
 if stage==3 and key_pressed(19,"p_before") then warehouse_capture() return end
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
 local w=stat(28,26) if w and not flip_before then third_flip() end flip_before=w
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
 if state=="fourth_end" then return end
 if state=="normal_end" then warehouse_overlay() return end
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
ffffffffffffffff6666666650000005222222222222222222222222050002220000111100051111000511110111110101111111011111110111111101111111
ffffff9aaaaaaa9f5555555550000005255555555555555555555552050005555000111100051111500011110111110101111011011111110111111101111111
ff5555900000009f5555555550000005250000000000000000000052050000005000111155511111055511110111101101111101011111110111111101111111
ff555590a000a09f0000000050000005252222222222222222222252050002225000111100011111050011110111111101111101011111110111111101111111
ff555590a000a09f0000000050000005252222222222222222222252050002220555111100101111050011115555555501111110011111110111111105000222
ff00559aaaaaaa9f0000000050000005252222222222222222222252050002225000111100101111050011111111111101111110011111110111111105000222
fffff0040fffffff0000000050000005252222222222222222222252050002220000111101110111050011111111111101111111011111100111111105000555
ffffff040fffffff0000000050000005252222222222222222222252050002220050111101110111050011115555555501111111011111100111111105000222
ff44449999999fff0111111101111111050000550500011105000111050001110500022205000222050011110500500105050511050505159999999925000000
ff4144a0550099ff1011111150111111050005000500011105000111050001110500055505000555050011110005000105005111555051519599999925222222
ff4044aaaaaaa4ff1011111115111111050005000500011105000111050005550500000005000000050011110555005505050511050505159999999925222222
ff4444aaaaaaa4ff1101111151011111050005000500011105000111050001110500022205000222050011115000501105505151555051515000000525222222
ff00559999990fff1110111115101111050000550500011155555511050001110500022205001111050011115000511155555511050505155000000525222222
ff500544000550ff1110111151501111050005000500011165555511050005550500022205001111050011115000555565555551555051515000000525202222
f0505055005500ff1111011115110111050005000500011155555511050001110111111105001111050011110555011155555515050505155000000525220022
ff05550fff5550ff1111011151510111050050000500011155555511050001110111111105001111050011110500011155555551555051515000000525222200
05050515052222220000000000000052050000000522222205000000252222220022222222222200222222520500022205000200550000552522222200222222
55505151055555552222222222222252050002220555555505000222252222222200222222220022222222520500022205000022550000552522220022222222
05050555050000002222222222222252050002220500000005000222252222222222022222202222222222520500022205000222505005052522002222222222
05000111052222222222222222222252050002220522222205000222252222222222200220022222222222520500022205000222505005052520222222222222
05000111050001112222222222222252050002220522222205000222252222222222222002222222222222520500022205000222505005052522222222222222
05000555000000002222222222220252050002220522222205000222252222222222200220022222222222520500022205000222500550052522222222222222
05000111000000002222222222002252050000220111115105000222252222222222022222202222222222520500022205000222500550052555555555555555
0500011109aaaaa92222222200222252050002000111115105000222252222222200222222220022222222520500022205000022500550052222222222222222
10111110101111102222220022222255101111111101111155555522222222521101115111019999110500011105000111050001110500010022222555555500
10111110101111102222222200222255111111111101111165555500002222521101115110119999110000001105000111050001550500052222222565555522
11011101110111012222222222002255555555551110111155555522220022521110115110119999110000001105000111050001110500012222222555555522
111010111110101122222222222202551111111111101111555555222222025211111151011100051109aaaa1105000111050001100500012222222555555522
11101011225000002222222222222252111111111111011105000222222222525555555101110005110505051005000111050001110500012222222205000222
11110111225000002222222222222252555555551111011105000222222222521111111110110005110500501105000111050000110500012222222205000222
11110111555000005555555555555552111111111111101105000555555555521111111110110005110505055505000511050000110500015555555505000555
11101011225000002222222222222222101111111111101105000222222222225555555111010005110550511105000111050001110500012222222205000222
11050001110555005005500522222222111000051110101111101111222222221111000011110055111101111111011111110111111101111111011111110111
55050005115000505005500522222222111000051101110111101111222222221111222211110055001101111111011111110111111101111111011111110111
11050001115000515005500522222222111100051011111011011111222222221111222255550505001011111110111111101111111101111111011111111011
10050001115000515050050522222222111100051011111011011111222222221111222211110505a91011110110111111101111111101111111011111111011
11050001100555015050050522222222111100050111111122222252222222225555222211110505110111110001111111011111111101112222222211111101
11050001110500015050050522222222111100050111111122222252552222221111222255555005101111110011111110111111111101112222222211111110
11555001550500055500005522222222111100051111111155555552005222221111002211115005101111115551111110111111111101115555555511111110
15000501110500015500005522222222111100051111111122222222000522225555220011115005511111110005111101111111111101112222222211111111
ff66fffffff66ffffff66fff00050222111110111111101111111011111110111111110111111111111111110000000555555500111111111111111111111111
f0560fffff056fffff0560ff00050022111110111111101111111011511110111111111011111110111111112222222565555522111111111111111111111111
056650fff05660fff056650f00550000111101111111110111111101111101111111111011111110111111112222222555555522111111111111111111111111
09aa90ff0599950f0569965055005500111101111111110111111101511101111111111111111101111111112222222555555522111111111111111111111111
09a790ff09aaa90f09aaaa9022000050111011111111111025222222151011111111111111111011111111112222222205000222111111111111111511111115
09a790ff09a7a90f09a77a9022220005111011111111111125222222511011111111111011111011111111112222222205000222111111111111111111111115
09aa90ff09a7a90f09a7aa9022222000110111115555555525555555150111111111111011110111011111112222222205000222111111111111111511111115
056650ff09aaa90f09a7aa9022222220110111111111111122222222515111111111110111110111011111112222222205000222111111111111115111111115
f0990fff0599950f09aaaa9011111111111111111111111105000200111111111111111111111111111111111111111511111151555555221111115111111151
fffffffff05660ff09aaaa9011111111111111111111111105000222111111111111111111111115555555551111115111101151655555221111115111111151
ffffffffff990fff0569965011111111111111111111111105000222111111115555555511111115111111115555555511011151555555221111115111111151
fffffffffffffffff056650f11111111111111111111111105000222111111111111111111111115111111101111111111011151555555221111115111111151
ffffffffffffffffff0990ff22222222222222522522222205000222555555551111111111111115111111011111111110111151050002220111115105222222
ffffffffffffffffffffffff22222222222222522522222205000222111111115555555511111115111111015555555510111151050002220111115105222222
ffffffffffffffffffffffff55555555555555522555555505000555111111111111111111111115111110111111111101111151050002221011115105555555
ffffffffffffffffffffffff22222222222222222222222205000222555555551111111111111115111110111111111101111151050002221011115105222222
11111151111122221111222211115005115115011151150115000501150111111501111115011111150505051511111115151011155555052250000005222222
11111151111122001111222211115005115115011151150115000501150111111501111115011111115550515151111151511011156555055550000005555555
11111151111100221111222211115005115115011151150111555500150111111501111115011111150505055555555515151101155555000050000005000000
11111151111122221111222211110505115115011151150111000500150111111501111115011111515550511111111151515101155550052250000005222222
11111151252222221111222211110505115115012222222211000050150111111555555522222252150505051111111115151110110500052250000005222222
11111151252222221111222211110505115115012222222211050005150111111111111122222252515550515555555551515111110500502250000005222222
11111151255555551111222211100055115115015555555511050000150111111111111155555552550505051111111155555555110500502250000005222222
11111151222222221111222211100055115115012222222211050005150111111555555522222222110500011011111111111111110005002250000005222222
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
0000000000000000000000009922220066666666666666666666666666666666ffffffffffffffffffffffff15555555fffff7666fffffffffffffff15555555
00000000000000000000000099222222a505a505ffffffffffffffffa505a505ffffffffffffffffffffffff15655555fffffffff666ffff6666ffff15655555
055555500000000005555550992222225a505a50ffffffffffffffff5a505a50f7fffffffffffffff7ffffff15555555fffffffffffffff677776fff15555555
050000000bbbbbb000000050052222225555555fffffffffffffffff5555555ff66fffff888fffff66ffffff15555555fffffffff666ff67007776ff15555555
05600000000000000000065005222222555f555fffffffffffffffff555f555ffff66ffe8888ff66ffffffff11050001fffff6666677f6700c07776f11050505
05000000000000000000005005222222555f5f5fffffffffffffffff555f5f5ffffff628070826ffffffffff11050001fff66667777766000c70776611555051
050002222222222222200050055555555f5f5f5fffffffffffffffff5f5f5f5fffffff2800082fffffffffff11050001fc666777777757000c00777611050505
050702333333333333207050052222225f5fff5fffffffffffffffff5f5fff5fffffff2288822fffffffffff110500017c667777777757000000777611555051
050b0222222222222220b050222222225f5fff5fffffffffffffffff5f5fff5ffffffff22222ffffffffffff22222222fc677777777757000000777622222222
050b0222222222222220b05025555555ff5fff5fffffffffffffffffff5fff5fffffffff222fffffffffffff55555552fc667777777757000c00777655555552
050b022222222b222220b05025000000ff5fffffffffffffffffffffff5fffffffffffffffffffffffffffff00000052fff66777777766000c70776600000052
050b02222222bb222220b05025222222ffffffffffffffffffffffffffffffffffffffffffffffffffffffff22222252fffff6666777f6700c07776f22222252
050b02222222bb222220b05025222222ffffffffffffffffffffffffffffffffffffffffffffffffffffffff11110111fffffffff666ff67007776ff22222252
050b0222222bbbbbb220b05025222222ffffffffffffffffffffffffffffffffffffffffffffffffffffffff11110111fffffffffffffff677776fff22222252
050b0222222bbbbb2220b05011112222ffffffffffffffffffffffffffffffffffffffffffffffffffffffff11111011fffffffff666ffff6666ffff11111111
050b022222bbbbb22220b05011112222ffffffffffffffffffffffffffffffffffffffffffffffffffffffff11111011fffff7666fffffffffffffff11111111
050b02222222bb222220b0502222222222222222225005502250055050000111ffffffffffffffffffffffff500501115005111150055005ffafffff51111011
050b02222222bb222220b0505555555255555555555005505550055050000111ffffffffffffffffffffffff500501115005111150055005fff9ffff05111011
050b0222222bb2222220b0500000005200000000005005500050055050000111ffffffffffffffffffffffff500501115005111150055005f0000fff05110111
050b0222222b22222220b0502222225222222222225050052250500550000111ffffffff888fffffffffffff505001115050111150500505500005ff05110111
050b022222b222222220b0502222225222222222111111112250500550000111fffffffe8888ffffffffffff505001115050111111110505508005ff51101111
050b0222222222222220b0502222225222222222111111112250500550000111ffffff2807082fffffffffff505001115050111111110505500005ff01101111
0500022222222222222000501501111111111111111111110111111150000111ffff66280008266fffffffff550055555500111111100055509905ff11011111
0560000000000000000006501501111111111111111111110111111150000111f766ff2288822ff667ffffff550011115500111111100055f6666fff11011111
0500000000000000000000505500011155001111555001115555111155551111f6fffff22222fffff6ffffff9999111199991111fffffffffff5ffffffffffff
0555bbbbbbbbbbbbbbbb55505500011155001111000501116555111165551111ffffffff222fffffffffffff9599111195995555ffffffffffffffffffffffff
0000033333333333333000005050011150501111000501115555555555555555ffffffffffffffffffffffff9999111199990111ffffffffffffffffffffffff
0555555555555555555555505050011150501111000501110555111155551111ffffffffffffffffffffffff5000111150000111ffffffffffffffffffffffff
0000000000000000000000005050011150501111555500110500111105001111ffffffffffffffffffffffff5000000550000111ffffffffffffffffffffffff
0000000000000000000000005005011150051111600500010500555505005555ffffffffffffffffffffffff5000000550000111ffffffffffffffffffffffff
0000000000000000000000005005011150051111500050000000111105001111ffffffffffffffffffffffff5000000550000111ffffffffffffffffffffffff
0000000000000000000000005005011150051111550005000000111105001111ffffffffffffffffffffffff5000000550000111ffffffffffffffffffffffff
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
e75a6a2526279e9f26242525262425272623252526242524252526279e9f2623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f3cf3363a08da1a24a4763634a47a38d4a4d63634a4763476363a08da1a24a4d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb9a9c634a4ba4a54a4763634a47634b4a6263634a47634763634a4ba4a54a62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc5d8a424344a6a7433f4242433f4246433e4242433f423f42424344a6a7433e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
e75c6c494a4ba8a94a4748494a47484c4a2348494a47484748494a4ba8a94a23000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f3cb32525356aaab574e4f52574e5e5f574d4f52574e4f4e4f525356aaab574d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb5b75252627acad2624252526242527266225252624252425252639e541dbed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc5d8a674a4bafb04a4763634a47634b4a3e63634a476347ae674a3a7f3c7859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
e75c6c73b24bb3b44a4763634a47634b4a2363634a476347b173b23a7e3d7764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f3cb3242b5b6b7b8433f4242433f7b7c434d4242433f423f4242b5f68b409b69000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb5b7549b9babbbc4a4748494a47484c4a6248494a4748474849b9287d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc608a52bdbebfc3574e4f52574e4f86573e4f52574e4f4e4f52bd2a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
e7966b2526279e9f262425252624252726232525262425242525263a7d357464000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f39d2963a08da1a24a4763634a47a38d4a4d63634a4763476363a0f788375469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb6175634a4ba4a54a4763634a47634b4a6263634a47634763634a3a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc5d8a424344a6a7433f4242433f4246433e4242433f423f4242433a89f57859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
e75c6c494a4ba8a94a4748494a47484c4a2348494a47484748494a3a7d34ef64000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f3cb32525356aaab574e4f52574e5e5f574d4f52574e4f4e4f5253f7883b5469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb5b75e4df38e645e3d325252624252726622525262425242525263a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc5d8a7d7d2e5090979263634a47634b4a3e63634a47634763634a3a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
e75c6c7d7d2d658e979263634a47634b4a2363634a47634763634a3a7d357464000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f3cb3287872b875898684242433f7b7c43f47d6d6f6c947d7d6d6ff788375469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
eb5b757d7d2c7a8c979248494a47484c4aec7d6d7932947d7d6d793a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
fc5d8a83842f518f99914f52574e4f8657fb836e66769585836e663a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
