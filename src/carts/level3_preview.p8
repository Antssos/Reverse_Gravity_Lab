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

death_lines={"was destroyed.","was chopped up.","was shredded to bits."}


function menu_continue(action,ready)
 if f_pressed("interact_before") and ready!=false then action() end
end
function die()
 if state=="dead" then return end
 death_line=death_lines[flr(rnd(3))+1]
 state="dead" player.grounded=false dialog=nil
 music(-1,300)
end

function draw_death()
 camera() cls(0)
 ui_text("WALL-E",52,35,8)
 ui_text(death_line,64-#death_line*2,54,8)
 ui_text("F: Restart",44,77,7)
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

function explosion_start(y)
 smoke={} debris={}
  for i=1,12 do
   add(smoke,{x=crack_x+rnd(roof_blast_width),y=y+rnd(8),
    vx=rnd(0.5)-0.25,vy=-rnd(0.18),life=160,r=8+rnd(7)})
  end
  sfx(stage>=3 and 58 or 60,3)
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

spark_colors=split("9,9,9,9,10,10,10,10,7,7,7,7")
-- Artwork only: the existing aircraft body hitboxes and flight routes stay authoritative.
function third_explosion(b,scar)
 add(flashes,{x=b.x+b.w/2,y=b.y+b.h/2,life=12,scar=scar})
 burst(b)
end

function third_aircraft(c)
 palt(0,false) palt(15,true)
 if c==eva then
  for i=1,3 do
   local x=c.x+c.w/2-c.dir*(11+i*2)
   line(x,c.y+i,x-c.dir*(5+frame%3),c.y+i,12)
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
 industrial_lamp(40,152) industrial_lamp(232,97)
 if stage==4 then fourth_fog() end
 for h in all(blades) do draw_crusher(h) end
 for b in all(solid_cache) do industrial_slab(b,b.is_mover) end
 if stage==3 then fourth_fog() end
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
  if f.life>0 then
   if state=="capture" and not eva then draw_explosion(f.y,160-f.life,8)
   else blast(f.x,f.y,max(1,14-(12-f.life))) end
  else palt(0,false) palt(15,true) spr(196,f.x-16,f.y-8,4,2) palt() end
 end
 for p in all(sparks) do pset(p.x,p.y,spark_colors[p.life]) end
 for c in all(craft_list()) do third_aircraft(c) end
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
 {"Eva","Don't worry,\nI'm on the way.",12,64,0},
 {"Eva","Reverse gravity to\nreturn fire.\nDrone down:\n+5 energy.",12,64,1},
 {"Eva","WALLE! Batteries\nincoming!",12,64,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,64,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,64,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0},
 {"Dr.Red","You dare come back?\nWithout her to gather\nscattered batteries,\nyou stand no chance!",8,96,0},
 {"Dr.Red","You damn thing.\nTry this!",8,96,0}}

function warehouse_talk(first,last)
 dialog=warehouse_pages dialog_line=first dialog_last=last or first f_before=stat(28,9)
end
function warehouse_advance(edge)
 if dialog then
 if edge then
  dialog_line+=1
  if dialog_line>dialog_last then
   dialog=nil
  end
 end
 return true
 end
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture"
 eva=eva or {x=100,y=52,w=10,h=6,dir=1}
 capture_x=(eva.x<cam_x or eva.x+eva.w>cam_x+128) and mid(0,eva.x-59,128) or cam_x
 warehouse_talk(10)
