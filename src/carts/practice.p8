pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
calculation_cache={}
calculation_ops={["+"]=function(a,b)return a+b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z0(code)
local out=z11(code)
for step in all(out)do
if step[1]==4 then step[2]=calculation_ops[step[2]] or _ENV[step[2]]
end
end
return out
end
function z1(code,vars)
vars[0]=_ENV
local stack=code.stack or{}code.stack=stack local n=0 local i=1
while i<=#code do
local step=code[i] local op=step[1]
if op==0 then n+=1 stack[n]=step[2]
elseif op==1 then n+=1 stack[n]=vars[step[2]]
if (type(step[2])=="string") stack[n]=_ENV[step[2]]
elseif op==2 then n+=1 stack[n]=(vars[step[2]] or _ENV[step[2]])[step[3]]
elseif op==3 then n+=1 stack[n]=(vars[step[2]] or _ENV[step[2]])[vars[step[3]]]
elseif op==4 then
local first=n-step[3]+1
local value=step[2](unpack(stack,first,n))n=first stack[n]=value
elseif(not stack[n])==(step[2]==1)then i+=step[3]
else stack[n]=nil n-=1 end
i+=1
end
return stack[n]
end
function z2(data,...)
local vars={...}vars[0]=_ENV local program=calculation_cache[data]
if not program then
program={}
for row in all(split(z6(data),"`",false))do
local p=split(row,"?",false)
add(program,{split(p[1],"|"),z0(p[2])})
end
calculation_cache[data]=program
end
for step in all(program)do
local target=step[1]
local key=target[1]==3 and vars[target[3]] or target[3]
local owner=vars[target[2]] or _ENV[target[2]]
owner[key]=z1(step[2],vars)
end
end
function z3(data,...)
local program=calculation_cache[data]
if (not program) program=z0(z6(data))calculation_cache[data]=program
return z1(program,{...})
end
function z4(keys,...)
local out={}
z5(out,keys,...)
return out
end
function z5(out,keys,...)
local values={...}
if #values==0 or sub(keys,1,1)=="!" then
if sub(keys,1,1)=="!" then keys=sub(keys,2)end
for row in all(split(keys,"|",false))do
local pair=split(row,":",false)local v=pair[2]
if sub(v,1,1)=="$" then v=values[tonum(sub(v,2))]
elseif sub(v,1,1)=="s" then v=sub(v,2)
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
function z6(data)
local pieces=split(data,"~",false)data=pieces[1]
for i=2,#pieces do
local p=pieces[i] local start=#data-tonum("0x"..sub(p,1,3))+1
data..=sub(data,start,start+tonum("0x"..sub(p,4,5))-1)..sub(p,6)
end
return data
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
local hit=inclusive and z19 or z80
for b in all(list)do if b!=ignore and hit(body,b)then return true end end
end
function z10(body,speed,inclusive)
local axis=body.axis local pos=z3("3|1|2;2|1|dir;1|3;4|*|2;4|+|2",body,axis,speed)
if z3("1|1;2|2|hi;4|>|2;5|0|5;1|3;5|1|3;~0210d==|2",pos,body,inclusive)then pos=body.hi z2("2|1|dir?0|0;0|1;4|-|2",body)end
if z3("1|1;2|2|lo;4|<|2;5|0|5;1|3;5|1|3;~0210d==|2",pos,body,inclusive)then pos=body.lo body.dir=1 end
body[axis]=pos
end
function z11(data)
local out={}
for row in all(split(data,";",false))do add(out,split(row,"|"))end
return out
end
motif_frames=z11("83|102|24|8|224;47|0|24|8|224;47|8|24|8|224;47|16|24|8|224;0|117|60|8|224;0|79|60|8|224;60|94|60|8|224;23|102|60|8|224;0|47|92|8|224;0|55|92|8|224;0|63|92|8|224;0|71|92|8|224;23|110|50|4|224;73|110|50|4|224;60|114|50|4|224;60|118|50|4|224;60|79|18|12|224;23|87|18|12|224;92|0|25|25|224;0|0|47|47|224;92|25|23|23|224;92|48|23|23|224;92|71|23|23|224;0|94|23|23|224;0|0|44|7|67;0|7|7|44|67;0|51|44|7|67;7|7|7|44|67")
function z12(id,x,y,scale,flip)
if (not motifs_ready) decode_frame("ff2f89ff3f100720072~0080800720ffef60ffff2f398039ff0005260526~0080805260~02c0b0f19f00019df15110521052~00808115ffef094a09ffef19f04019bf0506010721072~008081070605ffff0f030003ffff09f08009af1501260126~0080801061~0320800300ffef09f0a0099f1~0920f051115ffff0003~03208bf19f0c0197f15~09613~034083~03608ffaf09c06ac0096~12c1b~06a0eaf09902a622a90096f~18c120710ffe~0380b0300ff8f09801ac21a80095f001~07613ffe~0aa0b0003ff7f09800af2020a80094~11c19~07a126f09701af2221a70093f0506~12a140605ffd~0440f0300ff5f09600aa209a20a60093f15~1d00c26011615ffd~0c60f0003ff4f097~0440b70092~27e19~088164f09600ab209b20a60092f15~2921415ffc~046130300ff2f09600ac209c20a60091~19819c~0d2130003~04818~3ac18~0901e500ad209d20a50091~29e1bb~04a170300ff1f09500ab240b~04e09~16c18b~0de170003ff0~1fc0960~1fc080~4081f~09e1e0f09500aa280a20a50090~4241ba~04e1b0300ff09500a92a09~0500b~0ea0e~32608a~0ee1b0003~04e18~0ec13~05008~04e1b~09e0a3259a0593~054090~1de199~0541f0300e~0a813ffff~5840a~0401c~03e1aff~1a216~01e0e~21210~01e0a~27c14~01e0a~2e814ffffff6f096a09~35416~03e08350960~02624000a200a0009ff3f~43a12ffffff3~02e17~4ac10~02e081015~0aa08~49008~5180cffffff7f100400ffaf~58410ffffff8f000400ffbf~5e410ffffff5f3469~64012ffffff6f0401140a00151019ff8f~6a60effffff7f0400146a04ff8f~7000a~02008346a04ff9~75009~01a0810150069~0a808f0a~038099f051015143015~0220a~0a40a9f000500050025201510ffc~85009ffffffbf0025004f2500~870080~02009ffffffc~8e009~0160c2f8~0120d4~79815~01414~02828~0080810ffff~7bc18~3ca15~028285260526ffff5~4b813~01010~02020~01414~93e085~80017~01010~02020~01414~84408ff5~81c13~01010~02020~0141416~0c608~6cc14~10622~02422~0600a~6de14~01010~02020~01414154f496f20ff~87218~01010~02020~014144f0a200a2f0914~38808ff~89e18~01414~02828~008084f0a002a1f191a0925ff~8c619~0bc1b~02c290~0e6081f09001a090015ff~8ee16~01010~02020~0141415~0741210ff2~91419~01010~02020~01414060~0780e5~0780a~93a14~01010~02020~014140615~1d2090~074102~13a31~024221~15e0c4~1d209405ff2~98415~01010~02020~0141401154f4910092~0700b~2b85c5f35000f34001500ff1~6ba5b5f351f341~40409~4785a5f25001f0401000405~3920a2~20c2b~028281115~07408342~0e008~6e661~1b80a~6ec5c1f00ff~f2816~11c22~02422~6f064ff~93865~3162f~02c2a~0c008~09830~02c290~8d466~6a060~24a0a2~2e82b~0282806155f00254f002~37c0a~11031~0242211155f10152025~cc40aff0~6865d5f00153014151~5aa090~25030~0282806f0069001510~a1a3effff6f046a34~73c3f~04c0b140004~5003c151f07ef07ff3f191015000a140104~9b64006051f164f284f16ff4f6934~9963c06153f161f0e381f16ffaf000400ff6~2f23711155f060208000700080206ffcf000410ff5~2dc3901156f0208200802ff7f096a091510~210406f122812ff7f09000a200a000935ffffffffff4f42ff8~0221b5f22ff9f096~01a0fffff2f096a09ffffff4f28~01c0affffbf0e3~0140f9f~1500e~01e0e6f16~1140a16~01e0e1f07161f1228121f1607ff3~a063910ffff0f064f424f06ff3~7763bffff7f22ffa~2743bdf00ffffff6~9943b010605cf~97408ffff4~978371615cf0520341f0025ffffa~4623bcf1500050400010~0560f~45c3815cf050015341f35ffffa~1d03b~13e08340f0035~9323c~cac1610ffaf0504092a0910494~3fa3d~ca818~0680a1a0009140a200a4~6283d~2e6121115ffaf10091a0509102a000a4~63843~31016~c6008~0760df~0e00a~2f23226010615~caa1416~0e20d0~06c0e2~13821~0141211151~1881515ff9f150~06c15~13622~0141401151~3661715ff9f25091a191f~1ba09~292559f~a260814092~0da0c~34c1d~0100e10151f15~0322a20159f206f494~254086072~00808~01010~00c0b36051f05160706050~00808~01010~02020~0201a5ffdf1~05a547062~12c086~0f42815ffdf2~1e41c~0100f~33809~030272~858092~1fc33~03c08f~1ca33~03c0a~0b030~8763c1f250605060~00808~01010~02020~0181715~8c23e~34832ff3f~4f63c053~0a22b0605ff3~918411f15~35e5405~18408~96a3a~33c323f~7c43a~300085f~61216~01010~01414~0460c~b3e3e~04808~00c0c~00c0c~00c0c~008084f",0xe000,8192)decode_frame("371f470f072f070f470f372f370f47ffffffffff6~02209074~00c0c~0180f~0320aa~03232f371f371~02209371f372f271f3~02a0b7f0~0b409~050100f076f070~05c0f071f071f075f070f071f074~0140f~0320e~114082f072~1280d371~1200ddf370f1~0120b~00a0a~00c0c~00c0cff1f074f1~1080f~01a081f071f1~0b809~02222~02222~02210d~0b21f1f072f170f072~0e0112~08445~022202f172f070f172~01e11~00c0cff~02e20~062080f~2040a~1f80eff~0d808~09008~0f6103f071f07~0fe08~01e0e4~15425~1f6a047~2e00effff8f075~04e11~016166~016152~05815~00c0cffff3f~120a0~264921f~5ca1e~0440e3~02609~59c1e~1c20e~036363~5d61f~1400e3f0~0c409~5da4e~0cc18~5de1a~17812~00c0c~00c0c~00c0c~00c0c~00c0c~00c0c~00c0c~008083f",0x4300,4096)motifs_ready=true
local p=motif_frames[id] scale=scale or 1
poke(0x5f54,p[5])z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;1|2;1|3;1|4;1|5;1|6;1|7;1|8;1|9;1|9;4|sspr|10~03b080",p[1],p[2],p[3],p[4],x,y,p[3]*scale,p[4]*scale,flip)poke(0x5f54,0)
end
asset={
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
function z13(name,x,y,flip)
local a=asset[name] local size=z3("1|1;0|100;4|<|2;5|1|1;0|2;5|0|1;0|1",a)
spr(a,x,y,size,size,flip)palt()
end
function z14(data)
local out={}
for row in all(split(data,";",false))do add(out,z4(row))end
return out
end
level=z4("target:100|q14:20|q15:36|q7:0.012|q6:0.36|energy:0.98|width:192|left:8|right:184|q16:16|q17:108|speed:3.2|accel:0.8|jump:0|q4:16|q5:4")
z2("2|level|q8?0|16;0|2;4|*|2`~01a08jump?0|2;0|0.36;4|*|2;~0380a;0|0.05;4|+~03c08;4|sqrt|1")
types=z14("mass:1|value:1|w:6|h:9;mass:2|value:2|w:7|h:11;mass:4|value:3|w:8|h:13")
ports=z14("x:16|y:26|dir:1;x:176|y:36|dir:-1")
pits=z14("x:40|w:24;x:128|w:24")
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}
function z15(h)
return z4("!x:$1|y:$2|w:$3|h:$4",h.x+1,h.y or 113,h.w-2,h.h or 8)
end
function z16()
for h in all(pits)do
if z19(player,z15(h))then z18()return true end
end
return false
end
function z17(b)
for h in all(pits)do
if z3("2|1|x;2|2|x;4|>=|2;5|1|7;~019081|w;4|+|2;2|2|x;2|2~012094|<=|2",b,h)then return h end
end
end
function z18()
if (state=="dead") return
v20=death_lines[z3("0|3;4|rnd|1;4|flr|1")+1]
state="dead" player.q0=false dialog=nil
music(-1,300)
end
function _init()
poke(0x5f2d,1)
start_round()
if stat(6)=="cinematic" then
z5(_ENV,"tutorial:n|v12:t")v11=true
deposited=100 z28()
elseif stat(6)=="level3" then
z76()
elseif stat(6)=="level2" then
start_lab()music(7,0,7)
end
end
function start_round()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
stage=1 v15=nil
player=z21(80,92)
z5(_ENV,"batteries:e|sparks:e|charge:0|deposited:0|v8:f|p_before:f|v10:f")v14=0
recycler=z4("x:84|y:80|w:24|h:28")
z5(_ENV,"frame:0|next_port:1|cam_x:0|cam_y:0|v23:f")
z33()
drone=z4("!x:$1|y:$2",z3("2|player|x;0|26;4|+|2"),z3("2|player|y;0|18;4|-|2"))
z5(_ENV,"state:splay|v20:n|dialog:n|v0:0|crack_x:44|v24:104|debris:e|smoke:e|fade:0")
v1=nil v2=nil
z5(_ENV,"tutorial:sintro|v16:1|v12:f")
v11=false f_before=stat(28,9)
z55()
z62()
music(0,300,7)
end
function z19(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function z20(n)
return z3("1|1;0|0.5;4|<|2;5|1|1;0|1;5|0|7;~020088~0200f2;5|0|1;0|3",n)
end
function z21(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|q0:t|tread:0|q1:0|q2:0|immune:0",x,y)
end
function z22(direction)
local dir=0
if stat(28,4)then dir-=1 end
if stat(28,7)then dir+=1 end
z2("2|player|vx?~00c0b;0|0;0|0.8;4|-|2;1|1;0|3.2;4|*|2;~02c0c4|-|2~02e09mid|3;4|+|2",dir)
if (z8(44,"v10")and player.q0) z2("2|player|vy?0|0;1|1;4|-|2;2|level|jump;4|*|2",direction)z5(player,"q0:f|q1:0")z7(17)
z2("2|player|q2?0|0;~0100b;0|1;4|-|2;4|max|2")
end
function z23(old_x,was_grounded)
z2("2|player|tread?~00f0e;~00f09x;4|+|2;1|1;4|-|2;0|6;4|%|2",old_x)
if not player.q0 then z2("2|player|q1?~00c0b;0|1;4|+|2")end
if z3("2|player|q0;5|1|2;1|1;4|not|1",was_grounded)then player.q2=5 end
end
function z24(kind,p)
local t=types[kind]
local speed=z3("0|2;0|0.98;4|*|2;2|1|mass;4|/|2;4|sqrt|1",t)
local b=z4("!x:$1|y:$2|w:$3|h:$4|vx:$5|vy:0|value:$6",z3("2|1|x;2|2|w;0|2;4|/|2;4|-|2",p,t),z3("2|1|y;2|2|h;0|2;4|/|2;4|-|2",p,t),t.w,t.h,p.dir*speed,t.value)
add(batteries,b)
return b
end
function z25(b)
for i=1,6 do
add(sparks,z4("!x:$1|y:$2|vx:$3|vy:$4|life:12|c:10",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b),z3("0|2;4|rnd|1;0|1;4|-|2"),z3("0|0;0|2;4|rnd|1;4|-|2")))
end
end
function z26(list,g)
for p in all(list)do
z2("2|1|x?2|1|x;2|1|vx;4|+|2`2|1|y?2|1|y;2|1|vy~0190bvy?2|1|vy;1|2~0180blife?~00908;0|1;4|-|2",p,g)
if p.life<=0 then del(list,p)end
end
end
function z27(b,c)
z3("1|1;1|2;0|-1;1|1;4|+|2;1|3;4|+~0190a2~019094~00a095;4|rectfill|5",b.x,b.y,b.w,b.h,c)
end
function z28()
if (state!="play") return
state="v13" v13=30
end
function z29()
z5(_ENV,"state:saccident|v0:0|sparks:e")player.vx=0
music(-1,1200)
end
function z30()
frame+=1
if (player.q22) z31(player,0.36,1) z33() z16() return
local goal=z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;2|play~01b11-|2")
local old_x=player.x
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;1|1;~01d0b4|-|2;0|2;4|mid|3;4|+|2`~02309v~04c0d1~04808~0210atread~0240atread~0620avx;4|+|2;0|6;4|%~03a0cy~0360ay~0320by;0|0.36;0|2;4|/|2;4|+|2~09a11~0400b~0350a4|+|2",goal,old_x)
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2")then
z2("2|player|y?0|108;~01109h;4|-|2")z5(player,"vy:0|q0:t")
end
z33()
if z3("2|player|x;1|1;4|-|2;4|abs|1;0|1;4|<|2;5|1|1;~02d09q0",goal)then z29()end
end
function z31(b,ay,dt)
z2("2|1|x?2|1|x;2|1|vx;1|2;4|*|2;4|+|2",b,dt)
z32(b,ay,dt)
end
function z32(b,ay,dt)
z2("2|1|y?2|1|y;2|1|vy;1|2;4|*|2;1|3~00e0d~00a080|2;4|/|2;4|+|2;4|+|2`2|1|vy?~04609~03c0c4|+|2",b,dt,ay)
end
function z33()
z2("2|0|cam_x?0|0;2|player|x~00b0aw;0|2;4|/|2;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~05908y?2|0|state;0|accident;4|==|2;5|1|5;~07b0dy;0|70~04e0bn|2;5|0|1;0|0")
end
function z34()
local was_grounded=player.q0 local old_x=player.x
z22(1)
local g=0.36
local dt=1/4
for i=1,4  do
local old_bottom=z3("2|player|y;~00b09h;4|+|2")
z31(player,g,dt)
if z3("2|player|x;0|8;4|<|2")then z5(player,"x:8|vx:0")end
if z3("2|player|x;~00b09w;4|+|2;0|184;4|>|2")then z2("2|player|x?0|184;~01109w;4|-|2`~01109vx?0|0")end
if z3("2|player|y;0|16;4|<|2")then player.y=16  player.vy=z3("0|0;2|player|vy;4|max|2")end
player.q0=false
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2;5|1|3~0240avy;0|0;4|>=|2")then
local gap=z17(player)
if z3("2|player|q22;4|not|1;5|1|2;1|1~0120d3;1|2;0|108;4|<=|2",gap,old_bottom)then
z2("2|player|y?0|108;~01109h;4|-|2")z5(player,"vy:0|q0:t")
elseif gap then
player.q22=gap
end
end
if player.q22 then
local h=player.q22 local old=player.x
z2("2|player|x?2|1|x;~0110a;~011081|w;4|+|2~01d0aw;4|-|2;4|mid|3",h)
if (player.x!=old) player.vx=0
end
if z16()then break end
end
z23(old_x,was_grounded)
z33()
end
function _update()
if (stage==3) z96()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z67()return end
local p_down=stat(28,19)
if z3("2|0|state;0|play;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"tutorial:n|deposited:100|charge:0|dialog:n")
z2("2|player|x?2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;~03509~01b0e-|2`~01b09y?0|108~02c0ah;4|-|2")z5(player,"vy:0|q0:t|q22:n")
z29()z33()p_before=true return
end
p_before=p_down
if (tutorial) z48()return
if state=="dead" then
if btnp(5)then start_round()end
return
end
if drone then z38()end
if state=="v13" then
frame+=1 z34()v13-=1
if (state=="dead") return
if (v13<=0) state="approach"
return
end
if (state=="approach") z30()return
if state=="title" then
frame+=1
if btnp(5)then start_lab()end
return
end
if (state=="accident") z42()return
if (state!="play") return
frame+=1
z34()
if (state=="dead") return
if z3("2|0|frame;0|36;4|%|2;0|1;4|==|2")then
z24(z20(rnd()),ports[next_port])
next_port=3-next_port
end
z90(batteries,false)
if z3("2|0|charge;0|20;4|>=|2;5|1|2;1|1;4|not|1",v11)then
v11=true z5(_ENV,"tutorial:sdelivery|v16:1")
f_before=stat(28,9)player.vx=0
return
end
z26(sparks,0.08)
if z8(9,"v8")then z36()end
z2("2|0|v14?0|0;2|0|v14;0|1;4|-|2;4|max|2")
end
function z35()
return player.q0 and z19(player,recycler)
end
function z36()
if (tutorial or not v12 or state!="play" or not z35()or charge<20 ) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0`2|0|v14?0|30")
z7(16)
if deposited>=100  then z28()end
end
function z37()
z54(recycler,false)
local lit=v14>0
z3("0|6;1|1;4|+|2;0|4;1|2~00e0917~01d0d5~01d0b1|3;4|rectfill|5;0|20~02e0d3~02e11pset|3",recycler.x,recycler.y,z3("1|1;5|1|1;0|7;5|0|1;0|11",lit))
if (lit) z3("0|6;1|1;4|+|2;0|8;1|2~00e0917~01d0b1|3;0|11;4|line|5",recycler.x,recycler.y,z3("2|recycler|y;0|8;4|+|2;2|0|frame;0|3;4|%|2;4|+|2"))
if not tutorial and z35()and state=="play" then
if z3("1|1;5|1|3;2|0|charge;0|20;4|>=|2",v12)then
z3("0|Press F: Deliver;1|1;0|-15;1|2;4|+|2;0|11;4|z50|4",z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;0|32;4|-|2"),recycler.y)
end
local progress="["..deposited.."/"..100 .."]"
z3("1|1;1|2;0|-8;1|3;4|+|2;0|6;4|z50|4",progress,z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;1|1;4|#|1;0|2;4|*|2;4|-|2",progress),recycler.y)
end
end
function z38()
local side=z3("1|1;5|1|3;0|0;0|10;4|-|2;5|0|3;2|player|w~01c08+|2",v23)
local tx=z3("0|12;2|player|x;1|1;4|+|2;0|192;0|12;4|-|2;4|mid|3",side)
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|150;4|>~01a13270;4|<|2")then
tx=cam_x+64
end
local ty=player.y-15+z3("2|0|frame;0|25;4|/|2;4|sin|1")*3
if state!="accident" then ty=z3("0|26;1|1;0|103;4|mid|3",ty)end
z2("2|drone|x?~00a09;1|1;~00e0a4|-|2;0|0.16;4|*|2;4|+|2`~02308y~03b09y;1|2~03b09y~03b0c2~03b0c",tx,ty)
end
function z39()z12(z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|17;5|0|1;0|18"),z3("2|drone|x;2|0|cam_x;4|-|2;4|flr|1")-9,z3("2|drone|y;2|0|cam_y;4|-|2;4|flr|1")-6)end
function z40(speaker,text,c,portrait)
z3("0|0;0|72;0|127;0|127;0|0;4|rectfill|5;~026151|1;4|rect|5;1|2;0|41;0|78;1|1;4|z50|4",c,speaker)
if (portrait) local w=z3("1|1;0|0;4|==|2;5|1|1;0|16;5|0|1;0|32",portrait) z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;1|2;1|3;1|3;0|4;0|84;0|32;0|32;4|sspr|8~035080",portrait,z3("1|1;0|0;4|==|2;5|~011085|0|1;0|96",portrait),w)
local y=89
for row in all(split(text,"\n",false))do z50(row,41,y,7)y+=7 end
end
function z41(line)
z40("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function z42()
z2("2|0|v0?2|0|v0;0|1;4|+|2`2|0|frame?~00a09~01e0a")
local t=v0
if (t==270) v1=62+cam_x v2=100+cam_y
if (t==450) v3=player.x+8-cam_x v4=player.y-cam_y-25 v5=player.x-cam_x v6=player.y-cam_y
if t==180 then music(7,1200,7)end
if t==90 then
for i=1,12 do
add(smoke,z4("!x:$1|y:$2|vx:$3|vy:$4|life:160|r:$5",z3("2|0|crack_x;2|0|v24;4|rnd|1;4|+|2"),z3("0|18;0|8;4|rnd|1;4|+|2"),z3("0|0.5;4|rnd|1;0|0.25;4|-|2"),z3("0|0;0|0.18;4|rnd|1;4|-|2"),z3("0|8;0|7;4|rnd|1;4|+|2")))
end
z7(60)
for i=1,32 do
add(debris,z4("!x:$1|y:18|vx:$2|vy:$3|life:110|c:$4",z3("2|0|crack_x;2|0|v24;4|rnd|1;4|+|2"),z3("0|5;4|rnd|1;0|2.5;4|-|2"),rnd(2),z3("1|1;0|3;4|%|2;0|0;4|==|2;5|1|1;0|10;5|0|1;0|5",i)))
end
end
z26(smoke,0)
z26(debris,0.12)
if t<270 then
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;2|recycler|x~00d0cw;0|2;4|/|2;4|+|2;~04309~01b0e-~01b0cx;4|-|2;0|2;4|mid|3;4|+|2")
elseif t<450 then
z31(player,-0.018,1)
z2("2|player|q0?0|1;4|not|1`~0180a1?~00c0b;0|1;4|+|2")
end
if z3("1|1;0|270;4|>=|2;5|1|3;1|1;0|450;4|<|2",t)then
for b in all(batteries)do
z31(b,-0.012,1)
if z3("2|1|y;0|0;0|16;4|-|2;4|<|2",b)then del(batteries,b)end
end
end
z33()
z2("2|0|fade?0|0;1|1;0|420;4|-|2;0|6;4|/|2;4|flr|1;0|5;4|mid|3",t)
if (t>=555) z5(_ENV,"batteries:e|sparks:e|debris:e|smoke:e|dialog:n|charge:0|state:stitle")
end
function z43()
local t=v0
if t<90 then
if z3("1|1;0|6;4|%|2;0|3;4|<|2",t)then z3("1|1;0|15;0|-1;1|1;4|+|2;1|2;4|+|2~01e0810;4|line|5",crack_x,v24)end
else
z3("1|1;0|0;0|-1;1|1;4|+|2;1|2;4|+|2;0|20;0|0;4|rectfill|5;0|0;0|1;4|not|1;4|palt|2;0|15;0~01811",crack_x,v24)
for x=crack_x,crack_x+v24-1,32 do
z3("0|196;1|1;0|12;0|4;0|2;4|spr|5",x)
end
palt()
for p in all(smoke)do
local radius=z3("2|1|r;0|160;2|1|life;4|-|2;0|0.035;4|*|2;4|+|2",p)
local c=z3("2|1|life;0|60;4|>|2;5|1|1;0|5;5|0|1;0|1",p)
circfill(p.x,p.y,radius,c)
end
if t<130 then
local r=z3("0|1;0|42;1|1;0|90;4|-|2;0|0.8;4|*|2;4|-|2;4|max|2",t)
for x=crack_x+8,crack_x+v24-8,20 do
z3("1|1;0|17;1|2;0|9;4|circfill|4;~01e0b3;0|10~01f0d",x,r,r/2)
end
end
for p in all(debris)do
z3("1|1;1|2;0|3;1|1;4|+|2;0|4;1|2;4|+|2;1|3;4|rectfill|5",p.x,p.y,p.c)
end
end
end
function z44()
if z3("2|player|q2;0|0;4|>|2")then return "land" end
if (player.q0) return z3("2|player|vx;4|abs|1;0|0.1;4|>|2;5|1|1;0|run;5|0|1;0|idle")
if z3("2|player|q1;0|3;4|<=|2")then return "launch" end
if z3("2|player|vy;0|0;0|0.5;4|-|2;4|<|2")then return "rise" end
if z3("2|player|vy;0|0.5;4|>|2")then return "fall" end
return "apex"
end
function z45()
local pose=z44()
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
local id=(z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32"))[pose]
if (pose=="run") id=2+z3("2|player|tread;4|flr|1")%3*2
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|270;4|>=|2")then
z12(21+flr(z58(v0)*4)%4,z3("2|player|x;4|flr|1")-3,z3("2|player|y;4|flr|1")-3)
return
end
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
local flip=v23 if stage==3 then flip=player.vx<0 end
z3("1|1;1|2;1|3;0|2;0|2;1|4;1|5;4|spr|7;4|palt|0",id,z3("2|player|x;4|flr|1"),z3("2|player|y;4|flr|1"),flip,z3("2|0|stage;0|1;4|>|2;5|1|3;2|0|gravity;0|0;4|<|2"))
end
function z46(h)
local group=z3("2|1|w;0|24;4|==|2;5|1|1;0|0;5|0|5;~0220860~022104~0220f92~022108;5|0|1;0|12",h)
z12(group+z3("2|0|frame;0|18;4|/|2;2|1|x;0|96;4|/|2;4|+|2;0|1;4|%|2;0|4;4|*|2;4|flr|1",h)+1,h.x,h.y or 113)
end
function z47()
z52(0,144)
for h in all(pits)do z46(h)end
pal(1,z3("2|0|fade;0|0;4|>|2;5|1|1;0|0;5|0|1;0|1"))z37()
for i=1,2 do
local p=ports[i] local phase=z3("2|0|frame;0|1;4|-|2;0|36;4|%|2")
z13(z3("1|1;0|3;1|2;4|-|2;4|==|2;5|1|3;1|3;0|6;4|<|2;5|1|1;0|emitter_fire;5|0~0150didle",i,next_port,phase),z3("2|1|x;1|2;0|1;4|==|2;5|1|1;0|13;5|0|1;0|2;4|-|2",p,i),p.y-8,i==2)
end
end
function draw_charge()
z3("0|3;0|2;0|49;0|10;0|7;4|rect|5;0|50;0|4;0|51;0|8~01f0bfill|5")
for i=1,5 do
local x=z3("0|5;1|1;0|1;4|-|2;0|9;4|*|2;4|+|2",i)
z3("1|1;0|4;0|6;1|1;4|+|2;0|8;1|2;4|rectfill|5",x,z3("1|1;2|0|charge;0|4;4|/|2;4|<=|2;5|1|1;0|11;5|0|1;0|5",i))
end
end
function _draw()
if (stage==3) z97()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z68()return end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
if (state=="dead") z3("4|camera|0;0|0;4|cls|1;0|WALL-E;0|52;0|35;0|8;4|z50|4;1|1;1|2;0|54~0190d0|X: Restart;0|44;0|77;0|7~02308",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20)) return
if (state=="title") camera()z61(555)return
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|450;4|>=|2")then
camera()z61(v0)return
end
local shake=state=="accident" and v0>=90 and v0<115 and(z3("2|0|frame;0|3;4|%|2;0|1;4|-|2"))or 0
if state=="accident" then z57()end
camera(z3("2|0|cam_x;4|flr|1;1|1;4|+|2",shake),flr(cam_y))
z47()
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
for b in all(batteries)do
local a=asset["battery_"..b.value]
local sw=b.w local sh=b.h
sspr(z3("1|1;0|16;4|%|2;0|8;4|*|2",a),z3("1|1;0|16;4|/|2;4|flr|1",a)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
end
palt()
for p in all(sparks)do
z3("1|1;0|-4;1|2;4|+|2~00f083;4|+|2;4|z13|3","spark"..z3("0|0;0|12;2|1|life;4|-|2;0|3;4|/|2;4|flr|1;0|3;4|mid|3",p),p.x,p.y)
end
if state=="accident" then z43()end
z45()
z3("4|camera|0;4|pal|0;0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
z39()
draw_charge()
if state=="play" then
if tutorial then z49()end
elseif z3("2|0|state;0|v13;4|==|2;5|0|3;~01d0capproach;4|==|2")then
z41()
elseif state=="accident" then
z59()
end
end
function z48()
if z8(9,"f_before")then
v16+=1
local count=z3("1|1;0|intro;4|==|2;5|1|1;0|6;5|0|1;0|3",tutorial)
if v16>count then
if (tutorial=="delivery") v12=true
tutorial=nil v8=stat(28,9)v10=stat(28,44)
end
end
end
function z49()
local key=z3("2|0|v16;1|1;0|delivery;4|==|2;5|1|1;0|6;5|0|1;0|0;4|+|2",tutorial)
if v15!=key then
decode_frame(tutorial_frames[1],0xc000,3584)
if key!=1 then decode_frame(tutorial_frames[key],0xc000,3584,true)end
v15=key
end
memcpy(z3("0|0x6000;0|72;0|64;4|*|2;4|+|2"),0xc000,3584)
end
function z50(text,x,y,c)
if (not ui_font_ready) decode_frame("0400040006f0f0f0f0~00808~01010~01818~00808a00200020002200260050005c00500070~0080800560070003000600070~0300a40002000100056003~0280b5000760020001c~0280a100010002600200~0d40940~0580a20007000200058~0100be0020001a007f020026~0860a2000200016~0c20a50~08a0a3~0280f76007000400070001~0140f6~01c086~0480b000400046~0340b~0280b~0de08~08008~0500c~0ea09~0a00b~02810~0640d80022002a0022~0dc0a~0f008100020004800720078~0140b~02408~0d00c20~17609~0d00810006~09013~1f60850003~01c0860060~0e40a~03c08~02008~05408~0cc081000300~1580d~0140c1~0500f~03c08~048090~08c0e~1b80820~0500a~0140c3~03c0b~094096~0b00e~08c0c~0600900~2be09~0c80c56~2ca0a~058096~0380a~0d00816~1540e30~1540e~08c0c60001000700040~0500a~0c80c~38e09~038080006~0140f7~02813700~1400d~09409~0140b~07808~2980c20~1180a~19c090001000360010~0a00e46~31c0a~2d408660020005f0400760020004e~1420a700~18e0d~1160838~2060e66~0560b000500068~0ce0a~15e08600020~13e0b8~0300b0004~06c13560~34a0920002600420040005000260010~0680a~034083~0300800020006800300~2420a8~0300b00~4b409~010082~0200b30001~0ac10~1040f~02008300~22609~0ec0d00068~0700b~010100002~0100b7~0100b~040085~0200b~08408~2120c~3ee0820~1000a~1e608~0440820002~1200b~03009800400070001~6861a~01818~01818~01818~01818~01818~01818~01818~01818~01818~0101080",0x5600,0x800)ui_font_ready=true
print("\014"..text.."\015",x,y,c)
end
function z51(x,y)z12(19,x-12,y-2)end
function z52(page,height)
z3("0|0;4|cls|1;0|0;0|1;4|not|1;4|palt|2")
map(page*24,0,0,0,24,z3("1|1;0|8;4|/|2;4|ceil|1",height))
if cam_y<0 then
for y=-432,-144,144 do map(0,0,0,y,24,18)end
end
palt()
end
function z53(b,moving)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
for x=b.x,b.x+b.w-1,8 do
local w=z3("0|8;2|1|x;2|1|w;4|+|2;1|2;4|-|2;4|min|2",b,x)
z3("0|96;0|16;1|1;0|8;1|2;1|3~010094|sspr|8",w,x,b.y)
end
palt()
if moving then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("0|-1;1|1;4|+|2;0|4;1|2~00e09~01c0e5~01c0d5;4|rectfill|5;1|1;0|6~0230b1|1;1|3;0|12;4|line~028150|7;4|pset|3",x,b.y,z3("2|1|y;0|9;4|+|2;2|0|frame;0|2;4|%|2;4|+|2",b))
end
end
end
function z54(p,inverted)
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;1|1;1|2~0120b~03a0c1|3;4|sspr|10~048080",p.x,p.y,inverted)
end
title_frames={"f0f0f0f0~00808~01010~01616e00d~01212~02424~02423a~02423~01209200af959f0f0400df0f050f9590a6~04c099~03209a00a8~018098~01809900aa00a30ba30fa3a608a0d8a10ba40ca10eac00a10ca20fa3a609a0d7a10ca30ca10eae00a007a094a107a09aa1d100900aa0d1a094a1d7a094a206~0100d1de0ea10ca0d5a0d40aa0d6a1d00da10ca1d00ca1df0fada0d5a0d30ba0d6a1dfa00ca1dda1df05a403a0d5a8~028098d471~0180b005a8df0004a404a0d4a9d5a0d205a0d4a5d37002a070~0220b004a9~038093a1d4a1d705a0d106a0d4a1d1017401a170~074091d804a1df070ea0dda105a0d105a0d6a0d173a101a07ba0dca20daf010da1dca205a0d005a1d5a174a200a07ba0dda20caf020da1dca1d0~02e0b3a170a0d4a1d0007ca0dea10ca1df000da0d00ba1d105a0d5a1d001a172a0d3a1d17da0dea10ba1df000ca2dca1d10ba2d1a074a0d3a0d0700ca2d00fa~02e08aa4d4a8d20ba1d00172a6d1710aa4d00da0d4a8df010aa2d103a9d20aa1d00073a5d171d10aa2d306d5a0d3a9~08c0804a1da09a2d07~1820aca505d5a0d4a1df080ca204a0db09a0d17004a0d00170d50cab05a0d4a0df0905a006a105a007a203a003a1d07102a371a0d4a005a006a204a007a0d5a007af0003a100d6a103a107a301a103a2d570a102a0d3a1~028111d3a1~04409000a1d00aa009a1d100a005a1d203a00~17c08~02a0a6a002a009a0d3a009a1de04a1d00fa5a1d206a1d309a0d2a1d4a1d10fa4a~348084a1d0a10fa3a1d205a2~0300f20fa3~03009004d0a20fd4d406d50dd104d30fd4d10dd000df03d0a40fd3d405d60dd104d40fd3d10dd100df0001af0~4e00cf0601dd~4c609~4e80a800db~00e097~4de0cd9~0260df0f0f0a~00a09f02~00c0b~00808~01010~01818~01818~01818~01818~01818~01818~00a095f5f5f5~00808~020103930393~00808~01010~0201f~04e104005f020050022f0100510020002f040020002900590220005f02022300510053005d~03e2310056022000500fd7d0~04242005005905f9091211f929020002113900b911~0100c5905491112490df141390a4905c90a291211e90a~0460af959113900190a2~04009090a290d1106f111090a79051a078a491211291a077a49020059f02059000749052a1~08a092106f10139000500011~04c09090005002~052098a0005002930fa6a302~03808a~05808~128081d3106f10~17009~05e279104af0604a1009~05e184106e~05e309100af0f0000a1009400~0580f11052106d~05c2096a0~0b81d49~05c102105f10~05a0f09151a077a350960~0560d029109750a710290005~0b4123105~16a100900150~05809000a200a0~0600f0112~22209a070a~064164105~170121005~0622222118915261559~192080~02008~1de13f14~1801200a00156a101~18012001~1ee0a0a1510261015~0180e~074301a10056a092004000~30e11~0600a15101926191015~38a0a~0761c41260126810~4580a0~03608154a290~07a0f7a49221129260019200a201926~0240a~3ea104106010621068~47e0801a071a10052a34891a077a090a2~0620a920150a15202605~0d60990a2~0660b090a2~06a0b01268~4a00801a071a000a00150a0401140a001510~0d80e1905261015120a121500260005011940193075~0d60c0106a~4c60d1035~1be080400146a04~23214190500091005320a32051009~07008701a20~1b61e~2320a603a003~06e190~06e0b420a4~06e0b195005002a2009251~29c1e530050015000a101500690~37e15~076080005520a52~0100a~076084a20250~0741f800a05101514301500~06e13500091~06c0b~15009~06c09052025~06c08110dd10d2~07213601500050005002520151~07619000542404~0e20b~0760a250~0760e5d105~076123570252005020125~0e61426~06c0e261~3ee0d4a6~06a0901020512a1020512~60410291a076005001510020015~01808~078106910071069~07412004~1c40b~078262a90022005~0701600~0e81e102500~07612110d7~07a1f60350002010015~2bc1550~1d817~088105~084165~0841000691a075a80021110051a~4800a050~2c017191a07493a50490~06609~008085~01009390a591a075a~1d80800190015~5640e~39c1c~56a0c3a50090a2~0781d090a891a078a80192005~0d809~47c1b~63608~0da18110d2~0de0c0~1c80c8a6035a01~1ba0d19052600~5580a~5c6082~1ba23~1c20c~07a0a~246148a090005807d1~08415~64c16~0862c~01010~08a1e6005000d471~09211~7541d~08c5300125~11a13290a051~8400b1005~8420a~08c6e~93e22~0884e2211c~0861307~a3c20~0886a008a~01410f~07815e~0620bf~05a0b298~da40a1221169a~00a091009351009351~058150~0220f~fc61000050055005~00808~01010~02020~00c0b0a00193100510021090a0900091221003190292200211009005900590009102~0340910050009052~00a09~05e09d003~192089051~00a0900~06e08001935005500252~08208500458~082085f040250025191025092025~0420b~06a090015091~00a090019~14a103042005200320005005200520052000500320022f0402~0260f422~03e09~0420c0~0140b~04e0c~01414~0201e~0ae10003a103a1~00808~01010~02020~018151a291039103~00808~01010~02020~014132~16c11~01010f23205f24205f24~00c0c205f2f26~0201d32f020051~00808~01010~0100b000200f50500051~00c0c~01818~0181220005d001~0160a~01010~02020~0201720005c00100~01c0c~01212~02424~024192000520096a09011~0240d~01818~03030~030252000520892~0240f~01212~02424~02417~06666~01e1b10fdfdfd4d1~03e1d50017~01e0d5001600df0f0f0200d4~024157002000540018~01e0d40017~0420d3~024158002000530019~01e0d3001800d30070007901710170017102700270017100700070027300d2~04a15900200051011a~01e0d10119~0680b100750072~05809~0180a200~0700b~01c0a500d0~05a15a00200050001c~01e0d0001b00d400790~0702c17400d~05014c~06e081d~01c0e1c~0e243~05410d002~4a60ee5~1b00e~1a00c1007102~06e0b17~1b408e~04209f5~5980812~23e0cf~5940d12~2da08~0180e~5ac1822","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c00a~0100c300df0900ac017402740274007000~0101078007602740278~03a09b0076~03209~00808070007500760075~0420d~0240e800df000850a75300760175~0780b~0460a2~0840b1710750d85f0000ab~0580f~0c60c~0420870~0841c900ab~1000d~0800a502~0080878~1240f800d~16a10~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01010c0"}
tutorial_frames={"f8f8f8f8~0080808f0f0f0f0f0f0f0d018f5f5f5f5f5f5f5d51~02414~01212~024157018f030~06808e~01809080008101850181008~0261a000860082~0360b~02a201810080~0541328000830081008301~0500f20f5f5f0f0f0f0f0a0182005f0d00~018130068f05~01c15~03418~01818~0301e40070007~0200a2~0201510071~02c0f~04a10270007000~00808~02a11009770970~05a0b0017201~02c111075204810751~08a0d1720071~0600b7~0340b0088751~0f415400630087e1830063~02615500610c810064~02215600600c80006~1a61670e86~01a17183026301~0221b201607162~0261f4~02222~0221b8008302630087~02217c~01a1790a88~01a15a0889~01a185~01a1815085~01e17~2f44a50680~0342b~3b812~00e0af0~4960a~01212~02424~02424f0f0f0e0268016a0064~01a0f0630065006000610061006000600263~02e0f169~01e09~0320a20~0582000162~02a19a~04c091~0580b1~07e0ff0f0d0~63212","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f0c0270007200760271007~0200c90272007000760073~0200f6007200730070007202700172~0281517002~04c09~0200cb00710171017100700074~09013~00c0c~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01616c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f020072007a017a007~01e08d007a0079027800700071017600710075~014090710070~03c0990079007000750072~0100b0007701~00c094~0180b~00808~04a0ad017001~07809~04a106~0360f5~05a0b~04a0ee007101720~09408171007501710077~008080071007201~10a09~00808~01010~0080850076007f03007f01~07609f0~11a081~0ca0927402710076007101730~1080c179~07c09d~01609~0d40e~03e0a070~03e0d~06e0a~014105~0300bf0f0f0c027002~0561b1~00c09~02408~0a80c~02c0c~0b00a~03210101~1660960~1a00a~0180800~1760a~04a0a~14008~00e0e~00a0a~06a0870079007c0072007802~04209802700073017002~06e0930171007300720071007201720~07e0a90071~1000b10~22c081710072~01809171~0d60b~06008~0480e~01c082~0b409~0300c~28c08~0140c001710~10e0c~2da12101~1a4113~0a409~0980a3~0480d~00a0a~01414~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~0141400","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01414e0070027~0160e5007201~0160fc0270007000~01a0f40171007000710072~02211f07096b096~0140c067506b006750~01a0f15272506b00615173~0221307050~0260b~0100a~04c1c~0261a~0502a~02a102~02613~0dc1a7006b00670~01a0e~12212~00c0c~016156~0300e5006f5~07210500625170527052715170~0b41350061507250705070~00808507250745064~22e0dd006152~05a09050725173506500~2160900171~2520d20063~05c0b~06810~03e0e~27a1410061517~0b20c~0da0c~0420e~0880a~0840ef575064017201~02c0d~0280a3006f07~1ae0f5~17e11~00c0c~01818~01818~01818~01818~01818~01818~01818f0f060","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017f010171017a00760071007~0240a0007400700071017100720072~008080170027402700073007201~0460d201~0440900072~050090720071~01c0b30~086081~0180b~00c0a~054085017101~05017171~04c0d~0600a~0300a1~0a00b~0b808~0900a2017~11a08~00808501~04409100710172~0480b~00808~01010~00a0a800770072007a0~0ce0ae~06a0f0017500730170027002~09609500~0760d4017~1960c~0ea0c~01c08~11e0e~0200a3~0100d~0540a70~12a0a2027~090080007~08c0a~16a0e101730~0d40a401720~1a20e00076~0940d~0f40c~23e0a00172~04c0b~00808~01010~01818~00808a016~0120ed0050~0140fc005~02810b0052905~0160ea0092a09~016120a070~01a1a~01a15~04a15~07613b~0a013c01~03c0f~00e0e~01818~01818~01818~01818~01818~01818~01818~00c0cc0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f0f06007~0160a6007a007901720071007000710072~02a119007000780270007000~00808~00c091~0360da0170017101720075~03617001~0360bf00~03209000760~05c0a2007201~0680f~03c0c~01616~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818c0","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f08017600760071007f020171017900760072027f0f0f0a0075007502700073007101760171007200790072007000700074007f0f0f090174027500710171~02609274007000~0460b~0200c172017f0f0f0d0172007500~0220d~00c08402~04609~02808~08c08~0080800~09408d0~0c608~032081~022091~00c0b~0a00a1~018096~0281310~05a08f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~00a0a00","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f090075007b0071007f007a~00c09f0f0f0602720075007502700073007101750271~0180f~038081007000750170~00c09071017~01c080027500~01009~02010~04c0800272007001710176~0340b0~0300b~04c12~0240a~0980a2~0340940~0a00e1~0ac0d1710076~0200f~04808~00808~01010~008084007f007f02007600720~0d20aa017000730171017101740172017501700271017~1220a~0c20c0720~1460c0720~0a208~0f60c07000740172~0180b100~0100d~02808~06008~0500c0~1da091~05c0d~1860c102~05421~15a0c~0200c40~0b40e20~0b008~1760e~0601010~05c0a~00808~01010~01818~016165005~0120ee0050b600b~02a128~01414~014130b2~0401190050b112b21~03214111b3~01a15410b1~01a1a~01a157106~0180e4005~09410d005001b001b001~0ca11b~0440f~00e0e~01818~01818~01818~01818~01818~00e0e20","f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818f0f09007f050275007b00740172007~02208b00700271017101740076027100770071007200750070~0100917f0f0f0e00740171017501760071007000750170~0360d~01c0a~0180800~08a08c0071~0220b2007200740~0880a000740~03a081~02409~0560a1710~0520c002~0560920175007701710076017~0f608~0a008201~0940b~12408~00e0e~00c0c0~0f209~00c08~15c0cf0201700274027000730076017~172080027500710~15208f090~1340a600~0a00900~1be0a~01008~0b808~1020a0~0c00d802~0480b~1260a70071007102~04423~06c081~1d40f17401~13409~01408~050101~04c0b~00808~01010~01818~014147096~0120e5006750~0161315272~01a17074~01a17173~03431~01a18~0981670~01612~0d610~00e0e~01818~01818~01818~01818~01818~01818~01818~01010a0"}
function z55()end
function z56(cx,cy,scale,angle,c,shout)
local turn=z3("1|1;0|4;4|*|2;4|flr|1",angle)%4
local id=z3("1|1;5|1|1;0|27;5|0|1;0|25;1|2;0|2;4|%|2;4|+|2",shout,turn)
local ox=turn%2==0 and(z3("1|1;0|0;4|==|2;5|1|1;0|20;5|0|1;0|23",turn))or 3
local oy=turn%2==0 and 3 or(z3("1|1;0|1;4|==|2;5|1|1;0|23;5|0|1;0|20",turn))
pal(7,c)z12(id,cx-ox*scale,cy-oy*scale,scale,turn>=2)pal(7,7)
end
function z57()
local f=fade
if (f<=0) return
z3("0|5;1|1;4|pal|2;0|13;1|2~0110b6;1|3~0210c;0|0~0100b2~0100f4;1|4~0100b3~0200f9;1|5~0500c0;1|6~0110b7;1|7~01008",z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|3;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|4",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|9",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|6",f))
end
function z58(t)
local u=z3("0|0;1|1;0|270;4|-|2;4|max|2",t)
if u<60 then return z3("0|0.5;1|1;0|60;4|/|2;4|*|2",u)end
if (u<120) return 0.5
return z3("0|0.5;0|0.5;0|1;1|1;0|120;4|-|2;0|60;4|/|2;4|min|2;4|*|2;4|+|2",u)
end
function z59()
local t=v0
if t<270 then
local line=z3("1|1;0|90;4|/|2;4|flr|1",t)+1
z41(line)
if line==3 then z56(62,100,0.7,0,8,true)end
else
local u=t-270 local blend=z3("0|1;1|1;0|30;4|/|2;4|min|2",u)
local wx=z3("1|1;5|0|3;2|player|x;0|8;4|+|2;0|1;1|2;4|-|2;4|*|2~029161~01f094|+|2",v1,blend)
local wy=z3("1|1;5|0|3;2|player|y;0|25;4|-|2;0|1;1|2;4|-|2;4|*|2~02a171~020094|+|2",v2,blend)
local c=u<10 and 8 or(z3("1|1;0|20;4|<|2;5|1|1;0|9;5|0|1;0|10",u))
z56(wx-cam_x,wy-cam_y,z3("0|0.7;0|0.3;1|1;4|*|2;4|+|2",blend),z58(t),c,true)
end
end
function z60(t)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local settle=z3("0|1;1|1;0|20;4|/|2;4|min|2",dt)
local left=z3("0|1;0|0;1|1;0|20;4|-|2;0|45;4|/|2;4|max|2;4|min|2",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*left,sy+(66-sy)*settle,left
end
function z61(t)
if (t>=515) memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000) return
cls(0)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local angle=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local scale=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)*1.65
local blend=z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local cy=z3("1|1;5|0|1;0|45;0|1;1|2;4|-|2;4|*|2;0|26;1~00f094|+|2",v4,blend)
local cx=z3("1|1;5|0|1;0|64;0|1;1|2;4|-|2;4|*|2;0|64;1~00f094|+|2",v3,blend)
if dt<65 then
z56(cx,cy,scale,angle,10,false)
local rx,ry=z60(t)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;1|1;1|2;0|2;0|2;4|spr|5~025080",rx,ry)
else
memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000)
end
end
function z62()
decode_frame(title_frames[1],0x8000,0x2000)
memcpy(0xa000,0x8000,0x2000)
decode_frame(title_frames[2],0xa000,0x2000,true)
end
function decode_frame(data,dest,size,delta)
data=z6(data)
local pos=0
if not delta then memset(dest,0,size)end
for i=1,#data,2 do
local byte=tonum("0x"..sub(data,i,i+1))
local count=z3("1|1;0|16;4|/|2;4|flr|1",byte)+1 local c=byte%16
for j=1,count do
local addr=dest+z3("1|1;0|2;4|/|2;4|flr|1",pos)
poke(addr,bxor(peek(addr),shl(c,z3("1|1;0|2;4|%|2;0|4;4|*|2",pos))))pos+=1
end
end
end
lab=z4("width:192|target:100|q14:20|seconds:180|q15:18|lift_travel:28|q11:32|q12:40")
function start_lab()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
z63()
z5(_ENV,"state:slab|tutorial:n|stage:2|frame:0|lab_time:0|gravity:1|has_device:f|v7:0|v9:f|v10:f|v8:f")p_before=stat(28,19)
z5(_ENV,"charge:0|deposited:0|batteries:e|sparks:e|next_port:1|v20:n")
player=z21(80,lab.platforms[1].y-16)
lab.lift=z4("x:150|y:98|w:32|h:4")
lab.pits=z14("x:10|y:217|w:60;x:122|y:217|w:60;x:50|y:0|w:92|h:8")
z5(_ENV,"v23:f|dialog:n|dialog_queue:e|drone:n")
lab_camera()
v18=1 v8=stat(28,9)z69()
end
function z63()
platform_gap=28 z5(lab,"height:225|lift_top:92|lift_bottom:120|q9:64|q10:132")
lab.platforms=z14("x:70|y:204|w:52|h:4;x:10|y:176|w:40|h:4;x:64|y:148|w:32|h:4;x:96|y:64|w:40|h:4;x:10|y:0|w:40|h:8;x:58|y:92|w:40|h:4;x:10|y:120|w:40|h:4;x:142|y:0|w:40|h:8")
lab.walls=z14("x:0|y:0|w:8|h:225;x:184|y:0|w:8|h:225")
lab.ports=z14("x:14|y:204|dir:1;x:178|y:204|dir:-1")
lab.device=z4("x:94|y:35|w:8|h:10")
lab.pod=z4("x:10|y:8|w:24|h:28")
end
function lab_camera()
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~04808y~0480ey~0480d72;4|-|2;2|lab|height~04f14")
end
function z64()
local out={}
for b in all(lab.walls)do add(out,b)end
for b in all(lab.platforms)do add(out,b)end
add(out,lab.lift)
return out
end
function lab_transport()
for m in all({lab.platforms[3]})do
local old=m.x local rider=player.q0 and z19(player,m)
local right=lab.lift.x-32
z2("2|1|x?0|64;1|2;0|64;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09flr~01e08",m,right)
if rider then z2("2|player|x?~00b0a;2|1|x;1|2;4|-|2;4|+|2",m,old)end
end
local l=lab.lift local q3=l.y z2("2|1|q3?1|2`2|1|y?2|lab|q9;2|lab|q10~00a089;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09+|2",l,q3)
if player.q0 and z19(player,z4("!x:$1|y:$2|w:$3|h:$4",l.x,q3,l.w,l.h))then
z2("2|player|y?~00b0a;2|1|y;1|2;4|-|2;4|+|2`~02109vy?0|0",l,q3)
end
end
function lab_fail(reason)
state="lab_dead" v22=reason
v20=death_lines[z3("0|3;4|rnd|1;4|flr|1")+1] z7(21)
end
function lab_move()
z83(z64(),false)
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
lab_camera()
for h in all(lab.pits)do
if z19(player,z15(h))then lab_fail("was shredded")return end
end
if z3("2|player|y;~00b09h;4|+|2;2|lab|height;4|>=|2")then lab_fail("fell out of the lab")end
if z3("2|player|y;0|0;4|<=|2")then lab_fail("fell into the upper abyss")end
end
function z65(kind,side)
z7(z3("1|1;0|1;4|==|2;5|1|1;0|19;5|0|1;0|22",side))return z24(kind,lab.ports[side])
end
function z66()
if gravity>=0 or not player.q0 or not z19(player,lab.pod)then return end
if (charge==0) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0")
z7(23)
if (deposited>=100 ) state="lab_clear"
end
function z67()
local p_down=stat(28,19)
if z3("2|0|state;0|lab;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"v18:n|deposited:100|charge:0|state:slab_clear")
z7(23)p_before=true return
end
p_before=p_down
if (v18) z70()return
if state=="lab_dead" then
if btnp(5)then start_lab()end return
elseif state=="lab_clear" then
if btnp(5)then z76()end return
end
z2("2|0|lab_time?~00d0c;0|1;4|+|2`2|0|frame?~00a09~01e0fv7?0|0;2|0|v7;0|1;4|-|2;4|max|2")
lab_transport()
if z8(26,"v9")then z82()end
lab_move()
if (state!="lab") return
if not has_device and z19(player,lab.device)then
has_device=true z7(20)
end
if z3("2|0|frame;0|18;4|%|2;0|1;4|==|2")then
z65(z20(rnd()),next_port)next_port=3-next_port
end
z90(batteries,false)
z26(sparks,0)
if z8(9,"v8")then z66()end
if z3("2|0|state;0|lab;4|==|2;5|1|5;2|0|lab_time;0|180;0|30;4|*|2;4|>=|2")then lab_fail("time expired")end
end
function z68()
camera()pal()
if state=="lab_dead" then
z3("0|0;4|cls|1;0|WALL-E;0|52;0|30;0|8;4|z50|4;1|1;1|2;0|49~0190f3;1|4;0|63;0|6;4|print|4;0|x: restart;0|40;0|83;0|7~0250a",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20),v22,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v22))return
elseif state=="lab_clear" then
z3("0|0;4|cls|1;0|lab charged;0|42;0|45;0|10;4|print|4;1|1;0|50;0|60;0|11~01d0b0|x: continue~0440880;0|7~0260a",deposited.."/"..100)return
end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160d1|1;1|2;4|camera|2",flr(cam_x),flr(cam_y))z52(1,lab.height)
z12(20,75,17)
z51(86,104)z51(160,11)
z3("0|50;0|0;0|141;0|7;0|0;4|rectfill|5")
for i,b in ipairs(lab.platforms)do z53(b,i==3)end
z53(lab.lift,true)
for h in all(lab.pits)do z46(h)end
if (not has_device) local d=lab.device z3("0|0;0|1;4|not|1;4|palt|2;0|120;0|48;0|8;0|10;1|1;1|2~0110a4|sspr|8~037080",d.x,d.y)
local pod=lab.pod
z54(pod,true)
if z19(player,pod)then z3("0|f: unload;1|1;0|12;1|2;4|+|2;0|11;4|print|4",pod.x,pod.y)end
if z19(player,lab.device)then z3("0|w: reverse;0|-12;1|1;4|+|2;0|-8;1|2~00f097;4|print|4",lab.device.x,lab.device.y)end
z3("1|1;1|2;0|4;1|3;4|+|2;1|4;4|+|2;0|10;4|print|4",deposited.."/"..100,pod.x,pod.y,pod.h)
for side=1,2 do local port=lab.ports[side]
z3("0|emitter_idle;1|1;0|-8;1|2;4|+|2;1|3;4|z13|4",z3("2|1|x;1|2;0|1;4|==|2;5|1|1;0|13;5|0|1;0|2;4|-|2",port,side),port.y,side==2)
end
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
for b in all(batteries)do
z3("1|1;0|56;1|2;1|3;1|4;1|5~010094|sspr|8",z3("2|1|value;0|1;4|-|2;0|8;4|*|2",b),b.w,b.h,b.x,b.y)
end
palt()
for p in all(sparks)do pset(p.x,p.y,p.c)end
z45()camera()draw_charge()
local seconds=z3("0|0;0|180;2|0|lab_time;0|30;4|/|2;4|-|2;4|ceil|1;4|max|2")
print(seconds.."s",98,3,z3("1|1;0|10;4|<=|2;5|1|1;0|8;5|0|1;0|7",seconds))
if v18 then z71()end
end
lab_pages=z11("WALLE|Gravity sensor error!\nWhere am I?|10|0|0;Eva|Your sensor is fine.\nThe blast scrambled\nthe lab force field.|12|0|64;WALLE|How do I get back\nto work?|10|0|0;Eva|Forget scrap work.\nYou can escape this\njunkyard. Go find...|12|0|64;Eva|He is coming! Listen\non radio port 42.\nI sent you the key.|12|0|64;SIGNAL|[Radio static]|6|3|64;Dr.Red|The lab is a mess!\nFind the gravity\nsensor. W reverses\ngravity once found.|8|1|96;Dr.Red|Then restore power.\nCollect batteries,\nreturn here upside\ndown and press F.|8|2|96;SIGNAL|[Radio static]|6|3|64")
function z69()
v17=0
if lab_pages[v18][4]==3 then sfx(4,3)end
end
function z70()
v17+=1
local f=stat(28,9)local radio=lab_pages[v18][4]==3
if z3("1|1;5|1|3;2|0|v17;0|45;4|>=|2;5|0|7;1|1;4|not|1;5|1|1;1|2;5|1|2;1|3~01c08",radio,f,v8)then
v18+=1
if v18>#lab_pages then
v18=nil v10=stat(28,44)v9=stat(28,26)
else z69()end
end
v8=f
end
function z71()
local p=lab_pages[v18]
z40(p[1],p[2],p[3],p[4]!=3 and p[5])
if p[4]==1 then
z3("0|108;0|104;0|115;0|115;0|12;4|rectfill|5;0|109;0|105;0|114;0|114;0|7;4|rect|5;0|w;0|110;~059080;4|print|4")
elseif p[4]==2 then
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;0|102;0|104;0|12;0|14;4|sspr|8~03b080")
elseif p[4]==3 then
for i=1,5 do
local y=z3("0|74;2|0|v17;0|7;4|*|2;1|1;0|13;4|*|2;4|+|2;0|44;4|%~01108",i)
z3("0|2;1|1;0|125;1|1;1|2;4|line|5",y,z3("1|1;0|2;4|%|2;0|0;4|==|2;5|1|1;0|5;5|0|1;0|0",i))
end
end
if p[4]!=3 then z3("0|F: Next;0|96;0|121;0|6;4|z50|4")end
end
function z72(b)
add(flashes,z4("!x:$1|y:$2|life:12",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b)))
z25(b)
end
function z73(c)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
if c==eva then
z3("0|96;0|96;0|16;0|24;1|1;1|2~0120d3;4|sspr|9",z3("2|1|x;4|flr|1;0|3;4|-|2",c),z3("2|1|y;4|flr|1;0|7;4|-|2",c),c.dir<0)
else
z3("0|64;1|1;0|18;0|12;1|2;1|3;0|36;0|24;1|4;4|sspr|9",z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|96;5|0|1;0|112"),z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2;4|flr|1",c)-18,z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2;4|flr|1",c)-12,c.dir<0)
end
palt()
end
function z74()
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160f0;0|1;4|not~01808t|2")map(48,0,0,0,32,24)palt()
for b in all(platforms)do z53(b,false)end
for b in all(movers)do z53(b,true)end
for b in all(structures)do
z3("1|1;0|5;4|z27|2;0|1;1|2;4|+|2;1|3;0|-2~0130d4;4|+|2;0|-1;1|3~019095~019090;4|rectfill|5",b,b.x,b.y,b.w,b.h)
for y=b.y+3,b.y+b.h-1,16 do pset(b.x,y,6)end
end
for b in all(walls)do z27(b,5)end
z46(z4("!x:$1|y:$2|w:$3|h:$4",shredder.x-1,shredder.y,shredder.w+2,shredder.h))
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;1|1;1|2;1|3;1|4;4|sspr|8;0|15;0~04411",gate.x,gate.y,gate.w,gate.h)
for b in all(batteries)do z3("1|1;0|56;1|2;1|3;1|4;1|5~010094|sspr|8",z3("2|1|value;0|1;4|-|2;0|8;4|*|2",b),b.w,b.h,b.x,b.y)end
for b in all(bombs)do
z3("0|112;0|96;1|1;1|2;1|3;1|4~010094|sspr|8",b.w,b.h,b.x,b.y)
if z3("2|1|age;0|8;4|%|2;0|4;4|<|2",b)then z3("0|2;1|1;4|+|2;0|4;1|2~00e098;4|pset|3",b.x,b.y)end
end
palt()
for f in all(flashes)do
local r=z3("0|12;2|1|life;4|-|2;0|2;4|/|2;0|1;4|+|2",f)
circ(f.x,f.y,r,9)
if f.life>8 then circfill(f.x,f.y,z3("0|1;2|1|life;0|8;4|-|2;4|max|2",f),z3("2|1|life;0|10;4|>|2;5|1|1;0|7;5|0|1;0|10",f))end
end
for p in all(sparks)do pset(p.x,p.y,z3("2|1|life;0|8;4|>|2;5|1|1;0|7;5|0|5;~0230b4~0230f10;5|0|1;0|9",p))end
for c in all(z89())do z73(c)end
if z3("2|player|immune;0|0;4|==|2;5|0|5;2|0|frame;0|4;4|%|2;0|2;4|<|2")then z45()end
end
function z75()
if (not third_resources_ready) decode_frame("f0f0f0f0~00808~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818ffff4a536a0fca~01608bf095809bf0a2f1637166f09af0~024090f076f09680038098f0a0f070e4f27063f309~0300d163f092f481158096f0a0f0697061f0530058~0320b2f160f193f181188095f0a06275027060f0500081~0380f4f00050f0700070f0501b8094f0a0617000730070017060~07a133f0908050f2708027f58093f0a0607002c102c000~08609190~0be110918152812af38092f0a06079007061f36~1200c2f09180f429f191f1~03208f06077007064f05~1840c1f09182f22cf1a0f18091f0a0f0801005700066f980~0360f084f237f234f08091f0a1f0a133203061f471f7a1~038113f0328035f0328033~0400b1a0330030f87~03c16435f4~0340b060f061701370f08010841173f093~07c2b060f062701171f0e070e771f094~130113f237f233~1300a60f1627010~03e0b0f095~03e0b2f0918ff3~19c0832f06371f0e270e776~02e0f38f~1fa08~02c0a62f00193f1~0300d3f09589~26a0832f16271f061f090008192~0340f4f09f838094f02~0320f12~030116f092fc8096f0a3f16170f0e2f4~02c14e180e0f88099f0a3f2607060e3f293f077~0300b5f050e06~3140878090f19085f0a4f36c~0300d3f16050e0600060f05115~03410c0fa7~3560c0f07161f05040e18040518110018091~03c095f073f87~4820e063f081412044801~0340eaf8a~0300c5f080904120f0958092~02c0b1a075~03011192~02c11ffd~0260bcf093809c~01a11df091809d~01a11ffff0aff5f670~01813~02c10fafa",0,0x2000,true)third_resources_ready=true
decode_frame("1809000a0003040b000c~0100bd00~0200de000c000f0003040001090011030402010c~00e093~01c0a14010c080501030401040204032~00c0c~01818~03030~06060~09090~09090~09090~03c326010e0002010e00~2f809a000c0006~314090082004f0f0f0f0f0f060010008200c090d00190d0006090b00081900041900020907100907000e0805000c0805000a0803001803100801~0660a2001000c300b09000d0a07001a0500080a~03412f0e0010005~0140cf0f04002~02a0ef0f05~01616~02c2c00201300e0206000e0204000702060007020400090206000a~0080802040~03822~04018c~0380b~0400c~04818~03810c~0300b~04024~08010103~0800a2~10608b0906050b0902000f0806050f08~01010020~03016~02810~03020~0200b1906051902000d0806050d08~01010~02c15~02410~02c1c~01c092~0fa088010c0b300809060b3008050a0b~01e19~0140a~02814~0504b~2a60d~1e62c~2a650~01008~02008~2a660~0c00d~1ac097090605070902000b0806050b0~26608~0100e~03014~02810~03020~02020~0804b~2ae221e04001e040~00c0c0070e06000c~008080~01e086~0301510f06~0200e~03c10~04421~03017~05c14~0380d50f060003~0280a~0e020~07216~06218~03a1a~03224~02c14~0d40e~00e08010f~01e09~008084~0e20b50f04~0dc080~46a930805080b~0100d60b1~0b4085~0d20b4~1140f~2740870~0100a~00808~0100c~1500d~13c101~1d20a6000a~00808~1e21e~03009~27c10~21a0d~06c17~2800f03~1a6140809040b~13e08~0100b~12a08~01008~03020~02010~04020~0807d~1fa093~1f212~18812~18e1e~1861c~0521e~05e1c~05616~00808~01010~01009~1f60d~1ee0930f040~0ee15~2e028~0340d~0ec1b~2dc10~2e41a~15018~0f421~4780d0~5622d~64218~1760e~03e18~0b80e~02c2c1~0760e~1d646~3c4ea~5be1b~cf210~01010~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01818~01414b0040e08050b0e0805000f0805070f08~fe010100240040108010a010601000204~2c2105003400c080a0103090a010a090c111a01080a06~0380ed00340080d0800030d06001c04~05e0e600840080d0a000c0d0a000f0d0a00040e08~0320e200540",0x3100,0x1200)
end
third=z4("width:256|height:192|gap:28|q13:32|q12:40|target:200|wall:4|left_inset:24|birth_x:24|birth_width:56|birth_wall_x:76|left_floor_width:80|birth_y:146|low_y:164|ceiling_width:56|mover_lo:112|mover_hi:184|lower_lo:112|lower_hi:184|upper_mover_y:0|lower_mover_y:122|right_x:216|right_y:48|left_drone_y:80|right_drone_x:164|right_drone_lo:0|right_drone_hi:154|eva_y:52|eva_lo:28|eva_hi:206|eva_interval:30")
function z76(seed)
srand(seed or 31415)
z5(_ENV,"state:splay|stage:3|frame:0|gravity:1|charge:0|deposited:0|batteries:e|bombs:e|flashes:e|sparks:e|radio:n")
player=z21(24+6,146 -16)
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|eva:n")
slots={z4("age:0|next:60"),z4("age:0|next:90")}
for i=1,2 do slots[i].craft=z78(i)end
platforms=z14("x:24|y:146|w:56|h:4;x:140|y:164|w:76|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|q19:t;x:216|y:0|w:40|h:4|q19:t")
movers=z14("x:112|y:0|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q19:t|q20:t;x:112|y:122|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q20:t;x:80|y:168|w:32|h:4|dir:-1|axis:sy|lo:0|hi:168|speed:1|wait:60|hold:60|clock:0|q20:t")
structures=z14("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
walls=z14("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4")
z79()
shredder=z4("x:168|y:160|w:48|h:4")
gate=z4("x:228|y:28|w:16|h:20")
z5(_ENV,"cam_x:0|cam_y:64")
z75()music(0,0,7)
z77(slots[1].craft,0)
end
function z77(c,clock)
local phase=z3("1|1;0|60;4|+|2;0|456;4|%|2",clock)
z2("2|1|dir?1|2;0|228;4|<|2;5|1|1;0|1;5|0|3;0|0;0|1;4|-|2",c,phase)
local travel=z3("1|1;0|228;4|<|2;5|1|1;1|1;5|0|3;0|456;1|1;4|-|2",phase)
z2("2|1|x?2|1|lo;2|1|hi;2|1|lo;4|-|2;1|2;4|*|2;0|228;4|/|2;4|+|2",c,travel)
end
function z78(i)
return z4(i==1 and "x:28|y:80|w:12|h:6|dir:1|axis:sx|lo:28|hi:204" or "x:164|y:0|w:12|h:6|dir:1|axis:sy|lo:0|hi:154|q18:-1")
end
function z79()
solid_cache={}
for group in all({platforms,movers,structures,walls})do
for b in all(group)do add(solid_cache,b)end
end
end
function z80(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function z81()
local start_x=movers[1].x local start_dir=movers[1].dir
local player_x=player.x local horizontal_blocked=false local horizontal_rider=false
for m in all(movers)do
m.q3=m.y
if z3("2|1|wait;5|0|1;0|0;0|0;4|>|2",m)then z2("2|1|wait?~00908;0|1;4|-|2`2|1|clock?~00a09;5|0|1;0|0;0|1;4|+|2;0|456;4|%|2",m)
else
local old=m[m.axis] local old_dir=m.dir m.q3=m.y
local rider=player.ride==m or(player.q0 and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
and(gravity==1 and z3("2|player|y;~00b09h;4|+|2;2|1|y;4|-|2;4|abs|1",m)<0.1 or gravity==-1 and z3("2|player|y;2|1|y;4|-|2;2|1|h;4|-|2;4|abs|1",m)<0.1)
)
z10(m,m.speed,true)
local delta=m[m.axis]-old local blocked=false
if rider then
if (m.axis=="x") horizontal_rider=true
player[m.axis]+=delta
if z3("2|0|gravity;0|1;4|==|2;5|1|3;2|player|y;0|0;4|<|2")then blocked=true end
for s in all(solid_cache)do if s!=m and z80(player,s)then blocked=true break end end
if (blocked) player[m.axis]-=delta
elseif z80(player,m)then blocked=true end
if blocked then
if (m.axis=="x") horizontal_blocked=true
m[m.axis]=old m.dir=old_dir
elseif rider then
player.vy=0
if z3("2|player|y;0|0;4|<|2;5|0|5;~01b0b~00b09h;4|+|2;0|192;4|>|2")then z85("crushed out of map")end
end
if z3("1|1;4|not|1;5|1|3;2|2|dir;1|3;4|!=|2",blocked,m,old_dir)then z2("2|1|wait?2|1|hold;5|0|1;0|0",m)end
if not blocked then z2("2|1|clock?~00a09;5|0|1;0|0;0|1;4|+|2;0|456;4|%|2",m)end
end
end
if horizontal_blocked then
movers[1].x=start_x movers[2].x=start_x
movers[1].dir=start_dir movers[2].dir=start_dir
if (horizontal_rider) player.x=player_x
end
end
function z82()
if z3("2|0|v7;0|0;4|>|2;5|0|6;2|0|stage;0|2;4|==|2;5|1|2;1|1;4|not|1",has_device)then return false end
z2("2|0|gravity?0|0;~0100b;4|-|2`2|0|v7?0|30`2|player|q0?0|1;4|not|1")z7(61)return true
end
function z83(solids,rooftop)
local was=player.q0 local old_x=player.x
z22(gravity)
local dt=1/4  local tolerance=z3("1|1;5|1|1;0|0.01;5|0|1;0|0",rooftop)
for i=1,4  do
local ox=player.x local oy=player.y
z2("2|player|x?~00b0a;~00b09vx;1|1;4|*|2;4|+|2",dt)
for b in all(solids)do
if z80(player,b)then
if z3("1|1;2|player|w;4|+|2;2|2|x;4|<=|2",ox,b)then z2("2|player|x?2|1|x;~01109w;4|-|2`~01109vx?0|0",b)
elseif z3("1|1;2|2|x;2|2|w;4|+|2;4|>=|2",ox,b)then z2("2|player|x?2|1|x;2|1|w;4|+|2`~01d09vx?0|0",b)end
if (not rooftop) player.vx=0
end
end
z32(player,0.36*gravity,dt)
z2("2|player|vy?0|0;0|8;4|-|2;~01a0b;0|8;4|mid|3`~01809q0?0|1;4|not|1")local landed=false
if (rooftop) player.ride=nil
for b in all(solids)do
if z3("2|player|x;2|1|x;2|1|w;4|+|2;4|<|2;5|1|5;~0290dplayer~028092|1|x;4|>|2",b)then
if z3("2|player|vy;0|0;4|>=|2;5|1|2;2|1|q19;4|not|1;5|1|11;1|2;~03809h;4|+|2;2|1|y;2|1|q3;5|0|1;2|1|y;4|max|2;1|3;4|+|2;4|<~064085~0490ay~054184|>=|2",b,oy,tolerance)then
z2("2|player|y?2|1|y;~01109h;4|-|2`~01109vy?0|0~0100aq0?2|0|gravity;0|1;4|==|2",b)
if z3("1|1;5|1|1;2|player|q0;5|1|2;1|2;4|not|1",rooftop,landed)then z2("2|player|ride?2|1|q20;5|1|1;1|1;5|0|1;0",b)landed=true end
elseif z3("2|player|vy;0|0;4|<=|2;5|1|11;1|1;2|2|y;2|2|q3;5|0~013094|min|2;2|2|h;4|+|2;1|3;4|-|2;4|>~049085;~06609y~04f0b~034084|<=|2",oy,b,tolerance)then
z2("2|player|y?2|1|y;2|1|h;4|+|2`~01d09vy?0|0~0100aq0?2|0|gravity;0|0;0|1;4|-|2;4|==|2",b)
if z3("1|1;5|1|1;2|player|q0;5|1|2;1|2;4|not|1",rooftop,landed)then z2("2|player|ride?2|1|q20;5|1|1;1|1;5|0|1;0",b)landed=true end
end
end
end
end
z23(old_x,was)
end
function z84()
z83(solid_cache,true)
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|128;4|mid|3;4|flr|1`~04408y~0440ey~0441864~04310")
if z80(player,shredder)then z85("shredded")end
if z3("2|player|y;0|0;4|<|2;5|0|5;~01b0b~00b09h;4|+|2;0|192;4|>|2")then z85("lost in space")end
end
function z85(reason)
if (state!="play") return
state="dead" v21=reason music(-1,200)z7(62)
end
function z86()
if z3("2|0|state;0|play;4|!=|2;5|0|3;2|player|immune;0|0;4|>|2")then return end
charge-=3
if charge<0 then z85("walle destroyed")
else player.immune=30 z7(62)end
end
function z87(c)
local b=z24(1,z4("!x:$1|y:$2|dir:$3",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",c),z3("2|1|y;2|1|h;4|+|2;0|6;4|+|2",c),z3("2|1|q18;5|0|1;2|1|dir",c)))
if c.axis=="y" then z2("2|1|x?2|2|x;2|1|w;4|-|2;0|2;4|-|2`2|1|y?2|2|y;2|2|h;0|2;4|/|2;4|+|2;2|1~0160f-|2",b,c)end
del(batteries,b)b.owner=c z5(b,"life:360|age:0")add(bombs,b)
end
function z88(c)
if (eva==c) return
for s in all(slots)do
if s.craft==c then
z5(s,"craft:n|age:300")
if state=="play" then z2("2|0|charge?0|20;~0100a;0|5;4|+|2;4|min|2")end
z72(c)
return
end
end
end
function z89()
local out={}
for s in all(slots)do if s.craft then add(out,s.craft)end end
if eva then add(out,eva)end
return out
end
function z90(list,harm)
local roof=stage==3 local laboratory=stage==2
local solids=roof and solid_cache or laboratory and z64()or{}
local dt=1/4  local g=z3("0|0.012;2|0|stage;0|1;4|==|2;5|1|1;0|1;5|0|1;2|0|gravity;4|*|2")
for b in all(list)do
if roof then z2("2|1|life?~00908;5|0|1;0|600;0|1;4|-|2`2|1|age?2|1|ag~0260a~02408+|2",b)end
for i=1,4  do
local removed=false local picked=false
if z3("1|1;4|not|1;5|0|2;2|2|rest~01708",laboratory,b)then
z31(b,g,dt)
if laboratory then removed=z9(b,solids,nil,true)end
end
if z3("1|1;5|1|21;2|2|y;2|2|h;4|+|2;2|lab|height;4|>=|2;5|0|5~02c130|0;4|<~023083;2|2|x;0|8;4|<~0390dx;2|2|w~03909184;4|>|2",laboratory,b)then removed=true end
if harm and eva and z19(b,eva)then
z72(b)z7(17)del(list,b)break
end
if not removed and z19(player,b)then
if harm then z86()removed=true
elseif charge<20  then
z2("2|0|charge?0|20;~0100a;2|1|value;4|+|2;4|min|2",b)removed=true picked=true z7(16)
end
end
if harm then
for c in all(z89())do
if(c!=b.owner or b.age>6)and z19(b,c)then z88(c)removed=true break end
end
end
if roof then
if (z9(b,solids)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.life<=0) removed=true
elseif z3("2|0|stage;0|1;4|==|2;5|1|2;1|1;4|not|1",removed)then
removed=(b.y+b.h>=108  and not z17(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if removed then
if z3("1|1;5|0|3;2|0|stage;0|1;4|==|2",laboratory)then
if not picked then z25(b)end
elseif harm then z72(b)z7(17)end
del(list,b)break
end
end
end
end
function z91()
if frame==885 then radio=z4("!text:$1|life:60|x:78|y:48","eva approaching")end
for i=1,2 do
local s=slots[i] local c=s.craft
if c then
local axis=c.axis
if axis=="x" then z77(c,movers[3].clock)
else
z10(c,0.45,false)
end
else
s.age-=1
if s.age<=0 then
s.craft=z78(i)z2("2|1|next?2|0|frame;0|60;4|+|2",s)
if i==1 then z77(s.craft,movers[3].clock)end
end
end
c=s.craft
if c then
for solid in all(solid_cache)do
if z80(c,solid)then z88(c)z7(60)break end
end
if z3("2|1|craft;5|1|3;2|0|frame;2|1|next;4|>=|2",s)then z87(c)z2("2|1|next?2|0|frame;0|60;4|+|2",s)end
end
end
if (frame==900) eva=z4("!x:28|y:52|w:10|h:6|dir:1|next:$1",frame+30) dialog={"eva: batteries incoming","collect 20. f: deliver","200 opens the high gate"}v19=1
if eva then
z93()
for s in all(slots)do
if s.craft and z19(eva,s.craft)then z88(s.craft)end
end
end
for c in all(z89())do if c!=eva and z19(c,player)then z86()end end
end
function z92(tx,ty)
local dx=tx-eva.x
local d=z3("0|1;1|1;1|1;4|*|2;4|sqrt|1;4|max|2",dx)local step=min(1.2,d)
local next=z4("!x:$1|y:$2|w:$3|h:$4",z3("2|eva|x;1|1;1|2;4|/|2;1|3;4|*|2;4|+|2",dx,d,step),eva.y,eva.w,eva.h)
local m=movers[3]
local sweep=z4("!x:$1|y:$2|w:$3|h:$4",m.x,m.y-7.2,m.w,m.h+14.4)
local crossing=z3("2|eva|x;2|1|x;2|1|w;4|+|2;4|<|2;5|1|5;~0260aeva~022092|1|x;4|>|2",m)
if z9(next,solid_cache)or not crossing and z80(next,sweep)then eva.q21=true return false end
eva.x=next.x eva.q21=false
return z3("1|1;4|abs|1;0|1.3;4|<|2",dx)
end
function z93()
if z92(z3("2|eva|dir;0|1;4|==|2;5|1|1;0|206;5|0|1;0|28"),52)then
z2("2|eva|dir?0|0;~00e09;4|-|2")
end
if z3("2|0|frame;2|eva|next;4|>=|2")then
local kind=z20(rnd())
z24(kind,z4("!x:$1|y:$2|dir:1",z3("2|eva|x;2|eva|w;4|+|2;0|4;4|+|2"),z3("2|eva|y;2|eva|h;0|2;4|/|2;4|+|2")))
z2("2|eva|next?2|0|frame;0|30;4|+|2")
end
end
function z94(b)
return z3("2|player|x;0|8;4|+|2;2|1|x;4|-|2;2|1|w;0|2;4|/|2;4|-|2;4|abs|1;0|26;4|<|2;5|1|12;~05109y~0510fy~0510bh~05123",b)
end
function z95()
if (state!="play") return
if z94(gate)and player.q0 and charge==20 then
z2("2|0|charge?0|0`2|0|deposited?0|200;~0140d;0|20;4|+|2;4|min|2")z7(63)
elseif z94(gate)and player.q0 and deposited>=200  then
z5(_ENV,"state:send|bombs:e|batteries:e")music(-1,400)
end
end
function z96()
local edge=z8(9,"f_before")
if btnp(5)then z76()return end
if (state!="play") return
if dialog then
if edge then v19+=1 if v19>#dialog then dialog=nil end end
return
end
if frame==30000 then
frame=15000
for s in all(slots)do s.next-=15000 end
if eva then z2("2|eva|next?~00b0a;0|15000;4|-|2")end
end
z2("2|0|frame?~00a09;0|1;4|+|2`2|0|v7?0|0;2|0|v7;0|1;4|-|2;4|max|2`2|player|immune?0|0;~0140f~03612")
if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
if z8(26,"flip_before")then z82()end
if z8(19,"p_before")then deposited=200  end
z81()z84()z91()
z90(batteries,false)z90(bombs,true)
if edge then z95()end
for b in all(flashes)do b.life-=1 if b.life<=0 then del(flashes,b)end end
z26(sparks,0.08)
end
function z97()
z3("4|camera|0;4|pal|0;~013130|0;4|cls|1")
if (state=="end") z3("0|0;4|cls|1;0|end;0|58;0|60;0|7;4|print|4")return
camera(cam_x,cam_y)
z74()
for s in all(slots)do
if z3("2|1|craft;4|not|1;5|1|3;2|1|age;0|30;4|<=|2",s)then print("!",s==slots[1] and 20 or 228,20,8)
elseif z3("2|1|craft;5|1|5;2|1|next;2|0|frame;4|-|2;0|15;4|<=|2",s)then z3("0|!;1|1;0|-6;1|2;4|+|2;0|10;4|print|4",s.craft.x,s.craft.y)end
end
if radio then print(radio.text,radio.x,radio.y,7)end
if z94(gate)then
z3("1|1;0|-8;1|2;4|+|2;0|-14;1|3~010097;4|print|4;1|4;0|-20~0320e7~031190|w: reverse~06b085~0390a8;1|6~03914",deposited.."/200",gate.x,gate.y,z3("2|0|charge;0|20;4|==|2;5|1|1;0|f: deliver 20;5|0|5;2|0|deposited;0|200;4|>~0370fexit;5|0|1;0|need 20 cells"),player.x,player.y)
end
camera()draw_charge()
if dialog then z3("0|2;0|36;0|125;0|70;0|1;4|rectfill|5;1|1;0|6;0|42;0|7;4|print|4;0|f: next;0|6;0|60~0210e",dialog[v19])end
if state=="dead" then z3("0|2;0|45;0|125;0|76;0|1;4|rectfill|5;1|1;0|6;0|52;0|8;4|print|4;0|x: restart;0|6;0|66;0|7~0240a",v21)end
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
00000000000000000000000005000200666666666666666666666666666666660000000000000000000000000000000055555555555555555555555555555555
00000000000000000000000005000222a505a505ffffffffffffffffa505a5050000000000006777777600000000000050000000000000000000000000000005
055555500000000005555550050002225a505a50ffffffffffffffff5a505a500000000006777777777777600000000050888888800000000000000000000005
050000000bbbbbb000000050050002225555555fffffffffffffffff5555555f0000000677777777777777776000000050000000000000000000000000000005
05600000000000000000065005000222555f555fffffffffffffffff555f555f0000006777777777777777777600000050000000000000000000000000000005
05000000000000000000005005000222555f5f5fffffffffffffffff555f5f5f0000067777777777777777777760000050000000000000000000000000000005
050002222222222222200050050005555f5f5f5fffffffffffffffff5f5f5f5f0000677777700000000007777776000050000000000000000000000000000005
050702333333333333207050050002225f5fff5fffffffffffffffff5f5fff5f0006777700000000000000007777600050000000000000000000000000000005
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
2223242425262422272727272727272725222424252324222223242425269697252324242523242625222424252324222223242425269697252324242523242625222424252324232424252696972522000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
28292a2a2b2c2a2827272727272727272d282a2a2d292a283c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c4b4c4c9886999a4d3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
272727272727272727272727272727272727272727272727494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c49494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c4b4c4c4d4e9c9d4d49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2727272727272727272727272727272727272727272727274a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f4a4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f5e5f5f669e9fa0664a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2e2f3233343536372727272727272727382e393a3b2f322e224b73744d4ea2a34d4b73744d4b73a44d2273744d4b7322224b73744d4ea2a34d4b73744d4b73a44d2273744d4b734b73744d4ea2a34d22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c3d3e3f46473e3c2727272727272727483c3e3f483d3e3c3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3c3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3d3e3f4647a5a6483c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
492324242526244927272727272727272549242425232449492324242526a9aa25232424252324262549242425232449492324242526a9aa2523242425232426254924242523242324242526a9aa2549000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a4b4c4c4d4e4c4a27272727272727274d4f524c4d4b4c4a4a4bab524d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4a4a4bab524d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4bab524d4eacad4d4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
224b4c4c4d4e4c2227272727272727274d5356574d4b4c22224bae56af4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c22224bae56af4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c4bae56af4eb0b14d22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3c5e5f5f62635f3c2727272727272727663c5f676e5e5f3c3c5e5f5fb2b3b4b5665e5f5f665eb6b7663c5f5f665e5f3c3c5e5f5fb2b3b4b5665e5f5f665eb6b7663c5f5f665e5f5e5f5fb2b3b4b5663c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
494b73744d4e734927272727272727274d497375764b7349494b7374b8b9babb4d4b73744d4b73a44d4973744d4b7349494b7374b8b9babb4d4b73744d4b73a44d4973744d4b734b7374b8b9babb4d49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4a3d3e3f487b3e4a2727272727272727484a3e7c7d3d3e4a4a3d3e3fbcbdbebf483d3e3f483d3ec3484a3e3f483d3e4a4a3d3e3fbcbdbebf483d3e3f483d3ec3484a3e3f483d3e3d3e3fbcbdbebf484a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2223242425262422272727272727272725222424252324222223242425269697252324242523242625222424252324222223242425269697252324242523242625222424252324232424252696972522000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
7e83848485864c3c2727272727272727877e8484888384893c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c3c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c4b4c4c9886999a4d3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
8a8a8a8a8b8c278d27272727272727278e8a8a8a8a8a8a8b494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c49494b4c4c4d4e9c9d4d4b4c4c4d4b4c4e4d494c4c4d4b4c4b4c4c4d4e9c9d4d49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
8f8f8f8f908c278d2727272727272727918f8f8f8f8f8f904a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f4a4a5e5f5f669e9fa0665e5f5f665e5fa1664a5f5f665e5f5e5f5f669e9fa0664a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
8a8a8a8a8b8c278d27272727272727278e8a8a8a8a8a8a8b224b73744d4ea2a34d4b73744d4b73a44d2273744d4b7322224b73744d4ea2a34d4b73744d4b73a44d2273744d4b734b73744d4ea2a34d22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
92939494958c278d272727272727272795929494959394923c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3c3c3d3e3f4647a5a6483d3e3f483da7a8483c3e3f483d3e3d3e3f4647a5a6483c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000492324242526a9aa25232424252324262549242425232449492324242526a9aa2523242425232426254924242523242324242526a9aa2549000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004a4b4c4c4d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4a4a4b4c4c4d4eacad4d4b4c4c4d4b4c4e4d4a4c4c4d4b4c4b4c4c4d4eacad4d4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000224b4c4c4d4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c22224b4c4c4d4eb0b14d4b4c4c4d4b4c4e4d224c4c4d4b4c4b4c4c4d4eb0b14d22000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003c5e5f5f6263b4b5665e5f5f665eb6b7663c5f5f665e5f3c3c5e5f5f6263b4b5665e5f5f665eb6b7663c5f5f665e5f5e5f5f6263b4b5663c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000494b73744d4ebabb4d4b73744d4b73a44d4973744d4b7349494b73744d4ebabb4d4b73744d4b73a44d4973744d4b734b73744d4ebabb4d49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004a3d3e3f487bbebf483d3e3f483d3ec3484a3e3f483d3e4a4a3d3e3f487bbebf483d3e3f483d3ec3484a3e3f483d3e3d3e3f487bbebf484a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000002223242425269697252324242523242625222424252324220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003c4b4c4c9886999a4d4b4c4c4d4b9b864d3c4c4c4d4b4c3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000494b4c4c4d4e9c9dd3e3e4e3e4e3e4e54d494c4c4d4b4c490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004a5e5f5f669e9fa0e6e7f3e7f3e7f3f4664a5f5f665e5f4a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000224b73744d4ea2a3d3f5f6f5f6f5f6f74d2273744d4b73220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
