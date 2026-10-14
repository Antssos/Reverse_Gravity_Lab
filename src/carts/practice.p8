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
for row in all(split(z7(data),"`",false))do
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
if (not program) program=z0(z7(data))calculation_cache[data]=program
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
pixel_alphabet=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
pixel_pairs="00~0101801050820090207f004800a034030501106600ca0700~0dff90120b0f15c02151~1141~818~170e1d16192241e0a15~1a1f24132~5261283a3~4a91b0253142f1a27135~25f9~1c325aa~9fb~23292c3453c1c~e1264~6ad0~3394f8292272f626~767~93c2d~1e68941b2a9af6f9f~334364757a96a6cae~f2~448596f72787f83a4af383e5455858895a3aacf4445494d5869a5daf5f72d738a99d2f4~5~62e363f46565763798fd1d4dddefa~83747667486879cbabfd3dcdffd3c4e5c5d656e84a7a9adb1b3d8e2eef84c5e77898ca8bec3e6ef7e97acb2b4c6d5d6ea~72b3d6c6d989b9dc4c8e3f34b677b8dabaeb7b8c5d7d9e4e8ecfbfc~97c7d8e9eb5b6b9bcc9cdcee5e9~a~f3b5bc7dbebfe~c~d6b8bbbbdcbcce7ed~b~e~~"
function z6(data)
if not pixel_lookup then
pixel_lookup={}for i=1,#pixel_alphabet do pixel_lookup[ord(pixel_alphabet,i)]=i-1 end
end
local out="" local i=3
while i<=#data do
local b=pixel_lookup[ord(data,i)] i+=1
if z3("1|1;1|2;4|#|1;0|1;4|-|2;4|==|2",b,pixel_alphabet)then b+=pixel_lookup[ord(data,i)] i+=1 end
out..=sub(pixel_pairs,z3("1|1;0|2;4|*|2;0|1;4|+|2",b),z3("1|1;0|2;4|*|2;0|2;4|+|2",b))
end
return sub(out,1,#out-pixel_lookup[ord(data,2)])
end
function z7(data)
local pieces=split(data,"~",false)data=pieces[1]
for i=2,#pieces do
local p=pieces[i] local start=#data-tonum("0x"..sub(p,1,3))+1
data..=sub(data,start,start+tonum("0x"..sub(p,4,5))-1)..sub(p,6)
end
return data
end
third_effects=split("59,60,61,19,20,62,22,63")
function z8(id)
sfx(stage>=3 and third_effects[id-15] or id,3)
end
function z9(body,list,ignore,inclusive)
local hit=inclusive and z23 or z16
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
motif_frames=z11("83|32|24|8;0|111|24|8;0|119|24|8;24|111|24|8;0|47|128|8;0|55|128|8;0|63|128|8;0|71|128|8;47|0|32|32;79|0|32|32;0|79|32|32;32|79|32|32;0|127|1|1;1|127|1|1;2|127|1|1;3|127|1|1;47|32|18|12;65|32|18|12;64|79|25|25;0|0|47|47")
function z12(id,x,y,width,height)
if (not motifs_ready) decode_frame("!!<●ッ<<<<<<<●█.^%6ノep %pロる!l)つN,1N<▒q%.⧗,p' pe<!$)U),8)<▥N<▒█<<jN,BNま▥█<@を!u'B|B)な▥せ◝!◝Q<<)=∧♥∧=)p▥キま◝U<ハ).T♪T.)クを_をな▥)<ヌ)./さ*/.)そッかッp▥N<な)9TさOT9)jキほキつゆnゆ<p)6/f)f/6)▒キニキつせかせ<ク)⌂*6◝> 😐るナく◝$っをよpる,き ◝<(◝2(く 😐▤◝3くきりをよp▤,き ◝%(ナ(く ░!z?ほ{*Zラf3Rv!ょ43/ん)ん/S*y⌂'(よ ◝<V?!ょ?◆7Q◝)ET)6ET'G48ejっ,ふ ほ[/!ヘ)E★/]&/☉*B◝B∧)!t?❎キpめT)TNAs&:/Bq0(◜ロふヤを,`D`よ=Y=3e8j◝7,ふ へb❎&😐!])▥キヌAめTゆG0 あ56◝4<き❎さね`と░jる![Wj▥めなbUN/)&/め<o4Rア<░◝3,v,8=8D`とあ> IJP+<=◝Lさv,8D!フ',8jりE◝SWp◝B<U&ク&U&@/@/itMヌを<<<まiち><<<<<X%yネあ2%●<▤さ た ⌂ .🐱 g@るあhH●<▤,%Y6Y6!''YそロEO)~a/イ+◝!+<●AC&C: .は4A~♪'し77イM▒[▒Mつ[つ&5+C+C!''+%5&<pし9>MUKにUMクKにそAz%z%!''MA<なし}Kp5*' + '*5p!>KjAG; さ4j◝Fあv8◝],(🐱 .[e☉ QRカe3!◝*@C+!す'ゃ❎'ヌ>[>j+MU>[>UM+:NCナゃ▤)ハdそ5▒d▒5<<<jゅ2/@O◝!O<<<ハゅ♥/<<<<ゅウ'1G%6リゅョ?!M/xムH^g%Vi.A!FF![[!tt#GWw⌂%%:**:00: .H~MW!##!((!22!''4AGhR⌂%%:**:00: ..#6D~❎W!##!((!22!''MAGフwSFOX00:%HZDし5J!##!((!22!''A~'て~◝P●!tt!VOU !◝'2!22!(L:[す(3☉[◝9x18IフうX00:%H.ZSせ[CSW◜X00:%H.4S2◝5{フrX00:%woHそあHそ,>☉Hそe+CセM< ⌂HそりセM<!7)セM<GH★ク<<<▥▤!7)<<<I%C●)_)!MKな0 0!MKま 0!6/<<<ヌ 0!TF!ウ'!_>o0Pを!T?!…/まゆ<<<{&1q&.ほ▥pるり@り!dAp◝O&<Uh A(<{*8あ*Qュっ`よ=j▤D⧗je!か@!◝#/つ█n█&◝!のせむあ&R◝$◝7きf`ホ▤D`f⧗マ!2W!u/そsか█&まのN]Nむ◆)%2:)1I0PむSl(I5Hてきへ=!ナ?のEQ7!にMS# ▤◝Y!ナJ !8'jめ]め<ミ█☉)Rk56く◝Fpe<3!⧗L!m7を<▒◝)x)%a:l.モpス▤ヲ!6bなs<<<G0%あ01な<<◝^!=U ~m#!77!77!77!77<<<ま/●&!MKこ%CN,o%(レセYJセ|$!]/ゃ NセzT!ぬ;◝,◝5F◝Vえ$G7.qちC86◝,8ˇ5EK7◝,dMゅら'!TM!ぬK!fKゅき/!$F!]K!ナWゅんN:@w:Jう◆L%(gi◝&;p◝VルM!VK!◝ (<kネC9G$.◝!▥あ◝RZCEム;<kC♥U▥あwy☉)HGK*G Bま<ロ,",0xe000,8192)motifs_ready=true
local p=motif_frames[id] width=width or p[3]
poke(0x5f54,0xe0)z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;1|2;1|3;1|4;1|5;1|6;1|3;1|7;4|sspr|8~032080",p[1],p[2],width,p[4],x,y,height or p[4])poke(0x5f54,0)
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
level=z4("target:100|q14:25|q15:36|q7:0.012|q6:0.36|energy:0.98|width:192|left:8|right:184|q16:16|q17:108|speed:3.2|accel:0.8|jump:0|q4:16|q5:4")
z2("2|level|q8?0|16;0|2;4|*|2`~01a08jump?0|2;0|0.36;4|*|2;~0380a;0|0.05;4|+~03c08;4|sqrt|1")
types=z14("mass:1|value:1|w:6|h:9;mass:2|value:2|w:7|h:11;mass:4|value:3|w:8|h:13")
function z15(key,field)
local tapped=false
if key==9 then
while stat(30)do
local ch=stat(31)tapped=tapped or ch=="f" or ch=="F"
end
end
local down=stat(28,key)
local edge=z3("1|1;5|0|1;1|2;5|1|2;3|3|4;4|not|1",down,tapped,_ENV,field)
_ENV[field]=down return edge
end
function z16(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function z17()
if z3("2|0|state;0|play;4|!=|2;5|1|3;~01e0clab~01d0a0|3;2|player|immune;0|0;4|>|2")then return end
charge-=10
if charge<0 then
if stage==1 then z22()elseif stage==2 then lab_fail("walle destroyed")else z101("walle destroyed")end
else player.immune=30 z8(21)end
end
function z18(list)
for h in all(list)do
if z16(player,z19(h))then
z17()
z2("2|player|y?2|1|y;0|180;4|>|2;5|0|7;2|0|stage;0|3;4|==|2;5|1|3;1|1;1|2~0150a0|7;~04808~0460a1|3;2|0|gravit~01c141|y;~08b09h;4|-|2;5|0|5~01d091|h;5|0|1;0|8;4|+|2`~03309vy?~0ca0a;2|1|y;4|<~062090|0;2|level|jump~0620b1~0190d",h,shredder)z5(player,"ride:n|q0:f|q22:n")
return true
end
end
end
ports=z14("x:16|y:26|dir:1;x:176|y:36|dir:-1")
pits=z14("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}
function z19(h)
return z4("!x:$1|y:$2|w:$3|h:$4",h.x+1,h.y or 113,h.w-2,h.h or 8)
end
function z20()return z18(pits)end
function z21(b)
for h in all(pits)do
if z3("2|1|x;2|2|x;4|>=|2;5|1|7;~019081|w;4|+|2;2|2|x;2|2~012094|<=|2",b,h)then return h end
end
end
function z22()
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
deposited=100 z32()
elseif stat(6)=="level3" then
z93()
elseif stat(6)=="level2" then
start_lab()music(7,0,7)
end
end
function start_round()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
z5(_ENV,"stage:1|gravity:1")
player=z25(80,92)
z5(_ENV,"batteries:e|sparks:e|charge:0|deposited:0|v8:f|p_before:f|v10:f")v14=0
recycler=z4("x:84|y:80|w:24|h:28")
z5(_ENV,"frame:0|next_port:1|cam_x:0|cam_y:0|v23:f")
z37()
drone=z4("!x:$1|y:$2",z3("2|player|x;0|26;4|+|2"),z3("2|player|y;0|18;4|-|2"))
z5(_ENV,"state:splay|v20:n|dialog:n|v0:0|crack_x:44|v24:104|debris:e|smoke:e|fade:0")
v1=nil v2=nil
z5(_ENV,"tutorial:sintro|v16:1|v12:f")
v11=false f_before=stat(28,9)
z62()
z69()
music(0,300,7)
end
function z23(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function z24(n)
return z3("1|1;0|0.5;4|<|2;5|1|1;0|1;5|0|7;~020088~0200f2;5|0|1;0|3",n)
end
function z25(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|q0:t|tread:0|q1:0|q2:0|immune:0",x,y)
end
function z26(direction)
local dir=0
if stat(28,4)then dir-=1 end
if stat(28,7)then dir+=1 end
z2("2|player|vx?~00c0b;0|0;0|0.8;4|-|2;1|1;0|3.2;4|*|2;~02c0c4|-|2~02e09mid|3;4|+|2",dir)
if (z15(44,"v10")and player.q0) z2("2|player|vy?0|0;1|1;4|-|2;2|level|jump;4|*|2",direction)z5(player,"q0:f|q1:0")z8(17)
z2("2|player|q2?0|0;~0100b;0|1;4|-|2;4|max|2")
end
function z27(old_x,was_grounded)
z2("2|player|tread?~00f0e;~00f09x;4|+|2;1|1;4|-|2;0|6;4|%|2",old_x)
if not player.q0 then z2("2|player|q1?~00c0b;0|1;4|+|2")end
if z3("2|player|q0;5|1|2;1|1;4|not|1",was_grounded)then player.q2=5 end
end
function z28(kind,p)
local t=types[kind]
local speed=z3("0|2;0|0.98;4|*|2;2|1|mass;4|/|2;4|sqrt|1",t)
local b=z4("!x:$1|y:$2|w:$3|h:$4|vx:$5|vy:0|value:$6",z3("2|1|x;2|2|w;0|2;4|/|2;4|-|2",p,t),z3("2|1|y;2|2|h;0|2;4|/|2;4|-|2",p,t),t.w,t.h,p.dir*speed,t.value)
add(batteries,b)
return b
end
function z29(b)
for i=1,6 do
add(sparks,z4("!x:$1|y:$2|vx:$3|vy:$4|life:12|c:10",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b),z3("0|2;4|rnd|1;0|1;4|-|2"),z3("0|0;0|2;4|rnd|1;4|-|2")))
end
end
function z30(list,g)
for p in all(list)do
z2("2|1|x?2|1|x;2|1|vx;4|+|2`2|1|y?2|1|y;2|1|vy~0190bvy?2|1|vy;1|2~0180blife?~00908;0|1;4|-|2",p,g)
if p.life<=0 then del(list,p)end
end
end
function z31(b,c)
z3("1|1;1|2;0|-1;1|1;4|+|2;1|3;4|+~0190a2~019094~00a095;4|rectfill|5",b.x,b.y,b.w,b.h,c)
end
function z32()
if (state!="play") return
state="v13" v13=30
end
function z33()
z5(_ENV,"state:saccident|v0:0|sparks:e")player.vx=0
music(-1,1200)
end
function z34()
frame+=1
if (player.q22) z35(player,0.36,1) z37() z20() return
local goal=z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;2|play~01b11-|2")
local old_x=player.x
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;1|1;~01d0b4|-|2;0|2;4|mid|3;4|+|2`~02309v~04c0d1~04808~0210atread~0240atread~0620avx;4|+|2;0|6;4|%~03a0cy~0360ay~0320by;0|0.36;0|2;4|/|2;4|+|2~09a11~0400b~0350a4|+|2",goal,old_x)
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2")then
z2("2|player|y?0|108;~01109h;4|-|2")z5(player,"vy:0|q0:t")
end
z37()
if z3("2|player|x;1|1;4|-|2;4|abs|1;0|1;4|<|2;5|1|1;~02d09q0",goal)then z33()end
end
function z35(b,ay,dt)
z2("2|1|x?2|1|x;2|1|vx;1|2;4|*|2;4|+|2",b,dt)
z36(b,ay,dt)
end
function z36(b,ay,dt)
z2("2|1|y?2|1|y;2|1|vy;1|2;4|*|2;1|3~00e0d~00a080|2;4|/|2;4|+|2;4|+|2`2|1|vy?~04609~03c0c4|+|2",b,dt,ay)
end
function z37()
z2("2|0|cam_x?0|0;2|player|x~00b0aw;0|2;4|/|2;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~05908y?2|0|state;0|accident;4|==|2;5|1|5;~07b0dy;0|70~04e0bn|2;5|0|1;0|0")
end
function z38()
local was_grounded=player.q0 local old_x=player.x
z26(1)
local g=0.36
local dt=1/4
for i=1,4  do
local old_bottom=z3("2|player|y;~00b09h;4|+|2")
z35(player,g,dt)
if z3("2|player|x;0|8;4|<|2")then z5(player,"x:8|vx:0")end
if z3("2|player|x;~00b09w;4|+|2;0|184;4|>|2")then z2("2|player|x?0|184;~01109w;4|-|2`~01109vx?0|0")end
if z3("2|player|y;0|16;4|<|2")then player.y=16  player.vy=z3("0|0;2|player|vy;4|max|2")end
player.q0=false
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2;5|1|3~0240avy;0|0;4|>=|2")then
local gap=z21(player)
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
if z20()then break end
end
z27(old_x,was_grounded)
z37()
end
function _update()
if (stage>=3) z111()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z74()return end
local p_down=stat(28,19)
if z3("2|0|state;0|play;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"tutorial:n|deposited:100|charge:0|dialog:n")
z2("2|player|x?2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;~03509~01b0e-|2`~01b09y?0|108~02c0ah;4|-|2")z5(player,"vy:0|q0:t|q22:n")
z33()z37()p_before=true return
end
p_before=p_down
if (tutorial) z55()return
if state=="dead" then
if btnp(5)then start_round()end
return
end
if drone then z42()end
if state=="v13" then
frame+=1 z38()v13-=1
if (state=="dead") return
if (v13<=0) state="approach"
return
end
if (state=="approach") z34()return
if state=="title" then
frame+=1
if btnp(5)then start_lab()end
return
end
if (state=="accident") z48()return
if (state!="play") return
z2("2|0|frame?~00a09;0|1;4|+|2`2|player|immune?0|0;~0140f;0|1;4|-|2;4|max|2")
z38()
if (state=="dead") return
if z3("2|0|frame;0|36;4|%|2;0|1;4|==|2")then
z28(z24(rnd()),ports[next_port])
next_port=3-next_port
end
z105(batteries,false)
if z3("2|0|charge;0|25;4|>=|2;5|1|2;1|1;4|not|1",v11)then
v11=true z5(_ENV,"tutorial:sdelivery|v16:1")
f_before=stat(28,9)player.vx=0
return
end
z30(sparks,0.08)
if z15(9,"v8")then z40()end
z2("2|0|v14?0|0;2|0|v14;0|1;4|-|2;4|max|2")
end
function z39()
return player.q0 and z23(player,recycler)
end
function z40()
if (tutorial or not v12 or state!="play" or not z39()or charge<25 ) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0`2|0|v14?0|30")
z8(16)
if deposited>=100  then z32()end
end
function z41()
z61(recycler,false)
local lit=v14>0
z3("0|6;1|1;4|+|2;0|4;1|2~00e0917~01d0d5~01d0b1|3;4|rectfill|5;0|20~02e0d3~02e11pset|3",recycler.x,recycler.y,z3("1|1;5|1|1;0|7;5|0|1;0|11",lit))
if (lit) z3("0|6;1|1;4|+|2;0|8;1|2~00e0917~01d0b1|3;0|11;4|line|5",recycler.x,recycler.y,z3("2|recycler|y;0|8;4|+|2;2|0|frame;0|3;4|%|2;4|+|2"))
if not tutorial and z39()and state=="play" then
if z3("1|1;5|1|3;2|0|charge;0|25;4|>=|2",v12)then
z3("0|Press F: Deliver;1|1;0|-15;1|2;4|+|2;0|11;4|z57|4",z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;0|32;4|-|2"),recycler.y)
end
local progress="["..deposited.."/"..100 .."]"
z3("1|1;1|2;0|-8;1|3;4|+|2;0|6;4|z57|4",progress,z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;1|1;4|#|1;0|2;4|*|2;4|-|2",progress),recycler.y)
end
end
function z42()
local side=z3("1|1;5|1|3;0|0;0|10;4|-|2;5|0|3;2|player|w~01c08+|2",v23)
local tx=z3("0|12;2|player|x;1|1;4|+|2;0|192;0|12;4|-|2;4|mid|3",side)
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|150;4|>~01a13270;4|<|2")then
tx=cam_x+64
end
local ty=player.y-15+z3("2|0|frame;0|25;4|/|2;4|sin|1")*3
if state!="accident" then ty=z3("0|26;1|1;0|103;4|mid|3",ty)end
z2("2|drone|x?~00a09;1|1;~00e0a4|-|2;0|0.16;4|*|2;4|+|2`~02308y~03b09y;1|2~03b09y~03b0c2~03b0c",tx,ty)
end
function z43()z12(z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|17;5|0|1;0|18"),z3("2|drone|x;2|0|cam_x;4|-|2;4|flr|1")-9,z3("2|drone|y;2|0|cam_y;4|-|2;4|flr|1")-6)end
function z44(portrait)
if (not warehouse_portraits) decode_frame("! <<,,りり<<<<a5オ5a&,}&<<ヌNらNU.5◝>5.& ★,S*PM そ9チ!み;イおN}NU35るJ5S*P⧗ そろ9え!VW#T3T#NU25オ=オ5^*ル> カつ09♥!ょbJ,M#G0OD Zつ*%3%9Z 3)ン)9!])2hEu'#5+1t9t1+5#&#お(す#おG0Rラ ♪9◝@ ♪9◜!d; ひ!1/p2F#◆0B⧗◝@-!u?152'◝#$25^0Rk+Zは Z7H え iO'!ぬ?J2t9t^>1き 67. ☉b.aF#◆$8😐Eひ)9◝D☉46◝$もふEシ49$2z2G*wGrH+%🐱%6g♥!2;F4uT#h2█^∧ る%🐱-!アC~l7!uN0もRう▥ ゆ9ゆ や て*カ ト!ょA3+M 5◝$5 M+3&.x0(◝>!ょU=ュI*yg ◝99Z!ょ)8ひ=&<<U2h#◝B#!mLS0C♪ ミ9♥!m?A'S06ヨv0vタ0D%!]N~ュ/!u>B5ソ5x*.QA#A#の3h2U}5J5◆*fU@ j&5Iぬ.He&D)りD!V?!❎?!(4ゃ░'",0xc000,2048)warehouse_portraits=true
poke(0x5f54,0xc0)z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;0|0;0|32;0|32;0|4;0|84~0130b4|sspr|8~037080",z3("1|1;0|0;4|==|2;5|~011085|0|5;1|1;0|64~0201032;5|0|1;0|64",portrait))poke(0x5f54,0)
end
function z45(speaker,text,c,portrait)
z3("0|0;0|72;0|127;0|127;0|0;4|rectfill|5;~026151|1;4|rect|5;1|2;0|41;0|78;1|1;4|z57|4",c,speaker)
if portrait then z44(portrait)end
local y=89
for row in all(split(text,"\n",false))do z57(row,41,y,7)y+=7 end
end
function z46(page)
z45(page[1],page[2],page[3],page[4])
z3("0|F: Next;0|96;0|121;0|6;4|z57|4")
end
function z47(line)
z45("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function z48()
z2("2|0|v0?2|0|v0;0|1;4|+|2`2|0|frame?~00a09~01e0a")
local t=v0
if (t==270) v1=62+cam_x v2=100+cam_y
if (t==450) v3=player.x+8-cam_x v4=player.y-cam_y-25 v5=player.x-cam_x v6=player.y-cam_y
if t==180 then music(7,1200,7)end
if t==90 then
for i=1,12 do
add(smoke,z4("!x:$1|y:$2|vx:$3|vy:$4|life:160|r:$5",z3("2|0|crack_x;2|0|v24;4|rnd|1;4|+|2"),z3("0|18;0|8;4|rnd|1;4|+|2"),z3("0|0.5;4|rnd|1;0|0.25;4|-|2"),z3("0|0;0|0.18;4|rnd|1;4|-|2"),z3("0|8;0|7;4|rnd|1;4|+|2")))
end
z8(60)
for i=1,32 do
add(debris,z4("!x:$1|y:18|vx:$2|vy:$3|life:110|c:$4",z3("2|0|crack_x;2|0|v24;4|rnd|1;4|+|2"),z3("0|5;4|rnd|1;0|2.5;4|-|2"),rnd(2),z3("1|1;0|3;4|%|2;0|0;4|==|2;5|1|1;0|10;5|0|1;0|5",i)))
end
end
z30(smoke,0)
z30(debris,0.12)
if t<270 then
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;2|recycler|x~00d0cw;0|2;4|/|2;4|+|2;~04309~01b0e-~01b0cx;4|-|2;0|2;4|mid|3;4|+|2")
elseif t<450 then
z35(player,-0.018,1)
z2("2|player|q0?0|1;4|not|1`~0180a1?~00c0b;0|1;4|+|2")
end
if z3("1|1;0|270;4|>=|2;5|1|3;1|1;0|450;4|<|2",t)then
for b in all(batteries)do
z35(b,-0.012,1)
if z3("2|1|y;0|0;0|16;4|-|2;4|<|2",b)then del(batteries,b)end
end
end
z37()
z2("2|0|fade?0|0;1|1;0|420;4|-|2;0|6;4|/|2;4|flr|1;0|5;4|mid|3",t)
if (t>=555) z5(_ENV,"batteries:e|sparks:e|debris:e|smoke:e|dialog:n|charge:0|state:stitle")
end
function z49(x,y,r)
z3("1|1;1|2;1|3;0|9;4|circfill|4;~01d0a4;0|10~01e0d",x,y,r,r/2)
end
function z50()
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
z49(x,17,r)
end
end
for p in all(debris)do
z3("1|1;1|2;0|3;1|1;4|+|2;0|4;1|2;4|+|2;1|3;4|rectfill|5",p.x,p.y,p.c)
end
end
end
function z51()
if z3("2|player|q2;0|0;4|>|2")then return "land" end
if (player.q0) return z3("2|player|vx;4|abs|1;0|0.1;4|>|2;5|1|1;0|run;5|0|1;0|idle")
if z3("2|player|q1;0|3;4|<=|2")then return "launch" end
if z3("2|player|vy;0|0;0|0.5;4|-|2;4|<|2")then return "rise" end
if z3("2|player|vy;0|0.5;4|>|2")then return "fall" end
return "apex"
end
function z52()
if z3("2|0|stage;0|1;4|>|2;5|1|3;2|player|immune;0|0~0200b5;2|0|frame;0|4;4|%|2;0|2;4|>=|2")then return end
local pose=z51()
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
local id=(z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32"))[pose]
if (pose=="run") id=2+z3("2|player|tread;4|flr|1")%3*2
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|270;4|>=|2")then
z113(player)
return
end
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
local flip=v23 if stage>=3 then flip=player.vx<0 end
z3("1|1;1|2;1|3;0|2;0|2;1|4;1|5;4|spr|7;4|palt|0",id,z3("2|player|x;4|flr|1"),z3("2|player|y;4|flr|1"),flip,z3("2|0|stage;0|1;4|>|2;5|1|3;2|0|gravity;0|0;4|<|2"))
end
function z53(h)
z3("1|1;1|2;0|-1;1|1;4|+|2;1|3~00a094;0|1;4|rectfill|5",h.x,h.y or 113,h.w,z3("2|1|y;5|0|1;0|113;2|1|h~012098;4|+|2;0|1;4|-|2",h))
for x=h.x,h.x+h.w-1,128 do
z12((h.w==24 and 0 or 4)+z3("2|0|frame;0|18;4|/|2;2|1|x;0|96;4|/|2;4|+|2;0|1;4|%|2;0|4;4|*|2;4|flr|1",h)+1,x,h.y or 113,z3("0|128;2|1|x;2|1|w;4|+|2;1|2;4|-|2;4|min|2",h,x),h.h)
end
end
function z54()
z59(0,144)
for h in all(pits)do z53(h)end
pal(1,z3("2|0|fade;0|0;4|>|2;5|1|1;0|0;5|0|1;0|1"))z41()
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
if (stage>=3) z112()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z75()return end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
if (state=="dead") z3("4|camera|0;0|0;4|cls|1;0|WALL-E;0|52;0|35;0|8;4|z57|4;1|1;1|2;0|54~0190d0|X: Restart;0|44;0|77;0|7~02308",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20)) return
if (state=="title") camera()z68(555)return
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|450;4|>=|2")then
camera()z68(v0)return
end
local shake=state=="accident" and v0>=90 and v0<115 and(z3("2|0|frame;0|3;4|%|2;0|1;4|-|2"))or 0
if state=="accident" then z64()end
camera(z3("2|0|cam_x;4|flr|1;1|1;4|+|2",shake),flr(cam_y))
z54()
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
if state=="accident" then z50()end
z52()
z3("4|camera|0;4|pal|0;0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
z43()
draw_charge()
if state=="play" then
if tutorial then z56()end
elseif z3("2|0|state;0|v13;4|==|2;5|0|3;~01d0capproach;4|==|2")then
z47()
elseif state=="accident" then
z66()
end
end
function z55()
if z15(9,"f_before")then
v16+=1
local count=z3("1|1;0|intro;4|==|2;5|1|1;0|6;5|0|1;0|3",tutorial)
if v16>count then
if (tutorial=="delivery") v12=true
tutorial=nil v8=stat(28,9)v10=stat(28,44)
end
end
end
function z56()
local page=z3("2|0|v16;1|1;0|delivery;4|==|2;5|1|1;0|6;5|0|1;0|0;4|+|2",tutorial)
z46(tutorial_pages[page])
if page==4 then
z3("0|63;0|94;0|72;0|103;0|5;4|rectfill|5;~026176;4|rect|5;0|64;0|102;0|71~00b090;4|line|5;0|A;0|66;0|96;0|7;4|z57|4;0|85;0|94;0|94;~08519~02615~0850d86;~07a0893~00b09~0850dD;0|88;~0851363;0|106~02108115;~10b18~02711~10c1314;0|87~00b09~0870dSPACE;0|66;0|108;~08c0eJump;~0e8099~01e0c")
elseif page==5 then
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018148;0|56;0|7;0|11;0|111;0|104~0150a4|sspr|8~039080")
elseif page==8 then
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;0|97;0|104;0|12;0|14;4|sspr|8~03a080")
end
end
tutorial_pages=z11("Dr.Red|Hey.|8|96;Dr.Red|WALL-E!|8|96;Dr.Red|Move it. Or do you\nwant to end up in\nthat shredder?|8|96;Dr.Red|Use|8|96;Dr.Red|Go collect those\nscrap batteries.|8|96;Dr.Red|Move, move!|8|96;Dr.Red|Got them all, huh?|8|96;Dr.Red|Take them to the\ncharging station.|8|96;Dr.Red|Press F to deliver\nat the station.|8|96")
function z57(text,x,y,c)
if (not ui_font_ready) decode_frame("!!- - 5,,,,!''!##!$$!''8* * *(*6& &B& +: ..&6+ 0 5 +:0 と * % &60![?3 웃 ( l![/# # z (:;1⧗:&.f + * &I% ョ ( T つ* z!テ/( ( M!♪/3!わ/^*.る6+ - + %!F@☉%Bテ!す? - -☉01q*.q;QI' I& xK8k/ q*H:51リ O ∧ O!ノ/!,'# ( す た ち!F?!V'!}7(E웃)!}'# ☉)%^U6は 0!l'65:K1o0BI* I&1I7BH 0 Eや;!F7G& あ0BI-.=!ャKE◝?'(!3/!F7^0Bq)1き!aK!ャ7!6) iョ)!◝57エiけ/!や)☉0.o; H☉A1◝6:A1こ'B◝( % + -:& o7.xにQk0.. ☉%1る![W9:F ◆)1k%1q+.Is.♪:4.oNB= # ア #!8Kウ~l/iコ'チ ( j- 웃 ( ヘEd/9:$Q◆46てI(6◝ ☉&6a 3 ★!◝S/Eヲ'6 (Eぬ?I0 a {5wh6~_)( z d 1 3 z #!★/!u'^0 . ( ★ 2:V(ュ!2? し◝')!#'X* ラ %!◝%#E-@!('2:O6kKB} ★!9?!## *!#?⌂% q- は!(?!メ'i>7~レ'(E /E◝ '!み'( X> q0 ◝1 1 9 G★Zo%HI%HI%HI%HI%HI%HI%HI%HI%HI%%' ",0x5600,0x800)ui_font_ready=true
print("\014"..text.."\015",x,y,c)
end
function z58(x,y)z12(19,x-12,y-2)end
function z59(page,height)
z3("0|0;4|cls|1;0|0;0|1;4|not|1;4|palt|2")
map(page*24,0,0,0,24,z3("1|1;0|8;4|/|2;4|ceil|1",height))
if cam_y<0 then
for y=-432,-144,144 do map(0,0,0,y,24,18)end
end
palt()
end
function z60(b,moving)
if (b.hidden) return
palt(0,false)
if b.w==4 then
for x=0,3 do z3("0|16;0|16;1|1;4|+|2;0|1;0|1;1|2;1|3;0|1;1|4;4|sspr|8",x,z3("2|1|x;2|1|flip;5|1|3;0|3;1|2;4|-|2;5|0|1;1|2;4|+|2",b,x),b.y,b.h)end
z3("1|1;1|2;0|3;1|1;4|+|2;1|2;0|6;4|line|5",b.x,b.y)
else
z3("0|16;0|16;0|8;0|4;1|1;1|2;1|3;1|4;4|sspr|8",b.x,b.y,b.w,b.h)
end
palt()
if moving then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("0|-1;1|1;4|+|2;0|4;1|2~00e09~01c0e5~01c0d5;4|rectfill|5;1|1;0|6~0230b1|1;1|3;0|12;4|line~028150|7;4|pset|3",x,b.y,z3("2|1|y;0|9;4|+|2;2|0|frame;0|2;4|%|2;4|+|2",b))
end
end
end
function z61(p,inverted)
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;1|1;1|2~0120b~03a0c1|3;4|sspr|10~048080",p.x,p.y,inverted)
end
title_frames={"! ,,,,!''!##!MMQ;!>>!VV!Vro*d^%(░ なふp@- ハ@&@ふ=く!ワ)k0(❎ ュ!$)I%.を ほ へ?へ@へく'8リR?と7RK◝% R7f@へく)8◝AR7へ7RK◝= 8+8⧗R+8❎Rケ =/8ケ8⧗R◝A8⧗f5!#;LQ◝+#け;n;1ほ;|L ら#けL けL,スら;n;2ニ;|Lス けLらL,n1];nI*.◝1コg!$? n◝;, _1_;_◝3n;(n;_マソ ∧+:*(a-ヤ!に)]L_L9n;#|;_L#J1TJ:+1`リ-Rハ+K8サR&8ケ&8◝*8ケろR%8◝:8ノf;な%;Rノf&8}&R◝)Rツf 8◝:8サf7な*;RノR}!ょ?]J/;_L +け;◝+#けL, ら; ニL#n;nL TJ∧;]LJら;◝+#ニL, けれけL#ニれT+_;];+ けれ ス!ょ'ほも_◝;(ニL J∧◝0J#ほも ら;_◝;,#ほれ#]◝3(ほL +]マJL#ほれ2◝0n;]k'B._L8❎れ+E🐱/け3マn;_L,.け(_;a❎;J _; J;3けan;_;,=n |#n か(] ]L+#∧ソT;_ n |(_ か;n か, ]#;|#]#か2T#]れオ/#∧;]G*H4ネR!み) /L ほ ❎L#/ nL(] E◝I'!∧/| ∧ ❎;] ❎LQ_L スnL(|L2❎;∧L_L#ス_~す'_L/#ス]L(nX0 さ@へ!2) も/(ヒも1◝03サ#も2ヒも#サ ;,◝./1ヒ◝.1マ6サ#も1ヒ◝.#サ#;, T,しQ7,6L◆ワ6kヘ.ュ ◝[!K)⌂もQ◝Rk*6ハ@@/!/),X Bq .I%%:%HI%HI%HI%HI%HI%HI 8ふりりり!''!(#█2█^ .I%%:*%あ-y- j* 3*●% D ( ●- ( s せ*( j**r D v マ!ぬr#&6O & ヒ◝J:-V(& せ&▥)>4▥s* *4█ ◝O4!#7せ&め4>め;eP█/め&◝Q/s>4◝U/!ウ/▥せ4█ N/X- ==f=ケ#そ4#=モ=D8ちと`C>`8ンと=(&p*&= ツ=YR!わ)C5e%█ & %G-B== 3*!Y)わ & s2ス|2X0.わ!や'E['Lc5e:J k&ルキ#_,6_#)!ヲ$P5こ&◝6)#/,, /#)1:&.e#Y#◝0!ホ(き8!◝?Lめ!ホ#C&e:&8,`D8ンへ3き:&6}s#◝$3モ#s &!◝'>c&E|#) A:&.= f 8!6@%>iO)89o5Pえ#SJ%C S5OOC$`YZのkN(.!('EシWe{$%(/ A|#G$%(%Eレ//A#z#A!$K!ツ2T#&|)(- :2yG5 RD%░Z`%Sに8o+Z◝4>6>★#しや/:06Hねf=!か@かめO4sz N(/(Nz!V/~◝+#P5%5C5IタQ.T+T#&∧uッT+か)/X5(ヤ(A/A(z&!◝*)=f!チ?)/X58a>★し8'%8g8 8%381418%D:;.y=YZ%D(RC3*6 34⧗%😐+S;6B#|し◝(;#hEョ'- F|-imFN& )#&m/m&#)!9'9T(E◝N…im/6] ^5y=!ム?d/{5Qヨふ 3*f ░Diナ…v 3%3 R%35=~◝#A!웃' &Y/Y!#/!웃'_(b:+Pロ 8D%Dう%3:5yh )G5BqA k5B=Y*S5BH#サ#ん!たW6A & & b(AG+Z= ねV-!ル?!웃/b:+6◝Tケ&!웃>h9b(&*%b!◝ Fz!◝/KzGぬQコく!|)%*&>R*&>ゅ-#sT+6& A#* A!$'!ち#ゆ#+#ゆ!ツ> {l1q+🐱♥ヤ O S+%6:KHy*3:+ZC#◝A!かU6h *% Ai◝PA3EリJ!ひ#S'Pミ!メ# ゆT+n.*4#&Tし./&:t%g`8ツ😐よ-=!チ)!''S% 😐=よ`8おoL..%=%Sエ1こ█wxエ8◜よ =f!ちL)/ッT+わ.N(&!リ)し◝Iˇゅア'!ら$4;X;QBE◝57わ6h8Gˇ8ケ=Y6:の.oホ6🐱EニrE♪7!か/iウFわ) &.◝JG'PSえw☉'♥x%%:'R◝  3 コg!░4◝,ねL!ャv >S4Rm=8Dセ1?#&セd/!ャム◝HぬO!ひヘO4x'Z2⌂へ♪:'テ8'o%P@!ちAこ5(ヌ!n?sIら1RO4ゆo 8` 😐D 😐D!やA:*(あ◝GZ  3&3&!''!##!((!7?/ Nc D C)/) )>C c=sO C#) せ せ )#X01` 3 =Y!/)!ヲ)}0E░'=D!/) !ム' Nh の bX'(は むI'(は,1b bN#b)(b!d?!|) A)G 8=%kFR0-(&(0( 3&(&(&( 30(*●-*!z@dX0Qk-(B!F?!ヘ7!FF!(…!◝=# ]#]G .I%%:**:%HDf`0`0!''!##!((!FWXMwG%%@r(jV(jV!77(j●z!(Lm,(&G .I%%:% a (@33 D!77!$$!$>( マ G%6o%%:**:*%た &B% !l7!>>!VV!VN( Y き8=4!V;!$$!22!2b( Y'░!V@!>>!VV!VJ!チチ!…ˇ#ヒヒヒもG0y◝) J!…;3%6;,,,(;{*Pオ ( ね $!…;1%⌂-(ネ!VA.* &2%k%Qネ $ ネ 9 キ%g%9%g*9*9%g 9 9*ろ ん!_A=* &#4o%Qケ%N!★?#+3+X&.k%.f !9?!l/3;:&Rn ( 3 l!…; %a;1+=!9tJ1;!3Fx5QH◆%ByxKV^&P; X_6レSˇ こT w g*!ム?JE◝''こ-(pSせ.HXrQまゃ⧗;>iら'!$Kゃ◝%$O","! ,,,,!''!##!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$B/!#72;,=/BJ1✽1✽1+ :%%+.+6✽1✽I08◝2 웃!m)!''+ +3+6+S-(◆*1◝D ハ '3モv 웃%お!ち?!ウ/X'1ヨg+3リj  ◝<!や@!◝(7!d'9!メl=/q# ◆' よ*!''ちEV@.;E|#!##!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!##B"}
function z62()
reverse_pixels=z11("0|0;1|0;2|0;3|0;0|1;4|1;0|2;4|2;0|3;1|3;2|3;3|3;0|4;2|4;0|5;3|5;0|6;4|6;6|0;7|0;8|0;9|0;10|0;6|1;6|2;6|3;7|3;8|3;9|3;6|4;6|5;6|6;7|6;8|6;9|6;10|6;12|0;16|0;12|1;16|1;12|2;16|2;12|3;16|3;12|4;16|4;13|5;15|5;14|6;18|0;19|0;20|0;21|0;22|0;18|1;18|2;18|3;19|3;20|3;21|3;18|4;18|5;18|6;19|6;20|6;21|6;22|6;24|0;25|0;26|0;27|0;24|1;28|1;24|2;28|2;24|3;25|3;26|3;27|3;24|4;26|4;24|5;27|5;24|6;28|6;31|0;32|0;33|0;34|0;30|1;30|2;31|3;32|3;33|3;34|4;34|5;30|6;31|6;32|6;33|6;36|0;37|0;38|0;39|0;40|0;36|1;36|2;36|3;37|3;38|3;39|3;36|4;36|5;36|6;37|6;38|6;39|6;40|6;43|0;43|1;43|2;43|3;43|5;43|6")
end
function z63(cx,cy,scale,angle,c,shout)
local ca=cos(angle)local sa=sin(angle)
for p in all(reverse_pixels)do
if (p[1]<43 or shout) local dx=(p[1]-20)*scale local dy=(p[2]-3)*scale local x=cx+dx*ca-dy*sa local y=cy+dx*sa+dy*ca rectfill(x,y,x+max(0,scale-1),y+max(0,scale-1),c)
end
end
function z64()
local f=fade
if (f<=0) return
z3("0|5;1|1;4|pal|2;0|13;1|2~0110b6;1|3~0210c;0|0~0100b2~0100f4;1|4~0100b3~0200f9;1|5~0500c0;1|6~0110b7;1|7~01008",z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|3;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|4",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|9",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|6",f))
end
function z65(t)
local u=z3("0|0;1|1;0|270;4|-|2;4|max|2",t)
if u<60 then return z3("0|0.5;1|1;0|60;4|/|2;4|*|2",u)end
if (u<120) return 0.5
return z3("0|0.5;0|0.5;0|1;1|1;0|120;4|-|2;0|60;4|/|2;4|min|2;4|*|2;4|+|2",u)
end
function z66()
local t=v0
if t<270 then
local line=z3("1|1;0|90;4|/|2;4|flr|1",t)+1
z47(line)
if line==3 then z63(62,100,0.7,0,8,true)end
else
local u=t-270 local blend=z3("0|1;1|1;0|30;4|/|2;4|min|2",u)
local wx=z3("1|1;5|0|3;2|player|x;0|8;4|+|2;0|1;1|2;4|-|2;4|*|2~029161~01f094|+|2",v1,blend)
local wy=z3("1|1;5|0|3;2|player|y;0|25;4|-|2;0|1;1|2;4|-|2;4|*|2~02a171~020094|+|2",v2,blend)
local c=u<10 and 8 or(z3("1|1;0|20;4|<|2;5|1|1;0|9;5|0|1;0|10",u))
z63(wx-cam_x,wy-cam_y,z3("0|0.7;0|0.3;1|1;4|*|2;4|+|2",blend),z65(t),c,true)
end
end
function z67(t)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local settle=z3("0|1;1|1;0|20;4|/|2;4|min|2",dt)
local left=z3("0|1;0|0;1|1;0|20;4|-|2;0|45;4|/|2;4|max|2;4|min|2",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*left,sy+(66-sy)*settle,left
end
function z68(t)
if (t>=515) memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000) return
cls(0)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local angle=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local scale=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)*1.65
local blend=z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local cy=z3("1|1;5|0|1;0|45;0|1;1|2;4|-|2;4|*|2;0|26;1~00f094|+|2",v4,blend)
local cx=z3("1|1;5|0|1;0|64;0|1;1|2;4|-|2;4|*|2;0|64;1~00f094|+|2",v3,blend)
if dt<65 then
z63(cx,cy,scale,angle,10,false)
local rx,ry=z67(t)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;1|1;1|2;0|2;0|2;4|spr|5~025080",rx,ry)
else
memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000)
end
end
function z69()
decode_frame(title_frames[1],0x8000,0x2000)
memcpy(0xa000,0x8000,0x2000)
decode_frame(title_frames[2],0xa000,0x2000,true)
end
function decode_frame(data,dest,size,delta)
if sub(data,1,1)=="!" then data=z6(data)end
data=z7(data)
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
lab=z4("width:192|target:100|q14:25|seconds:180|q15:18|lift_travel:28|q11:32|q12:40")
function start_lab()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
z70()
z5(_ENV,"state:slab|tutorial:n|stage:2|frame:0|lab_time:0|gravity:1|has_device:f|v7:0|v9:f|v10:f|v8:f")p_before=stat(28,19)
z5(_ENV,"charge:0|deposited:0|batteries:e|sparks:e|next_port:1|v20:n")
player=z25(80,lab.platforms[1].y-16)player.immune=0
lab.lift=z4("x:150|y:98|w:32|h:4")
lab.pits=z14("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z5(_ENV,"v23:f|dialog:n|dialog_queue:e|drone:n")
lab_camera()
v18=1 v8=stat(28,9)z76()
end
function z70()
platform_gap=28 z5(lab,"height:225|lift_top:92|lift_bottom:120|q9:64|q10:132")
lab.platforms=z14("x:70|y:204|w:52|h:4;x:10|y:176|w:40|h:4;x:64|y:148|w:32|h:4;x:96|y:64|w:40|h:4;x:8|y:0|w:50|h:8;x:58|y:92|w:40|h:4;x:10|y:120|w:40|h:4;x:136|y:0|w:48|h:8")
lab.walls=z14("x:0|y:0|w:8|h:225;x:184|y:0|w:8|h:225;x:70|y:208|w:52|h:17;x:70|y:204|w:4|h:21;x:118|y:204|w:4|h:21|flip:t")
lab.ports=z14("x:14|y:204|dir:1;x:178|y:204|dir:-1")
lab.device=z4("x:94|y:35|w:8|h:10")
lab.pod=z4("x:10|y:8|w:24|h:28")
end
function lab_camera()
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~04808y~0480ey~0480d72;4|-|2;2|lab|height~04f14")
end
function z71()
local out={}
for b in all(lab.walls)do add(out,b)end
for b in all(lab.platforms)do add(out,b)end
add(out,lab.lift)
return out
end
function lab_transport()
for m in all({lab.platforms[3]})do
local old,rider=m.x,player.q0 and z23(player,m)
local right=lab.lift.x-32
z2("2|1|x?0|64;1|2;0|64;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09flr~01e08",m,right)
if rider then z2("2|player|x?~00b0a;2|1|x;1|2;4|-|2;4|+|2",m,old)end
end
local l=lab.lift local q3=l.y z2("2|1|q3?1|2`2|1|y?2|lab|q9;2|lab|q10~00a089;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09+|2",l,q3)
if player.q0 and z23(player,z4("!x:$1|y:$2|w:$3|h:$4",l.x,q3,l.w,l.h))then
z2("2|player|y?~00b0a;2|1|y;1|2;4|-|2;4|+|2`~02109vy?0|0",l,q3)
end
end
function lab_fail(reason)
state="lab_dead" v22=reason
v20=death_lines[z3("0|3;4|rnd|1;4|flr|1")+1] z8(21)
end
function lab_move()
z99(z71(),false)
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
lab_camera()
z18(lab.pits)
end
function z72(kind,side)
z8(z3("1|1;0|1;4|==|2;5|1|1;0|19;5|0|1;0|22",side))return z28(kind,lab.ports[side])
end
function z73()
if gravity>=0 or not player.q0 or not z23(player,lab.pod)then return end
if (charge==0) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0")
z8(23)
if (deposited>=100 ) state="lab_clear"
end
function z74()
local p_down=stat(28,19)
if z3("2|0|state;0|lab;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"v18:n|deposited:100|charge:0|state:slab_clear")
z8(23)p_before=true return
end
p_before=p_down
if (v18) z77()return
if state=="lab_dead" then
if btnp(5)then start_lab()end return
elseif state=="lab_clear" then
if btnp(5)then z93()end return
end
z2("2|player|immune?0|0;~0140f;0|1;4|-|2;4|max|2`2|0|lab_time?~00d0c;0|1;4|+|2`2|0|frame?~00a09~01e0fv7?0|0;2|0|v7~06612")
lab_transport()
if z15(26,"v9")then z98()end
lab_move()
if (state!="lab") return
if not has_device and z23(player,lab.device)then
has_device=true z8(20)
end
if z3("2|0|frame;0|18;4|%|2;0|1;4|==|2")then
z72(z24(rnd()),next_port)next_port=3-next_port
end
z105(batteries,false)
z30(sparks,0)
if z15(9,"v8")then z73()end
if z3("2|0|state;0|lab;4|==|2;5|1|5;2|0|lab_time;0|180;0|30;4|*|2;4|>=|2")then lab_fail("time expired")end
end
function z75()
camera()pal()
if state=="lab_dead" then
z3("0|0;4|cls|1;0|WALL-E;0|52;0|30;0|8;4|z57|4;1|1;1|2;0|49~0190f3;1|4;0|63;0|6;4|print|4;0|x: restart;0|40;0|83;0|7~0250a",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20),v22,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v22))return
elseif state=="lab_clear" then
z3("0|0;4|cls|1;0|lab charged;0|42;0|45;0|10;4|print|4;1|1;0|50;0|60;0|11~01d0b0|x: continue~0440880;0|7~0260a",deposited.."/"..100)return
end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160d1|1;1|2;4|camera|2",flr(cam_x),flr(cam_y))z59(1,lab.height)
for h in all(lab.pits)do z53(h)end
z12(20,75,17)
z58(86,104)z58(160,11)
z31(lab.walls[3],5)
for i,b in ipairs(lab.platforms)do z60(b,i==3)end
for i=4,5 do z60(lab.walls[i])end
z60(lab.lift,true)
if (not has_device) local d=lab.device z3("0|0;0|1;4|not|1;4|palt|2;0|120;0|48;0|8;0|10;1|1;1|2~0110a4|sspr|8~037080",d.x,d.y)
local pod=lab.pod
z61(pod,true)
if z23(player,pod)then z3("0|f: unload;1|1;0|12;1|2;4|+|2;0|11;4|print|4",pod.x,pod.y)end
if z23(player,lab.device)then z3("0|w: reverse;0|-12;1|1;4|+|2;0|-8;1|2~00f097;4|print|4",lab.device.x,lab.device.y)end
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
z52()camera()draw_charge()
local seconds=z3("0|0;0|180;2|0|lab_time;0|30;4|/|2;4|-|2;4|ceil|1;4|max|2")
print(seconds.."s",98,3,z3("1|1;0|10;4|<=|2;5|1|1;0|8;5|0|1;0|7",seconds))
if v18 then z78()end
end
lab_pages=z11("WALLE|Gravity sensor error!\nWhere am I?|10|0|0;Eva|Your sensor is fine.\nThe blast scrambled\nthe lab force field.|12|0|64;WALLE|How do I get back\nto work?|10|0|0;Eva|Forget scrap work.\nYou can escape this\njunkyard. Go find...|12|0|64;Eva|He is coming! Listen\non radio port 42.\nI sent you the key.|12|0|64;SIGNAL|[Radio static]|6|3|64;Dr.Red|The lab is a mess!\nFind the gravity\nsensor. W reverses\ngravity once found.|8|1|96;Dr.Red|Then restore power.\nCollect batteries,\nreturn here upside\ndown and press F.|8|2|96;SIGNAL|[Radio static]|6|3|64")
function z76()
v17=0
if lab_pages[v18][4]==3 then sfx(4,3)end
end
function z77()
v17+=1
local edge=z15(9,"v8")local radio=lab_pages[v18][4]==3
if z3("1|1;5|1|3;2|0|v17;0|45;4|>=|2;5|0|4;1|1;4|not|1;5|1|1;1|2",radio,edge)then
v18+=1
if v18>#lab_pages then
v18=nil v10=stat(28,44)v9=stat(28,26)
else z76()end
end
end
function z78()
local p=lab_pages[v18]
z45(p[1],p[2],p[3],p[4]!=3 and p[5])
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
if p[4]!=3 then z3("0|F: Next;0|96;0|121;0|6;4|z57|4")end
end
warehouse_pages=z11("Dr.Red|Damn it, WALLE!\nYou wrecked my lab!|8|96|0;Dr.Red|Drones! Bomb that\nscrap heap!|8|96|1;Dr.Red|Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.|8|96|1;Eva|WALLE! Batteries\nincoming!|12|64|2;Eva|Charge the bay at\nthe top right to\nopen the warehouse\ndoor!|12|64|3;Eva|Don't worry about me.\nTake the gravity\ndevice. Get out!|12|64|0;WALLE|We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.|10|0|0")
function z79(first,last)
dialog=warehouse_pages v19=first dialog_last=last f_before=stat(28,9)
end
function z80(edge)
if (not dialog) return false
if edge then
v19+=1
if z3("2|0|v19;1|1;5|0|2;1|2;4|#|1;4|>|2",dialog_last,dialog)then
dialog=nil dialog_last=nil
if (state=="capture") state="choice" choice_ready=false
end
end
return true
end
function z81()
if z3("2|0|stage;0|3;4|!=|2;5|0|3;2|0|state;0|play;4|!=|2")then return end
state="capture" scene_age=0 z5(_ENV,"dialog:n|radio:n|bombs:e|batteries:e")
del(platforms,exit_floor)gate=nil z96()
z89(z4("x:228|y:48|w:24|h:4"),true)
if not eva then eva=z4("x:206|y:52|w:10|h:6|dir:1")end
music(-1,300)
end
function z82()
scene_age+=1
if z3("2|0|state;0|capture;4|==|2;5|1|2;1|1;4|not|1",dialog)then
z2("2|eva|x?2|eva|x;0|0;0|2;4|-|2;0|224;~01c08~01409;4|mid|3;4|+|2`2|eva|y?2|eva|y;0|0;0|1~0300962;~01b08~013081~0430e")
z5(_ENV,"cam_x:128|cam_y:0")
if scene_age>=90 then z79(6,6)end
elseif state=="choice" then
local a=stat(28,4)local d=stat(28,7)
if (not a and not d) choice_ready=true
if choice_ready and(a or d)then
if a then state="normal_end" music(-1,300)
else
checkpoint=z4("!x:$1|y:$2|charge:$3|gravity:$4",player.x,player.y,charge,gravity)
z84(false)
end
end
end
end
function z83()
if dialog then
local page=dialog[v19]
z46(page)
if page[5]==1 then
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~0181464;0|96;0|18;0|12;0|86;0|42;0|36;0|24;4|sspr|8;0|112;0|112;0|6;0|9~00e0958~01309~030094|palt|0")
elseif page[5]==2 then z3("0|112;0|100;0|48;4|spr|3")
elseif page[5]==3 and gate then
z3("0|top right bay;0|65;0|40;0|11;4|print|4;0|25 / trip   200 total;0|30;0|52;0|7~0300a")
end
elseif state=="choice" then
z45("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
elseif state=="normal_end" then
z3("4|camera|0;0|0;4|cls|1;0|normal end;0|44;0|55;0|7;4|print|4;0|the truth leaves the warehouse;0|7;0|69;0|6~0380a")
end
end
function z84(retry)
local entry=checkpoint
z93()
stage=4 third.target=100 z5(_ENV,"eva:n|dialog:n|radio:n")
charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
z5(player,"vx:0|vy:0|q0:f|ride:n")
walls[5]=nil walls[6]=nil
gate=z4("x:5|y:8|w:18|h:20")del(platforms,exit_floor)
walls[3].y=184 walls[3].h=8 walls[3].w=256 del(walls,walls[4])
slots={z4("age:0|next:60"),z4("age:0|next:90"),z4("age:0|next:150"),z4("age:0|next:120")}
for i=1,4 do slots[i].craft=z95(i)end
z94(slots[1].craft,movers[3].clock)
structures[2].h=22
add(structures,z4("x:76|y:168|w:4|h:16"))
break_walls={structures[3],structures[2],structures[#structures]}
opened=false fog={}scene_age=0 z96()z86()
if not retry then z79(7,7)end
z2("2|0|cam_x?0|0;2|player|x;0|56;4|-|2;0|128;4|mid|3;4|flr|1`~03a08y~03a0ey~03a0e64~03910")
end
function z85(i)
if i==3 then return z4("!x:7|y:4|w:12|h:6|axis:$1|lo:4|hi:166|dir:1|speed:0.3|vertical_fire:t","y")end
return z4("!x:104|y:94|w:12|h:6|axis:$1|lo:96|hi:204|dir:1|speed:0.45","x")
end
function z86()
if z3("1|1;4|not|1;5|1|3;2|player|x;0|152;4|<=|2~01e10y;0|168;4|>=|2",opened)then
opened=true
for wall in all(break_walls)do z89(wall,true)del(structures,wall)end
z96()
end
local cx,cy=z3("2|player|x;0|8;4|+|2;0|8;4|/|2;4|flr|1"),z3("2|player|y;0|8;4|+|2;0|8;4|/|2;4|flr|1")
for y=z3("0|0;1|1;0|3;4|-|2;4|max|2",cy),z3("0|23;1|1;0|3;4|+|2;4|min|2",cy)do
for x=z3("0|0;1|1;0|3;4|-|2;4|max|2",cx),z3("0|31;1|1;0|3;4|+|2;4|min|2",cx)do
if z3("1|1;1|2;4|-|2;4|abs|1;1|3;1|4~0160f4|+|2;0|4;4|<=|2",x,cx,y,cy)then fog[y*32+x]=true end
end
end
end
function z87()
if (stage==3) z3("0|4;0|0;0|23;0|191;0|5;4|rectfill|5;0|220;0|52;0|251~0281b4;0|150;0|75;0|187~02714140;0|168;0|21~02918") return
for y=z3("2|0|cam_y;0|8;4|/|2;4|flr|1"),z3("0|23;2|0|cam_y;0|127;4|+|2;0|8;4|/|2;4|flr|1;4|min|2")do for x=z3("2|0|cam_x;0|8;4|/|2;4|flr|1"),z3("0|31;2|0|cam_x;0|127;4|+|2;0|8;4|/|2;4|flr|1;4|min|2")do
if(x<3 or x>=27 or y>=21 or x<10 and y>18)and not fog[y*32+x] then
rectfill(x*8,y*8,z3("1|1;0|8;4|*|2;0|7;4|+|2",x),z3("1|1;0|8;4|*|2;0|7;4|+|2",y),5)
end
end end
end
function z88()z110()end
function z89(b,scar)
add(flashes,z4("!x:$1|y:$2|life:12|scar:$3",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b),scar))
z29(b)
end
function z90(c)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
if c==eva then
for i=1,3 do
local x=z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2;2|1|dir;0|11;1|2;0|2;4|*~02109~00c0b",c,i)
z3("1|1;0|0;1|2;4|+|2;1|3~00a094~01c190|12;4|line|5",x,c.y,i,z3("1|1;2|2|dir;0|5;2|0|frame;0|3;4|%|2;4|+|2;4|*~00c08",x,c))
end
z3("0|96;0|96;0|24;0|16;1|1;1|2~0120d3;4|sspr|9",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2;4|flr|1",c)-12,z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2;4|flr|1",c)-8,c.dir<0)
else
z3("0|64;1|1;0|18;0|12;1|2;1|3~0120d4;4|sspr|9",z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|96;5|0|1;0|112"),z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2;4|flr|1",c)-9,z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2;4|flr|1",c)-6,c.dir<0)
end
palt()
end
function z91()
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160f0;0|1;4|not~01808t|2")map(48,0,0,0,32,24)palt()
z87()
for h in all(blades)do z53(h)end
for b in all(solid_cache)do z60(b,b.q20)end
palt(0,false)
if gate then z3("0|0;0|96;0|24;0|28;1|1;1|2;1|3;1|4;4|sspr|8",gate.x,gate.y,gate.w,gate.h)end
palt(15,true)
for b in all(batteries)do z3("1|1;0|56;1|2;1|3;1|4;1|5~010094|sspr|8",z3("2|1|value;0|1;4|-|2;0|8;4|*|2",b),b.w,b.h,b.x,b.y)end
for b in all(bombs)do
z3("0|112;0|112;1|1;1|2;1|3;1|4~010094|sspr|8",b.w,b.h,b.x,b.y)
if z3("2|1|age;0|8;4|%|2;0|4;4|<|2",b)then z3("0|2;1|1;4|+|2;0|4;1|2~00e098;4|pset|3",b.x,b.y)end
end
palt()
for f in all(flashes)do
if f.life>0 then z12(9+z3("0|3;0|12;2|1|life;4|-|2;0|3;4|/|2;4|flr|1;4|min|2",f),f.x-16,f.y-16)
else z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~0181596;0|-16;1|1;4|+|2;0|-8;1|2~00f094;0|2;4|spr|5~03e080",f.x,f.y)end
end
for p in all(sparks)do pset(p.x,p.y,z3("2|1|life;0|8;4|>|2;5|1|1;0|7;5|0|5;~0230b4~0230f10;5|0|1;0|9",p))end
for c in all(z104())do z90(c)end
if z3("2|0|state;0|capture;4|==|2;5|1|1;1|eva")then
for i=1,3 do
z3("0|9;0|8;4|pal|2;0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;1|1;1|2;0|2;0|2;4|spr|5~025080;0|9;0|9~06608",z3("2|eva|x;0|12;4|+|2;0|256;0|280;1|1;0|18;4|*|~021081|2;0|2~01409-|2;4|min|2;4|max|2",i,scene_age),z3("2|eva|y;0|8;4|+|2;1|1;0|1;4|-|2;0|8;4|*|2;4|+|2",i))
end
end
if z3("2|player|immune;0|0;4|==|2;5|0|5;2|0|frame;0|4;4|%|2;0|2;4|<|2")then z52()end
end
function z92()
if (not third_resources_ready) decode_frame("!!,,,,!''!##!$$!$$!$$!$$!$$!$$!$$!$$!$$!##A#4F*&*+いO+い*う&-&みW*う-0*v- Z!1' :-C#たX-(◝Nu&!み4k-1R 3 #1#19 ツ2Oろ2r2C1ね1(!わ4'S-H🐱&*う*+>い*う!すˇ4🐱#I4.8 S-Bネ*^-Qふ9 9 d4c!ヘ)カ &#)*?*!3'(&-G-w█21^-R🐱 ヨ!ウ)2c C C &#ヨ Z D#Z)7st!◝(Ku&V&V& Au9&え&ねAえ&2*J, Z Z &2A &(C!''!#@X .. D0# D D # 3 3 D!K;%&,,% '%'C& c'%)&(&(&) )!9'%'%:%Hb7&)&(b!()🐱#`!]'=D Y>!メ'BU@ #░#🐱#Y#H# ♪ Y ♪ H!★'!l/x4B.░ ◝( w !ぬ)A#A 7 E*Wx#(◝1% C$&% $C &N & N&(%$!#'X> I%1♪!u'>?)&#4$!d' %' &7)&%&'b)7%&%,,C c'&':lBヤ 7& &(C7&7bEF'C)&)G(6=IT.R0#Y B#.W3BS…6.=Eャ'S'(◝M'&!🐱'X$B░#6◜!か/3 x✽QoJQk+6よ7A5h7&%&!け'!▤/に)に7$)[)7s7s7s[ホ$)7s[)★)7N^ .ひ)t)[ホ'7)7)7)7'7,,0-W*r+0+0*r*+>+m+O0-0& b+W&2%Fしと/ GタBa!ア4J0#!ノ) ▒ 626262926h▒+ 3&⌂d1ク*あ41◝2&カ,.ミ!(//@ & &U& の,=&#G*.B/&(◝-AY,=+>Jゃ5/,& bVA(%-%![J Y0j@ !(N%-%お,.FXL6k*1♪#3⧗8k*Zツ&み&!'',% g P,4 C&C %█iロ?!''!#;%,- P % P&,%メ&u%,J5✽0J5+-█JエJ52%J50z+W52&,-:'6メ X… は のC 4-%,-#%#-#% -█- D#%2%- %-C(%2%,-4 -&V%-&% %-,%-%み%-:58コ 1 4 d 31 #てq5wC%!◝/73#D19(3 D S5B.d#1#P#=!9' み.B◆+ サ';';'7G+6ユ'れl !◝C;1 4PO!た'3 ね #P#:5Q⧗ 717%$N:+ と4-%7 )7N:+1と^%.< E])%F&#b:KyY#:+y(.%G' x0...1={%Qこ'(⧗∧?!.)Eん'919!メ7SLQH#q'(=-'F)- 7 )!ひKF7!l?1BE1'!く'BG* f8そ 1#しa'# YE77v!/' # 1>.😐ト:5Bて#B .%4S'(`(!$'% 4!TAfqM.は#*#%30SN8I'8て3 #1*#3#.1!わ#^'8f3G'てコ%#&#%F& & &~🐱'4(&%&c- $)す9- lイ'-l)7 A%7;ワ ')$!テ)コB%.=H#d# #PW131#む*P!◝#U-% c-9-(い(-!◝'),. W 4 v#P M 1*#{◝8(8dxれ1ab FA A !.@ う#1#ツ(3ち*{+Bっ %1C-c- %⌂+.トY+%-7M7&!웃'&#&V &X+♥G@1⧗!]'-%34!t/I+1◝D-フ-)-%b#%A &,2%Vb え% む *9uAJu!♥)のd!6'せ1*#&3 #うB1 {◝.8🐱13*3▒0> オ#ろ(g✽0DC0#D%エ> v#/G>HU7-%,,う*WP え&Z g e%,%-P-D-0!░)!に)カ*F+u&W&?%5% )4?c) : 8R?D,0-P-v-0%ね%,,い*て&え*0C5 D5C Z g,Wゃホ'v-04u4,,%X- }Ya8ラ>◝?#'U*mdF21ソU@*#s2P(*O #3#웃#★#)U*m#PF21웃#j@ P#Dむ2#◝H})O(&4+R P `,い4-4X*Bk-6`-&C-0JAJ +* hJ%; C?4)c? %)4 %?% )S5(⧗4!とK#10#PW!と'た(%(3#S/6🐱#5U0m!ょ':/6ト-c#d>212#d>ソ&2GN H1cう412ワ2お2 タ&252 イ+0いE7'!ワ)049⌂LBて-0GぬBト オv+い*G&PY24Eえ/12#う4ソ+2ろ 9 91#P#1# 2むソg2O!やA04r4-CG@B◝F241^&PV2s!ねTV*Oろ (*∧+お21ア9h9★9a69ヨ9,ン 6ヨ9a92qヌ(ひ%r (た(た!3/h9 たラ#さ◝&# ◝&◝73,1o-8モ:5.◝20-/@'m',9✽&✽ む(* b8◝C0ˇc?@ˇC ◝Xcˇ&み -9-&u -/@hU,a> +>+>J *+O8ンろ?cˇ@?c/◝-c◝-&P&%9% c&-/&O[v+みJ#い2u A -%&4G6(は4& 4&(!/' c-%#^ˇ(は4F4 A#A% -!F'-&%&-4#A A,v+-+VJ>い2cゅア/!か'!ひV!//!わ?ゃさ'#31%4{ B83P# ^'Q◝4PD:'8.%D1%1 D!テ?Ch#!ち'F &み% &D A & A#む% -&4 4#b,G+ I$ H &:@wん> !ち?!ス>P&:l8は4F!>'%&% 4#A#&,オ0+'0-'F'-+?J'F'^きQk#681웃CW 3E*?6セ-'0 *+*+*+て+0+W-*%- & >+,◝-C&?+@F'F'J?+-'-+ET/G4.◝Z♥4 &(&E'/g+d&J-+&+*+0ト0+0&:す(= S/Bク%ラ#,a웃0う94◝Hレ/#1%# 3#5D# vEャ;F4F% の~◝L' &*+⌂ゆ.x+w#ラ#a,a웃r>(!.l!◝GJ:LB=お(921(g( #2b^◝/(`-(+>◝W◝E/!//!FF!$$!$$!$$!$$!$$!$$!$$!$$!$$!7?る,Mね8Oぬ8{%8テ?,ふ.😐,#3え3モさカ◝7☉%1てS0 . ,웃,き.0.=,M38▤お,カ9♥,A!u;Mイ)●す4や+ミ/つzU5+#✽5G06さe6e😐eHJ.69 Y #へっZ9,6g B*96e~エ)!_'#▒ &@+ +@&%◝1z!ワ'UアタM(7+ JM4b &Et/イ)'&@✽'*つ[M+0(%/7z◝9&+(7#✽5!◝KF●)$A[>なM+*5#%*7Mン&+3✽:'6サ%●@*,`.っse`C3d(8B★!フ?♥+,.タA,,U)$●Oま#&>0&*/749!ニ'1%Y&+,.+m,,#U)'▒rつr@2+5&*/UWY+M[-@ +*Wむ !_?%X'8.て,m.h,m.い(3{& ❎い>JK@$-'U*0/タ:)Qx&1っhっい4g#と,`e6y#.`y=,ye(d!すˇ!ナ@4g#よ,`っ9◝6,y9,(う(3つ+0c!す?$^>Q░>Z#く,=Z◝6ろル9,お#{0Bル,`クee469%#へ,たム웃#▒+@C(D%た(D%D0Om,😐ク,C9(♥◝`◝E'DHD c=fe9v# #▒K お-D%9Og(9D0Oい,ふッさ.C9^◝:(I&1. 62🐱`e9 Y!や)9&d+ d&2!◝&)!♥;▒)ロ$*+5&!♥J`Z e9 D#%!え'9 O お ろ(3 D(g ◝,◝&' 30Oア,░◝G.2 D*4 30#3.ケ 3ZcZ S5yP C お gV>^5H◝#$K@ひ)U&!9KD)% & W5'#&+@&4 X+ ░ (!9FS+ ◝@,3Q696,オ.=,=2⌂+.y=.}Hネ.}9,:+(コ+*W%カ-Zr*04W4 mrイM&K5 5@&4S+ f#h &#Z[れ'4';U4 ^5.んcF!★' W!チ)@+MU&-K$-&$4 $)G5BR!◝/' $L+ぬX58◝T+O-4A#c J>rソ0-4h%04@5イ'F>-す%!|),y😐#♪😐W▤8 ヤ,な+ 9S5 8>2D(9O2d92P#♥D4h,.=P(,ふ.░,=,C😐#BD😐ve8お!え7(D(P#3 3!|@タ ミ✽j'NX&Bこ?Q=*U▤!エ79 !やˇ*!♪'h%rま)に)▒&(c{&C^/H2✽>W*+>0-4 &#%rハ)$)j&3&!ね#>+!と'#&%い>+O:&(ト:♪(.&✽<⌂-Bョ▤9!ヘˇr b ミG).◆-6こ)CルcY のi░)4G-(a0Y▒モ8",0,0x2000,true)third_resources_ready=true
decode_frame("! $) / 0-? 7!#?}:* シ 7 @ 0- %) 40-*%7!K)^%BR1#B.3#21#1(1m!77!$$!22!66!==!==!==!フm6#Q (#Q:●.❎ 7 5~F) 🐱 ▒@@@@@5 # 🐱 B=}%=} 6=a H= P= (=g =9 Q.3 B.3 8.2%.c .G56f # ◜ a= }89%83 .o0P●K # S%1ま@- X*8◝!@&!MM!tt (W Q(6 Q(1 9(6 9(1 =(6 o ..(1!にO!1$x0.q- x-HI0H7!2?!1V!.##^' fE5'a=63a=( ,.63,I%% (!2M![#!2(!(?N5&N* ;'5&;'!##!tA!V#!tl!l)X@8ひ%7?2')5?2'&/?!…N!F/![F!3◝8iく;E◝ tiく3!#'!('iく6!B;E◝%)9=639=( a.63aiチ'!#K!2F![#!2(!((!.◝8i◝=O…- …-: BB+K5 7!'':%Qテ!2A#,☉* こ0w:-dG0%⌂&w{0.◝)@5 0![/!Q(!たM!♥$!]T!mV!tF!コK!K'%@!…)!''{K(◝M@-!ノ':ウヤ2.3.q% ◝*?G?1は!ん?{41あ✽1ト:% o .I% xA ◆Ww%Eん/6 o .I…Cこ0 k✽w:C8◆5w⌂[ ,^TZ1.=1qWQI% q>8I% I0*:*%:-*:'+◆U8😐Eさ>Eひ>E◝K…Eテl!Y…!ヲl!エM!''!##!#)E▤;Eレ)2,1!レAiQ[!u;!◝Eˇiノ#i◝CTE3$!っCしち;:エO◆えCIJ6こ0yI?.こ*♪w!웃KE◝*ウ~◝4◝+ゃョˇ◝_さ#!##!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!$$!FFa-K'&?K'& @'&+@'◝WQ##*1-%'%/%5% *-i♪#3017'/%0)/%/)74T%'/5!にK}01';' 0;5 l-!ヲK6'1';/ 7;/ @;/ -K'!mK(&1",0x3100,0x1200)
end
third=z4("width:256|height:192|gap:28|q13:32|q12:40|target:200|wall:4|left_inset:24|birth_x:24|birth_width:56|birth_wall_x:76|left_floor_width:80|birth_y:146|low_y:164|ceiling_width:56|mover_lo:112|mover_hi:184|lower_lo:112|lower_hi:184|upper_mover_y:0|lower_mover_y:122|right_x:216|right_y:48|left_drone_y:80|right_drone_x:164|right_drone_lo:0|right_drone_hi:154|eva_y:52|eva_lo:28|eva_hi:206|eva_interval:30")
function z93(seed)
srand(seed or 31415)
z5(_ENV,"state:splay|stage:3|frame:0|gravity:1|charge:0|deposited:0")third.target=200
z5(_ENV,"batteries:e|bombs:e|flashes:e|sparks:e|radio:n")
player=z25(24+6,146 -16)
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|eva:n")
slots={z4("age:0|next:60"),z4("age:0|next:90")}
for i=1,2 do slots[i].craft=z95(i)end
platforms=z14("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|q19:t;x:216|y:0|w:40|h:4|q19:t;x:4|y:0|w:20|h:4|q19:t")
movers=z14("x:112|y:0|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q19:t|q20:t;x:112|y:122|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q20:t;x:80|y:168|w:32|h:4|dir:-1|axis:sy|lo:0|hi:168|speed:1|wait:60|hold:60|clock:0|q20:t")
structures=z14("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
walls=z14("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|hidden:t;x:140|y:168|w:112|h:20|hidden:t")
z96()
shredder=z4("x:168|y:164|w:48|h:4")
blades={shredder,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
gate=z4("x:228|y:28|w:16|h:20")
z5(_ENV,"cam_x:0|cam_y:64")
z92()music(0,0,7)
z94(slots[1].craft,0)
exit_floor=platforms[3] z79(1,3)
end
function z94(c,clock)
local phase=z3("1|1;0|60;4|+|2;0|456;4|%|2",clock)
z2("2|1|dir?1|2;0|228;4|<|2;5|1|1;0|1;5|0|3;0|0;0|1;4|-|2",c,phase)
local travel=z3("1|1;0|228;4|<|2;5|1|1;1|1;5|0|3;0|456;1|1;4|-|2",phase)
z2("2|1|x?2|1|lo;2|1|hi;2|1|lo;4|-|2;1|2;4|*|2;0|228;4|/|2;4|+|2",c,travel)
end
function z95(i)
if z3("2|0|stage;0|4;4|==|2;5|1|3;1|1;0|3;4|>=|2",i)then return z85(i)end
return z4(i==1 and "x:28|y:80|w:12|h:6|dir:1|axis:sx|lo:28|hi:204" or "x:164|y:0|w:12|h:6|dir:1|axis:sy|lo:0|hi:154|q18:-1")
end
function z96()
solid_cache={}
for group in all({platforms,movers,structures,walls})do
for b in all(group)do add(solid_cache,b)end
end
end
function z97()
local start_x,start_dir=movers[1].x,movers[1].dir
local player_x,horizontal_blocked,horizontal_rider=player.x,false,false
for m in all(movers)do
m.q3=m.y
if z3("2|1|wait;5|0|1;0|0;0|0;4|>|2",m)then z2("2|1|wait?~00908;0|1;4|-|2`2|1|clock?~00a09;5|0|1;0|0;0|1;4|+|2;0|456;4|%|2",m)
else
local old,old_dir=m[m.axis],m.dir
local rider=player.ride==m or(player.q0 and not player.ride and player.x<m.x+m.w and player.x+player.w>m.x
and(gravity==1 and z3("2|player|y;~00b09h;4|+|2;2|1|y;4|-|2;4|abs|1",m)<0.1 or gravity==-1 and z3("2|player|y;2|1|y;4|-|2;2|1|h;4|-|2;4|abs|1",m)<0.1)
)
z10(m,m.speed,true)
local delta,blocked=m[m.axis]-old,false
if rider then
if (m.axis=="x") horizontal_rider=true
player[m.axis]+=delta
if z3("2|0|gravity;0|1;4|==|2;5|1|3;2|player|y;0|4;4|<|2")then blocked=true old_dir=1 end
for s in all(solid_cache)do if s!=m and z16(player,s)then blocked=true break end end
if (blocked) player[m.axis]-=delta
elseif z16(player,m)then blocked=true end
if blocked then
if (m.axis=="x") horizontal_blocked=true
m[m.axis]=old m.dir=old_dir
elseif rider then
player.vy=0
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
function z98()
if z3("2|0|v7;0|0;4|>|2;5|0|6;2|0|stage;0|2;4|==|2;5|1|2;1|1;4|not|1",has_device)then return false end
z2("2|0|gravity?0|0;~0100b;4|-|2`2|0|v7?0|30`2|player|q0?0|1;4|not|1")z8(61)
for b in all(bombs or{})do b.counter=true end
return true
end
function z99(solids,rooftop)
local was,old_x=player.q0,player.x
z26(gravity)
local dt=1/4  local tolerance=z3("1|1;5|1|1;0|0.01;5|0|1;0|0",rooftop)
for i=1,4  do
local ox,oy=player.x,player.y
z2("2|player|x?~00b0a;~00b09vx;1|1;4|*|2;4|+|2",dt)
for b in all(solids)do
if z16(player,b)then
if z3("1|1;2|player|w;4|+|2;2|2|x;4|<=|2",ox,b)then z2("2|player|x?2|1|x;~01109w;4|-|2`~01109vx?0|0",b)
elseif z3("1|1;2|2|x;2|2|w;4|+|2;4|>=|2",ox,b)then z2("2|player|x?2|1|x;2|1|w;4|+|2`~01d09vx?0|0",b)end
if (not rooftop) player.vx=0
end
end
z36(player,0.36*gravity,dt)
z2("2|player|vy?0|0;0|8;4|-|2;~01a0b;0|8;4|mid|3`~01809q0?0|1;4|not|1")local landed=false
if (rooftop) player.ride=nil
for b in all(solids)do
if z3("2|player|x;2|1|x;2|1|w;4|+|2;4|<|2;5|1|5;~0290dplayer~028092|1|x;4|>|2",b)then
if z3("2|player|vy;0|0;4|>=|2;5|1|2;2|1|q19;4|not|1;5|1|11;1|2;~03809h;4|+|2;2|1|y;2|1|q3;5|0|1;2|1|y;4|max|2;1|3;4|+|2;4|<~064085~0490ay~054184|>=|2",b,oy,tolerance)then
z2("2|player|y?2|1|y;~01109h;4|-|2`~01109vy?0|0~0100aq0?~00c0b;5|0|3;2|0|gravity;0|1;4|==|2",b)
if z3("1|1;5|1|1;2|player|q0;5|1|2;1|2;4|not|1",rooftop,landed)then z2("2|player|ride?2|1|q20;5|1|1;1|1;5|0|1;0",b)landed=true end
elseif z3("2|player|vy;0|0;4|<=|2;5|1|11;1|1;2|2|y;2|2|q3;5|0~013094|min|2;2|2|h;4|+|2;1|3;4|-|2;4|>~049085;~06609y~04f0b~034084|<=|2",oy,b,tolerance)then
z2("2|player|y?2|1|y;2|1|h;4|+|2`~01d09vy?0|0~0100aq0?~00c0b;5|0|5;2|0|gravity;0|0;0|1;4|-|2;4|==|2",b)
if z3("1|1;5|1|1;2|player|q0;5|1|2;1|2;4|not|1",rooftop,landed)then z2("2|player|ride?2|1|q20;5|1|1;1|1;5|0|1;0",b)landed=true end
end
end
end
end
z27(old_x,was)
end
function z100()
z99(solid_cache,true)
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|128;4|mid|3;4|flr|1`~04408y~0440ey~0441864~04310")
z18(blades)
end
function z101(reason)
if (state!="play") return
state="dead" v21=reason music(-1,200)z8(62)
end
function z102(c)
local b=z28(1,z4("!x:$1|y:$2|dir:$3",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",c),z3("2|1|y;2|1|h;4|+|2;0|6;4|+|2",c),z3("2|1|q18;5|0|1;2|1|dir",c)))
if c.axis=="y" then z2("2|1|x?2|2|x;2|1|w;4|-|2;0|2;4|-|2`2|1|y?2|2|y;2|2|h;0|2;4|/|2;4|+|2;2|1~0160f-|2",b,c)end
if c.vertical_fire then z2("2|1|x?2|2|x;2|2|w;2|1|w;4|-|2;0|2;4|/|2;4|+|2`2|1|y?2|2|y;2|2|h;4|+~02809~02208vy?2|1|vx;4|abs|1`2|1|vx?0|0",b,c)end
z2("2|1|counter?2|0|gravity;0|0;4|<|2",b)
del(batteries,b)b.owner=c z5(b,"life:360|age:0")add(bombs,b)
end
function z103(c,credited)
if (eva==c) return
for s in all(slots)do
if s.craft==c then
z5(s,"craft:n|age:300")
if z3("2|0|state;0|play;4|==|2;5|1|5;2|0|stage;0|3~01b0a0|1;1|1",credited)then z2("2|0|charge?0|25;~0100a;0|5;4|+|2;4|min|2")end
z89(c)
return
end
end
end
function z104()
local out={}
for s in all(slots)do if s.craft then add(out,s.craft)end end
if eva then add(out,eva)end
return out
end
function z105(list,harm)
local roof=stage>=3 local laboratory=stage==2
local solids=roof and solid_cache or laboratory and z71()or{}
local dt=1/4  local g=z3("0|0.012;2|0|stage;0|1;4|==|2;5|1|1;0|1;5|0|1;2|0|gravity;4|*|2")
for b in all(list)do
if roof then z2("2|1|life?~00908;5|0|1;0|600;0|1;4|-|2`2|1|age?2|1|ag~0260a~02408+|2",b)end
for i=1,4  do
local removed=false local picked=false
if z3("1|1;4|not|1;5|0|2;2|2|rest~01708",laboratory,b)then
z35(b,g,dt)
if laboratory then removed=z9(b,solids,nil,true)end
end
if z3("1|1;5|1|21;2|2|y;2|2|h;4|+|2;2|lab|height;4|>=|2;5|0|5~02c130|0;4|<~023083;2|2|x;0|8;4|<~0390dx;2|2|w~03909184;4|>|2",laboratory,b)then removed=true end
if harm and eva and z23(b,eva)then
z89(b)z8(17)del(list,b)break
end
if not removed and z23(player,b)then
if harm then z17()removed=true
elseif charge<25  then
z2("2|0|charge?0|25;~0100a;2|1|value;4|+|2;4|min|2",b)removed=true picked=true z8(16)
end
end
if harm then
for c in all(z104())do
if(c!=b.owner or b.age>6)and z23(b,c)then z103(c,b.counter)removed=true break end
end
end
if roof then
if (z9(b,solids)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.life<=0) removed=true
elseif z3("2|0|stage;0|1;4|==|2;5|1|2;1|1;4|not|1",removed)then
removed=(b.y+b.h>=108  and not z21(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if removed then
if z3("1|1;5|0|3;2|0|stage;0|1;4|==|2",laboratory)then
if not picked then z29(b)end
elseif harm then z89(b)z8(17)end
del(list,b)break
end
end
end
end
function z106()
if z3("2|0|stage;0|3;4|==|2;5|1|3;2|0|frame;0|885;4|==|2")then radio=z4("!text:$1|life:60|x:78|y:48","eva approaching")end
for i=1,#slots do
local s=slots[i] local c=s.craft
if c then
local axis=c.axis
if z3("1|1;0|x;4|==|2;5|1|3;1|2;0|1;4|==|2",axis,i)then z94(c,movers[3].clock)
else
z2("3|1|2?3|1|2;2|1|dir;2|1|speed;5|0|1;0|0.45;4|*|2;4|+|2",c,axis)
if z3("3|1|2;2|1|lo;4|<|2",c,axis)then c[axis]=c.lo c.dir=1 end
if z3("3|1|2;2|1|hi;4|>|2",c,axis)then z2("3|1|2?2|1|hi`2|1|dir?0|0;0|1;4|-|2",c,axis)end
end
else
s.age-=1
if s.age<=0 then
s.craft=z95(i)z2("2|1|next?2|0|frame;0|60;4|+|2",s)
if i==1 then z94(s.craft,movers[3].clock)end
end
end
c=s.craft
if c then
for solid in all(solid_cache)do
if z16(c,solid)then z103(c)z8(60)break end
end
if z3("2|1|craft;5|1|3;2|0|frame;2|1|next;4|>=|2",s)then z102(c)z2("2|1|next?2|0|frame;0|60;4|+|2",s)end
end
end
if z3("2|0|stage;0|3;4|==|2;5|1|3;2|0|frame;0|900;4|==|2")then
eva=z4("!x:28|y:52|w:10|h:6|dir:1|next:$1",frame+30)
z79(4,5)
end
if eva then
z108()
for s in all(slots)do
if s.craft and z23(eva,s.craft)then z103(s.craft)end
end
end
for c in all(z104())do if c!=eva and z23(c,player)then z17()end end
end
function z107(tx,ty)
local dx=tx-eva.x
local d=z3("0|1;1|1;1|1;4|*|2;4|sqrt|1;4|max|2",dx)local step=min(1.2,d)
local next=z4("!x:$1|y:$2|w:$3|h:$4",z3("2|eva|x;1|1;1|2;4|/|2;1|3;4|*|2;4|+|2",dx,d,step),eva.y,eva.w,eva.h)
local m=movers[3]
local sweep=z4("!x:$1|y:$2|w:$3|h:$4",m.x,m.y-7.2,m.w,m.h+14.4)
local crossing=z3("2|eva|x;2|1|x;2|1|w;4|+|2;4|<|2;5|1|5;~0260aeva~022092|1|x;4|>|2",m)
if z9(next,solid_cache)or not crossing and z16(next,sweep)then eva.q21=true return false end
eva.x=next.x eva.q21=false
return z3("1|1;4|abs|1;0|1.3;4|<|2",dx)
end
function z108()
if z107(z3("2|eva|dir;0|1;4|==|2;5|1|1;0|206;5|0|1;0|28"),52)then
z2("2|eva|dir?0|0;~00e09;4|-|2")
end
if z3("2|0|frame;2|eva|next;4|>=|2")then
local kind=z24(rnd())
z28(kind,z4("!x:$1|y:$2|dir:1",z3("2|eva|x;2|eva|w;4|+|2;0|4;4|+|2"),z3("2|eva|y;2|eva|h;0|2;4|/|2;4|+|2")))
z2("2|eva|next?2|0|frame;0|30;4|+|2")
end
end
function z109(b)
return z3("2|player|x;0|8;4|+|2;2|1|x;4|-|2;2|1|w;0|2;4|/|2;4|-|2;4|abs|1;0|26;4|<|2;5|1|12;~05109y~0510fy~0510bh~05123",b)
end
function z110()
if (state!="play") return
if z109(gate)and player.q0 and charge==25  and(z3("2|0|stage;0|3;4|==|2;5|0|3;2|0|gravity;0|0;4|<|2"))then
z2("2|0|charge?0|0`2|0|deposited?2|third|target;~01d0d;0|25;4|+|2;4|min|2")z8(63)
if z3("2|0|deposited;2|third|target;4|>=|2")then
if stage==3 then z81()
else z5(_ENV,"state:sfourth_end|dialog:n|radio:n|bombs:e|batteries:e")music(-1)end
end
end
end
function z111()
local edge=z15(9,"f_before")
if btnp(5)then if stage>=4 then z84(true)else z93()end return end
if stage==3 and z15(19,"p_before")then z81()return end
if z80(edge)then return end
if z3("2|0|state;0|capture;4|==|2;5|0|3;~0210dhoic~02008")then z82()return end
if (state!="play") return
if frame==30000 then
frame=15000
for s in all(slots)do s.next-=15000 end
if eva then z2("2|eva|next?~00b0a;0|15000;4|-|2")end
end
z2("2|0|frame?~00a09;0|1;4|+|2`2|0|v7?0|0;2|0|v7;0|1;4|-|2;4|max|2`2|player|immune?0|0;~0140f~03612")
if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
if z15(26,"flip_before")then z98()end
z97()z100()
if stage==4 then z86()end
z106()
z105(batteries,false)z105(bombs,true)
if edge then z110()end
for b in all(flashes)do z2("2|1|life?0|0;~00d08;0|1;4|-|2;4|max|2",b)if z3("2|1|life;0|0;4|<=|2;5|1|2;2|1|scar;4|not|1",b)then del(flashes,b)end end
z30(sparks,0.08)
end
function z112()
z3("4|camera|0;4|pal|0;~013130|0;4|cls|1")
if (state=="fourth_end") return
if (state=="normal_end") z83()return
camera(cam_x,cam_y)
z91()
for s in all(slots)do
if z3("2|1|craft;4|not|1;5|1|3;2|1|age;0|30;4|<=|2",s)then print("!",s==slots[1] and 20 or 228,20,8)
elseif z3("2|1|craft;5|1|5;2|1|next;2|0|frame;4|-|2;0|15;4|<=|2",s)then z3("0|!;1|1;0|-6;1|2;4|+|2;0|10;4|print|4",s.craft.x,s.craft.y)end
end
if radio then print(radio.text,radio.x,radio.y,7)end
if gate and z109(gate)then
z3("1|1;0|-8;1|2;4|+|2;0|-14;1|3~010097;4|print|4;1|4;0|-20~0320e7~031190|w: reverse~06b085~0390a8;1|6~03914",deposited.."/"..third.target,gate.x,gate.y,z3("2|0|charge;0|25;4|==|2;5|1|1;0|f: deliver 25;5|0|5;2|0|deposited;2|third|target;4|>~0400fexit;5|0|1;0|need 25 cells"),player.x,player.y)
end
camera()draw_charge()
z83()
if state=="dead" then z3("0|2;0|45;0|125;0|76;0|1;4|rectfill|5;1|1;0|6;0|52;0|8;4|print|4;0|x: restart;0|6;0|66;0|7~0240a",v21)end
end
function z113(p)
local angle=z65(v0)
local ca=cos(angle)local sa=sin(angle)
for y=-11,11 do for x=-11,11 do
local sx=flr(x*ca+y*sa+8)
local sy=flr(-x*sa+y*ca+8)
if sx>=0 and sx<16 and sy>=0 and sy<16 then
local c=sget(sx,sy)
if c!=15 then pset(flr(p.x)+8+x,flr(p.y)+8+y,c)end
end
end end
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
2324252526272523262425252624252726232525262425232324252526279e9f26242525262425272623252526242523e75a6a2526279e9f26242525262425272623252526242524252526279e9f2623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
28292a2a2b2c2a282d292a2a2d292e2c2d282a2a2d292a284d476363a08da1a24a4763634a47a38d4a4d63634a47634df3cf3363a08da1a24a4763634a47a38d4a4d63634a4763476363a08da1a24a4d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2f3233343536343738393a333b32333c353d343a38393a3d624763634a4ba4a54a4763634a47634b4a6263634a476362eb9a9c634a4ba4a54a4763634a47634b4a6263634a47634763634a4ba4a54a62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e3f42424344423e433f4242433f4246433e4242433f423e3e3f42424344a6a7433f4242433f4246433e4242433f423efc5d8a424344a6a7433f4242433f4246433e4242433f423f42424344a6a7433e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234748494a4b48234a4748494a47484c4a2348494a474823234748494a4ba8a94a4748494a47484c4a2348494a474823e75c6c494a4ba8a94a4748494a47484c4a2348494a47484748494a4ba8a94a23000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d4e4f5253564f4d574e4f52574e5e5f574d4f52574e4f4d4d4e4f525356aaab574e4f52574e5e5f574d4f52574e4f4df3cb32525356aaab574e4f52574e5e5f574d4f52574e4f4e4f525356aaab574d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
622425252627256226242525262425272662252526242562622425252627acad26242525262425272662252526242562eb5b75252627acad2624252526242527266225252624252425252639e541dbed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e4763634a4b633e4a4763634a47634b4a6667634a47633e3e47ae674a4bafb04a4763634a47634b4a3e63634a47633efc5d8a674a4bafb04a4763634a47634b4a3e63634a476347ae674a3a7f3c7859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234763634a4b63234a4763634a47634b4a6e73744a4763232347b173b24bb3b44a4763634a47634b4a2363634a476323e75c6c73b24bb3b44a4763634a47634b4a2363634a476347b173b23a7e3d7764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d3f42427576424d433f4242433f7b7c434d427d7e3f424d4d3f4242b5b6b7b8433f4242433f7b7c434d4242433f424df3cb3242b5b6b7b8433f4242433f7b7c434d4242433f423f4242b5f68b409b69000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
624748494a4b48624a4748494a47484c4a6248838447486262474849b9babbbc4a4748494a47484c4a6248494a474862eb5b7549b9babbbc4a4748494a47484c4a6248494a4748474849b9287d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3e4e4f5257854f3e574e4f52574e4f86573e4f87884e4f3e3e4e4f52bdbebfc3574e4f52574e4f86573e4f52574e4f3efc608a52bdbebfc3574e4f52574e4f86573e4f52574e4f4e4f52bd2a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2324252526272523262425252624252726232525262425232324252526279e9f26242525262425272623252526242523e7966b2526279e9f262425252624252726232525262425242525263a7d357464000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
898a8b8b8c8d634d8e8a8b8b8f8a90914a4d63928f8a8b894d476363a08da1a24a4763634a47a38d4a4d63634a47634df39d2963a08da1a24a4763634a47a38d4a4d63634a4763476363a0f788375469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
939393939495969798939393939393949596979893939393624763634a4ba4a54a4763634a47634b4a6263634a476362eb6175634a4ba4a54a4763634a47634b4a6263634a47634763634a3a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
999a9b9b9c9596979c9a9b9b9c9a9b9d9596979b9c9a9b993e3f42424344a6a7433f4242433f4246433e4242433f423efc5d8a424344a6a7433f4242433f4246433e4242433f423f4242433a89f57859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
234748494a4b48234a4748494a47484c4a2348494a474823234748494a4ba8a94a4748494a47484c4a2348494a474823e75c6c494a4ba8a94a4748494a47484c4a2348494a47484748494a3a7d34ef64000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
4d4e4f5253564f4d574e4f52574e5e5f574d4f52574e4f4d4d4e4f525356aaab574e4f52574e5e5f574d4f52574e4f4df3cb32525356aaab574e4f52574e5e5f574d4f52574e4f4e4f5253f7883b5469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000622425252627acad26242525262425272662252526242562eb5b75e4df38e645e3d325252624252726622525262425242525263a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003e4763634a4bafb04a4763634a47634b4a3e63634a47633efc5d8a7d7d2e5090979263634a47634b4a3e63634a47634763634a3a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000234763634a4bb3b44a4763634a47634b4a2363634a476323e75c6c7d7d2d658e979263634a47634b4a2363634a47634763634a3a7d357464000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004d3f42427576b7b8433f4242433f7b7c434d4242433f424df3cb3287872b875898684242433f7b7c43f47d6d6f6c947d7d6d6ff788375469000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000624748494a4bbbbc4a4748494a47484c4a6248494a474862eb5b757d7d2c7a8c979248494a47484c4aec7d6d7932947d7d6d793a7d355593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000003e4e4f525785bfc3574e4f52574e4f86573e4f52574e4f3efc5d8a83842f518f99914f52574e4f8657fb836e66769585836e663a7f367859000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