end
function warehouse_scene(edge)
 if state=="capture" then
  cam_x=mid(cam_x-4,capture_x,cam_x+4)
  if cam_x!=capture_x then return end
  if eva then
   if dialog_line!=8 then warehouse_talk(7) return end
   flashes={eva}
   eva.x+=eva.w/2 eva.y+=eva.h/2 eva.life=160
   crack_x=eva.x-24 roof_blast_width=48
   music(-1)
   explosion_start(eva.y+1) eva=nil
   del(platforms,exit_floor) gate=nil rebuild_third_solids()
  else
   local f=flashes[1]
   if f.life==61 and stat(49)>=0 then return end
   f.life-=1 step_particles(smoke,0) step_particles(debris,0.12)
   if f.life==60 then music(7,1500,7) end
   if f.life==0 then
    flashes={{x=236,y=56,life=0,scar=true}}
    state="choice" choice_ready=false choice=nil
   end
  end
 elseif state=="choice" then
  local a,d=stat(28,4),stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and a!=d then choice=a and 1 or 2 end
  if edge and choice then
   if choice==1 then state="normal_end"
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth()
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
    sspr(64,96,18,12,90,96,36,24) sspr(112,112,6,9,118,110,6,9) palt()
   elseif page[5]==2 then spr(112,110,108)
   end
 elseif state=="choice" then
  ui_text("YOUR CHOICE ?",38,24,7)
  rect(10,46,60,82,7) rect(11,47,59,81,7)
  rect(68,46,118,82,7) rect(69,47,117,81,7)
  ui_text("GET OUT",22,62,7) ui_text("RETURN",82,62,7)
  ui_text("Press",2,103,7)
  rect(23,101,29,109,7) ui_text("A",25,103,7)
  rect(31,101,37,109,7) ui_text("D",33,103,7)
  ui_text("to select,",39,103,7)
  rect(80,101,86,109,7) ui_text("F",82,103,7)
  ui_text("to choose",88,103,7)
  if choice then
   local x=choice*58-48
   rect(x,46,x+50,82,10) rect(x+1,47,x+49,81,10)
  end
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 end
end

-- The fourth level opens the reserved warehouse corridors.
function start_fourth(retry)
 local entry=checkpoint entry.x=228 entry.y=32
 start_third()
 stage=4 third.target=100 eva=nil dialog=nil p_before=stat(28,19)
 charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
 player.vx=0 player.vy=0 player.grounded=false player.ride=nil
 walls[5]=nil walls[6]=nil
 gate={x=5,y=8,w=18,h=20} del(platforms,exit_floor)
 walls[3].y=184 walls[3].h=8 walls[3].w=256 del(walls,walls[4])
 slots={{age=0,next=60},{age=0,next=90},{age=0,next=150},{age=0,next=120}}
 for i=1,4 do slots[i].craft=new_quad(i) end
 quad_phase(slots[1].craft,movers[3].clock)
 break_walls={structures[3],structures[2]}
 flashes={{x=236,y=56,life=0,scar=true}}
 opened=false fog={} rebuild_third_solids() fourth_route()
 if not retry then warehouse_talk(8,9) end
 cam_x=flr(mid(0,player.x-56,128)) cam_y=flr(mid(0,player.y-56,64))
end
function fourth_quad(i)
 if i==3 and player.x<24 and player.y<166 then return end
 if i==3 then return {x=7,y=166,w=12,h=6,axis="y",lo=4,hi=166,dir=-1,speed=0.3,vertical_fire=true} end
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
  rectfill(4,4,23,187,5) rectfill(219,52,251,187,5)
  rectfill(24,149,75,187,5) rectfill(140,168,219,187,5)
  return
 end
 for y=flr(cam_y/8),min(23,flr((cam_y+127)/8)) do for x=flr(cam_x/8),min(31,flr((cam_x+127)/8)) do
  if (x<3 or x>=27 or y>=21 or x<10 and y>=18) and not fog[y*32+x] then
   local top=y*8
   if x>=3 and x<10 then top=max(top,150) end
   rectfill(x*8,top,x*8+7,y*8+7,5)
  end
 end end
end
function fourth_unload() third_interact() end

function fourth_complete()
 state="fourth_end" deposited=third.target charge=0 dialog=nil bombs={} batteries={} music(-1)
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
 batteries={} bombs={} flashes={} sparks={}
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
 exit_floor=platforms[3] warehouse_talk(3,4)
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
 local start_x,start_dir,player_x,horizontal_blocked,horizontal_rider=movers[1].x,movers[1].dir,player.x,false,false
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
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h-0.01 and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=p.grounded or gravity==-1
    end
    if p.grounded and not landed then p.ride=b.is_mover and b or nil landed=true end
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
 fail_reason=reason die() sfx(62,3)
end

