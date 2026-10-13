pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
asset={
floor=64,
floor_cap=65,
underside=69,
fan=80,
machine=84,
emitter_idle=88,
emitter_fire=92,
battery_1=112,
battery_2=113,
battery_3=114,
spark0=119,
spark1=120,
spark2=121,
spark3=122,
}
function z0(name,x,y,flip)
local a=asset[name] local size=a>=80 and a<=92 and 2 or 1
if a<=86 then palt(0,false)end
spr(a,x,y,size,size,flip)palt()
end
level={target=100,capacity=20,interval=36,battery_g=0.012,player_g=0.36,energy=0.98,
width=192,left=8,right=184,ceiling=16,floor=108,
speed=3.2,accel=0.8,jump=0,robot_size=16,substeps=4}
level.jump_height=level.robot_size*2
level.jump=sqrt(2*level.player_g*(level.jump_height+0.05))
types={{mass=1,value=1,w=6,h=9},{mass=2,value=2,w=7,h=11},
{mass=4,value=3,w=8,h=13}}
ports={{x=16,y=26,dir=1},{x=176,y=36,dir=-1}}
pits={{x=40,w=24},{x=128,w=24}}
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}
function z1(h)
return{x=h.x+1,y=h.y or 113,w=h.w-2,h=h.h or 8}
end
function z2()
for h in all(pits)do
if z5(player,z1(h))then z4()return true end
end
return false
end
function z3(b)
for h in all(pits)do
if b.x>=h.x and b.x+b.w<=h.x+h.w then return h end
end
end
function z4()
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
deposited=100 milestones=5 z15()
elseif stat(6)=="level2" then
start_lab()music(7,0,7)
end
end
function start_round()
stage=1 tutorial_cached=nil
player=z7(80,92)
batteries={}sparks={}
charge=0 deposited=0 interact_before=false p_before=false jump_before=false deposit_notice=0
recycler={x=84,y=80,w=24,h=28}
frame=0 next_port=1 cam_x=0 cam_y=0 facing_left=false
z20()
drone={x=player.x+26,y=player.y-18}
state="play" death_line=nil
dialog_queue={}dialog=nil dialog_age=0 dialog_line=1 milestones=0
accident_age=0 crack_x=44 roof_blast_width=104 debris={}smoke={}fade=0
reverse_origin_x=nil reverse_origin_y=nil
tutorial="intro" tutorial_page=1 delivery_unlocked=false
collection_guidance=false f_before=stat(28,9)
z45()
z52()
music(0,300,7)
end
function z5(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function z6(n)
return n<0.5 and 1 or(n<0.8 and 2 or 3)
end
function z7(x,y)
return{x=x,y=y,w=level.robot_size,h=level.robot_size,vx=0,vy=0,grounded=true,tread=0,jump_age=0,land_age=0}
end
function z8(direction)
local p=player local dir=0
if stat(28,4)then dir-=1 end
if stat(28,7)then dir+=1 end
p.vx+=mid(-level.accel,dir*level.speed-p.vx,level.accel)
local down=stat(28,44)
if down and not jump_before and p.grounded then
p.vy=-direction*level.jump p.grounded=false p.jump_age=0 sfx(17,3)
end
jump_before=down p.land_age=max(0,p.land_age-1)
end
function z9(old_x,was_grounded)
local p=player
p.tread=(p.tread+p.x-old_x)%6
if not p.grounded then p.jump_age+=1 end
if p.grounded and not was_grounded then p.land_age=5 end
end
function z10(kind,p)
local t=types[kind]
local speed=sqrt(2*level.energy/t.mass)
local b={x=p.x-t.w/2,y=p.y-t.h/2,w=t.w,h=t.h,
vx=p.dir*speed,vy=0,value=t.value}
add(batteries,b)
return b
end
function z11(kind,side)
return z10(kind,ports[side])
end
function z12(b)
for i=1,6 do
add(sparks,{x=b.x+b.w/2,y=b.y+b.h/2,
vx=rnd(2)-1,vy=-rnd(2),life=12,c=10})
end
end
function z13(list,g)
for p in all(list)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.life-=1
if p.life<=0 then del(list,p)end
end
end
function z14(b,c)
rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,c)
end
function z15()
if state!="play" then return end
state="delivery_wait" delivery_wait=30
end
function z16()
state="accident" accident_age=0
sparks={}player.vx=0
music(-1,1200)
end
function z17()
frame+=1
if player.falling_pit then
z18(player,level.player_g,1)
z20()
z2()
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
z20()
if abs(player.x-goal)<1 and player.grounded then z16()end
end
function z18(b,ay,dt)
b.x+=b.vx*dt
z19(b,ay,dt)
end
function z19(b,ay,dt)
b.y+=b.vy*dt+ay*dt*dt/2
b.vy+=ay*dt
end
function z20()
cam_x=mid(0,player.x+player.w/2-64,level.width-128)
cam_y=state=="accident" and min(0,player.y-70)or 0
end
function z21()
local p=player
local was_grounded=p.grounded local old_x=p.x
z8(1)
local g=level.player_g
local dt=1/level.substeps
for i=1,level.substeps do
local old_bottom=p.y+p.h
z18(p,g,dt)
if p.x<level.left then p.x=level.left p.vx=0 end
if p.x+p.w>level.right then p.x=level.right-p.w p.vx=0 end
if p.y<level.ceiling then p.y=level.ceiling p.vy=max(0,p.vy)end
p.grounded=false
if p.y+p.h>=level.floor and p.vy>=0 then
local gap=z3(p)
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
if z2()then break end
end
z9(old_x,was_grounded)
z20()
end
function z22()
local dt=1/level.substeps
for b in all(batteries)do
for i=1,level.substeps do
z18(b,level.battery_g,dt)
if z5(player,b)and charge<level.capacity then
charge=min(level.capacity,charge+b.value)
sfx(16,3)del(batteries,b)break
elseif(b.y+b.h>=level.floor and not z3(b))or b.y>=140 or b.y<=level.ceiling
or b.x<=level.left or b.x+b.w>=level.right then
z12(b)del(batteries,b)break
end
end
end
end
function _update()
if sub(state,1,3)=="lab" then z59()return end
local p_down=stat(28,19)
if state=="play" and p_down and not p_before then
tutorial=nil deposited=level.target charge=0 milestones=5
dialog_queue={}dialog=5 dialog_age=0 dialog_line=1
player.x=recycler.x+recycler.w/2-player.w/2
player.y=level.floor-player.h player.vy=0 player.grounded=true player.falling_pit=nil
z16()z20()p_before=true return
end
p_before=p_down
if tutorial then z38()return end
if state=="dead" then
if btnp(5)then start_round()end
return
end
if drone then z27()end
if state=="delivery_wait" then
frame+=1 z21()delivery_wait-=1
if state=="dead" then return end
if delivery_wait<=0 then state="approach" end
return
end
if state=="approach" then z17()return end
if state=="title" then
frame+=1
if btnp(5)then start_lab()end
return
end
if state=="accident" then z32()return end
if state!="play" then return end
frame+=1
z21()
if state=="dead" then return end
if frame%level.interval==1 then
z11(z6(rnd()),next_port)
next_port=3-next_port
end
z22()
if charge>=level.capacity and not collection_guidance then
collection_guidance=true tutorial="delivery" tutorial_page=1
f_before=stat(28,9)player.vx=0
return
end
z13(sparks,0.08)
local e=stat(28,9)
if e and not interact_before then z24()end
interact_before=e
deposit_notice=max(0,deposit_notice-1)
z26()
end
function z23()
return player.grounded and z5(player,recycler)
end
function z24()
if tutorial or not delivery_unlocked or state!="play" or not z23()or charge<level.capacity then return end
deposited=min(level.target,deposited+charge)
charge=0 deposit_notice=30
sfx(16,3)
while milestones<5 and deposited>=(milestones+1)*20 do
milestones+=1 add(dialog_queue,milestones)
end
end
function z25()
local r=recycler
z44(r,false)
local lit=deposit_notice>0
rectfill(r.x+6,r.y+4,r.x+17,r.y+5,lit and 7 or 11)
pset(r.x+20,r.y+3,lit and 7 or 11)
if lit then
line(r.x+6,r.y+8,r.x+17,r.y+8+frame%3,11)
end
if not tutorial and z23()and state=="play" then
if delivery_unlocked and charge>=level.capacity then
z40("Press F: Deliver",r.x+r.w/2-32,r.y-15,11)
end
local progress="["..deposited.."/"..level.target.."]"
z40(progress,r.x+r.w/2-#progress*2,r.y-8,6)
end
end
dialog_groups={
{"Twenty units.","City's unwanted cells.","All yours."},
{"Break those tracks?","Repairs go on your bill.","Move faster."},
{"Old parts still move.","Keep working.","Rest request denied."},
{"Ignore the noise above.","Looking up won't help.","You don't belong there."},
{"God, there's a fucking bomb here--","Oh no! The Gravity Lab!","reverse!"}
}
function z26()
if dialog then
dialog_age+=1
if dialog_age>=90 then
dialog_age=0 dialog_line+=1
if dialog_line>#dialog_groups[dialog] then dialog=nil end
end
end
if not dialog and #dialog_queue>0 then
dialog=deli(dialog_queue,1)dialog_line=1 dialog_age=0
if dialog==5 then z15()end
end
end
function z27()
local side=facing_left and -10 or player.w+10
local tx=mid(12,player.x+side,level.width-12)
if state=="accident" and accident_age>=150 and accident_age<270 then
tx=cam_x+64
end
local ty=player.y-15+sin(frame/25)*3
if state!="accident" then ty=mid(26,ty,103)end
drone.x+=(tx-drone.x)*0.16
drone.y+=(ty-drone.y)*0.12
end
function z28()
local x=flr(drone.x-cam_x)local y=flr(drone.y-cam_y)
local flap=frame%4<2 and -3 or 2
line(x-3,y-1,x-8,y+flap,6)
line(x+3,y-1,x+8,y+flap,6)
pset(x-8,y+flap-1,7)pset(x+8,y+flap-1,7)
circfill(x,y,3,2)circfill(x,y-1,2,8)
rectfill(x-1,y-1,x+1,y,0)
pset(x,y-1,7)pset(x-2,y-2,14)
end
function z29(a,b)
local w=min(122,max(#a,b and #b or 0)*4+8)
local dx=drone.x-cam_x
local x=mid(2,dx-w/2,126-w)
local y=mid(16,drone.y-cam_y-(b and 30 or 23),90)
local h=b and 23 or 16
return x,y,w,h
end
function z30(a,b,omit_text)
local x,y,w,h=z29(a,b)
local dx=drone.x-cam_x
rectfill(x,y,x+w,y+h,0)rect(x,y,x+w,y+h,8)
local glitch=frame%75<5
if glitch then
local cut=x+8+(frame*7)%max(1,w-16)
line(cut,y,cut+5,y,0)
line(cut+2,y-1,cut+8,y-1,8)
line(x+w,y+3,x+w,y+7,0)
line(x+w+1,y+5,x+w+1,y+9,8)
pset(x+2,y+h-2,14)pset(x+w-3,y+2,8)
end
if frame%30<2 then
line(x+2,y+h-2,x+w-2,y+h-2,2)
end
local tail=mid(x+5,dx,x+w-5)
line(tail-2,y+h,dx,drone.y-cam_y-4,8)
line(tail+2,y+h,dx,drone.y-cam_y-4,8)
circfill(x+4,y+4,2,8)
if not omit_text then
z40(a,x+4,y+8,8)
if b then z40(b,x+4,y+15,8)end
end
return x,y
end
function z31()
if not dialog then return end
z30(dialog_groups[dialog][dialog_line])
end
function z32()
accident_age+=1 frame+=1
local t=accident_age
if t==270 then
local x,y=z29("reverse!")
reverse_origin_x=x+20+cam_x
reverse_origin_y=y+11+cam_y
end
if t==450 then
title_entry_x=player.x+8-cam_x
title_entry_y=player.y-cam_y-25
robot_entry_x=player.x-cam_x
robot_entry_y=player.y-cam_y
end
if t==180 then music(7,1200,7)end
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
for p in all(smoke)do
p.x+=p.vx p.y+=p.vy p.age+=1
if p.age>=p.life then del(smoke,p)end
end
z13(debris,0.12)
if t<270 then
player.x+=mid(-2,recycler.x+recycler.w/2-player.w/2-player.x,2)
elseif t<450 then
z18(player,-0.018,1)
player.grounded=false player.jump_age+=1
end
if t>=270 and t<450 then
for b in all(batteries)do
z18(b,-level.battery_g,1)
if b.y<-16 then del(batteries,b)end
end
end
z20()
fade=mid(0,flr((t-420)/6),5)
if t>=555 then
batteries={}sparks={}debris={}smoke={}dialog_queue={}dialog=nil charge=0
state="title"
end
end
function z33()
local t=accident_age
if t<90 then
if t%6<3 then line(crack_x,15,crack_x+roof_blast_width-1,15,10)end
else
rectfill(crack_x,0,crack_x+roof_blast_width-1,20,0)
palt(0,false)palt(15,true)
for x=crack_x,crack_x+roof_blast_width-1,32 do
spr(196,x,12,4,2)
end
palt()
for p in all(smoke)do
local radius=p.r+p.age*0.035
local c=p.age<100 and 5 or 1
circfill(p.x,p.y,radius,c)
end
if t<130 then
local r=max(1,42-(t-90)*0.8)
for x=crack_x+8,crack_x+roof_blast_width-8,20 do
circfill(x,17,r,9)circfill(x,17,r/2,10)
end
end
for p in all(debris)do
rectfill(p.x,p.y,p.x+3,p.y+4,p.c)
end
end
end
function z34()
if player.land_age>0 then return "land" end
if player.grounded then
return abs(player.vx)>0.1 and "run" or "idle"
end
if player.jump_age<=3 then return "launch" end
if player.vy<-0.5 then return "rise" end
if player.vy>0.5 then return "fall" end
return "apex"
end
function z35()
local p=player local pose=z34()
if abs(p.vx)>0.1 then facing_left=p.vx<0 end
local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
if pose=="run" then id=2+flr(p.tread)%3*2 end
if state=="accident" and accident_age>=270 then
local angle=z48(accident_age)
local ca=cos(angle)local sa=sin(angle)
for y=-11,11 do for x=-11,11 do
local sx=flr(x*ca+y*sa+8)
local sy=flr(-x*sa+y*ca+8)
if sx>=0 and sx<16 and sy>=0 and sy<16 then
local c=sget(sx,sy)
if c!=15 then pset(flr(p.x)+8+x,flr(p.y)+8+y,c)end
end
end end
return
end
palt(0,false)palt(15,true)
spr(id,flr(p.x),flr(p.y),2,2,facing_left,stage==2 and gravity<0)
palt()
end
function z36(h)
local b=z1(h)
local x=b.x+1 local right=b.x+b.w-2 local y=b.y+b.h/2
local r=b.h/2-1
rectfill(x-1,b.y,right+1,b.y+b.h-1,0)
line(x,y-r,right,y-r,5)line(x,y+r,right,y+r,5)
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
rectfill(x-1,y-2,x,y+2,5)rectfill(right,y-2,right+1,y+2,5)
pset(x,y-1,6)pset(right,y-1,6)
end
function z37()
z42(0,144)
z0("fan",20,34)
z0("machine",153,86)
z64("1,0,14,191,22,0;3,0,15,191,15,5;3,0,22,191,22,9")
for x=0,191,12 do
line(x,17,x+5,21,9)line(x+5,21,x+10,17,9)
end
for x=0,191,8 do
if not z3({x=x,w=8})then
z0("floor",x,108)
z0("underside",x,116)
end
end
for h in all(pits)do
fillp(0x5a5a)
rectfill(h.x+1,112,h.x+h.w-2,127,0)
fillp()
line(h.x,112,h.x,127,5)
line(h.x+h.w-1,112,h.x+h.w-1,127,5)
z0("floor_cap",h.x-8,108)
z0("floor_cap",h.x+h.w,108,true)
for x=h.x-8,h.x+h.w+7,3 do
if x<h.x or x>=h.x+h.w then
line(x,108,x+1,109,10)
end
end
z36(h)
end
pal(1,fade>0 and 0 or 1)
z25()
for i=1,2 do
local p=ports[i]
local phase=(frame-1)%level.interval
local name=i==3-next_port and phase<6 and "emitter_fire" or "emitter_idle"
z0(name,p.x-(i==1 and 13 or 2),p.y-8,i==2)
end
end
function draw_charge()
z64("2,3,2,49,10,7;1,50,4,51,8,7")
local full=mid(0,flr(charge*5/level.capacity),5)
for i=1,5 do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=full and 11 or 5)
end
end
function _draw()
if sub(state,1,3)=="lab" then z60()return end
pal(2,133,1)pal(3,134,1)
if state=="dead" then
camera()cls(0)
z40("WALL-E",52,35,8)
z40(death_line,64-#death_line*2,54,8)
z40("X: Restart",44,77,7)
return
end
if state=="title" then camera()z51(555)return end
if state=="accident" and accident_age>=450 then
camera()z51(accident_age)return
end
if state=="third" then
camera()cls(0)z40("third",54,61,7)
return
end
local shake=state=="accident" and accident_age>=90 and accident_age<115 and(frame%3-1)or 0
if state=="accident" then z47()end
camera(flr(cam_x)+shake,flr(cam_y))
z37()
palt(0,false)palt(15,true)
for b in all(batteries)do
local a=asset["battery_"..b.value]
local sw=b.w local sh=b.h
sspr((a%16)*8,flr(a/16)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
end
palt()
for p in all(sparks)do
z0("spark"..mid(0,flr((12-p.life)/3),3),p.x-4,p.y-4)
end
if state=="accident" then z33()end
z35()
camera()
pal()
pal(2,133,1)pal(3,134,1)
z28()
draw_charge()
if state=="play" then
if tutorial then z39()else z31()end
elseif state=="delivery_wait" or state=="approach" then
z31()
elseif state=="accident" then
z49()
end
end
function z38()
local f=stat(28,9)
if f and not f_before then
tutorial_page+=1
local count=tutorial=="intro" and 6 or 3
if tutorial_page>count then
if tutorial=="delivery" then delivery_unlocked=true end
tutorial=nil interact_before=stat(28,9)jump_before=stat(28,44)
end
end
f_before=f
end
function z39()
local key=tutorial_page+(tutorial=="delivery" and 6 or 0)
if tutorial_cached!=key then
decode_frame(tutorial_frames[1],0xc000,3584)
if key!=1 then decode_frame(tutorial_frames[key],0xc000,3584,true)end
tutorial_cached=key
end
memcpy(0x6000+72*64,0xc000,3584)
end
function z40(text,x,y,c)
local glyphs="077d49ae072312eb057335d2075949ad2092106a4bad64930ded0d6d056a0d7407590724078e2e930b6b0b6a0b7a0a950b590e57"
for i=1,#text do
local ch=sub(text,i,i)local code=ord(ch)
local px=x+(i-1)*4
if code>=97 and code<=122 then
local offset=(code-97)*4+1 local g=tonum("0x"..sub(glyphs,offset,offset+3))
for n=0,14 do if band(shr(g,14-n),1)==1 then pset(px+n%3,y+flr(n/3),c)end end
else
if code>=65 and code<=90 then ch=chr(code+32)end
print(ch,px,y,c)
end
end
end
function z41(x,y)
for dy=1,22 do
local w=flr(dy/3)+1
fillp(0x5a5a)line(x-w,y+dy,x+w,y+dy,3)
end
fillp()
rectfill(x-3,y-2,x+3,y,0)
line(x-3,y,x+3,y,9)line(x-2,y,x+2,y,10)
end
function z42(page,height)
cls(0)palt(0,false)
map(page*24,0,0,0,24,ceil(height/8))
if cam_y<0 then
for y=-432,-144,144 do map(0,0,0,y,24,18)end
end
palt()
end
function z43(b,moving)
palt(0,false)palt(15,true)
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
function z44(p,inverted)
palt(0,false)
sspr(0,96,24,28,p.x,p.y,24,28,false,inverted)
palt()
end
title_frames={"f0f0f0f0~00808~01010~01616e00d~01212~02424~02423a~02423~01209200af959f0f0400df0f050f9590a6~04c099~03209a00a8~018098~01809900aa00a30ba30fa3a608a0d8a10ba40ca10eac00a10ca20fa3a609a0d7a10ca30ca10eae00a007a094a107a09aa1d100900aa0d1a094a1d7a094a206~0100d1de0ea10ca0d5a0d40aa0d6a1d00da10ca1d00ca1df0fada0d5a0d30ba0d6a1dfa00ca1dda1df05a403a0d5a8~028098d471~0180b005a8df0004a404a0d4a9d5a0d205a0d4a5d37002a070~0220b004a9~038093a1d4a1d705a0d106a0d4a1d1017401a170~074091d804a1df070ea0dda105a0d105a0d6a0d173a101a07ba0dca20daf010da1dca205a0d005a1d5a174a200a07ba0dda20caf020da1dca1d0~02e0b3a170a0d4a1d0007ca0dea10ca1df000da0d00ba1d105a0d5a1d001a172a0d3a1d17da0dea10ba1df000ca2dca1d10ba2d1a074a0d3a0d0700ca2d00fa~02e08aa4d4a8d20ba1d00172a6d1710aa4d00da0d4a8df010aa2d103a9d20aa1d00073a5d171d10aa2d306d5a0d3a9~08c0804a1da09a2d07~1820aca505d5a0d4a1df080ca204a0db09a0d17004a0d00170d50cab05a0d4a0df0905a006a105a007a203a003a1d07102a371a0d4a005a006a204a007a0d5a007af0003a100d6a103a107a301a103a2d570a102a0d3a1~028111d3a1~04409000a1d00aa009a1d100a005a1d203a00~17c08~02a0a6a002a009a0d3a009a1de04a1d00fa5a1d206a1d309a0d2a1d4a1d10fa4a~348084a1d0a10fa3a1d205a2~0300f20fa3~03009004d0a20fd4d406d50dd104d30fd4d10dd000df03d0a40fd3d405d60dd104d40fd3d10dd100df0001af0~4e00cf0601dd~4c609~4e80a800db~00e097~4de0cd9~0260df0f0f0a~00a09f02~00c0b~00808~01010~01818~01818~01818~01818~01818~01818~00a095f5f5f5~00808~020103930393~00808~01010~0201f~04e104005f020050022f0100510020002f040020002900590220005f02022300510053005d~03e2310056022000500fd7d0~04242005005905f9091211f929020002113900b911~0100c5905491112490df141390a4905c90a291211e90a~0460af959113900190a2~04009090a290d1106f111090a79051a078a491211291a077a49020059f02059000749052a1~08a092106f10139000500011~04c09090005002~052098a0005002930fa6a302~03808a~05808~128081d3106f10~17009~05e279104af0604a1009~05e184106e~05e309100af0f0000a1009400~0580f11052106d~05c2096a0~0b81d49~05c102105f10~05a0f09151a077a350960~0560d029109750a710290005~0b4123105~16a100900150~05809000a200a0~0600f0112~22209a070a~064164105~170121005~0622222118915261559~192080~02008~1de13f14~1801200a00156a101~18012001~1ee0a0a1510261015~0180e~074301a10056a092004000~30e11~0600a15101926191015~38a0a~0761c41260126810~4580a0~03608154a290~07a0f7a49221129260019200a201926~0240a~3ea104106010621068~47e0801a071a10052a34891a077a090a2~0620a920150a15202605~0d60990a2~0660b090a2~06a0b01268~4a00801a071a000a00150a0401140a001510~0d80e1905261015120a121500260005011940193075~0d60c0106a~4c60d1035~1be080400146a04~23214190500091005320a32051009~07008701a20~1b61e~2320a603a003~06e190~06e0b420a4~06e0b195005002a2009251~29c1e530050015000a101500690~37e15~076080005520a52~0100a~076084a20250~0741f800a05101514301500~06e13500091~06c0b~15009~06c09052025~06c08110dd10d2~07213601500050005002520151~07619000542404~0e20b~0760a250~0760e5d105~076123570252005020125~0e61426~06c0e261~3ee0d4a6~06a0901020512a1020512~60410291a076005001510020015~01808~078106910071069~07412004~1c40b~078262a90022005~0701600~0e81e102500~07612110d7~07a1f60350002010015~2bc1550~1d817~088105~084165~0841000691a075a80021110051a~4800a050~2c017191a07493a50490~06609~008085~01009390a591a075a~1d80800190015~5640e~39c1c~56a0c3a50090a2~0781d090a891a078a80192005~0d809~47c1b~63608~0da18110d2~0de0c0~1c80c8a6035a01~1ba0d19052600~5580a~5c6082~1ba23~1c20c~07a0a~246148a090005807d1~08415~64c16~0862c~01010~08a1e6005000d471~09211~7541d~08c5300125~11a13290a051~8400b1005~8420a~08c6e~93e22~0884e2211c~0861307~a3c20~0886a008a~01410f~07815e~0620bf~05a0b298~da40a1221169a~00a091009351009351~058150~0220f~fc61000050055005~00808~01010~02020~00c0b0a00193100510021090a0900091221003190292200211009005900590009102~0340910050009052~00a09~05e09d003~192089051~00a0900~06e08001935005500252~08208500458~082085f040250025191025092025~0420b~06a090015091~00a090019~14a103042005200320005005200520052000500320022f0402~0260f422~03e09~0420c0~0140b~04e0c~01414~0201e~0ae10003a103a1~00808~01010~02020~018151a291039103~00808~01010~02020~014132~16c11~01010f23205f24205f24~00c0c205f2f26~0201d32f020051~00808~01010~0100b000200f50500051~00c0c~01818~0181220005d001~0160a~01010~02020~0201720005c00100~01c0c~01212~02424~024192000520096a09011~0240d~01818~03030~030252000520892~0240f~01212~02424~02417~06666~01e1b10fdfdfd4d1~03e1d50017~01e0d5001600df0f0f0200d4~024157002000540018~01e0d40017~0420d3~024158002000530019~01e0d3001800d30070007901710170017102700270017100700070027300d2~04a15900200051011a~01e0d10119~0680b100750072~05809~0180a200~0700b~01c0a500d0~05a15a00200050001c~01e0d0001b00d400790~0702c17400d~05014c~06e081d~01c0e1c~0e243~05410d002~4a60ee5~1b00e~1a00c1007102~06e0b17~1b408e~04209f5~5980812~23e0cf~5940d12~2da08~0180e~5ac1822","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c00a~0100c300df0900ac017402740274007000~0101078007602740278~03a09b0076~03209~00808070007500760075~0420d~0240e800df000850a75300760175~0780b~0460a2~0840b1710750d85f0000ab~0580f~0c60c~0420870~0841c900ab~1000d~0800a502~0080878~1240f800d~16a10~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01010c0"}
tutorial_frames={"f8f8f8f8~0080808f0f0f0f0f0f0f0d018f5f5f5f5f5f5f5d51~02414~01212~024157018f030~06808e~01809080008101850181008~0261a000860082~0360b~02a201810080~0541328000830081008301~0500f20f5f5f0f0f0f0f0a0182005f0d00~018130068f05~01c15~03418~01818~0301e40070007~0200a2~0201510071~02c0f~04a10270007000~00808~02a11009770970~05a0b0017201~02c111075204810751~08a0d1720071~0600b7~0340b0088751~0f415400630087e1830063~02615500610c810064~02215600600c80006~1a61670e86~01a17183026301~0221b201607162~0261f4~02222~0221b8008302630087~02217c~01a1790a88~01a15a0889~01a185~01a1815085~01e17~2f44a50680~0342b~3b812~00e0af0~4960a~01212~02424~02424f0f0f0e0268016a0064~01a0f0630065006000610061006000600263~02e0f169~01e09~0320a20~0582000162~02a19a~04c091~0580b1~07e0ff0f0d0~63212","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f0c0270007200760271007~0200c90272007000760073~0200f6007200730070007202700172~0281517002~04c09~0200cb00710171017100700074~09013~00c0c~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01616c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f020072007a017a007~01e08d007a0079027800700071017600710075~014090710070~03c0990079007000750072~0100b0007701~00c094~0180b~00808~04a0ad017001~07809~04a106~0360f5~05a0b~04a0ee007101720~09408171007501710077~008080071007201~10a09~00808~01010~0080850076007f03007f01~07609f0~11a081~0ca0927402710076007101730~1080c179~07c09d~01609~0d40e~03e0a070~03e0d~06e0a~014105~0300bf0f0f0c027002~0561b1~00c09~02408~0a80c~02c0c~0b00a~03210101~1660960~1a00a~0180800~1760a~04a0a~14008~00e0e~00a0a~06a0870079007c0072007802~04209802700073017002~06e0930171007300720071007201720~07e0a90071~1000b10~22c081710072~01809171~0d60b~06008~0480e~01c082~0b409~0300c~28c08~0140c001710~10e0c~2da12101~1a4113~0a409~0980a3~0480d~00a0a~01414~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~0141400","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01414e0070027~0160e5007201~0160fc0270007000~01a0f40171007000710072~02211f07096b096~0140c067506b006750~01a0f15272506b00615173~0221307050~0260b~0100a~04c1c~0261a~0502a~02a102~02613~0dc1a7006b00670~01a0e~12212~00c0c~016156~0300e5006f5~07210500625170527052715170~0b41350061507250705070~00808507250745064~22e0dd006152~05a09050725173506500~2160900171~2520d20063~05c0b~06810~03e0e~27a1410061517~0b20c~0da0c~0420e~0880a~0840ef575064017201~02c0d~0280a3006f07~1ae0f5~17e11~00c0c~01818~01818~01818~01818~01818~01818~01818f0f060","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017f010171017a00760071007~0240a0007400700071017100720072~008080170027402700073007201~0460d201~0440900072~050090720071~01c0b30~086081~0180b~00c0a~054085017101~05017171~04c0d~0600a~0300a1~0a00b~0b808~0900a2017~11a08~00808501~04409100710172~0480b~00808~01010~00a0a800770072007a0~0ce0ae~06a0f0017500730170027002~09609500~0760d4017~1960c~0ea0c~01c08~11e0e~0200a3~0100d~0540a70~12a0a2027~090080007~08c0a~16a0e101730~0d40a401720~1a20e00076~0940d~0f40c~23e0a00172~04c0b~00808~01010~01818~00808a016~0120ed0050~0140fc005~02810b0052905~0160ea0092a09~016120a070~01a1a~01a15~04a15~07613b~0a013c01~03c0f~00e0e~01818~01818~01818~01818~01818~01818~01818~00c0cc0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f0f06007~0160a6007a007901720071007000710072~02a119007000780270007000~00808~00c091~0360da0170017101720075~03617001~0360bf00~03209000760~05c0a2007201~0680f~03c0c~01616~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017600760071007f020171017900760072027f0f0f0a0075007502700073007101760171007200790072007000700074007f0f0f090174027500710171~02609274007000~0460b~0200c172017f0f0f0d0172007500~0220d~00c08402~04609~02808~08c08~0080800~09408d0~0c608~032081~022091~00c0b~0a00a1~018096~0281310~05a08f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~00a0a00","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f090075007b0071007f007a~00c09f0f0f0602720075007502700073007101750271~0180f~038081007000750170~00c09071017~01c080027500~01009~02010~04c0800272007001710176~0340b0~0300b~04c12~0240a~0980a2~0340940~0a00e1~0ac0d1710076~0200f~04808~00808~01010~008084007f007f02007600720~0d20aa017000730171017101740172017501700271017~1220a~0c20c0720~1460c0720~0a208~0f60c07000740172~0180b100~0100d~02808~06008~0500c0~1da091~05c0d~1860c102~05421~15a0c~0200c40~0b40e20~0b008~1760e~0601010~05c0a~00808~01010~01818~016165005~0120ee0050b600b~02a128~01414~014130b2~0401190050b112b21~03214111b3~01a15410b1~01a1a~01a157106~0180e4005~09410d005001b001b001~0ca11b~0440f~00e0e~01818~01818~01818~01818~01818~00e0e20","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f050275007b00740172007~02208b00700271017101740076027100770071007200750070~0100917f0f0f0e00740171017501760071007000750170~0360d~01c0a~0180800~08a08c0071~0220b2007200740~0880a000740~03a081~02409~0560a1710~0520c002~0560920175007701710076017~0f608~0a008201~0940b~12408~00e0e~00c0c0~0f209~00c08~15c0cf0201700274027000730076017~172080027500710~15208f090~1340a600~0a00900~1be0a~01008~0b808~1020a0~0c00d802~0480b~1260a70071007102~04423~06c081~1d40f17401~13409~01408~050101~04c0b~00808~01010~01818~014147096~0120e5006750~0161315272~01a17074~01a17173~03431~01a18~0981670~01612~0d610~00e0e~01818~01818~01818~01818~01818~01818~01818~01010a0"}
function z45()
reverse_pixels={}
local data="00000801001800102100202200300b01301b00401400501d00602603003804004805003103203303b04304b03403503603e04604e05606008006108106208206308306408406d07d0760900980a00a80b009109209309b0a30ab09409509609e0a60ae0b60c00c80d00d80c10e10c20e20c30cb0d30db0c40d40c50dd0c60e60f81001081100f10f20fb10310b1141150f60fe10610e12012813013814012112212312b13313b12412512612e13613e146"
for i=1,#data,3 do
local p=tonum("0x"..sub(data,i,i+2))
add(reverse_pixels,{flr(p/8),p%8})
end
end
function z46(cx,cy,scale,angle,c,shout)
local ca=cos(angle)local sa=sin(angle)
for p in all(reverse_pixels)do
local dx=(p[1]-20)*scale local dy=(p[2]-3)*scale
local x=cx+dx*ca-dy*sa local y=cy+dx*sa+dy*ca
rectfill(x,y,x+max(0,scale-1),y+max(0,scale-1),c)
end
if shout then
local dx=23*scale
for y=-3,3 do
if y!=1 then
local px=cx+dx*ca-y*scale*sa
local py=cy+dx*sa+y*scale*ca
rectfill(px,py,px+max(0,scale-1),py+max(0,scale-1),c)
end
end
end
end
function z47()
local f=fade
if f<=0 then return end
pal(5,f>=2 and 0 or 1)
pal(13,f>=2 and 0 or 5)pal(6,f>=3 and 0 or 5)
pal(1,0)pal(2,0)pal(4,f>=4 and 0 or 1)
pal(3,0)
pal(9,f>=4 and 0 or 4)pal(10,f>=5 and 0 or 9)
pal(7,f>=5 and 0 or 6)
end
function z48(t)
local u=max(0,t-270)
if u<60 then return 0.5*(u/60)end
if u<120 then return 0.5 end
return 0.5+0.5*min(1,(u-120)/60)
end
function z49()
local t=accident_age
if t<270 then
local a,b
if t<90 then a="god, there's a fucking" b="bomb here"
elseif t<180 then a="oh no!" b="the gravity lab!"
else a="reverse!" end
if t<90 then b=b.."--" end
if t>=180 then
local x,y=z30(a,b,true)
z46(x+20,y+11,0.7,0,8,true)
else z30(a,b)end
else
local u=t-270 local blend=min(1,u/30)
local wx=(reverse_origin_x or player.x+8)*(1-blend)+(player.x+8)*blend
local wy=(reverse_origin_y or player.y-25)*(1-blend)+(player.y-25)*blend
local c=u<10 and 8 or(u<20 and 9 or 10)
z46(wx-cam_x,wy-cam_y,0.7+0.3*blend,z48(t),c,true)
end
end
function z50(t)
local dt=max(0,t-450)
local settle=min(1,dt/20)
local left=min(1,max(0,(dt-20)/45))
local sx=robot_entry_x or 56
local sy=robot_entry_y or 70
return sx+(16-sx)*left,sy+(66-sy)*settle,left
end
function z51(t)
if t>=515 then
memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
return
end
cls(0)
local dt=max(0,t-450)
local angle=1+min(1,dt/65)
local scale=1+min(1,dt/65)*1.65
local blend=min(1,dt/65)
local cy=(title_entry_y or 45)*(1-blend)+26*blend
local cx=(title_entry_x or 64)*(1-blend)+64*blend
if dt<65 then
z46(cx,cy,scale,angle,10,false)
local rx,ry=z50(t)
palt(0,false)palt(15,true)spr(0,rx,ry,2,2)palt()
else
memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
end
end
function z52()
decode_frame(title_frames[1],0x8000,0x2000)
memcpy(0xa000,0x8000,0x2000)
decode_frame(title_frames[2],0xa000,0x2000,true)
end
function decode_frame(data,dest,size,delta)
local pieces=split(data,"~",false)data=pieces[1]
for i=2,#pieces do
local p=pieces[i] local start=#data-tonum("0x"..sub(p,1,3))+1
data..=sub(data,start,start+tonum("0x"..sub(p,4,5))-1)..sub(p,6)
end
local pos=0
if not delta then memset(dest,0,size)end
for i=1,#data,2 do
local byte=tonum("0x"..sub(data,i,i+1))
local count=flr(byte/16)+1 local c=byte%16
for j=1,count do
local addr=dest+flr(pos/2)
poke(addr,bxor(peek(addr),shl(c,pos%2*4)))pos+=1
end
end
end
lab={width=192,target=100,capacity=20,seconds=180,
interval=18,lift_travel=28,platform_width=32,fixed_width=40}
function start_lab()
z53()
state="lab" tutorial=nil stage=2 frame=0 lab_time=0 gravity=1
has_device=false flip_cooldown=0
reverse_before=false jump_before=false interact_before=false p_before=stat(28,19)
charge=0 deposited=0 batteries={}sparks={}next_port=1
death_line=nil
player=z7(80,lab.platforms[1].y-16)
lab.lift={x=182-lab.platform_width,y=(lab.vertical_top+lab.vertical_bottom)/2,w=lab.platform_width,h=4}
lab.pits={{x=10,w=60,y=lab.height-8},{x=122,w=60,y=lab.height-8},{x=50,y=0,w=92,h=8}}
facing_left=false dialog=nil dialog_queue={}drone=nil
lab_camera()
brief_page=1 interact_before=stat(28,9)z61()
end
function z53()
platform_gap=28
local top=0 local instrument=8+2*platform_gap
lab.lift_top=instrument+platform_gap
lab.lift_bottom=lab.lift_top+lab.lift_travel
local low=lab.lift_bottom+3*platform_gap
lab.height=low+21
lab.platforms={{x=70,y=low,w=52,h=4},{x=10,y=low-platform_gap,w=lab.fixed_width,h=4},
{x=64,y=low-2*platform_gap,w=lab.platform_width,h=4},
{x=96,y=instrument,w=lab.fixed_width,h=4},{x=10,y=top,w=lab.fixed_width,h=8},
{x=58,y=instrument+platform_gap,w=lab.fixed_width,h=4},{x=10,y=lab.lift_bottom,w=lab.fixed_width,h=4},{x=182-lab.fixed_width,y=top,w=lab.fixed_width,h=8}}
lab.walls={{x=0,y=0,w=8,h=lab.height},{x=184,y=0,w=8,h=lab.height}}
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
function z54()
local out={}
for b in all(lab.walls)do add(out,b)end
for b in all(lab.platforms)do add(out,b)end
add(out,lab.lift)
return out
end
function lab_transport()
for m in all({lab.platforms[3]})do
local old=m.x local rider=player.grounded and z5(player,m)
local left=64
local right=lab.lift.x-lab.platform_width
m.x=left+flr((right-left)*(1+sin(frame/360))/2)
if rider then player.x+=m.x-old end
end
local l=lab.lift local old_y=l.y l.old_y=old_y
l.y=lab.vertical_top+(lab.vertical_bottom-lab.vertical_top)*(1+sin(frame/360))/2
if player.grounded and z5(player,{x=l.x,y=old_y,w=l.w,h=l.h})then
player.y+=l.y-old_y player.vy=0
end
end
function lab_fail(reason)
state="lab_dead" lab_reason=reason
death_line=death_lines[flr(rnd(3))+1] sfx(21,3)
end
function z55()
if not has_device then return false end
if flip_cooldown>0 then return false end
gravity=-gravity flip_cooldown=30 player.grounded=false
sfx(18,3)return true
end
function lab_move()
local p=player local old_x=p.x local landed=p.grounded
z8(gravity)
local g=level.player_g*gravity
local solids=z54()local dt=1/level.substeps
for i=1,level.substeps do
local ox=p.x local oy=p.y
p.x+=p.vx*dt
for b in all(solids)do
if p.y<b.y+b.h and p.y+p.h>b.y and p.x<b.x+b.w and p.x+p.w>b.x then
if ox+p.w<=b.x then p.x=b.x-p.w
elseif ox>=b.x+b.w then p.x=b.x+b.w end
p.vx=0
end
end
z19(p,g,dt)p.vy=mid(-8,p.vy,8)p.grounded=false
for b in all(solids)do
if p.x<b.x+b.w and p.x+p.w>b.x then
if p.vy>=0 and oy+p.h<=max(b.y,b.old_y or b.y)and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.grounded=gravity>0
elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h and p.y<=b.y+b.h then
p.y=b.y+b.h p.vy=0 p.grounded=gravity<0
end
end
end
end
z9(old_x,landed)
if abs(p.vx)>0.1 then facing_left=p.vx<0 end
lab_camera()
for h in all(lab.pits)do
if z5(p,z1(h))then lab_fail("was shredded")return end
end
if p.y+p.h>=lab.height then lab_fail("fell out of the lab")end
if p.y<=0 then lab_fail("fell into the upper abyss")end
end
function z56(kind,side)
local b=z10(kind,lab.ports[side])
sfx(side==1 and 19 or 22,3)return b
end
function z57()
local solids=z54()local dt=1/level.substeps
for b in all(batteries)do
for i=1,level.substeps do
local hit=false
if not b.rest then
z18(b,level.battery_g*gravity,dt)
for wall in all(solids)do if z5(b,wall)then hit=true break end end
end
if hit or b.y+b.h>=lab.height or b.y+b.h<=0 or b.x<8 or b.x+b.w>184 then
z12(b)del(batteries,b)break
elseif z5(player,b)and charge<lab.capacity then
charge=min(lab.capacity,charge+b.value)sfx(16,3)del(batteries,b)break
end
end
end
end
function z58()
if gravity>=0 or not player.grounded or not z5(player,lab.pod)then return end
if charge==0 then return end
deposited=min(lab.target,deposited+charge)charge=0
sfx(23,3)
if deposited>=lab.target then state="lab_clear" end
end
function z59()
local p_down=stat(28,19)
if state=="lab" and p_down and not p_before then
brief_page=nil deposited=lab.target charge=0 state="lab_clear"
sfx(23,3)p_before=true return
end
p_before=p_down
if brief_page then z62()return end
if state=="lab_dead" then
if btnp(5)then start_lab()end return
elseif state=="lab_clear" then
if btnp(5)then state="third" end return
end
lab_time+=1 frame+=1 flip_cooldown=max(0,flip_cooldown-1)
lab_transport()
local reverse_down=stat(28,26)
if reverse_down and not reverse_before then z55()end reverse_before=reverse_down
lab_move()
if state!="lab" then return end
if not has_device and z5(player,lab.device)then
has_device=true sfx(20,3)
end
if frame%lab.interval==1 then
z56(z6(rnd()),next_port)next_port=3-next_port
end
z57()
z13(sparks,0)
local interact_down=stat(28,9)
if interact_down and not interact_before then
z58()
end
interact_before=interact_down
if state=="lab" and lab_time>=lab.seconds*30 then lab_fail("time expired")end
end
function z60()
camera()pal()
if state=="lab_dead" then
cls(0)z40("WALL-E",52,30,8)
z40(death_line,64-#death_line*2,49,8)
print(lab_reason,64-#lab_reason*2,63,6)
print("x: restart",40,83,7)return
elseif state=="lab_clear" then
cls(0)print("lab charged",42,45,10)
print(deposited.."/"..lab.target,50,60,11)
print("x: continue",42,80,7)return
end
pal(2,133,1)pal(3,134,1)
camera(flr(cam_x),flr(cam_y))z42(1,lab.height)
circfill(98,40,23,0)circ(98,40,23,9)
circfill(98,40,16,2)circ(98,40,16,10)
z64("3,87,40,109,40,9;3,98,29,98,51,9")
circfill(98,40,5,0)
z41(86,104)z41(160,11)
z64("1,50,0,141,7,0")
for i,b in ipairs(lab.platforms)do z43(b,i==3)end
z43(lab.lift,true)
for h in all(lab.pits)do z36(h)end
if not has_device then
local d=lab.device
palt(0,false)sspr(120,48,8,10,d.x,d.y,8,10)palt()
end
local pod=lab.pod
z44(pod,true)
if z5(player,pod)then print("f: unload",pod.x,pod.y+12,11)end
if z5(player,lab.device)then print("w: reverse",lab.device.x-12,lab.device.y-8,7)end
print(deposited.."/"..lab.target,pod.x,pod.y+pod.h+4,10)
for side=1,2 do local port=lab.ports[side]
z0("emitter_idle",port.x-(side==1 and 13 or 2),port.y-8,side==2)
end
palt(0,false)palt(15,true)
for b in all(batteries)do
sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h)
end
palt()
for p in all(sparks)do pset(p.x,p.y,p.c)end
z35()camera()draw_charge()
local seconds=max(0,ceil(lab.seconds-lab_time/30))
print(seconds.."s",98,3,seconds<=10 and 8 or 7)
if brief_page then z63()end
end
lab_pages={{"WALLE","Alert! Gravity\nsensor error.\nComponents damaged.",10,0,0},
{"WALLE","Wrong location!\nWhere am I?",10,0,0},
{"Eva","Silly robot, your\ngravity sensor is\nfine. That explosion\nscrambled the force",12,0,64},
{"Eva","field here.",12,0,64},
{"WALLE","What do I do? I need\nto get back to work\nas soon as possible.",10,0,0},
{"Eva","Forget those scrap\nbatteries. You are\njust one step away\nfrom escaping this",12,0,64},
{"Eva","junkyard!",12,0,64},
{"WALLE","Escaping?",10,0,0},
{"Eva","Yes. Go find...",12,0,64},
{"Eva","Oh no, he is coming.\nI have to cut the\nconnection. Listen\non port 42. I sent",12,0,64},
{"Eva","you the key.",12,0,64},
{"WALLE","Radio?",10,0,0},
{"SIGNAL","[Radio static]",6,3,64},
{"Dr.Red","Damn it! The whole\ngravity lab force\nfield is a mess.",8,0,96},
{"Dr.Red","First, find the\ngravity sensor.",8,1,96},
{"Dr.Red","Then restore the\npower supply.",8,2,96},
{"SIGNAL","[Radio static]",6,3,64}}
function z61()
brief_age=0
if lab_pages[brief_page][4]==3 then sfx(4,3)end
end
function z62()
brief_age+=1
local f=stat(28,9)local radio=lab_pages[brief_page][4]==3
if(radio and brief_age>=45)or(not radio and f and not interact_before)then
brief_page+=1
if brief_page>#lab_pages then
brief_page=nil jump_before=stat(28,44)reverse_before=stat(28,26)
else z61()end
end
interact_before=f
end
function z63()
local p=lab_pages[brief_page]
z64("1,0,72,127,127,0")
rect(0,72,127,127,p[3])
z40(p[1],41,78,p[3])
if p[4]!=3 then
local w=p[5]==0 and 16 or 32
palt(0,false)palt(15,true)sspr(p[5],p[5]==0 and 0 or 96,w,w,4,84,32,32)palt()
end
local y=89
for row in all(split(p[2],"\n",false))do z40(row,41,y,7)y+=7 end
if p[4]==1 then
z64("1,108,104,115,115,12;2,109,105,114,114,7")
print("w",110,108,0)
elseif p[4]==2 then
palt(0,false)sspr(0,96,24,28,102,104,12,14)palt()
elseif p[4]==3 then
for i=1,5 do
local y=74+(brief_age*7+i*13)%44
line(2,y,125,y,i%2==0 and 5 or 0)
end
end
if p[4]!=3 then z40("F: Next",96,121,6)end
end
paint_ops={rectfill,rect,line,pset}
function z64(data)
for row in all(split(data,";"))do
local p=split(row)paint_ops[p[1]](p[2],p[3],p[4],p[5],p[6])
end
end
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
ffffffffffffffffffffffa009fffffffffffffffffffffffffffff0555ffffff0555fffff05550f000000000000000066666666666666666666666666666666
ffffff9aaaaaaa9ffffffa0aa09ffffff99999fffffff000ffffff49900ffffff005500055505050222222222222222255555555555555555555555555555555
ff5555900000009fffffa000aaaffffffa000afff9440505fffff4aa9900fffff05500004455005f222222222222222250555565505555655055556550555565
ff555590a000a09ffffa0000aafffffffa0aaaff99aa9555fffff9aaa9905fffff0999999905500f222222222222222200000000000000000000000000000000
ff555590a000a09fff90aa0aaff9fffffa000aff90aa9055ffff990aaa994500ff4aaaaaaa4444ff222222222222222255555555555555555555555555555555
ff00559aaaaaaa9fff590aaaff9994fffa000aff90aa900ff9aff990aaa99555ff4aaaaaaa4404ff222222222222222200000000005550000055500000555000
fffff0040ffffffff5559aa0f990aa4ffa000aff95aa900f90aaff995aaa0055ff9900550a4414ff222222222222200000000000005550000055500000555000
ffffff040fffffff55555940990aaa90fa0aaa0095aa900f0aaaaff990a44550fff99999994444ff22222222222220000555555005ccc55005ccc55005ccc550
ff44449999999fff5555500995aaa995fa000a4490aa945f0a00aa0499444450fffffff040ffffff002222222222223000000000000700000007000000070000
ff4144a0550099fff500ff490aaa9905f99999009aaa945fa0000aa404440040fffffff0400fffff222222222222232300000000000c0000000c0000000c0000
ff4044aaaaaaa4ffff0ff444aaa99005ff55550f44440550fa00a0a90f4414fff9aaaaaaa95500ff222222222222323200000000000c0000000c0000000c0000
ff4444aaaaaaa4ffffff44444a9900ffff5555ff44445505ffa000955ff44ffff90a000a095555ff222222222222232300000000000c0000000c0000000c0000
ff00559999990fffffff410440940fffff5550ff41045055fffa095550fffffff90a000a095555ff222222222222323200000000000000000000000000000000
ff500544000550fffffff4045055ffffff5550ff44440005ffff9555500ffffff9000000095555ff222222222223232300000000000000000000000000000000
f0505055005500ffffffff455550ffffffffffffffff0550ffffff5555fffffff9aaaaaaa9ffffff555555555555353500000000000000000000000000000000
ff05550fff5550ffffffff000550ffffffffffffffffff0ffffffff55fffffffffffffffffffffff222222222223232300000000000000000000000000000000
66666666666666666550000566666666666666665555555550000005222222222222222222222222050002225500005525222222222222222222225555555522
aaa0000a5666666665500005aaa0000a555555550000000050000005255555555555555555555552050005555500005525222222222222222222225565555522
aa0000aa5555555565500005aa0000aa655000050550055050000005250000000000000000000052050000005050050525222222222222222222225555555522
a0000aaa5000000065500005a0000aaa655000050550055050000005252222222222222222222252050002225050050525222222222222222222225555555522
55555555500000506550000555555555655000050550055050000005252222222222222222222252050002225050050525222222222222222222225205000222
00000000500000006550000500000000655000050550055050000005252222222222222222222252050002225005500525222222222222222222225205000222
00000050555555556550000500000050655000050550000050000005252222222222222222222252050002225005500525222222222222222222225205000222
00000000500000006550000500000000655000050550000050000005252222222222222222222252050002225005500525222222222222222222225205000222
55555555555555552222225222222225000000000000000050055005050002220000000000000000000000000000000000000000000000009999999925000000
50000000000000052222225222222225055555555555555050055005050002226666666666650000666666666665000066666666666500009599999925222222
50000055550000052222225222222225050000000000005050055005050002225111111111150000511111111115000051111111111500009999999925222222
50005555505500052222225222222225050555550500005050500505050002225111111111150000511111111115000051111111111500005000000525222222
500505555000500522222252222222220505000505009050505005050500022251ddddddd115000051ddddddd115000051ddddddd11500005000000525222222
500500550005500522222252222222220505555505000050505005050500022251d11111d199990051d11111d199990051d11111d19999005000000525202222
505000550555550522222252222222220505000505000050550000550500022251d11111d191110051d11111d191110051d11111d191aaaa5000000525220022
50550006655555052222225222222222050555550500a050550000550500022251d11c11d191110051d11c11d191c10051d11c11d191aaa75000000525222200
505555566000550500000000000000520505000505000050050000000500000051d11111d191110051d11111d191110051d11111d191aaaa0022222200000000
505555505500050522222222222222520505555505000050050002220500022251d11111d191110051d11111d191110051d11111d191aaaa2200222200000000
500550005500500522222222222222520500000005000050050002220500022251ddddddd199990051ddddddd199990051ddddddd19999002222022205555550
50050005555050052222222222222252050000000500005005000222050002225111111111150000511111111115000051111111111500002222200205dddd50
50005505555500052222222222222252050000000500005005000222050002225111111111150000511111111115000051111111111500002222222005d77d50
50000055550000052222222222220252050000000500005005000222050002225111111111150000511111111115000051111111111500002222200295dddd59
50000000000000052222222222002252055555555555555005000022050002225555555555550000555555555555000055555555555500002222022205dddd50
55555555555555552222222200222252000000000000000005000200050002220000000000000000000000000000000000000000000000002200222205deed50
ff66fffffff66ffffff66fff22222200050002002522222200222222000000000000000000000000000000002222220022222255555555222222225205dddd50
f0560fffff056fffff0560ff222200220500002225222200222222220a0700800a0000800a0000800a0000002222222200222255655555000022225205555550
056650fff05660fff056650f22202222050002222522002222222222000700000007000000000000000000002222222222002255555555222200225200555500
09aa90ff0599950f05699650200222220500022225202222222222220aaaaa0000aaa00000000000000000002222222222220255555555222222025200000000
09a790ff09aaa90f09aaaa9002222222050002222522222222222222000700000007000000000000000000002222222222222252050002222222225200000000
09a790ff09a7a90f09a77a9020022222050002222522222222222222000700000000000000000000000000002222222222222252050002222222225200000000
09aa90ff09a7a90f09a7aa9022202222050002222555555555555555080000a0080000a0080000a0080000005555555555555552050005555555555200000000
056650ff09aaa90f09a7aa9022220022050000222222222222222222000000000000000000000000000000002222222222222222050002222222222200000000
f0990fff0599950f09aaaa9000222225555555009999999922222222500005000005022222222222000000555555550000000005555555000500000500000052
fffffffff05660ff09aaaa9022222225655555229599999922222222500005000005002222222222222222556555552222222225655555222500000522222252
ffffffffff990fff0569965022222225555555229999999922222222500000500055000022222222222222555555552222222225555555222250005022222252
fffffffffffffffff056650f22222225555555225000000522222222500000055500550002222222222222555555552222222225555555222225550002222252
ffffffffffffffffff0990ff22222222050002225000000522222222500000052200005000022222222222520500022222222222050002222220005002222252
ffffffffffffffffffffffff22222222050002225000000555222222500000052222000550055522222202520500022222222222050002222222005002220252
ffffffffffffffffffffffff55555555050005555000005000522222500000052222200005500052220022520500002222222222050002222222005000002252
ffffffffffffffffffffffff22222222050002225000050000052222500000052222222005000005002222520500020022222222050002222222000500222252
22222005000222520500022205000200222222050005055222500000052222222255000055222222225005500522222200999999990000000050000005222200
22220000500222520500020005000222222222225000525255500000055555552255000055222222225005500522222222959999992222222250000005220022
22202200500222520500002205000222222222222555525200500000050000002250500505222222225005500522222222999999992222222250000005202222
20022200500022520500022205000222222222222222055222500000052222222250500505222222225050050522222222500000052222222250000005022222
02222200055522520500022205000222222222222222225222500000052222222250500505222222225050050522222222500000052222222250000005222222
20022220500052520500022205000222222222222222225222500000052222222250055005222222225050050522222222500000052222222250000005022222
22202225000005520500055505000555555555555555555222500000052222222250055005222222225500005522222222500000052222222250000005202222
22220025005005520500022205000222222222222222222222500000052222222250055005222222225500005522222222500000052222222250000005220022
00550000552222002250055005222222222222222299999999222222222225002222225222500000052222220500000555555500005500005500000022222005
22550000552222225550055005555555222222222295999999222222222225002222225222500000052222222500000565555522225500005522222222222000
22505005052222220050055005000000222222222299999999222222222222502222225222500000052222222250005055555522225050050522222222222200
22505005052222222250500505222222222222222250000005222222222222250222225222500000052222222225550005555522225050050522222222222200
22505005052222222250500505222222222222222250000005222222222222220002225222500000052222222220005005000222225050050522222222222200
22500550052222222250500505222222222222252250000005222222222222225005555222500000052222222222005005000222225005500522222222222250
55500550055555552255000055222222222222502250000005222222222222220550005222500000052222222200005000000022225005500522222222222255
22500550052222222255000055222222222225002250000005222222222222220500000522500000052222220022000500000200225005500522222222222255
00000222005005500522220022222255000505220099999999222200222222000000000000000000000002220000000052222222022225000000000052222222
50000222225005500522002200222252500052002295999999222222222222005555555555555500000002222222220052222222202225000000022252222222
50000222225005500520222222002252055550222299999999222222222222005222222222222500000002222222220052222222220225000000022252222222
50000222225050050502222222220252050005222250000005222222222222005202222222222500000002222222220052222222222025000000022252222222
05550222225050050522222222222252050002522250000005222222222222005220222222222500000002222222220052222222222225000000022252222222
50005222225050050502222222222252050002222250000005222222222222005222022222222500000002222222020052222222222225000000022252222222
00000522225500005520222255555552050005555550000005555555222222005222202222222500000002222200220052222222222225000000022255555555
00500522225500005522002222222222050002222250000005222222222222005222220022222500000002220022220052222222222225000000022200000000
00000000000000000000000022222500666666666666666666666666666666660000000000000000000000000000000055555555555555555555555555555555
00000000000000000000000022222500a505a505ffffffffffffffffa505a5050000000000006777777600000000000050000000000000000000000000000005
055555500000000005555550222225005a505a50ffffffffffffffff5a505a500000000006777777777777600000000050888888800000000000000000000005
050000000bbbbbb000000050222225005555555fffffffffffffffff5555555f0000000677777777777777776000000050000000000000000000000000000005
05600000000000000000065022222500555f555fffffffffffffffff555f555f0000006777777777777777777600000050000000000000000000000000000005
05000000000000000000005022222500555f5f5fffffffffffffffff555f5f5f0000067777777777777777777760000050000000000000000000000000000005
050002222222222222200050555555005f5f5f5fffffffffffffffff5f5f5f5f0000677777700000000007777776000050000000000000000000000000000005
050702333333333333207050000000005f5fff5fffffffffffffffff5f5fff5f0006777700000000000000007777600050000000000000000000000000000005
050b0222222222222220b050000002005f5fff5fffffffffffffffff5f5fff5f0006770000000000000000660077600050000000000000000000000000000005
050b0222222222222220b05000000022ff5fff5fffffffffffffffffff5fff5f0067700000000000000000005507760050777777777700000000777777777705
050b022222222b222220b05000000222ff5fffffffffffffffffffffff5fffff006700000ccc00000000ccc00000760050055555555000888880055555555005
050b02222222bb222220b05000000222ffffffffffffffffffffffffffffffff00670000c777c000000c777c0000760050055555555088888888855555555005
050b02222222bb222220b05000000222ffffffffffffffffffffffffffffffff00670000ccccc000000ccccc00007600500000600008eeeeeeee880000600005
050b0222222bbbbbb220b05000000222ffffffffffffffffffffffffffffffff00670000c777c000000c777c0000760050000006008888888888888006000005
050b0222222bbbbb2220b05000000222ffffffffffffffffffffffffffffffff006770000ccc00000000ccc00007760050000000608888888888888060000005
050b022222bbbbb22220b05000000022ffffffffffffffffffffffffffffffff0006770000000000000000000077600050000000088888888888888800000005
050b02222222bb222220b05052222222222225000000020000000222000000000006777700000000000000007777600050000000088000066600008800000005
050b02222222bb222220b05052222222222225000000002200000222000000000000677777700000000007777776000050000000088000667660008800000005
050b0222222bb2222220b05052222222222225000000022200000222000000000000067777777777777777777760000050000000088000666660008800000005
050b0222222b22222220b05052222222222225000000022200000222000000000000000677777777777777776000000050000000088000666660008800000005
050b022222b222222220b05052222222222225000000022200000222000000000000000000677777777776000000000050000000008000066600008000000005
050b0222222222222220b05052222222222225000000022200000222000000000000007660677777777776066700000050000000008888888888888000000005
05000222222222222220005055555555555555000000022200000222000000000000007660677777777776066700000050000000000888888888880000000005
05600000000000000000065000000000000000000000002200000222000000000000007660067777777760066700000050000000000088888888800000000005
05000000000000000000005000000000000000000000000000000000000000000000007660067777777760066700000050000000000055555555500000000005
0555bbbbbbbbbbbbbbbb555000000000000000000000000000000000000000000000007660006777777600066700000050000000000055855555500000000005
00000333333333333330000000000000000000000000000000000000000000000000007660006777777600066700000050000000000000000000000000000005
05555555555555555555555000000000000000000000000000000000000000000000000000000677776000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000067760000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000888888805
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000005
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000055555555555555555555555555555555
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
46474848494a4846494748484947484a494648484947484646474848494a9697494748484947484a49464848494748460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4b4c4d4d4e4f4d4b524c4d4d524c534f524b4d4d524c4d4b4b4c4d4d4e4f9899524c4d4d524c534f524b4d4d524c4d4b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
564c4d4d52574d56524c4d4d524c4d5752564d4d524c4d56564c4d4d52579a9b524c4d4d524c4d5752564d4d524c4d560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
5e5f62626366625e635f6262635f6267635e6262635f625e5e5f626263669c9d635f6262635f6267635e6262635f625e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
464c6e7352576e46524c6e73524c6e7452466e73524c6e46464c6e7352579e9f524c6e73524c6e7452466e73524c6e460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4b75767b7c7d764b7e75767b7e7583847e4b767b7e75764b4b75767b7c7da0a17e75767b7e7583847e4b767b7e75764b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
56474848494a4856494748484947484a495648484947485656474848494aa2a3494748484947484a49564848494748560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
5e4c4d4d52574d5e524c4d4d524c4d575285864d524c4d5e5e4ca4865257a5a6524c4d4d524c4d57525e4d4d524c4d5e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
464c4d4d52574d46524c4d4d524c4d5752878889524c4d46464ca788a857a9aa524c4d4d524c4d5752464d4d524c4d460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4b5f62628a8b624b635f6262635f8c8d634b628e8f5f624b4b5f6262abacadae635f6262635f8c8d634b6262635f624b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
564c6e7352576e56524c6e73524c6e7452566e90914c6e56564c6e73afb0b1b2524c6e73524c6e7452566e73524c6e560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
5e75767b7e92765e7e75767b7e7576937e5e76949575765e5e75767bb3b4b5b67e75767b7e7576937e5e767b7e75765e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
46474848494a4846494748484947484a494648484947484646474848494a9697494748484947484a49464848494748460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4b4c4d4d4e4f4d4b524c4d4d524c534f524b4d4d524c4d4b4b4c4d4d4e4f9899524c4d4d524c534f524b4d4d524c4d4b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
564c4d4d52574d56524c4d4d524c4d5752564d4d524c4d56564c4d4d52579a9b524c4d4d524c4d5752564d4d524c4d560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
5e5f62626366625e635f6262635f6267635e6262635f625e5e5f626263669c9d635f6262635f6267635e6262635f625e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
464c6e7352576e46524c6e73524c6e7452466e73524c6e46464c6e7352579e9f524c6e73524c6e7452466e73524c6e460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4b75767b7c7d764b7e75767b7e7583847e4b767b7e75764b4b75767b7c7da0a17e75767b7e7583847e4b767b7e75764b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000056474848494aa2a3494748484947484a49564848494748560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000005e4c4d4d5257a5a6524c4d4d524c4d57525e4d4d524c4d5e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000464c4d4d5257a9aa524c4d4d524c4d5752464d4d524c4d460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004b5f62628a8badae635f6262635f8c8d634b6262635f624b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000564c6e735257b1b2524c6e73524c6e7452566e73524c6e560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000005e75767b7e92b5b67e75767b7e7576937e5e767b7e75765e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000046474848494a9697494748484947484a49464848494748460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004b4c4d4d4e4f9899524c4d4d524c534f524b4d4d524c4d4b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000564c4d4d52579a9bb7b8b9b8b9b8b9ba52564d4d524c4d560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000005e5f626263669c9dbbbcbdbcbdbcbdbe635e6262635f625e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000464c6e7352579e9fb7bfc3bfc3bfc3d352466e73524c6e460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
