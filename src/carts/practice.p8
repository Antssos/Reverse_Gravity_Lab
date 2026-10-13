pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
calculation_cache={}
calculation_ops={["+"]=function(a,b)return a+b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z0(code)
local kind=sub(code,1,1)local p=split(sub(code,2),".",false)
return{kind,tonum(p[1]),kind=="d" and tonum(p[2])or p[2]}
end
function z1(code)
local out={}
for token in all(split(code,",",false))do
local kind=sub(token,1,1)local rest=sub(token,2)
local step
if kind=="r" or kind=="d" or kind=="v" then
local ref=z0(token)
step={kind=="v" and 1 or kind=="r" and 2 or 3,ref[2],ref[3]}
elseif kind=="f" then
local p=split(rest,":",false)step={4,calculation_ops[p[1]] or _ENV[p[1]],tonum(p[2])}
elseif kind=="j" then step={5,sub(rest,1,1)=="a",tonum(sub(rest,2))}
else
local value
if kind=="n" then value=tonum(rest)
elseif kind=="s" then value=rest
elseif rest=="t" then value=true
elseif rest=="f" then value=false end
step={0,value}
end
add(out,step)
end
return out
end
function z2(code,vars)
local stack=code.stack or{}code.stack=stack local n=0 local i=1
while i<=#code do
local step=code[i] local op=step[1]
if op==0 then n+=1 stack[n]=step[2]
elseif op==1 then n+=1 stack[n]=vars[step[2]]
elseif op==2 then n+=1 stack[n]=vars[step[2]][step[3]]
elseif op==3 then n+=1 stack[n]=vars[step[2]][vars[step[3]]]
elseif op==4 then
local first=n-step[3]+1
local value=step[2](unpack(stack,first,n))n=first stack[n]=value
elseif(not stack[n])==step[2] then i+=step[3]
else stack[n]=nil n-=1 end
i+=1
end
return stack[n]
end
function z3(data,...)
local vars={...}local program=calculation_cache[data]
if not program then
program={}
for row in all(split(data,";",false))do
local p=split(row,"|",false)
add(program,{z0(p[1]),z1(p[2])})
end
calculation_cache[data]=program
end
for step in all(program)do
local target=step[1]
local key=target[1]=="d" and vars[target[3]] or target[3]
vars[target[2]][key]=z2(step[2],vars)
end
end
function z4(data,...)
local program=calculation_cache[data]
if not program then program=z1(data)calculation_cache[data]=program end
return z2(program,{...})
end
function z5(keys,...)
local out={}
z6(out,keys,...)
return out
end
function z6(out,keys,...)
local values={...}
if #values==0 then
for row in all(split(keys,"|",false))do
local pair=split(row,":",false)local v=pair[2]
if sub(v,1,1)=="s" then v=sub(v,2)
elseif v=="t" then v=true
elseif v=="f" then v=false
elseif v=="e" then v={}
else v=tonum(v)end
out[pair[1]]=v
end
return
end
for i,key in ipairs(split(keys,",",false))do out[key]=values[i] end
end
third_effects=split("59,60,61,19,20,62,22,63")
function z7(id)
sfx(stage==3 and third_effects[id-15] or id,3)
end
function z8(key,field)
local down=stat(28,key)local edge=down and not _ENV[field]
_ENV[field]=down return edge
end
function z9(body,list,ignore,inclusive)
local hit=inclusive and z18 or z79
for b in all(list)do if b!=ignore and hit(body,b)then return true end end
end
function z10(body,speed,inclusive)
local axis=body.axis local pos=body[axis]+body.dir*speed
if z4("v1,r2.hi,f>:2,jo5,v3,ja3,v1,r2.hi,f==:2",pos,body,inclusive)then pos=body.hi z3("r1.dir|n0,n1,f-:2",body)end
if z4("v1,r2.lo,f<:2,jo5,v3,ja3,v1,r2.lo,f==:2",pos,body,inclusive)then pos=body.lo body.dir=1 end
body[axis]=pos
end
function z11(data)
local out={}
for row in all(split(data,";",false))do add(out,split(row,"|"))end
return out
end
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
function z12(name,x,y,flip)
local a=asset[name] local size=a>=80 and a<=92 and 2 or 1
if a<=86 then palt(0,false)end
spr(a,x,y,size,size,flip)palt()
end
function z13(data)
local out={}
for row in all(split(data,";",false))do add(out,z5(row))end
return out
end
level=z5("target:100|capacity:20|interval:36|battery_g:0.012|player_g:0.36|energy:0.98|width:192|left:8|right:184|ceiling:16|floor:108|speed:3.2|accel:0.8|jump:0|robot_size:16|substeps:4")
z3("r1.jump_height|r1.robot_size,n2,f*:2;r1.jump|n2,r1.player_g,f*:2,r1.jump_height,n0.05,f+:2,f*:2,fsqrt:1",level)
types=z13("mass:1|value:1|w:6|h:9;mass:2|value:2|w:7|h:11;mass:4|value:3|w:8|h:13")
ports=z13("x:16|y:26|dir:1;x:176|y:36|dir:-1")
pits=z13("x:40|w:24;x:128|w:24")
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}
function z14(h)
return z5("x,y,w,h",h.x+1,h.y or 113,h.w-2,h.h or 8)
end
function z15()
for h in all(pits)do
if z18(player,z14(h))then z17()return true end
end
return false
end
function z16(b)
for h in all(pits)do
if z4("r1.x,r2.x,f>=:2,ja7,r1.x,r1.w,f+:2,r2.x,r2.w,f+:2,f<=:2",b,h)then return h end
end
end
function z17()
if state=="dead" then return end
death_line=death_lines[z4("n3,frnd:1,fflr:1")+1]
state="dead" player.grounded=false dialog=nil
music(-1,300)
end
function _init()
poke(0x5f2d,1)
start_round()
if stat(6)=="cinematic" then
tutorial=nil delivery_unlocked=true collection_guidance=true
deposited=100 z27()
elseif stat(6)=="level3" then
z75()
elseif stat(6)=="level2" then
start_lab()music(7,0,7)
end
end
function start_round()
if third_resources_ready then reload(0,0,0x3000)third_resources_ready=nil end
stage=1 tutorial_cached=nil
player=z20(80,92)
z6(_ENV,"batteries:e|sparks:e|charge:0|deposited:0|interact_before:f|p_before:f|jump_before:f")deposit_notice=0
recycler=z5("x:84|y:80|w:24|h:28")
z6(_ENV,"frame:0|next_port:1|cam_x:0|cam_y:0|facing_left:f")
z32()
drone={x=player.x+26,y=player.y-18}
z6(_ENV,"state:splay|death_line:n|dialog:n|accident_age:0|crack_x:44|roof_blast_width:104|debris:e|smoke:e|fade:0")
reverse_origin_x=nil reverse_origin_y=nil
z6(_ENV,"tutorial:sintro|tutorial_page:1|delivery_unlocked:f")
collection_guidance=false f_before=stat(28,9)
z54()
z61()
music(0,300,7)
end
function z18(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function z19(n)
return z4("v1,n0.5,f<:2,ja1,n1,jo7,v1,n0.8,f<:2,ja1,n2,jo1,n3",n)
end
function z20(x,y)
return z5("x,y,w,h,vx,vy,grounded,tread,jump_age,land_age,immune",x,y,level.robot_size,level.robot_size,0,0,true,0,0,0,0)
end
function z21(direction)
local p=player local dir=0
if stat(28,4)then dir-=1 end
if stat(28,7)then dir+=1 end
z3("r1.vx|r1.vx,n0,r2.accel,f-:2,v3,r2.speed,f*:2,r1.vx,f-:2,r2.accel,fmid:3,f+:2",p,level,dir)
if z8(44,"jump_before")and p.grounded then
z3("r1.vy|n0,v2,f-:2,r3.jump,f*:2;r1.grounded|bf;r1.jump_age|n0",p,direction,level)z7(17)
end
z3("r1.land_age|n0,r1.land_age,n1,f-:2,fmax:2",p)
end
function z22(old_x,was_grounded)
local p=player
z3("r1.tread|r1.tread,r1.x,f+:2,v2,f-:2,n6,f%:2",p,old_x)
if not p.grounded then p.jump_age+=1 end
if p.grounded and not was_grounded then p.land_age=5 end
end
function z23(kind,p)
local t=types[kind]
local speed=z4("n2,r1.energy,f*:2,r2.mass,f/:2,fsqrt:1",level,t)
local b=z5("x,y,w,h,vx,vy,value",z4("r1.x,r2.w,n2,f/:2,f-:2",p,t),z4("r1.y,r2.h,n2,f/:2,f-:2",p,t),t.w,t.h,p.dir*speed,0,t.value)
add(batteries,b)
return b
end
function z24(b)
for i=1,6 do
add(sparks,z5("x,y,vx,vy,life,c",z4("r1.x,r1.w,n2,f/:2,f+:2",b),z4("r1.y,r1.h,n2,f/:2,f+:2",b),z4("n2,frnd:1,n1,f-:2"),z4("n0,n2,frnd:1,f-:2"),12,10))
end
end
function z25(list,g)
for p in all(list)do
z3("r1.x|r1.x,r1.vx,f+:2;r1.y|r1.y,r1.vy,f+:2;r1.vy|r1.vy,v2,f+:2;r1.life|r1.life,n1,f-:2",p,g)
if p.life<=0 then del(list,p)end
end
end
function z26(b,c)
z97("1|0:1,0:2,-1:1:3,-1:2:4,0:5",b.x,b.y,b.w,b.h,c)
end
function z27()
if state!="play" then return end
state="delivery_wait" delivery_wait=30
end
function z28()
z6(_ENV,"state:saccident|accident_age:0|sparks:e")player.vx=0
music(-1,1200)
end
function z29()
frame+=1
if player.falling_pit then
z30(player,level.player_g,1)
z32()
z15()
return
end
local goal=recycler.x+recycler.w/2-player.w/2
local old_x=player.x
z3("r1.x|r1.x,n0,n2,f-:2,v2,r1.x,f-:2,n2,fmid:3,f+:2;r1.vx|r1.x,v3,f-:2;r1.tread|r1.tread,r1.vx,f+:2,n6,f%:2;r1.y|r1.y,r1.vy,r4.player_g,n2,f/:2,f+:2,f+:2;r1.vy|r1.vy,r4.player_g,f+:2",player,goal,old_x,level)
if z4("r1.y,r1.h,f+:2,r2.floor,f>=:2",player,level)then
z3("r1.y|r2.floor,r1.h,f-:2;r1.vy|n0;r1.grounded|bt",player,level)
end
z32()
if z4("r1.x,v2,f-:2,fabs:1,n1,f<:2,ja1,r1.grounded",player,goal)then z28()end
end
function z30(b,ay,dt)
z3("r1.x|r1.x,r1.vx,v2,f*:2,f+:2",b,dt)
z31(b,ay,dt)
end
function z31(b,ay,dt)
z3("r1.y|r1.y,r1.vy,v2,f*:2,v3,v2,f*:2,v2,f*:2,n2,f/:2,f+:2,f+:2;r1.vy|r1.vy,v3,v2,f*:2,f+:2",b,dt,ay)
end
function z32()
z3("r1.cam_x|n0,r2.x,r2.w,n2,f/:2,f+:2,n64,f-:2,r3.width,n128,f-:2,fmid:3;r1.cam_y|r1.state,saccident,f==:2,ja5,n0,r2.y,n70,f-:2,fmin:2,jo1,n0",_ENV,player,level)
end
function z33()
local p=player
local was_grounded=p.grounded local old_x=p.x
z21(1)
local g=level.player_g
local dt=1/level.substeps
for i=1,level.substeps do
local old_bottom=p.y+p.h
z30(p,g,dt)
if p.x<level.left then p.x=level.left p.vx=0 end
if z4("r1.x,r1.w,f+:2,r2.right,f>:2",p,level)then z3("r1.x|r2.right,r1.w,f-:2;r1.vx|n0",p,level)end
if p.y<level.ceiling then p.y=level.ceiling p.vy=z4("n0,r1.vy,fmax:2",p)end
p.grounded=false
if z4("r1.y,r1.h,f+:2,r2.floor,f>=:2,ja3,r1.vy,n0,f>=:2",p,level)then
local gap=z16(p)
if z4("r1.falling_pit,fnot:1,ja2,v2,fnot:1,ja3,v3,r4.floor,f<=:2",p,gap,old_bottom,level)then
z3("r1.y|r2.floor,r1.h,f-:2;r1.vy|n0;r1.grounded|bt",p,level)
elseif gap then
p.falling_pit=gap
end
end
if p.falling_pit then
local h=p.falling_pit local old=p.x
z3("r1.x|r2.x,r1.x,r2.x,r2.w,f+:2,r1.w,f-:2,fmid:3",p,h)
if p.x!=old then p.vx=0 end
end
if z15()then break end
end
z22(old_x,was_grounded)
z32()
end
function _update()
if stage==3 then z95()return end
if z4("r1.state,slab,f==:2,jo3,r1.state,slab_dead,f==:2,jo3,r1.state,slab_clear,f==:2",_ENV)then z66()return end
local p_down=stat(28,19)
if z4("r1.state,splay,f==:2,ja1,v2,ja2,v3,fnot:1",_ENV,p_down,p_before)then
tutorial=nil deposited=level.target charge=0 dialog=nil
z3("r1.x|r2.x,r2.w,n2,f/:2,f+:2,r1.w,n2,f/:2,f-:2;r1.y|r3.floor,r1.h,f-:2",player,recycler,level)z6(player,"vy:0|grounded:t|falling_pit:n")
z28()z32()p_before=true return
end
p_before=p_down
if tutorial then z47()return end
if state=="dead" then
if btnp(5)then start_round()end
return
end
if drone then z37()end
if state=="delivery_wait" then
frame+=1 z33()delivery_wait-=1
if state=="dead" then return end
if delivery_wait<=0 then state="approach" end
return
end
if state=="approach" then z29()return end
if state=="title" then
frame+=1
if btnp(5)then start_lab()end
return
end
if state=="accident" then z41()return end
if state!="play" then return end
frame+=1
z33()
if state=="dead" then return end
if z4("r1.frame,r2.interval,f%:2,n1,f==:2",_ENV,level)then
z23(z19(rnd()),ports[next_port])
next_port=3-next_port
end
z89(batteries,false)
if z4("r1.charge,r2.capacity,f>=:2,ja2,v3,fnot:1",_ENV,level,collection_guidance)then
collection_guidance=true tutorial="delivery" tutorial_page=1
f_before=stat(28,9)player.vx=0
return
end
z25(sparks,0.08)
if z8(9,"interact_before")then z35()end
z3("r1.deposit_notice|n0,r1.deposit_notice,n1,f-:2,fmax:2",_ENV)
end
function z34()
return player.grounded and z18(player,recycler)
end
function z35()
if tutorial or not delivery_unlocked or state!="play" or not z34()or charge<level.capacity then return end
z3("r1.deposited|r2.target,r1.deposited,r1.charge,f+:2,fmin:2;r1.charge|n0;r1.deposit_notice|n30",_ENV,level)
z7(16)
if deposited>=level.target then z27()end
end
function z36()
local r=recycler
z53(r,false)
local lit=deposit_notice>0
z97("1|6:1,4:2,17:1,5:2,0:3;4|20:1,3:2,0:3",r.x,r.y,z4("v1,ja1,n7,jo1,n11",lit))
if lit then
z97("3|6:1,8:2,17:1,0:3,11",r.x,r.y,z4("r1.y,n8,f+:2,r2.frame,n3,f%:2,f+:2",r,_ENV))
end
if not tutorial and z34()and state=="play" then
if delivery_unlocked and charge>=level.capacity then
z97("17|~Press F: Deliver,0:1,-15:2,11",z4("r1.x,r1.w,n2,f/:2,f+:2,n32,f-:2",r),r.y)
end
local progress="["..deposited.."/"..level.target.."]"
z97("17|0:1,0:2,-8:3,6",progress,z4("r1.x,r1.w,n2,f/:2,f+:2,v2,f#:1,n2,f*:2,f-:2",r,progress),r.y)
end
end
function z37()
local side=facing_left and -10 or player.w+10
local tx=z4("n12,r1.x,v2,f+:2,r3.width,n12,f-:2,fmid:3",player,side,level)
if z4("r1.state,saccident,f==:2,ja3,r1.accident_age,n150,f>=:2,ja3,r1.accident_age,n270,f<:2",_ENV)then
tx=cam_x+64
end
local ty=player.y-15+z4("r1.frame,n25,f/:2,fsin:1",_ENV)*3
if state!="accident" then ty=z4("n26,v1,n103,fmid:3",ty)end
z3("r1.x|r1.x,v2,r1.x,f-:2,n0.16,f*:2,f+:2;r1.y|r1.y,v3,r1.y,f-:2,n0.12,f*:2,f+:2",drone,tx,ty)
end
function z38()
local x=z4("r1.x,r2.cam_x,f-:2,fflr:1",drone,_ENV)local y=z4("r1.y,r2.cam_y,f-:2,fflr:1",drone,_ENV)
local flap=frame%4<2 and -3 or 2
z97("3|-3:1,-1:2,-8:1,0:2:3,6;3|3:1,-1:2,8:1,0:2:3,6;4|-8:1,-1:2:3,7;4|8:1,-1:2:3,7;5|0:1,0:2,3,2;5|0:1,-1:2,2,8;1|-1:1,-1:2,1:1,0:2,0;4|0:1,-1:2,7;4|-2:1,-2:2,14",x,y,flap)
end
function z39(speaker,text,c,portrait)
z97("1|0,72,127,127,0;2|0,72,127,127,0:1;17|0:2,41,78,0:1",c,speaker)
if portrait then
local w=portrait==0 and 16 or 32
z97("11|0,!f;11|15,!t;10|0:1,0:2,0:3,0:3,4,84,32,32;11|",portrait,z4("v1,n0,f==:2,ja1,n0,jo1,n96",portrait),w)
end
local y=89
for row in all(split(text,"\n",false))do z49(row,41,y,7)y+=7 end
end
function z40(line)
z39("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function z41()
z3("r1.accident_age|r1.accident_age,n1,f+:2;r1.frame|r1.frame,n1,f+:2",_ENV)
local t=accident_age
if t==270 then
reverse_origin_x=62+cam_x
reverse_origin_y=100+cam_y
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
add(smoke,z5("x,y,vx,vy,age,life,r",z4("r1.crack_x,r1.roof_blast_width,frnd:1,f+:2",_ENV),z4("n18,n8,frnd:1,f+:2"),z4("n0.5,frnd:1,n0.25,f-:2"),z4("n0,n0.18,frnd:1,f-:2"),0,160,z4("n8,n7,frnd:1,f+:2")))
end
z7(60)
for i=1,64 do
add(debris,z5("x,y,vx,vy,life,c",z4("r1.crack_x,r1.roof_blast_width,frnd:1,f+:2",_ENV),18,z4("n5,frnd:1,n2.5,f-:2"),rnd(2),110,z4("v1,n3,f%:2,n0,f==:2,ja1,n10,jo1,n5",i)))
end
end
for p in all(smoke)do
z3("r1.x|r1.x,r1.vx,f+:2;r1.y|r1.y,r1.vy,f+:2;r1.age|r1.age,n1,f+:2",p)
if z4("r1.age,r1.life,f>=:2",p)then del(smoke,p)end
end
z25(debris,0.12)
if t<270 then
z3("r1.x|r1.x,n0,n2,f-:2,r2.x,r2.w,n2,f/:2,f+:2,r1.w,n2,f/:2,f-:2,r1.x,f-:2,n2,fmid:3,f+:2",player,recycler)
elseif t<450 then
z30(player,-0.018,1)
z3("r1.grounded|bf;r1.jump_age|r1.jump_age,n1,f+:2",player)
end
if z4("v1,n270,f>=:2,ja3,v1,n450,f<:2",t)then
for b in all(batteries)do
z30(b,-level.battery_g,1)
if z4("r1.y,n0,n16,f-:2,f<:2",b)then del(batteries,b)end
end
end
z32()
z3("r1.fade|n0,v2,n420,f-:2,n6,f/:2,fflr:1,n5,fmid:3",_ENV,t)
if t>=555 then
z6(_ENV,"batteries:e|sparks:e|debris:e|smoke:e|dialog:n|charge:0|state:stitle")
end
end
function z42()
local t=accident_age
if t<90 then
if z4("v1,n6,f%:2,n3,f<:2",t)then z97("3|0:1,15,-1:1:2,15,10",crack_x,roof_blast_width)end
else
z97("1|0:1,0,-1:1:2,20,0;11|0,!f;11|15,!t",crack_x,roof_blast_width)
for x=crack_x,crack_x+roof_blast_width-1,32 do
z97("9|196,0:1,12,4,2",x)
end
palt()
for p in all(smoke)do
local radius=p.r+p.age*0.035
local c=p.age<100 and 5 or 1
circfill(p.x,p.y,radius,c)
end
if t<130 then
local r=z4("n1,n42,v1,n90,f-:2,n0.8,f*:2,f-:2,fmax:2",t)
for x=crack_x+8,crack_x+roof_blast_width-8,20 do
z97("5|0:1,17,0:2,9;5|0:1,17,0:3,10",x,r,r/2)
end
end
for p in all(debris)do
z97("1|0:1,0:2,3:1,4:2,0:3",p.x,p.y,p.c)
end
end
end
function z43()
if player.land_age>0 then return "land" end
if player.grounded then
return z4("r1.vx,fabs:1,n0.1,f>:2,ja1,srun,jo1,sidle",player)
end
if player.jump_age<=3 then return "launch" end
if z4("r1.vy,n0,n0.5,f-:2,f<:2",player)then return "rise" end
if player.vy>0.5 then return "fall" end
return "apex"
end
function z44()
local p=player local pose=z43()
if z4("r1.vx,fabs:1,n0.1,f>:2",p)then facing_left=p.vx<0 end
local id=(z5("idle:0|land:8|launch:10|rise:12|fall:14|apex:32"))[pose]
if pose=="run" then id=2+flr(p.tread)%3*2 end
if z4("r1.state,saccident,f==:2,ja3,r1.accident_age,n270,f>=:2",_ENV)then
local angle=z57(accident_age)
local ca=cos(angle)local sa=sin(angle)
for y=-11,11 do for x=-11,11 do
local sx=z4("v1,v2,f*:2,v3,v4,f*:2,f+:2,n8,f+:2,fflr:1",x,ca,y,sa)
local sy=z4("n0,v1,f-:2,v2,f*:2,v3,v4,f*:2,f+:2,n8,f+:2,fflr:1",x,sa,y,ca)
if z4("v1,n0,f>=:2,ja3,v1,n16,f<:2,ja3,v2,n0,f>=:2,ja3,v2,n16,f<:2",sx,sy)then
local c=sget(sx,sy)
if c!=15 then pset(z4("r1.x,fflr:1,n8,f+:2,v2,f+:2",p,x),z4("r1.y,fflr:1,n8,f+:2,v2,f+:2",p,y),c)end
end
end end
return
end
z97("11|0,!f;11|15,!t")
local flip=facing_left if stage==3 then flip=p.vx<0 end
z97("9|0:1,0:2,0:3,2,2,0:4,0:5;11|",id,flr(p.x),flr(p.y),flip,z4("r1.stage,n1,f>:2,ja3,r1.gravity,n0,f<:2",_ENV))
end
function z45(h)
local b=z14(h)
local x=b.x+1 local right=b.x+b.w-2 local y=b.y+b.h/2
local r=b.h/2-1
z97("1|-1:1,0:2,1:3,-1:2:4,0;3|0:1,0:5:-6,0:3,0:5:-6,5;3|0:1,0:5:6,0:3,0:5:6,5;1|0:1,1:5:-6,0:3,-1:5:6,1",x,b.y,right,b.h,y,r)
for i=0,3 do
local angle=frame/18+i/4+h.x/96
if z4("v1,fcos:1,n0,f>=:2",angle)then
local row=z4("v1,v2,fsin:1,v3,f*:2,f+:2,fflr:1",y,angle,r)
for tooth=x+1+i%2,right-1,4 do
z97("3|0:1,0:2,2:1,0:2,6;4|0:1,-1:2,7;4|2:1,1:2,5",tooth,row)
end
end
end
z97("1|-1:1,-2:2,0:1,2:2,5;1|0:3,-2:2,1:3,2:2,5;4|0:1,-1:2,6;4|0:3,-1:2,6",x,y,right)
end
function z46()
z51(0,144)
z97("19|~fan,20,34;19|~machine,153,86;1|0,14,191,22,0;3|0,15,191,15,5;3|0,22,191,22,9")
for x=0,191,12 do
z97("3|0:1,17,5:1,21,9;3|5:1,21,10:1,17,9",x)
end
for x=0,191,8 do
if not z16({x=x,w=8})then
z97("19|~floor,0:1,108;19|~underside,0:1,116",x)
end
end
for h in all(pits)do
z97("13|0:1;1|1:2,112,-2:2:3,127,0;13|;3|0:2,112,0:2,127,5;3|-1:2:3,112,-1:2:3,127,5;19|~floor_cap,-8:2,108;19|~floor_cap,0:2:3,108,!t",0x5a5a,h.x,h.w)
for x=h.x-8,h.x+h.w+7,3 do
if z4("v1,r2.x,f<:2,jo5,v1,r2.x,r2.w,f+:2,f>=:2",x,h)then
z97("3|0:1,108,1:1,109,10",x)
end
end
z45(h)
end
pal(1,z4("r1.fade,n0,f>:2,ja1,n0,jo1,n1",_ENV))
z36()
for i=1,2 do
local p=ports[i]
local phase=(frame-1)%level.interval
local name=i==3-next_port and phase<6 and "emitter_fire" or "emitter_idle"
z12(name,z4("r1.x,v2,n1,f==:2,ja1,n13,jo1,n2,f-:2",p,i),p.y-8,i==2)
end
end
function draw_charge()
z97("2|3,2,49,10,7;1|50,4,51,8,7")
local full=z4("n0,r1.charge,n5,f*:2,r2.capacity,f/:2,fflr:1,n5,fmid:3",_ENV,level)
for i=1,5 do
local x=5+(i-1)*9
z97("1|0:1,4,6:1,8,0:2",x,z4("v1,v2,f<=:2,ja1,n11,jo1,n5",i,full))
end
end
function _draw()
if stage==3 then z96()return end
if z4("r1.state,slab,f==:2,jo3,r1.state,slab_dead,f==:2,jo3,r1.state,slab_clear,f==:2",_ENV)then z67()return end
z97("12|2,133,1;12|3,134,1")
if state=="dead" then
z97("14|;15|0;17|~WALL-E,52,35,8;17|0:1,0:2,54,8;17|~X: Restart,44,77,7",death_line,z4("n64,v1,f#:1,n2,f*:2,f-:2",death_line))
return
end
if state=="title" then camera()z60(555)return end
if z4("r1.state,saccident,f==:2,ja3,r1.accident_age,n450,f>=:2",_ENV)then
camera()z60(accident_age)return
end
local shake=state=="accident" and accident_age>=90 and accident_age<115 and(z4("r1.frame,n3,f%:2,n1,f-:2",_ENV))or 0
if state=="accident" then z56()end
camera(flr(cam_x)+shake,flr(cam_y))
z46()
z97("11|0,!f;11|15,!t")
for b in all(batteries)do
local a=asset["battery_"..b.value]
local sw=b.w local sh=b.h
sspr(z4("v1,n16,f%:2,n8,f*:2",a),z4("v1,n16,f/:2,fflr:1",a)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
end
palt()
for p in all(sparks)do
z97("19|0:1,-4:2,-4:3","spark"..z4("n0,n12,r1.life,f-:2,n3,f/:2,fflr:1,n3,fmid:3",p),p.x,p.y)
end
if state=="accident" then z42()end
z44()
z97("14|;12|;12|2,133,1;12|3,134,1")
z38()
draw_charge()
if state=="play" then
if tutorial then z48()end
elseif z4("r1.state,sdelivery_wait,f==:2,jo3,r1.state,sapproach,f==:2",_ENV)then
z40()
elseif state=="accident" then
z58()
end
end
function z47()
if z8(9,"f_before")then
tutorial_page+=1
local count=tutorial=="intro" and 6 or 3
if tutorial_page>count then
if tutorial=="delivery" then delivery_unlocked=true end
tutorial=nil interact_before=stat(28,9)jump_before=stat(28,44)
end
end
end
function z48()
local key=tutorial_page+(tutorial=="delivery" and 6 or 0)
if tutorial_cached!=key then
decode_frame(tutorial_frames[1],0xc000,3584)
if key!=1 then decode_frame(tutorial_frames[key],0xc000,3584,true)end
tutorial_cached=key
end
memcpy(z4("n0x6000,n72,n64,f*:2,f+:2"),0xc000,3584)
end
function z49(text,x,y,c)
if not ui_font_ready then
decode_frame("0400040006f0f0f0f0~00808~01010~01818~00808a00200020002200260050005c00500070~0080800560070003000600070~0300a40002000100056003~0280b5000760020001c~0280a100010002600200~0d40940~0580a20007000200058~0100be0020001a007f020026~0860a2000200016~0c20a50~08a0a3~0280f76007000400070001~0140f6~01c086~0480b000400046~0340b~0280b~0de08~08008~0500c~0ea09~0a00b~02810~0640d80022002a0022~0dc0a~0f008100020004800720078~0140b~02408~0d00c20~17609~0d00810006~09013~1f60850003~01c0860060~0e40a~03c08~02008~05408~0cc081000300~1580d~0140c1~0500f~03c08~048090~08c0e~1b80820~0500a~0140c3~03c0b~094096~0b00e~08c0c~0600900~2be09~0c80c56~2ca0a~058096~0380a~0d00816~1540e30~1540e~08c0c60001000700040~0500a~0c80c~38e09~038080006~0140f7~02813700~1400d~09409~0140b~07808~2980c20~1180a~19c090001000360010~0a00e46~31c0a~2d408660020005f0400760020004e~1420a700~18e0d~1160838~2060e66~0560b000500068~0ce0a~15e08600020~13e0b8~0300b0004~06c13560~34a0920002600420040005000260010~0680a~034083~0300800020006800300~2420a8~0300b00~4b409~010082~0200b30001~0ac10~1040f~02008300~22609~0ec0d00068~0700b~010100002~0100b7~0100b~040085~0200b~08408~2120c~3ee0820~1000a~1e608~0440820002~1200b~03009800400070001~6861a~01818~01818~01818~01818~01818~01818~01818~01818~01818~0101080",0x5600,0x800)ui_font_ready=true
end
print("\014"..text.."\015",x,y,c)
end
function z50(x,y)
for dy=1,22 do
local w=z4("v1,n3,f/:2,fflr:1",dy)+1
z97("13|0:1;3|0:2:-3,0:4:5,0:2:3,0:4:5,3",0x5a5a,x,w,y,dy)
end
z97("13|;1|-3:1,-2:2,3:1,0:2,0;3|-3:1,0:2,3:1,0:2,9;3|-2:1,0:2,2:1,0:2,10",x,y)
end
function z51(page,height)
z97("15|0;11|0,!f")
map(page*24,0,0,0,24,z4("v1,n8,f/:2,fceil:1",height))
if cam_y<0 then
for y=-432,-144,144 do map(0,0,0,y,24,18)end
end
palt()
end
function z52(b,moving)
z97("11|0,!f;11|15,!t")
for x=b.x,b.x+b.w-1,8 do
local w=z4("n8,r1.x,r1.w,f+:2,v2,f-:2,fmin:2",b,x)
z97("10|96,16,0:1,8,0:2,0:3,0:1,8",w,x,b.y)
end
palt()
if moving then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z97("1|-1:1,4:2,1:1,5:2,5;3|0:1,6:2,0:1,0:3,12;4|0:1,6:2,7",x,b.y,z4("r1.y,n9,f+:2,r2.frame,n2,f%:2,f+:2",b,_ENV))
end
end
end
function z53(p,inverted)
z97("11|0,!f;10|0,96,24,28,0:1,0:2,24,28,!f,0:3;11|",p.x,p.y,inverted)
end
title_frames={"f0f0f0f0~00808~01010~01616e00d~01212~02424~02423a~02423~01209200af959f0f0400df0f050f9590a6~04c099~03209a00a8~018098~01809900aa00a30ba30fa3a608a0d8a10ba40ca10eac00a10ca20fa3a609a0d7a10ca30ca10eae00a007a094a107a09aa1d100900aa0d1a094a1d7a094a206~0100d1de0ea10ca0d5a0d40aa0d6a1d00da10ca1d00ca1df0fada0d5a0d30ba0d6a1dfa00ca1dda1df05a403a0d5a8~028098d471~0180b005a8df0004a404a0d4a9d5a0d205a0d4a5d37002a070~0220b004a9~038093a1d4a1d705a0d106a0d4a1d1017401a170~074091d804a1df070ea0dda105a0d105a0d6a0d173a101a07ba0dca20daf010da1dca205a0d005a1d5a174a200a07ba0dda20caf020da1dca1d0~02e0b3a170a0d4a1d0007ca0dea10ca1df000da0d00ba1d105a0d5a1d001a172a0d3a1d17da0dea10ba1df000ca2dca1d10ba2d1a074a0d3a0d0700ca2d00fa~02e08aa4d4a8d20ba1d00172a6d1710aa4d00da0d4a8df010aa2d103a9d20aa1d00073a5d171d10aa2d306d5a0d3a9~08c0804a1da09a2d07~1820aca505d5a0d4a1df080ca204a0db09a0d17004a0d00170d50cab05a0d4a0df0905a006a105a007a203a003a1d07102a371a0d4a005a006a204a007a0d5a007af0003a100d6a103a107a301a103a2d570a102a0d3a1~028111d3a1~04409000a1d00aa009a1d100a005a1d203a00~17c08~02a0a6a002a009a0d3a009a1de04a1d00fa5a1d206a1d309a0d2a1d4a1d10fa4a~348084a1d0a10fa3a1d205a2~0300f20fa3~03009004d0a20fd4d406d50dd104d30fd4d10dd000df03d0a40fd3d405d60dd104d40fd3d10dd100df0001af0~4e00cf0601dd~4c609~4e80a800db~00e097~4de0cd9~0260df0f0f0a~00a09f02~00c0b~00808~01010~01818~01818~01818~01818~01818~01818~00a095f5f5f5~00808~020103930393~00808~01010~0201f~04e104005f020050022f0100510020002f040020002900590220005f02022300510053005d~03e2310056022000500fd7d0~04242005005905f9091211f929020002113900b911~0100c5905491112490df141390a4905c90a291211e90a~0460af959113900190a2~04009090a290d1106f111090a79051a078a491211291a077a49020059f02059000749052a1~08a092106f10139000500011~04c09090005002~052098a0005002930fa6a302~03808a~05808~128081d3106f10~17009~05e279104af0604a1009~05e184106e~05e309100af0f0000a1009400~0580f11052106d~05c2096a0~0b81d49~05c102105f10~05a0f09151a077a350960~0560d029109750a710290005~0b4123105~16a100900150~05809000a200a0~0600f0112~22209a070a~064164105~170121005~0622222118915261559~192080~02008~1de13f14~1801200a00156a101~18012001~1ee0a0a1510261015~0180e~074301a10056a092004000~30e11~0600a15101926191015~38a0a~0761c41260126810~4580a0~03608154a290~07a0f7a49221129260019200a201926~0240a~3ea104106010621068~47e0801a071a10052a34891a077a090a2~0620a920150a15202605~0d60990a2~0660b090a2~06a0b01268~4a00801a071a000a00150a0401140a001510~0d80e1905261015120a121500260005011940193075~0d60c0106a~4c60d1035~1be080400146a04~23214190500091005320a32051009~07008701a20~1b61e~2320a603a003~06e190~06e0b420a4~06e0b195005002a2009251~29c1e530050015000a101500690~37e15~076080005520a52~0100a~076084a20250~0741f800a05101514301500~06e13500091~06c0b~15009~06c09052025~06c08110dd10d2~07213601500050005002520151~07619000542404~0e20b~0760a250~0760e5d105~076123570252005020125~0e61426~06c0e261~3ee0d4a6~06a0901020512a1020512~60410291a076005001510020015~01808~078106910071069~07412004~1c40b~078262a90022005~0701600~0e81e102500~07612110d7~07a1f60350002010015~2bc1550~1d817~088105~084165~0841000691a075a80021110051a~4800a050~2c017191a07493a50490~06609~008085~01009390a591a075a~1d80800190015~5640e~39c1c~56a0c3a50090a2~0781d090a891a078a80192005~0d809~47c1b~63608~0da18110d2~0de0c0~1c80c8a6035a01~1ba0d19052600~5580a~5c6082~1ba23~1c20c~07a0a~246148a090005807d1~08415~64c16~0862c~01010~08a1e6005000d471~09211~7541d~08c5300125~11a13290a051~8400b1005~8420a~08c6e~93e22~0884e2211c~0861307~a3c20~0886a008a~01410f~07815e~0620bf~05a0b298~da40a1221169a~00a091009351009351~058150~0220f~fc61000050055005~00808~01010~02020~00c0b0a00193100510021090a0900091221003190292200211009005900590009102~0340910050009052~00a09~05e09d003~192089051~00a0900~06e08001935005500252~08208500458~082085f040250025191025092025~0420b~06a090015091~00a090019~14a103042005200320005005200520052000500320022f0402~0260f422~03e09~0420c0~0140b~04e0c~01414~0201e~0ae10003a103a1~00808~01010~02020~018151a291039103~00808~01010~02020~014132~16c11~01010f23205f24205f24~00c0c205f2f26~0201d32f020051~00808~01010~0100b000200f50500051~00c0c~01818~0181220005d001~0160a~01010~02020~0201720005c00100~01c0c~01212~02424~024192000520096a09011~0240d~01818~03030~030252000520892~0240f~01212~02424~02417~06666~01e1b10fdfdfd4d1~03e1d50017~01e0d5001600df0f0f0200d4~024157002000540018~01e0d40017~0420d3~024158002000530019~01e0d3001800d30070007901710170017102700270017100700070027300d2~04a15900200051011a~01e0d10119~0680b100750072~05809~0180a200~0700b~01c0a500d0~05a15a00200050001c~01e0d0001b00d400790~0702c17400d~05014c~06e081d~01c0e1c~0e243~05410d002~4a60ee5~1b00e~1a00c1007102~06e0b17~1b408e~04209f5~5980812~23e0cf~5940d12~2da08~0180e~5ac1822","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c00a~0100c300df0900ac017402740274007000~0101078007602740278~03a09b0076~03209~00808070007500760075~0420d~0240e800df000850a75300760175~0780b~0460a2~0840b1710750d85f0000ab~0580f~0c60c~0420870~0841c900ab~1000d~0800a502~0080878~1240f800d~16a10~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01010c0"}
tutorial_frames={"f8f8f8f8~0080808f0f0f0f0f0f0f0d018f5f5f5f5f5f5f5d51~02414~01212~024157018f030~06808e~01809080008101850181008~0261a000860082~0360b~02a201810080~0541328000830081008301~0500f20f5f5f0f0f0f0f0a0182005f0d00~018130068f05~01c15~03418~01818~0301e40070007~0200a2~0201510071~02c0f~04a10270007000~00808~02a11009770970~05a0b0017201~02c111075204810751~08a0d1720071~0600b7~0340b0088751~0f415400630087e1830063~02615500610c810064~02215600600c80006~1a61670e86~01a17183026301~0221b201607162~0261f4~02222~0221b8008302630087~02217c~01a1790a88~01a15a0889~01a185~01a1815085~01e17~2f44a50680~0342b~3b812~00e0af0~4960a~01212~02424~02424f0f0f0e0268016a0064~01a0f0630065006000610061006000600263~02e0f169~01e09~0320a20~0582000162~02a19a~04c091~0580b1~07e0ff0f0d0~63212","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f0c0270007200760271007~0200c90272007000760073~0200f6007200730070007202700172~0281517002~04c09~0200cb00710171017100700074~09013~00c0c~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01616c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f020072007a017a007~01e08d007a0079027800700071017600710075~014090710070~03c0990079007000750072~0100b0007701~00c094~0180b~00808~04a0ad017001~07809~04a106~0360f5~05a0b~04a0ee007101720~09408171007501710077~008080071007201~10a09~00808~01010~0080850076007f03007f01~07609f0~11a081~0ca0927402710076007101730~1080c179~07c09d~01609~0d40e~03e0a070~03e0d~06e0a~014105~0300bf0f0f0c027002~0561b1~00c09~02408~0a80c~02c0c~0b00a~03210101~1660960~1a00a~0180800~1760a~04a0a~14008~00e0e~00a0a~06a0870079007c0072007802~04209802700073017002~06e0930171007300720071007201720~07e0a90071~1000b10~22c081710072~01809171~0d60b~06008~0480e~01c082~0b409~0300c~28c08~0140c001710~10e0c~2da12101~1a4113~0a409~0980a3~0480d~00a0a~01414~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~0141400","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01414e0070027~0160e5007201~0160fc0270007000~01a0f40171007000710072~02211f07096b096~0140c067506b006750~01a0f15272506b00615173~0221307050~0260b~0100a~04c1c~0261a~0502a~02a102~02613~0dc1a7006b00670~01a0e~12212~00c0c~016156~0300e5006f5~07210500625170527052715170~0b41350061507250705070~00808507250745064~22e0dd006152~05a09050725173506500~2160900171~2520d20063~05c0b~06810~03e0e~27a1410061517~0b20c~0da0c~0420e~0880a~0840ef575064017201~02c0d~0280a3006f07~1ae0f5~17e11~00c0c~01818~01818~01818~01818~01818~01818~01818f0f060","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017f010171017a00760071007~0240a0007400700071017100720072~008080170027402700073007201~0460d201~0440900072~050090720071~01c0b30~086081~0180b~00c0a~054085017101~05017171~04c0d~0600a~0300a1~0a00b~0b808~0900a2017~11a08~00808501~04409100710172~0480b~00808~01010~00a0a800770072007a0~0ce0ae~06a0f0017500730170027002~09609500~0760d4017~1960c~0ea0c~01c08~11e0e~0200a3~0100d~0540a70~12a0a2027~090080007~08c0a~16a0e101730~0d40a401720~1a20e00076~0940d~0f40c~23e0a00172~04c0b~00808~01010~01818~00808a016~0120ed0050~0140fc005~02810b0052905~0160ea0092a09~016120a070~01a1a~01a15~04a15~07613b~0a013c01~03c0f~00e0e~01818~01818~01818~01818~01818~01818~01818~00c0cc0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f0f06007~0160a6007a007901720071007000710072~02a119007000780270007000~00808~00c091~0360da0170017101720075~03617001~0360bf00~03209000760~05c0a2007201~0680f~03c0c~01616~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017600760071007f020171017900760072027f0f0f0a0075007502700073007101760171007200790072007000700074007f0f0f090174027500710171~02609274007000~0460b~0200c172017f0f0f0d0172007500~0220d~00c08402~04609~02808~08c08~0080800~09408d0~0c608~032081~022091~00c0b~0a00a1~018096~0281310~05a08f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~00a0a00","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f090075007b0071007f007a~00c09f0f0f0602720075007502700073007101750271~0180f~038081007000750170~00c09071017~01c080027500~01009~02010~04c0800272007001710176~0340b0~0300b~04c12~0240a~0980a2~0340940~0a00e1~0ac0d1710076~0200f~04808~00808~01010~008084007f007f02007600720~0d20aa017000730171017101740172017501700271017~1220a~0c20c0720~1460c0720~0a208~0f60c07000740172~0180b100~0100d~02808~06008~0500c0~1da091~05c0d~1860c102~05421~15a0c~0200c40~0b40e20~0b008~1760e~0601010~05c0a~00808~01010~01818~016165005~0120ee0050b600b~02a128~01414~014130b2~0401190050b112b21~03214111b3~01a15410b1~01a1a~01a157106~0180e4005~09410d005001b001b001~0ca11b~0440f~00e0e~01818~01818~01818~01818~01818~00e0e20","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f050275007b00740172007~02208b00700271017101740076027100770071007200750070~0100917f0f0f0e00740171017501760071007000750170~0360d~01c0a~0180800~08a08c0071~0220b2007200740~0880a000740~03a081~02409~0560a1710~0520c002~0560920175007701710076017~0f608~0a008201~0940b~12408~00e0e~00c0c0~0f209~00c08~15c0cf0201700274027000730076017~172080027500710~15208f090~1340a600~0a00900~1be0a~01008~0b808~1020a0~0c00d802~0480b~1260a70071007102~04423~06c081~1d40f17401~13409~01408~050101~04c0b~00808~01010~01818~014147096~0120e5006750~0161315272~01a17074~01a17173~03431~01a18~0981670~01612~0d610~00e0e~01818~01818~01818~01818~01818~01818~01818~01010a0"}
function z54()
reverse_pixels=z11("0|0;1|0;2|0;3|0;0|1;4|1;0|2;4|2;0|3;1|3;2|3;3|3;0|4;2|4;0|5;3|5;0|6;4|6;6|0;7|0;8|0;9|0;10|0;6|1;6|2;6|3;7|3;8|3;9|3;6|4;6|5;6|6;7|6;8|6;9|6;10|6;12|0;16|0;12|1;16|1;12|2;16|2;12|3;16|3;12|4;16|4;13|5;15|5;14|6;18|0;19|0;20|0;21|0;22|0;18|1;18|2;18|3;19|3;20|3;21|3;18|4;18|5;18|6;19|6;20|6;21|6;22|6;24|0;25|0;26|0;27|0;24|1;28|1;24|2;28|2;24|3;25|3;26|3;27|3;24|4;26|4;24|5;27|5;24|6;28|6;31|0;32|0;33|0;34|0;30|1;30|2;31|3;32|3;33|3;34|4;34|5;30|6;31|6;32|6;33|6;36|0;37|0;38|0;39|0;40|0;36|1;36|2;36|3;37|3;38|3;39|3;36|4;36|5;36|6;37|6;38|6;39|6;40|6")
end
function z55(cx,cy,scale,angle,c,shout)
local ca=cos(angle)local sa=sin(angle)
for p in all(reverse_pixels)do
local dx=(p[1]-20)*scale local dy=(p[2]-3)*scale
local x=cx+dx*ca-dy*sa local y=cy+dx*sa+dy*ca
rectfill(x,y,x+z4("n0,v1,n1,f-:2,fmax:2",scale),y+z4("n0,v1,n1,f-:2,fmax:2",scale),c)
end
if shout then
local dx=23*scale
for y=-3,3 do
if y!=1 then
local px=cx+dx*ca-y*scale*sa
local py=cy+dx*sa+y*scale*ca
rectfill(px,py,px+z4("n0,v1,n1,f-:2,fmax:2",scale),py+z4("n0,v1,n1,f-:2,fmax:2",scale),c)
end
end
end
end
function z56()
local f=fade
if f<=0 then return end
z97("12|5,0:1;12|13,0:2;12|6,0:3;12|1,0;12|2,0;12|4,0:4;12|3,0;12|9,0:5;12|10,0:6;12|7,0:7",z4("v1,n2,f>=:2,ja1,n0,jo1,n1",f),z4("v1,n2,f>=:2,ja1,n0,jo1,n5",f),z4("v1,n3,f>=:2,ja1,n0,jo1,n5",f),z4("v1,n4,f>=:2,ja1,n0,jo1,n1",f),z4("v1,n4,f>=:2,ja1,n0,jo1,n4",f),z4("v1,n5,f>=:2,ja1,n0,jo1,n9",f),z4("v1,n5,f>=:2,ja1,n0,jo1,n6",f))
end
function z57(t)
local u=z4("n0,v1,n270,f-:2,fmax:2",t)
if u<60 then return z4("n0.5,v1,n60,f/:2,f*:2",u)end
if u<120 then return 0.5 end
return z4("n0.5,n0.5,n1,v1,n120,f-:2,n60,f/:2,fmin:2,f*:2,f+:2",u)
end
function z58()
local t=accident_age
if t<270 then
local line=z4("v1,n90,f/:2,fflr:1",t)+1
z40(line)
if line==3 then z55(62,100,0.7,0,8,true)end
else
local u=t-270 local blend=z4("n1,v1,n30,f/:2,fmin:2",u)
local wx=(reverse_origin_x or player.x+8)*(1-blend)+(player.x+8)*blend
local wy=(reverse_origin_y or player.y-25)*(1-blend)+(player.y-25)*blend
local c=u<10 and 8 or(z4("v1,n20,f<:2,ja1,n9,jo1,n10",u))
z55(wx-cam_x,wy-cam_y,z4("n0.7,n0.3,v1,f*:2,f+:2",blend),z57(t),c,true)
end
end
function z59(t)
local dt=z4("n0,v1,n450,f-:2,fmax:2",t)
local settle=z4("n1,v1,n20,f/:2,fmin:2",dt)
local left=z4("n1,n0,v1,n20,f-:2,n45,f/:2,fmax:2,fmin:2",dt)
local sx=robot_entry_x or 56
local sy=robot_entry_y or 70
return sx+(16-sx)*left,sy+(66-sy)*settle,left
end
function z60(t)
if t>=515 then
memcpy(0x6000,z4("v1,n545,f>=:2,ja1,n0xa000,jo1,n0x8000",t),0x2000)
return
end
cls(0)
local dt=z4("n0,v1,n450,f-:2,fmax:2",t)
local angle=1+z4("n1,v1,n65,f/:2,fmin:2",dt)
local scale=1+z4("n1,v1,n65,f/:2,fmin:2",dt)*1.65
local blend=z4("n1,v1,n65,f/:2,fmin:2",dt)
local cy=(title_entry_y or 45)*(1-blend)+26*blend
local cx=(title_entry_x or 64)*(1-blend)+64*blend
if dt<65 then
z55(cx,cy,scale,angle,10,false)
local rx,ry=z59(t)
z97("11|0,!f;11|15,!t;9|0,0:1,0:2,2,2;11|",rx,ry)
else
memcpy(0x6000,z4("v1,n545,f>=:2,ja1,n0xa000,jo1,n0x8000",t),0x2000)
end
end
function z61()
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
local count=z4("v1,n16,f/:2,fflr:1",byte)+1 local c=byte%16
for j=1,count do
local addr=dest+z4("v1,n2,f/:2,fflr:1",pos)
poke(addr,bxor(peek(addr),shl(c,z4("v1,n2,f%:2,n4,f*:2",pos))))pos+=1
end
end
end
lab=z5("width:192|target:100|capacity:20|seconds:180|interval:18|lift_travel:28|platform_width:32|fixed_width:40")
function start_lab()
if third_resources_ready then reload(0,0,0x3000)third_resources_ready=nil end
z62()
z6(_ENV,"state:slab|tutorial:n|stage:2|frame:0|lab_time:0|gravity:1|has_device:f|flip_cooldown:0|reverse_before:f|jump_before:f|interact_before:f")p_before=stat(28,19)
z6(_ENV,"charge:0|deposited:0|batteries:e|sparks:e|next_port:1|death_line:n")
player=z20(80,lab.platforms[1].y-16)
lab.lift=z5("x:150|y:98|w:32|h:4")
lab.pits=z13("x:10|y:217|w:60;x:122|y:217|w:60;x:50|y:0|w:92|h:8")
z6(_ENV,"facing_left:f|dialog:n|dialog_queue:e|drone:n")
lab_camera()
brief_page=1 interact_before=stat(28,9)z68()
end
function z62()
platform_gap=28 z6(lab,"height:225|lift_top:92|lift_bottom:120|vertical_top:64|vertical_bottom:132")
lab.platforms=z13("x:70|y:204|w:52|h:4;x:10|y:176|w:40|h:4;x:64|y:148|w:32|h:4;x:96|y:64|w:40|h:4;x:10|y:0|w:40|h:8;x:58|y:92|w:40|h:4;x:10|y:120|w:40|h:4;x:142|y:0|w:40|h:8")
lab.walls=z13("x:0|y:0|w:8|h:225;x:184|y:0|w:8|h:225")
lab.ports=z13("x:14|y:204|dir:1;x:178|y:204|dir:-1")
lab.device=z5("x:94|y:35|w:8|h:10")
lab.pod=z5("x:10|y:8|w:24|h:28")
end
function lab_camera()
z3("r1.cam_x|n0,r2.x,n8,f+:2,n64,f-:2,r3.width,n128,f-:2,fmid:3;r1.cam_y|n0,r2.y,n8,f+:2,n72,f-:2,r3.height,n128,f-:2,fmid:3",_ENV,player,lab)
end
function z63()
local out={}
for b in all(lab.walls)do add(out,b)end
for b in all(lab.platforms)do add(out,b)end
add(out,lab.lift)
return out
end
function lab_transport()
for m in all({lab.platforms[3]})do
local old=m.x local rider=player.grounded and z18(player,m)
local left=64
local right=lab.lift.x-lab.platform_width
z3("r1.x|v2,v3,v2,f-:2,n1,r4.frame,n360,f/:2,fsin:1,f+:2,f*:2,n2,f/:2,fflr:1,f+:2",m,left,right,_ENV)
if rider then z3("r1.x|r1.x,r2.x,v3,f-:2,f+:2",player,m,old)end
end
local l=lab.lift local old_y=l.y z3("r1.old_y|v2;r1.y|r3.vertical_top,r3.vertical_bottom,r3.vertical_top,f-:2,n1,r4.frame,n360,f/:2,fsin:1,f+:2,f*:2,n2,f/:2,f+:2",l,old_y,lab,_ENV)
if player.grounded and z18(player,z5("x,y,w,h",l.x,old_y,l.w,l.h))then
z3("r1.y|r1.y,r2.y,v3,f-:2,f+:2;r1.vy|n0",player,l,old_y)
end
end
function lab_fail(reason)
state="lab_dead" lab_reason=reason
death_line=death_lines[z4("n3,frnd:1,fflr:1")+1] z7(21)
end
function lab_move()
local p=player
z82(z63(),false)
if z4("r1.vx,fabs:1,n0.1,f>:2",p)then facing_left=p.vx<0 end
lab_camera()
for h in all(lab.pits)do
if z18(p,z14(h))then lab_fail("was shredded")return end
end
if z4("r1.y,r1.h,f+:2,r2.height,f>=:2",p,lab)then lab_fail("fell out of the lab")end
if p.y<=0 then lab_fail("fell into the upper abyss")end
end
function z64(kind,side)
z7(z4("v1,n1,f==:2,ja1,n19,jo1,n22",side))return z23(kind,lab.ports[side])
end
function z65()
if gravity>=0 or not player.grounded or not z18(player,lab.pod)then return end
if charge==0 then return end
z3("r1.deposited|r2.target,r1.deposited,r1.charge,f+:2,fmin:2;r1.charge|n0",_ENV,lab)
z7(23)
if deposited>=lab.target then state="lab_clear" end
end
function z66()
local p_down=stat(28,19)
if z4("r1.state,slab,f==:2,ja1,v2,ja2,v3,fnot:1",_ENV,p_down,p_before)then
brief_page=nil deposited=lab.target charge=0 state="lab_clear"
z7(23)p_before=true return
end
p_before=p_down
if brief_page then z69()return end
if state=="lab_dead" then
if btnp(5)then start_lab()end return
elseif state=="lab_clear" then
if btnp(5)then z75()end return
end
z3("r1.lab_time|r1.lab_time,n1,f+:2;r1.frame|r1.frame,n1,f+:2;r1.flip_cooldown|n0,r1.flip_cooldown,n1,f-:2,fmax:2",_ENV)
lab_transport()
if z8(26,"reverse_before")then z81()end
lab_move()
if state!="lab" then return end
if not has_device and z18(player,lab.device)then
has_device=true z7(20)
end
if z4("r1.frame,r2.interval,f%:2,n1,f==:2",_ENV,lab)then
z64(z19(rnd()),next_port)next_port=3-next_port
end
z89(batteries,false)
z25(sparks,0)
if z8(9,"interact_before")then z65()end
if z4("r1.state,slab,f==:2,ja5,r1.lab_time,r2.seconds,n30,f*:2,f>=:2",_ENV,lab)then lab_fail("time expired")end
end
function z67()
camera()pal()
if state=="lab_dead" then
z97("15|0;17|~WALL-E,52,30,8;17|0:1,0:2,49,8;16|0:3,0:4,63,6;16|~x: restart,40,83,7",death_line,z4("n64,v1,f#:1,n2,f*:2,f-:2",death_line),lab_reason,z4("n64,v1,f#:1,n2,f*:2,f-:2",lab_reason))return
elseif state=="lab_clear" then
z97("15|0;16|~lab charged,42,45,10;16|0:1,50,60,11;16|~x: continue,42,80,7",deposited.."/"..lab.target)return
end
z97("12|2,133,1;12|3,134,1;14|0:1,0:2",flr(cam_x),flr(cam_y))z51(1,lab.height)
z97("5|98,40,23,0;6|98,40,23,9;5|98,40,16,2;6|98,40,16,10;3|87,40,109,40,9;3|98,29,98,51,9;5|98,40,5,0")
z50(86,104)z50(160,11)
z97("1|50,0,141,7,0")
for i,b in ipairs(lab.platforms)do z52(b,i==3)end
z52(lab.lift,true)
for h in all(lab.pits)do z45(h)end
if not has_device then
local d=lab.device
z97("11|0,!f;10|120,48,8,10,0:1,0:2,8,10;11|",d.x,d.y)
end
local pod=lab.pod
z53(pod,true)
if z18(player,pod)then z97("16|~f: unload,0:1,12:2,11",pod.x,pod.y)end
if z18(player,lab.device)then z97("16|~w: reverse,-12:1,-8:2,7",lab.device.x,lab.device.y)end
z97("16|0:1,0:2,4:3:4,10",deposited.."/"..lab.target,pod.x,pod.y,pod.h)
for side=1,2 do local port=lab.ports[side]
z97("19|~emitter_idle,0:1,-8:2,0:3",z4("r1.x,v2,n1,f==:2,ja1,n13,jo1,n2,f-:2",port,side),port.y,side==2)
end
z97("11|0,!f;11|15,!t")
for b in all(batteries)do
z97("10|0:1,56,0:2,0:3,0:4,0:5,0:2,0:3",z4("r1.value,n1,f-:2,n8,f*:2",b),b.w,b.h,b.x,b.y)
end
palt()
for p in all(sparks)do pset(p.x,p.y,p.c)end
z44()camera()draw_charge()
local seconds=z4("n0,r1.seconds,r2.lab_time,n30,f/:2,f-:2,fceil:1,fmax:2",lab,_ENV)
print(seconds.."s",98,3,z4("v1,n10,f<=:2,ja1,n8,jo1,n7",seconds))
if brief_page then z70()end
end
lab_pages=z11("WALLE|Alert! Gravity\nsensor error.\nComponents damaged.|10|0|0;WALLE|Wrong location!\nWhere am I?|10|0|0;Eva|Silly robot, your\ngravity sensor is\nfine. That explosion\nscrambled the force|12|0|64;Eva|field here.|12|0|64;WALLE|What do I do? I need\nto get back to work\nas soon as possible.|10|0|0;Eva|Forget those scrap\nbatteries. You are\njust one step away\nfrom escaping this|12|0|64;Eva|junkyard!|12|0|64;WALLE|Escaping?|10|0|0;Eva|Yes. Go find...|12|0|64;Eva|Oh no, he is coming.\nI have to cut the\nconnection. Listen\non port 42. I sent|12|0|64;Eva|you the key.|12|0|64;WALLE|Radio?|10|0|0;SIGNAL|[Radio static]|6|3|64;Dr.Red|Damn it! The whole\ngravity lab force\nfield is a mess.|8|0|96;Dr.Red|First, find the\ngravity sensor.|8|1|96;Dr.Red|Then restore the\npower supply.|8|2|96;SIGNAL|[Radio static]|6|3|64")
function z68()
brief_age=0
if lab_pages[brief_page][4]==3 then sfx(4,3)end
end
function z69()
brief_age+=1
local f=stat(28,9)local radio=lab_pages[brief_page][4]==3
if z4("v1,ja3,r2.brief_age,n45,f>=:2,jo7,v1,fnot:1,ja1,v3,ja2,v4,fnot:1",radio,_ENV,f,interact_before)then
brief_page+=1
if brief_page>#lab_pages then
brief_page=nil jump_before=stat(28,44)reverse_before=stat(28,26)
else z68()end
end
interact_before=f
end
function z70()
local p=lab_pages[brief_page]
z39(p[1],p[2],p[3],p[4]!=3 and p[5])
if p[4]==1 then
z97("1|108,104,115,115,12;2|109,105,114,114,7;16|~w,110,108,0")
elseif p[4]==2 then
z97("11|0,!f;10|0,96,24,28,102,104,12,14;11|")
elseif p[4]==3 then
for i=1,5 do
local y=74+(brief_age*7+i*13)%44
z97("3|2,0:1,125,0:1,0:2",y,z4("v1,n2,f%:2,n0,f==:2,ja1,n5,jo1,n0",i))
end
end
if p[4]!=3 then z97("17|~F: Next,96,121,6")end
end
function z71(b)
add(flashes,z5("x,y,life",z4("r1.x,r1.w,n2,f/:2,f+:2",b),z4("r1.y,r1.h,n2,f/:2,f+:2",b),12))
z24(b)
end
function z72(c)
z97("11|0,!f;11|15,!t")
if c==eva then
z97("10|96,96,16,24,0:1,0:2,16,24,0:3",z4("r1.x,fflr:1,n3,f-:2",c),z4("r1.y,fflr:1,n7,f-:2",c),c.dir<0)
else
z97("10|64,0:1,18,12,0:2,0:3,36,24,0:4",z4("r1.frame,n4,f%:2,n2,f<:2,ja1,n96,jo1,n112",_ENV),z4("r1.x,r1.w,n2,f/:2,f+:2,fflr:1",c)-18,z4("r1.y,r1.h,n2,f/:2,f+:2,fflr:1",c)-12,c.dir<0)
end
palt()
end
function z73()
z97("12|2,133,1;12|3,134,1;11|0,!f")map(0,0,0,0,32,24)palt()
for b in all(platforms)do z52(b,false)end
for b in all(movers)do z52(b,true)end
for b in all(structures)do
z97("18|0:1,5;1|1:2,0:3,-2:2:4,-1:3:5,0",b,b.x,b.y,b.w,b.h)
for y=b.y+3,b.y+b.h-1,16 do pset(b.x,y,6)end
end
for b in all(walls)do z26(b,5)end
z45(z5("x,y,w,h",shredder.x-1,shredder.y,shredder.w+2,shredder.h))
z97("11|0,!f;10|0,96,24,28,0:1,0:2,0:3,0:4;11|15,!t",gate.x,gate.y,gate.w,gate.h)
for b in all(batteries)do z97("10|0:1,56,0:2,0:3,0:4,0:5,0:2,0:3",z4("r1.value,n1,f-:2,n8,f*:2",b),b.w,b.h,b.x,b.y)end
for b in all(bombs)do
z97("10|112,96,0:1,0:2,0:3,0:4,0:1,0:2",b.w,b.h,b.x,b.y)
if z4("r1.age,n8,f%:2,n4,f<:2",b)then z97("4|2:1,4:2,8",b.x,b.y)end
end
palt()
for f in all(flashes)do
local r=(12-f.life)/2+1
circ(f.x,f.y,r,9)
if f.life>8 then circfill(f.x,f.y,z4("n1,r1.life,n8,f-:2,fmax:2",f),z4("r1.life,n10,f>:2,ja1,n7,jo1,n10",f))end
end
for p in all(sparks)do pset(p.x,p.y,z4("r1.life,n8,f>:2,ja1,n7,jo5,r1.life,n4,f>:2,ja1,n10,jo1,n9",p))end
for c in all(z88())do z72(c)end
if z4("r1.immune,n0,f==:2,jo5,r2.frame,n4,f%:2,n2,f<:2",player,_ENV)then z44()end
end
function z74()
if not third_resources_ready then decode_frame("f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818ffff4a536a0fca~01608bf095809bf0a2f1637166f09af0~024090f076f09680038098f0a0f070e4f27063f309~0300d163f092f481158096f0a0f0697061f0530058~0320b2f160f193f181188095f0a06275027060f0500081~0380f4f00050f0700070f0501b8094f0a0617000730070017060~07a133f0908050f2708027f58093f0a0607002c102c000~08609190~0be110918152812af38092f0a06079007061f36~1200c2f09180f429f191f1~03208f06077007064f05~1840c1f09182f22cf1a0f18091f0a0f0801005700066f980~0360f084f237f234f08091f0a1f0a133203061f471f7a1~038113f0328035f0328033~0400b1a0330030f87~03c16435f4~0340b060f061701370f08010841173f093~07c2b060f062701171f0e070e771f094~130113f237f233~1300a60f1627010~03e0b0f095~03e0b2f0918ff3~19c0832f06371f0e270e776~02e0f38f~1fa08~02c0a62f00193f1~0300d3f09589~26a0832f16271f061f090008192~0340f4f09f838094f02~0320f12~030116f092fc8096f0a3f16170f0e2f4~02c14e180e0f88099f0a3f2607060e3f293f077~0300b5f050e06~3140878090f19085f0a4f36c~0300d3f16050e0600060f05115~03410c0fa7~3560c0f07161f05040e18040518110018091~03c095f073f87~4820e063f081412044801~0340eaf8a~0300c5f080904120f0958092~02c0b1a075~03011192~02c11ffd~0260bcf093809c~01a11df091809d~01a11ffff0aff5f670~01813~02c10fafab00e0d010df0d001000e000f00010002000f2d0f0d010d0904070408040804~0100da04090406~02017604~07e09~008080f0b0050d020df0d007000600010003000200060d060d0a0c020d02050c040d040d04~010093050f0402050b~02013d040b~0861971d0cf0d00a010b11000f010a01082c080c0d0c~07e19d04070502050605~02015605~07e17e0f030c~18609c030d03010004001f0b2f030c03060f0502060206~0100d70603060e~02017e~08016c00f090df0d00a0008020~06e084021c082c090~17c0ae060307~0100d407020506~020141~2001a60d0a0ef0d00e030d030e000a0006000c0d0c0d0e0d0a1e07050706070b070~0100830804080e070b04~02011607~1fe1ba0e050ff0d0110e010~3040cb0e090e0b0e050f~308275~30817~1841530090e0b0c30080e080ff0100b0d0b0c7002010a0f0a0c060f010d070f010f070f080f~17009~29e1ce0~29e16~21e173~11e08c0a0f10040e0c0ef010010c050c040c500a00010e040c0f000f0d01000d0f0b0f0c0e~0a2256~02017~2441770010207020f0c050ef0500c0e0c0e30040109020d03090c0e0c060002000e0c050e~3280d~3380cc080d0803060b04~02011206~25818700d0f070e0f0d040ef050030e030c300a0108030f03010c030c0e010200030e04~1300b~3721e5~020121~26a17700d0c0602030c080ef0500f0e0b0e300b0208020e00050c0f~12e0bb0c08~3841960703090e070e05~02015~26617~68aff~0860c~68aff0~68afb06050~2d810a04020a030a~2f827~67a167040~6da730e0~2a8127150a060a~19809~2c61c~6b218c0403~3200d~710630604~0d01205092~0ce26~6de18c040b000~0d00cb0f0~73e5f0b040~3c80ca080b080d0a0e0a~3e819~71a24f050~77a0880e090e070205020~77a5b06050c0~3fe0e705010b020b0~11808~75631060c040~7b608c030402030e050e0~7b6590e1~46c10209050b060b0~7923c5070~7f00880~a880904020~7f059f0f0f0060~47012a040609071~48e26~02016~2ee17f0f0f00b0~3c40ee040f040829~18c09~34410~7d63bf0f0~2960b~03a0c7050a090b09070b080b09~00808~0100ba0b~23609~3de16~1681ce050~3640d260c090d091b0c0b0d0~00808~0100ae0b0~7c633f0f0~5280b~38410e090f09070b0f0b030c~00808~0100930d020~7c22f~01414~01818~01818~01818f0f0",0,0x3000,true)third_resources_ready=true end
decode_frame("1809000a0003040b000c~0100bd00~0200de000c000f0003040001090011030402010c~00e093~01c0a14010c080501030401040204032~00c0c~01818~03030~06060~09090~09090~09090~03c326010e0002010e00~2f809a000c0006~314090082004f0f0f0f0f0f060010008200c090d00190d0006090b00081900041900020907100907000e0805000c0805000a0803001803100801~0660a2001000c300b09000d0a07001a0500080a~03412f0e0010005~0140cf0f04002~02a0ef0f05~01616~02c2c00201300e0206000e0204000702060007020400090206000a~0080802040~03822~04018c~0380b~0400c~04818~03810c~0300b~04024~08010103~0800a2~10608b0906050b0902000f0806050f08~01010020~03016~02810~03020~0200b1906051902000d0806050d08~01010~02c15~02410~02c1c~01c092~0fa088010c0b300809060b3008050a0b~01e19~0140a~02814~0504b~2a60d~1e62c~2a650~01008~02008~2a660~0c00d~1ac097090605070902000b0806050b0~26608~0100e~03014~02810~03020~02020~0804b~2ae221e04001e040~00c0c0070e06000c~008080~01e086~0301510f06~0200e~03c10~04421~03017~05c14~0380d50f060003~0280a~0e020~07216~06218~03a1a~03224~02c14~0d40e~00e08010f~01e09~008084~0e20b50f04~0dc080~46a930805080b~0100d60b1~0b4085~0d20b4~1140f~2740870~0100a~00808~0100c~1500d~13c101~1d20a6000a~00808~1e21e~03009~27c10~21a0d~06c17~2800f03~1a6140809040b~13e08~0100b~12a08~01008~03020~02010~04020~0807d~1fa093~1f212~18812~18e1e~1861c~0521e~05e1c~05616~00808~01010~01009~1f60d~1ee0930f040~0ee15~2e028~0340d~0ec1b~2dc10~2e41a~15018~0f421~4780d0~5622d~64218~1760e~03e18~0b80e~02c2c1~0760e~1d646~3c4ea~5be1b~cf210~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01414b0040e08050b0e0805000f0805070f08~fe010100240040108010a010601000204~2c2105003400c080a0103090a010a090c111a01080a06~0380ed00340080d0800030d06001c04~05e0e600840080d0a000c0d0a000f0d0a00040e08~0320e200540",0x3100,0x1200)
end
third=z5("width:256|height:192|gap:28|moving_width:32|fixed_width:40|target:200|wall:4|left_inset:24|birth_x:24|birth_width:56|birth_wall_x:76|left_floor_width:80|birth_y:146|low_y:164|ceiling_width:56|mover_lo:112|mover_hi:184|lower_lo:112|lower_hi:184|upper_mover_y:0|lower_mover_y:122|right_x:216|right_y:48|left_drone_y:80|right_drone_x:164|right_drone_lo:0|right_drone_hi:154|eva_y:52|eva_lo:28|eva_hi:206|eva_interval:30")
function z75(seed)
srand(seed or 31415)
z6(_ENV,"state:splay|stage:3|frame:0|gravity:1|charge:0|deposited:0|batteries:e|bombs:e|flashes:e|sparks:e|radio:n")
player=z20(third.birth_x+6,third.birth_y-level.robot_size)
z6(_ENV,"jump_before:f|flip_before:f|f_before:t|p_before:f|flip_cooldown:0|dialog:n|eva:n")
slots={{age=0,next=60},{age=0,next=90}}
for i=1,2 do slots[i].craft=z77(i)end
platforms=z13("x:24|y:146|w:56|h:4;x:140|y:164|w:76|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|ceiling_only:t;x:216|y:0|w:40|h:4|ceiling_only:t")
movers=z13("x:112|y:0|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|ceiling_only:t|is_mover:t;x:112|y:122|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|is_mover:t;x:80|y:168|w:32|h:4|dir:-1|axis:sy|lo:0|hi:168|speed:1|wait:60|hold:60|clock:0|is_mover:t")
structures=z13("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
walls=z13("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4")
z78()
shredder=z5("x:168|y:160|w:48|h:4")
gate=z5("x:228|y:28|w:16|h:20")
cam_x=0 cam_y=64
z74()music(0,0,7)
z76(slots[1].craft,0)
end
function z76(c,clock)
local phase=(clock+60)%456
z3("r1.dir|v2,n228,f<:2,ja1,n1,jo3,n0,n1,f-:2",c,phase)
local travel=phase<228 and phase or 456-phase
z3("r1.x|r1.lo,r1.hi,r1.lo,f-:2,v2,f*:2,n228,f/:2,f+:2",c,travel)
end
function z77(i)
return z5(i==1 and "x:28|y:80|w:12|h:6|dir:1|axis:sx|lo:28|hi:204" or "x:164|y:0|w:12|h:6|dir:1|axis:sy|lo:0|hi:154|launch_dir:-1")
end
function z78()
solid_cache={}
for group in all({platforms,movers,structures,walls})do
for b in all(group)do add(solid_cache,b)end
end
end
function z79(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function z80()
local start_x=movers[1].x local start_dir=movers[1].dir
local player_x=player.x local horizontal_blocked=false local horizontal_rider=false
for m in all(movers)do
m.old_y=m.y
if z4("r1.wait,jo1,n0,n0,f>:2",m)then z3("r1.wait|r1.wait,n1,f-:2;r1.clock|r1.clock,jo1,n0,n1,f+:2,n456,f%:2",m)
else
local old=m[m.axis] local old_dir=m.dir m.old_y=m.y
local rider=player.ride==m or(player.grounded and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
and(gravity==1 and z4("r1.y,r1.h,f+:2,r2.y,f-:2,fabs:1",player,m)<0.1 or gravity==-1 and z4("r1.y,r2.y,f-:2,r2.h,f-:2,fabs:1",player,m)<0.1)
)
z10(m,m.speed,true)
local delta=m[m.axis]-old local blocked=false
if rider then
if m.axis=="x" then horizontal_rider=true end
player[m.axis]+=delta
if z4("r1.gravity,n1,f==:2,ja3,r2.y,n0,f<:2",_ENV,player)then blocked=true end
for s in all(solid_cache)do if s!=m and z79(player,s)then blocked=true break end end
if blocked then player[m.axis]-=delta end
elseif z79(player,m)then blocked=true end
if blocked then
if m.axis=="x" then horizontal_blocked=true end
m[m.axis]=old m.dir=old_dir
elseif rider then
player.vy=0
if z4("r1.y,n0,f<:2,jo5,r1.y,r1.h,f+:2,r2.height,f>:2",player,third)then z84("crushed out of map")end
end
if z4("v1,fnot:1,ja3,r2.dir,v3,f!=:2",blocked,m,old_dir)then z3("r1.wait|r1.hold,jo1,n0",m)end
if not blocked then z3("r1.clock|r1.clock,jo1,n0,n1,f+:2,n456,f%:2",m)end
end
end
if horizontal_blocked then
movers[1].x=start_x movers[2].x=start_x
movers[1].dir=start_dir movers[2].dir=start_dir
if horizontal_rider then player.x=player_x end
end
end
function z81()
if z4("r1.flip_cooldown,n0,f>:2,jo6,r1.stage,n2,f==:2,ja2,v2,fnot:1",_ENV,has_device)then return false end
z3("r1.gravity|n0,r1.gravity,f-:2;r1.flip_cooldown|n30;r2.grounded|bf",_ENV,player)z7(61)return true
end
function z82(solids,rooftop)
local p=player local was=p.grounded local old_x=p.x
z21(gravity)
local dt=1/level.substeps local tolerance=rooftop and 0.01 or 0
for i=1,level.substeps do
local ox=p.x local oy=p.y
z3("r1.x|r1.x,r1.vx,v2,f*:2,f+:2",p,dt)
for b in all(solids)do
if z79(p,b)then
if z4("v1,r2.w,f+:2,r3.x,f<=:2",ox,p,b)then z3("r1.x|r2.x,r1.w,f-:2;r1.vx|n0",p,b)
elseif z4("v1,r2.x,r2.w,f+:2,f>=:2",ox,b)then z3("r1.x|r2.x,r2.w,f+:2;r1.vx|n0",p,b)end
if not rooftop then p.vx=0 end
end
end
z31(p,level.player_g*gravity,dt)
z3("r1.vy|n0,n8,f-:2,r1.vy,n8,fmid:3;r1.grounded|bf",p)local landed=false
if rooftop then p.ride=nil end
for b in all(solids)do
if z4("r1.x,r2.x,r2.w,f+:2,f<:2,ja5,r1.x,r1.w,f+:2,r2.x,f>:2",p,b)then
if z4("r1.vy,n0,f>=:2,ja2,r2.ceiling_only,fnot:1,ja11,v3,r1.h,f+:2,r2.y,r2.old_y,jo1,r2.y,fmax:2,v4,f+:2,f<=:2,ja5,r1.y,r1.h,f+:2,r2.y,f>=:2",p,b,oy,tolerance)then
z3("r1.y|r2.y,r1.h,f-:2;r1.vy|n0;r1.grounded|r3.gravity,n1,f==:2",p,b,_ENV)
if z4("v1,ja1,r2.grounded,ja2,v3,fnot:1",rooftop,p,landed)then z3("r1.ride|r2.is_mover,ja1,v2,jo1,bn",p,b)landed=true end
elseif z4("r1.vy,n0,f<=:2,ja11,v2,r3.y,r3.old_y,jo1,r3.y,fmin:2,r3.h,f+:2,v4,f-:2,f>=:2,ja5,r1.y,r3.y,r3.h,f+:2,f<=:2",p,oy,b,tolerance)then
z3("r1.y|r2.y,r2.h,f+:2;r1.vy|n0;r1.grounded|r3.gravity,n0,n1,f-:2,f==:2",p,b,_ENV)
if z4("v1,ja1,r2.grounded,ja2,v3,fnot:1",rooftop,p,landed)then z3("r1.ride|r2.is_mover,ja1,v2,jo1,bn",p,b)landed=true end
end
end
end
end
z22(old_x,was)
end
function z83()
local p=player
z82(solid_cache,true)
z3("r1.cam_x|n0,r2.x,n8,f+:2,n64,f-:2,n128,fmid:3,fflr:1;r1.cam_y|n0,r2.y,n8,f+:2,n64,f-:2,n64,fmid:3,fflr:1",_ENV,p)
if z79(p,shredder)then z84("shredded")end
if z4("r1.y,n0,f<:2,jo5,r1.y,r1.h,f+:2,n192,f>:2",p)then z84("lost in space")end
end
function z84(reason)
if state!="play" then return end
state="dead" fail_reason=reason music(-1,200)z7(62)
end
function z85()
if z4("r1.state,splay,f!=:2,jo3,r2.immune,n0,f>:2",_ENV,player)then return end
charge-=3
if charge<0 then z84("walle destroyed")
else player.immune=30 z7(62)end
end
function z86(c)
local b=z23(1,z5("x,y,dir",z4("r1.x,r1.w,n2,f/:2,f+:2",c),z4("r1.y,r1.h,f+:2,n6,f+:2",c),z4("r1.launch_dir,jo1,r1.dir",c)))
if c.axis=="y" then z3("r1.x|r2.x,r1.w,f-:2,n2,f-:2;r1.y|r2.y,r2.h,n2,f/:2,f+:2,r1.h,n2,f/:2,f-:2",b,c)end
del(batteries,b)b.owner=c b.life=360 b.age=0 add(bombs,b)
end
function z87(c)
if eva==c then return end
for s in all(slots)do
if s.craft==c then
s.craft=nil s.age=300
if state=="play" then z3("r1.charge|r2.capacity,r1.charge,n5,f+:2,fmin:2",_ENV,level)end
z71(c)
return
end
end
end
function z88()
local out={}
for s in all(slots)do if s.craft then add(out,s.craft)end end
if eva then add(out,eva)end
return out
end
function z89(list,harm)
local roof=stage==3 local laboratory=stage==2
local solids=roof and solid_cache or laboratory and z63()or{}
local dt=1/level.substeps local g=level.battery_g*(stage==1 and 1 or gravity)
for b in all(list)do
if roof then z3("r1.life|r1.life,jo1,n600,n1,f-:2;r1.age|r1.age,jo1,n0,n1,f+:2",b)end
for i=1,level.substeps do
local removed=false local picked=false
if z4("v1,fnot:1,jo2,r2.rest,fnot:1",laboratory,b)then
z30(b,g,dt)
if laboratory then removed=z9(b,solids,nil,true)end
end
if z4("v1,ja21,r2.y,r2.h,f+:2,r3.height,f>=:2,jo5,r2.y,r2.h,f+:2,n0,f<=:2,jo3,r2.x,n8,f<:2,jo5,r2.x,r2.w,f+:2,n184,f>:2",laboratory,b,lab)then removed=true end
if harm and eva and z18(b,eva)then
z71(b)z7(17)del(list,b)break
end
if not removed and z18(player,b)then
if harm then z85()removed=true
elseif charge<level.capacity then
z3("r1.charge|r2.capacity,r1.charge,r3.value,f+:2,fmin:2",_ENV,level,b)removed=true picked=true z7(16)
end
end
if harm then
for c in all(z88())do
if(c!=b.owner or b.age>6)and z18(b,c)then z87(c)removed=true break end
end
end
if roof then
if z9(b,solids)or b.x<0 or b.x+b.w>third.width or b.y<0 or b.y>third.height or b.life<=0 then removed=true end
elseif z4("r1.stage,n1,f==:2,ja2,v2,fnot:1",_ENV,removed)then
removed=(b.y+b.h>=level.floor and not z16(b))or b.y>=140 or b.y<=level.ceiling or b.x<=level.left or b.x+b.w>=level.right
end
if removed then
if laboratory or stage==1 then
if not picked then z24(b)end
elseif harm then z71(b)z7(17)end
del(list,b)break
end
end
end
end
function z90()
if frame==885 then radio=z5("text,life,x,y","eva approaching",60,78,48)end
for i=1,2 do
local s=slots[i] local c=s.craft
if c then
local axis=c.axis
if axis=="x" then z76(c,movers[3].clock)
else
z10(c,0.45,false)
end
else
s.age-=1
if s.age<=0 then
s.craft=z77(i)z3("r1.next|r2.frame,n60,f+:2",s,_ENV)
if i==1 then z76(s.craft,movers[3].clock)end
end
end
c=s.craft
if c then
for solid in all(solid_cache)do
if z79(c,solid)then z87(c)z7(60)break end
end
if z4("r1.craft,ja3,r2.frame,r1.next,f>=:2",s,_ENV)then z86(c)z3("r1.next|r2.frame,n60,f+:2",s,_ENV)end
end
end
if frame==900 then
eva=z5("x,y,w,h,dir,next",third.eva_lo,third.eva_y,10,6,1,frame+third.eva_interval)
dialog={"eva: batteries incoming","collect 20. f: deliver","200 opens the high gate"}dialog_line=1
end
if eva then
z92()
for s in all(slots)do
if s.craft and z18(eva,s.craft)then z87(s.craft)end
end
end
for c in all(z88())do if c!=eva and z18(c,player)then z85()end end
end
function z91(tx,ty)
local c=eva local dx=tx-c.x
local d=z4("n1,v1,v1,f*:2,fsqrt:1,fmax:2",dx)local step=min(1.2,d)
local next=z5("x,y,w,h",z4("r1.x,v2,v3,f/:2,v4,f*:2,f+:2",c,dx,d,step),c.y,c.w,c.h)
local m=movers[3]
local sweep=z5("x,y,w,h",m.x,m.y-7.2,m.w,m.h+14.4)
local crossing=c.x<m.x+m.w and c.x+c.w>m.x
if z9(next,solid_cache)or not crossing and z79(next,sweep)then c.waiting=true return false end
c.x=next.x c.waiting=false
return z4("v1,fabs:1,n1.3,f<:2",dx)
end
function z92()
local c=eva
if z91(z4("r1.dir,n1,f==:2,ja1,r2.eva_hi,jo1,r2.eva_lo",c,third),third.eva_y)then
z3("r1.dir|n0,r1.dir,f-:2",c)
end
if frame>=c.next then
local kind=z19(rnd())
z23(kind,z5("x,y,dir",z4("r1.x,r1.w,f+:2,n4,f+:2",c),z4("r1.y,r1.h,n2,f/:2,f+:2",c),1))
z3("r1.next|r2.frame,r3.eva_interval,f+:2",c,_ENV,third)
end
end
function z93(b)
return z4("r1.x,n8,f+:2,r2.x,f-:2,r2.w,n2,f/:2,f-:2,fabs:1,n26,f<:2,ja12,r1.y,n8,f+:2,r2.y,f-:2,r2.h,n2,f/:2,f-:2,fabs:1,n26,f<:2",player,b)
end
function z94()
if state!="play" then return end
if z93(gate)and player.grounded and charge==20 then
z3("r1.charge|n0;r1.deposited|r2.target,r1.deposited,n20,f+:2,fmin:2",_ENV,third)z7(63)
elseif z93(gate)and player.grounded and deposited>=third.target then
z6(_ENV,"state:send|bombs:e|batteries:e")music(-1,400)
end
end
function z95()
local edge=z8(9,"f_before")
if btnp(5)then z75()return end
if state!="play" then return end
if dialog then
if edge then dialog_line+=1 if dialog_line>#dialog then dialog=nil end end
return
end
if frame==30000 then
frame=15000
for s in all(slots)do s.next-=15000 end
if eva then eva.next-=15000 end
end
z3("r1.frame|r1.frame,n1,f+:2;r1.flip_cooldown|n0,r1.flip_cooldown,n1,f-:2,fmax:2;r2.immune|n0,r2.immune,n1,f-:2,fmax:2",_ENV,player)
if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
if z8(26,"flip_before")then z81()end
if z8(19,"p_before")then deposited=third.target end
z80()z83()z90()
z89(batteries,false)z89(bombs,true)
if edge then z94()end
for b in all(flashes)do b.life-=1 if b.life<=0 then del(flashes,b)end end
z25(sparks,0.08)
end
function z96()
z97("14|;12|;14|;12|;15|0")
if state=="end" then z97("15|0;16|~end,58,60,7")return end
camera(cam_x,cam_y)
z73()
for s in all(slots)do
if z4("r1.craft,fnot:1,ja3,r1.age,n30,f<=:2",s)then print("!",s==slots[1] and 20 or 228,20,8)
elseif z4("r1.craft,ja5,r1.next,r2.frame,f-:2,n15,f<=:2",s,_ENV)then z97("16|~!,0:1,-6:2,10",s.craft.x,s.craft.y)end
end
if radio then print(radio.text,radio.x,radio.y,7)end
if z93(gate)then
z97("16|0:1,-8:2,-14:3,7;16|0:4,-20:2,-7:3,7;16|~w: reverse,-8:5,-8:6,7",deposited.."/200",gate.x,gate.y,z4("r1.charge,n20,f==:2,ja1,sf: deliver 20,jo5,r1.deposited,n200,f>=:2,ja1,sf: exit,jo1,sneed 20 cells",_ENV),player.x,player.y)
end
camera()draw_charge()
if dialog then z97("1|2,36,125,70,1;16|0:1,6,42,7;16|~f: next,6,60,7",dialog[dialog_line])end
if state=="dead" then z97("1|2,45,125,76,1;16|0:1,6,52,8;16|~x: restart,6,66,7",fail_reason)end
end
draw_ops={rectfill,rect,line,pset,circfill,circ,ovalfill,oval,spr,sspr,palt,pal,fillp,camera,cls,print,z49,z26,z12}
draw_cache={}
function z97(data,...)
local vars={...}local plan=draw_cache[data]
if not plan then
plan={}
for row in all(split(data,";",false))do
local p=split(row,"|",false)local args={}
if p[2]!="" then
for arg in all(split(p[2],",",false))do
local value
if arg=="!t" then value={true}
elseif arg=="!f" then value={false}
elseif sub(arg,1,1)=="~" then value={sub(arg,2)}
else value=split(arg,":")end
add(args,value)
end
end
add(plan,{draw_ops[tonum(p[1])],args})
end
draw_cache[data]=plan
end
for step in all(plan)do
local args=step[3] or{}step[3]=args
for index,value in ipairs(step[2])do
local v=value[1]
if v==0 and #value==2 and value[2]>0 then v=vars[value[2]]
else
for i=2,#value do local n=value[i] v+=vars[abs(n)]*(n<0 and -1 or 1)end
end
args[index]=v
end
step[1](unpack(args,1,#step[2]))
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