function launch_bomb(c)
 -- The shared battery constructor supplies mass, launch energy and dimensions.
 local b=spawn_battery(1,{x=c.x+c.w/2,y=c.y+c.h+6,dir=c.launch_dir or c.dir})
 if c.vertical_fire then b.x=c.x+(c.w-b.w)/2 b.y=c.y+c.h+2 b.vy=0 b.vx=0
 elseif c.axis=="y" then b.x=c.x-b.w-2 b.y=c.y+c.h/2-b.h/2 end
 b.counter=gravity<0
 del(batteries,b) b.owner=c b.life=360 b.age=0 add(bombs,b)
end

function destroy_craft(c,credited)
 if eva==c then return end
 for s in all(slots) do
  if s.craft==c then
   s.craft=nil s.age=300
   if stage==3 and state=="play" then charge=min(level.capacity,charge+5)
   elseif credited then
     for b in all(bombs) do
      if b.owner==c then
       del(bombs,b) b.value=3 b.w=8 b.h=13 add(batteries,b)
      end
     end
   end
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
  local crafts=harm and craft_list()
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
    for c in all(crafts) do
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
  warehouse_talk(5,6)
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
 if state=="capture" or state=="choice" then warehouse_scene(edge) return end
 if state!="play" then return end
 -- PICO-8 numbers wrap after 32767; keep all absolute fire deadlines coherent.
 if frame==30000 then
  frame=15000
  for s in all(slots) do s.next-=15000 end
  if eva then eva.next-=15000 end
 end
 frame+=1 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 local w=stat(28,26) if w and not flip_before then third_flip() end flip_before=w
 third_transport() third_move()
 if stage==4 then fourth_route() end
 aircraft_update()
 step_projectiles(batteries,false) step_projectiles(bombs,true)
 -- Damage is always processed before the door interaction in the same frame.
 if edge then third_interact() end
 if state!="play" then return end
 for b in all(flashes) do b.life=max(0,b.life-1) if b.life<=0 and not b.scar then del(flashes,b) end end
 step_particles(sparks,0.08)
end

function draw_third()
 camera() pal() cls(0)
 if state=="dead" then draw_death() return end
 if state=="fourth_end" then return end
 if state=="normal_end" or state=="choice" then warehouse_overlay() return end
 camera(cam_x,cam_y)
 third_art_world()
 for s in all(slots) do
  if not s.craft and s.age<=30 then print("!",s==slots[1] and 20 or 228,20,8)
  elseif s.craft and s.next-frame<=15 then print("!",s.craft.x,s.craft.y-6,10) end
 end
 if gate and near(gate) then
  local progress=deposited.."/"..third.target
  print(progress,gate.x+gate.w/2-#progress*2,gate.y-7,7)
  if stage==4 then
  print(charge==level.capacity and "f: deliver 25" or deposited>=third.target and "f: exit" or "need 25 cells",gate.x-20,gate.y-14,7)
  print("w: reverse",player.x-8,player.y-8,7)
  end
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
ffffffffffffffff6666666650000005222222222222222222222222050002220000111100050111000511510005555501111110011111110111111101111111
ffffff9aaaaaaa9f5555555550000005255555555555555555555552050005555000111100050111000511515000111101111110011111110111111101111111
ff5555900000009f5555555550000005250000000000000000000052050000005000111155550011555111510555111101111111011111100111111111111111
ff555590a000a09f0000000050000005252222222222222222222252050002225000111105005001000111510500555501111111011111100111111111111111
ff555590a000a09f0000000050000005252222222222222222222252050002220555111105000500001111510500111101111111011111010111111111111111
ff00559aaaaaaa9f0000000050000005252222222222222222222252050002225000111105000050001111510500111101111111011111010111111111111111
fffff0040fffffff0000000050000005252222222222222222222252050002220000111105000005011111510500111101111111011110110111111111111111
ffffff040fffffff0000000050000005252222222222222222222252050002220050111105000005011111510500111101111111011111110111111111111111
ff44449999999fff0111115101115005050000550500011105000111050001110500022205000222050005550500055505000555050011119999999925000000
ff4144a0550099ff0111115101115005050005000500011105000111050001110500055505000555050001110500011105000111050011119599999925222222
ff4044aaaaaaa4ff1011115111115005050005000500011105000111050001110500000005000000050001110500011105000111050011119999999925222222
ff4444aaaaaaa4ff1011115111110505050005000500011105000111050001110500022205000222050005550500055505000555050011115000000525222222
ff00559999990fff1101115111110505050000550500000005000110050001110500021105000222050001110500011155555511050011115000000525222222
ff500544000550ff1101115111110505050005000500000005000110050001110500021105000222050001110500011165555511050011115000000525202222
f0505055005500ff1110115111110055050005000509aaaa05000101050001110500111111111111050001115550011155555511050011115000000525220022
ff05550fff5550ff1111115111110055050050000500051505000011050001110500111111111111050001110005011155555511050011115000000525222200
05005001050055550000000000000052050000000505550005000000252222220022222222222200222222520500022205000200550000552522222200222222
00050001050011112222222222222252050002220550005005000222252222222200222222220022222222520500022205000022550000552522220022222222
05550011050011112222222222222252050002220550005105000222252222222222022222202222222222520500022205000222505005052522002222222222
50005011050055552222222222222252050002220550005105000222252222222222200220022222222222520500022205000222505005052520222222222222
50005111050011112222222222222252050002220505551105000222252222222222222002222222222222520500022205000222505005052522222222222222
50005111050011112222222222220252050002220500011105000222252222222222200220022222222222520500022205000222500550052522222222222222
05550111050011112222222222002252050000220500011105000222252222222222022222202222222222520500022205000222500550052555555555555555
05000111050011112222222200222252050002000500011105000222252222222200222222220022222222520500022205000022500550052222222222222222
05222222052222222222220022222255055051511011115155555522222222521011115110111151111000551110101111110005111111110022222555555500
05555555055555552222222200222255050505151011115165555500002222521011115110111151111100551111011111110005111111112222222565555522
05000000110000002222222222002255055051510111115155555522220022520111115101111151111105051111011101110005011111112222222555555522
05222222112222222222222222220255050505150111115155555522222202520111115101111151111005051110101101110005011111112222222555555522
05222222111122112222222222222252055051510011115105000222222222521111115111111151111005051110101110110005101111102222222205000222
05222222111122112222222222222252050505150011115105000222222222520111115111111151110150051101110110110005101111102222222205000222
1111111111111111555555555555555255505151a911115105000555555555525551115111111151101150051011111011010005110111015555555505000555
11111111111111112222222222222222050505151111115105000222222222220005115111111151101150051011111011100005111010112222222205000222
11111111111111115005500522222222111111111111115111111151222222221501000015011111150122221555222215552222155555551555555515555555
11111111111111115005500522222222111111111111115111111151222222221501222215011111150122221111220011112222111111111111111111111111
11111111501111115005500522222222501111111111115151111151222222221501112215011111150111221111002211111122111111111111111111111111
11111111501111115050050522222222501111111111115111111151222222221501112215011111150111221555222215555522155555551555555515555555
11111111505111115050050522222222505111111111115151111151222222221501111215011111150111122522222215011112150111112222222225222222
11111111500111115050050522222222505111111111115115111151552222221501111215011111150111122522222215011112150111112222222225222222
11111111501111115500005522222222551111111111115151111151005222221501112215011111150111222555555515011122150111115555555525555555
11111111501111115500005522222222551111111111115115111151000522221501110015011111150111222222222215011122150111112222222222222222
ff66fffffff66ffffff66fff00050222222222222222222222222222222222222222222222500550225005500000000555555500500011105000111550051111
f0560fffff056fffff0560ff00050022255555555555555255555552555555525555555555500550555005502222222565555522500011105000111550051111
056650fff05660fff056650f00550000250000000000005200000052010000520000000000500550115005502222222555555522500011115000111150051110
09aa90ff0599950f0569965055005500252222222222225222222252012222522222222222505005115050052222222555555522500011115000111150501110
09a790ff09aaa90f09aaaa9022000050252222222222225222222252011122012222222222505005111150112222222205000222500011115000111150501101
09a790ff09a7a90f09a77a9022220005252222222222225222222252011122012222222222505005111150112222222205000222500011115000111150501101
09aa90ff09a7a90f09a7aa9022222000150111221110115111111111011110111501111101111011111111112222222205000222500011115000111155001011
056650ff09aaa90f09a7aa9022222220150111221111115111111111011111111501111101111111111111112222222205000222500011115000111155001111
f0990fff0599950f09aaaa9050055005511111105151115105000200550011155550055555505555555511115555111155555511555555225555551555555551
fffffffff05660ff09aaaa9050055005051111100511115105000222550011150005011105050515655511116555111165555511655555226555550511111111
ffffffffff990fff0569965011055005051111115051115105000222505011150005011105000111555511115555111155555511555555225555550011111111
fffffffffffffffff056650f11500505051111111515115105000222505011150005055505000555055511115555111155555511555555225555500555555551
ffffffffffffffffff0990ff11110505511111115151115105000222505011115555001105000111050011110500111105000011050002220500000511111151
ffffffffffffffffffffffff11110505011111111505115105000222500511116005000105000111050011110500111105000101050002220500005011101151
ffffffffffffffffffffffff11110055011111115150515105000555500511115000500005000111000011110500111105000110050002220500005011011151
ffffffffffffffffffffffff11110055011111111515115105000222500511115500050005000111000011110500111105000110050002220500050011011151
55555551555555515555555155555555555555555555555555555555555555555555555555555555555555555555555555555555555599992250000005222222
11111111151515116555551511111111111111111111111111111111111111111111111111111111111111111111111111111115111199995550000005555555
11111111111111115555555111111111111111111111111111111111111111111111111111111111111111111111111111111115111199990050000005000000
55555551555555515555551555555555555555555555555555555555555555555555555555555555555555555555555555555555555500052250000005222222
22222252111111510500505101111111050002220522222211111111111111152222222222222252225000002522222211111115111100052250000005222222
22222252111011510505050501111011050002220522222211111111111111152222222222222252225000002522222211111115111100052250000005222222
55555552110111510500515001111101050005550555555511111111111111155555555555555552555000002555555511111115111100052250000005222222
22222222110111510505051501111101050002220522222211111111111111152222222222222222225000002222222211111115111100052250000005222222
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
0000000000000000000000009922220066666666666666666666666666666666ffffffffffffffffffffffff99995555fffff7666fffffffffffffff99995555
00000000000000000000000099222222a505a505ffffffffffffffffa505a505ffffffffffffffffffffffff95991111fffffffff666ffff6666ffff95991111
055555500000000005555550992222225a505a50ffffffffffffffff5a505a50f7fffffffffffffff7ffffff99991111fffffffffffffff677776fff99991111
050000000bbbbbb000000050052222225555555fffffffffffffffff5555555ff66fffff888fffff66ffffff50005555fffffffff666ff67007776ff50005555
05600000000000000000065005222222555f555fffffffffffffffff555f555ffff66ffe8888ff66ffffffff50000005fffff6666677f6700c07776f50001111
05000000000000000000005005222222555f5f5fffffffffffffffff555f5f5ffffff628070826ffffffffff50000005fff66667777766000c70776650001011
050002222222222222200050055555555f5f5f5fffffffffffffffff5f5f5f5fffffff2800082fffffffffff50000005fc666777777757000c00777650001101
050702333333333333207050052222225f5fff5fffffffffffffffff5f5fff5fffffff2288822fffffffffff500000057c667777777757000000777650001101
050b0222222222222220b050999955555f5fff5fffffffffffffffff5f5fff5ffffffff22222ffffffffffff99995555fc6777777777570000007776ffffffff
050b0222222222222220b05095991111ff5fff5fffffffffffffffffff5fff5fffffffff222fffffffffffff95991115fc667777777757000c007776ffffffff
050b022222222b222220b05099991111ff5fffffffffffffffffffffff5fffffffffffffffffffffffffffff99991111fff66777777766000c707766ffffffff
050b02222222bb222220b05050005555ffffffffffffffffffffffffffffffffffffffffffffffffffffffff50005555fffff6666777f6700c07776fffffffff
050b02222222bb222220b05050001111ffffffffffffffffffffffffffffffffffffffffffffffffffffffff50001111fffffffff666ff67007776ffffffffff
050b0222222bbbbbb220b05050001011ffffffffffffffffffffffffffffffffffffffffffffffffffffffff50001011fffffffffffffff677776fffffffffff
050b0222222bbbbb2220b05050001101ffffffffffffffffffffffffffffffffffffffffffffffffffffffff50001101fffffffff666ffff6666ffffffffffff
050b022222bbbbb22220b05050001105ffffffffffffffffffffffffffffffffffffffffffffffffffffffff50001101fffff7666fffffffffffffffffffffff
050b02222222bb222220b0500000000000000000000002220000000052222222ffffffffffffffffffffffffffffffffffffffffffffffffffafffffffffffff
050b02222222bb222220b0505555555555555500000002222222220052222222fffffffffffffffffffffffffffffffffffffffffffffffffff9ffffffffffff
050b0222222bb2222220b0505222222222222500000002222222220052222222fffffffffffffffffffffffffffffffffffffffffffffffff0000fffffffffff
050b0222222b22222220b0505202222222222500000002222222220052222222ffffffff888fffffffffffffffffffffffffffffffffffff500005ffffffffff
050b022222b222222220b0505220222222222500000002222222220052222222fffffffe8888ffffffffffffffffffffffffffffffffffff508005ffffffffff
050b0222222222222220b0505222022222222500000002222222020052222222ffffff2807082fffffffffffffffffffffffffffffffffff500005ffffffffff
0500022222222222222000505222202222222500000002222200220052222222ffff66280008266fffffffffffffffffffffffffffffffff509905ffffffffff
0560000000000000000006505222220022222500000002220022220052222222f766ff2288822ff667fffffffffffffffffffffffffffffff6666fffffffffff
0500000000000000000000500222250000000000522222222222250000000200f6fffff22222fffff6fffffffffffffffffffffffffffffffff5ffffffffffff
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
7d35552526279e9f26242525262425272623252526242524252526279e9f2623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
87926663a08da1a24a4763634a47a38d4a4d63634a4763476363a08da1a24a4d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f5485634a4ba4a54a4763634a47634b4a6263634a47634763634a4ba4a54a62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
db8991424344a6a7433f4242433f4246433e4242433f423f42424344a6a7433e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7d3659494a4ba8a94a4748494a47484c4a2348494a47484748494a4ba8a94a23000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
878c65525356aaab574e4f52574e5e5f574d4f52574e4f4e4f525356aaab574d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f3732252627acad26242525262425272662252526242524252526387a517783000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
cf3a8f674a4bafb04a4763634a47634b4a3e63634a476347ae674a41973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7d365973b24bb3b44a4763634a47634b4a2363634a476347b173b23d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
878c6542b5b6b7b8433f4242433f7b7c434d4242433f423f4242b58a60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f373249b9babbbc4a4748494a47484c4a6248494a4748474849b92860372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
d33b8f52bdbebfc3574e4f52574e4f86573e4f52574e4f4e4f52bd2b973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7e29582526279e9f262425252624252726232525262425242525263d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
878e2a63a08da1a24a4763634a47a38d4a4d63634a4763476363a08b60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f4532634a4ba4a54a4763634a47634b4a6263634a47634763634a3d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
cf3a8f424344a6a7433f4242433f4246433e4242433f423f424243419c88939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7d3659494a4ba8a94a4748494a47484c4a2348494a47484748494a3d6034845c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
878c65525356aaab574e4f52574e5e5f574d4f52574e4f4e4f52538b60402e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f37327876397950757425252624252726622525262425242525263d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
cf3a8f6d969693968f6c63634a47634b4a3e63634a47634763634a41973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7d36596960602c5d596a63634a47634b4a2363634a47634763634a3d60372c5c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
878c656960602e5b65684242433f7b7c43612e5b656960602e5b658b60372e5a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7f37326960602d2f326a48494a47484c4a642d2f326960602d2f323d60372d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
cf3a8f6e99949a95906b4f52574e4f8657cb9898906f989b98989041973c939d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
000900002c6751c67109071020710c660086600666004660036500665001650036500064002640006400464000630016300063008630006200262000620066200062000610046100061000610006100061500600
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
