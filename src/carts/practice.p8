pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
calculation_cache={}
calculation_ops={["+"]=function(a,b)return a+b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z0(code)
local out=z12(code)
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
pixel_pairs="~01800011008f02007020a09800560408~0~0650a0ff0f708103900d0c04~13017c00e0b151~111214a11a2~e0161d415~7122f11f~261a~214~249~b03~72324a5f911951c~5a6~c1276aa2262a3ab~d~137692d0e12875e~f~1c1e252f52f22c423f~3747~9ff51b93968294356fa3caf3293462737fc2da~4384f5464859aaf2e373e636895a6aaf8fa58787a8498f42346484d5cfd~6393c4456888c8facf6314c53595d6686a4d1de~52d364969878aa8adb8bfd4d8dde6ea4e5e777e8397a5b1b2f7f9~94755576e89bac3c6cfd2d6dcdfe2eefc~83b436c6d797c9ca7a9b4bed3e4333d65676b8d999daec8d5e3e8effe~72b4b7b8e9bb3b5b7c4c5d7~c457dabbccee5ecfb~f9eb6b9bdc9cbcccdd9dbe7e9~b5b8bbbc7ebed~a~d~e~~"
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
function z9(key,field)
local down=stat(28,key)local edge=down and not _ENV[field]
_ENV[field]=down return edge
end
function z10(body,list,ignore,inclusive)
local hit=inclusive and z20 or z93
for b in all(list)do if b!=ignore and hit(body,b)then return true end end
end
function z11(body,speed,inclusive)
local axis=body.axis local pos=z3("3|1|2;2|1|dir;1|3;4|*|2;4|+|2",body,axis,speed)
if z3("1|1;2|2|hi;4|>|2;5|0|5;1|3;5|1|3;~0210d==|2",pos,body,inclusive)then pos=body.hi z2("2|1|dir?0|0;0|1;4|-|2",body)end
if z3("1|1;2|2|lo;4|<|2;5|0|5;1|3;5|1|3;~0210d==|2",pos,body,inclusive)then pos=body.lo body.dir=1 end
body[axis]=pos
end
function z12(data)
local out={}
for row in all(split(data,";",false))do add(out,split(row,"|"))end
return out
end
motif_frames=z12("83|102|24|8|224;47|0|24|8|224;47|8|24|8|224;47|16|24|8|224;0|117|60|8|224;0|79|60|8|224;60|94|60|8|224;23|102|60|8|224;0|47|92|8|224;0|55|92|8|224;0|63|92|8|224;0|71|92|8|224;23|110|50|4|224;73|110|50|4|224;60|114|50|4|224;60|118|50|4|224;60|79|18|12|224;23|87|18|12|224;92|0|25|25|224;0|0|47|47|224;92|25|23|23|224;92|48|23|23|224;92|71|23|23|224;0|94|23|23|224;0|0|44|7|67;0|7|7|44|67;0|51|44|7|67;7|7|7|44|67")
function z13(id,x,y,scale,flip)
if (not motifs_ready) decode_frame("! 6█リ6●%)()L#--)(6◝</66█ら-ら6#.n.n &&.n2*B^T⌂#$◝6Tf%▒%▒ &&Gc◝='⧗5⌂◝=T⌂>$◝C'4/%`%` &&%8/c6''@#●6'⌂&#せT4H/Hi#--%W a&#@7◝='⌂+#◝5T u7.GE66#: a&ツe'BeおE …s い&_:/をの'◝(3ん#…?░♪ lCそ,;oうo;,∧?わH)%6z:-^@7ね'ほ$んYソ#な'$ ts6z+5^#●ム'ほ#そ((ソ#⧗?|e ふH∧,8K🐱SK8,●.3?oI3.6r>0'@7😐'…#ぬ(せ(に#◆TQO#か/GWcゆ ロ7#:6こ,웃>0◝F#uVヒe ろNこ,/+ミ,ミ+/,█EVuIE6g>W@@7🐱'…#ん(◝((に#d?ほeg<Y@#_>91pj1,$◝P#タ(◝6(ホ#dV◝T♪q>J8@7T'な#◝M[D ネ,?◝$!q<w8#●'?◜,/?◜&209{,wM'な#ぬx+(ホ#;く[♪X>w^@7'な#◝*o, 4D ヌC♥n&XCw^#_>w1Cj_.#1>wq,M❎~せ.◆ さ,2Ow◝5 さU:#z+9●6{は0X>$g:wそ{KYi$MzYY2$MXkjZ$MXた9こ66っ'…5]ˇPi:Mフ4…2*う0#m#5#⌂▥{◝#J█66▥ たAくん% た&%E ぬ&く;&ク!=666お%>#6そクへ%666を#>#6ツク◝.%666cいシよ0H666∧>$I+#E%e6をよにC666お>#Il>6を◝>#+ (&いl>6]y#]$59$43]+-を+ け,⌂.%EI@E S+ オ+⌂#.#.#~(E%6gす#⌂66◝R'*4>🐱42ス#- (,666g◝B#]$/かね H<Z◝&9Q$PZ*★1#-976{◝Aj1りJQ*★すn.n66Q◝@9_$$2**2$PZ◆Mす◝ #A %% (( II◝ る&6Q9j_$$2**2$PPi=/1◝$jZ%うL*✽L3#X◝%wZ$$2**2$PPさま…🐱7{スY1$$2**2$Pる'm#m'dZけ-を{リw1$PZ*★1#-へ'5*JTd5uc{わW]Djq*か; ニ&U,#K,#E6◝ ョN %% (( IIE ☉H%6LdP]$$2**2$P0/ ひCQ)-X◆JZ$$2**2$P0WQO(; ☉%Ls❎F*✽Y?ノ=ZO(⧗.6LほPQ$$2**2$P0Gさまd#u 8DVチやcˇ#7い#E#6F◝3ホ◝E▥f▥Pく>,くひhc~#U>$#>.♥u+L(かq*★9GQ)0フ✽ M&よニW?チ+よ◝QやU#6◝SxN?|S [Sよ'し6モけ◝1♥N█ ░o B& ほ@ ░あ2◝4むil32[5mV◝;◝? xx3Ec#~こ#LちBXG:F*✽YGユT$▒*Q◝Z0そ'よエイc#E@IEFh5;V4@ xx3'3;$f2J❎◝<6っ'む❎Zえレ{>Bマ0#Z4:jf'ヒ'お▥Td$4#J0%Z◝Cし#/fTし🐱へT∧まっ◆Z◝5てBWょTW'◝:9T∧の'#07っV🐱ちGEc3*&#)#&*36ワ#>%6Qケレ;Gれ'(★#-█ム'…5df2Y>3TS9█ム';#m#5#◆c6666まま█ね S♪cS6⌂,i$566🐱'…5⌂66ま🐱1$Bそ6◝R'◝: I7⌂?4C }C∧N?I+N }CU)NUHxHUN)6_5てd76''しま['∧▥◝>t◝!66おS6Xk◝#◝W'766っモ⧗◝!$3.ワモ☉&66ZヘフRWや'▒:P'*c6のくう◝!ワE#.>#$2./{◝Kレ9や'4$ょP▥c6の?v◝!?つ&い7#ˇモaり◝JんN%6そ.>,o,%サZ●❎r▤913-J5#d0m#オよx◝0VニHGE6そ%,K.,%o#+Zてへ_ゃ$iロ#1)/ャ M+V🐱an$3E◝JぬIN ュ<23Bュ?けY IHGEF!9fcメT4 ◝$E?コS II$EFコWRcメ🐱4dJd{♪5]あ~ア{m/90u き=♥ゅO %C%EUE ao(E⌂(∧サZ~0エ)L#-1$$2#B◝D/f'f/8/4 && %% (( (KcゆT hさ8う?░&i7✽9cゆ🐱?◝.| %7♥け, @kLす-u?◜◝/ り&{|❎_:BXD:2スてj🐱4/4/ && %% (( !AE◝ かつ♥めa6●くっり._+S^/c▥モ!PUE♥ノさ.?へ&モlp♥りa●◝>◝Gp♥#&cよHN %% II む=◝aつつ め& == == == &&こ",0xe000,8192)decode_frame("!!ちUヤ7)█)7ヤ7ち█ち7ヤ66666i*(;☉ == !7 a+X:み█ちUちF*(◆R▥`🐱R▥ oDお2D0].$#'t'8 や7)U)U)c)7)U)Z$0{:(zG0★'`?x<ちFH#ナ▥8T HD ++ == ==6U)こF%-{$59'RT チ, SS SS S%rDYT'`T8'` MGL&るQ*S*T`'8T` }G ==6 た( う&7V>+?ねC6 ト& ;& っ%●)U) ◝=& }CZE✽QUl>웃た#◝<6ね'y ネG NNi$W▒ はE ==66●?(5VしuUク▤} るC_*/]アjz|(z:ててクンU?0C●2=0]イオz=j1イwXA9L#Bg#Bg#Bg#Bg#Bg#Bg#Bg#-フ'",0x4300,4096)motifs_ready=true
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
function z14(name,x,y,flip)
local a=asset[name] local size=z3("1|1;0|100;4|<|2;5|1|1;0|2;5|0|1;0|1",a)
spr(a,x,y,size,size,flip)palt()
end
function z15(data)
local out={}
for row in all(split(data,";",false))do add(out,z4(row))end
return out
end
level=z4("target:100|q14:20|q15:36|q7:0.012|q6:0.36|energy:0.98|width:192|left:8|right:184|q16:16|q17:108|speed:3.2|accel:0.8|jump:0|q4:16|q5:4")
z2("2|level|q8?0|16;0|2;4|*|2`~01a08jump?0|2;0|0.36;4|*|2;~0380a;0|0.05;4|+~03c08;4|sqrt|1")
types=z15("mass:1|value:1|w:6|h:9;mass:2|value:2|w:7|h:11;mass:4|value:3|w:8|h:13")
ports=z15("x:16|y:26|dir:1;x:176|y:36|dir:-1")
pits=z15("x:40|w:24;x:128|w:24")
death_lines={"was destroyed.","was chopped up.","was shredded to bits."}
function z16(h)
return z4("!x:$1|y:$2|w:$3|h:$4",h.x+1,h.y or 113,h.w-2,h.h or 8)
end
function z17()
for h in all(pits)do
if z20(player,z16(h))then z19()return true end
end
return false
end
function z18(b)
for h in all(pits)do
if z3("2|1|x;2|2|x;4|>=|2;5|1|7;~019081|w;4|+|2;2|2|x;2|2~012094|<=|2",b,h)then return h end
end
end
function z19()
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
deposited=100 z29()
elseif stat(6)=="level3" then
z89()
elseif stat(6)=="level2" then
start_lab()music(7,0,7)
end
end
function start_round()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
stage=1 v15=nil
player=z22(80,92)
z5(_ENV,"batteries:e|sparks:e|charge:0|deposited:0|v8:f|p_before:f|v10:f")v14=0
recycler=z4("x:84|y:80|w:24|h:28")
z5(_ENV,"frame:0|next_port:1|cam_x:0|cam_y:0|v23:f")
z34()
drone=z4("!x:$1|y:$2",z3("2|player|x;0|26;4|+|2"),z3("2|player|y;0|18;4|-|2"))
z5(_ENV,"state:splay|v20:n|dialog:n|v0:0|crack_x:44|v24:104|debris:e|smoke:e|fade:0")
v1=nil v2=nil
z5(_ENV,"tutorial:sintro|v16:1|v12:f")
v11=false f_before=stat(28,9)
z56()
z63()
music(0,300,7)
end
function z20(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function z21(n)
return z3("1|1;0|0.5;4|<|2;5|1|1;0|1;5|0|7;~020088~0200f2;5|0|1;0|3",n)
end
function z22(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|q0:t|tread:0|q1:0|q2:0|immune:0",x,y)
end
function z23(direction)
local dir=0
if stat(28,4)then dir-=1 end
if stat(28,7)then dir+=1 end
z2("2|player|vx?~00c0b;0|0;0|0.8;4|-|2;1|1;0|3.2;4|*|2;~02c0c4|-|2~02e09mid|3;4|+|2",dir)
if (z9(44,"v10")and player.q0) z2("2|player|vy?0|0;1|1;4|-|2;2|level|jump;4|*|2",direction)z5(player,"q0:f|q1:0")z8(17)
z2("2|player|q2?0|0;~0100b;0|1;4|-|2;4|max|2")
end
function z24(old_x,was_grounded)
z2("2|player|tread?~00f0e;~00f09x;4|+|2;1|1;4|-|2;0|6;4|%|2",old_x)
if not player.q0 then z2("2|player|q1?~00c0b;0|1;4|+|2")end
if z3("2|player|q0;5|1|2;1|1;4|not|1",was_grounded)then player.q2=5 end
end
function z25(kind,p)
local t=types[kind]
local speed=z3("0|2;0|0.98;4|*|2;2|1|mass;4|/|2;4|sqrt|1",t)
local b=z4("!x:$1|y:$2|w:$3|h:$4|vx:$5|vy:0|value:$6",z3("2|1|x;2|2|w;0|2;4|/|2;4|-|2",p,t),z3("2|1|y;2|2|h;0|2;4|/|2;4|-|2",p,t),t.w,t.h,p.dir*speed,t.value)
add(batteries,b)
return b
end
function z26(b)
for i=1,6 do
add(sparks,z4("!x:$1|y:$2|vx:$3|vy:$4|life:12|c:10",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b),z3("0|2;4|rnd|1;0|1;4|-|2"),z3("0|0;0|2;4|rnd|1;4|-|2")))
end
end
function z27(list,g)
for p in all(list)do
z2("2|1|x?2|1|x;2|1|vx;4|+|2`2|1|y?2|1|y;2|1|vy~0190bvy?2|1|vy;1|2~0180blife?~00908;0|1;4|-|2",p,g)
if p.life<=0 then del(list,p)end
end
end
function z28(b,c)
z3("1|1;1|2;0|-1;1|1;4|+|2;1|3;4|+~0190a2~019094~00a095;4|rectfill|5",b.x,b.y,b.w,b.h,c)
end
function z29()
if (state!="play") return
state="v13" v13=30
end
function z30()
z5(_ENV,"state:saccident|v0:0|sparks:e")player.vx=0
music(-1,1200)
end
function z31()
frame+=1
if (player.q22) z32(player,0.36,1) z34() z17() return
local goal=z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;2|play~01b11-|2")
local old_x=player.x
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;1|1;~01d0b4|-|2;0|2;4|mid|3;4|+|2`~02309v~04c0d1~04808~0210atread~0240atread~0620avx;4|+|2;0|6;4|%~03a0cy~0360ay~0320by;0|0.36;0|2;4|/|2;4|+|2~09a11~0400b~0350a4|+|2",goal,old_x)
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2")then
z2("2|player|y?0|108;~01109h;4|-|2")z5(player,"vy:0|q0:t")
end
z34()
if z3("2|player|x;1|1;4|-|2;4|abs|1;0|1;4|<|2;5|1|1;~02d09q0",goal)then z30()end
end
function z32(b,ay,dt)
z2("2|1|x?2|1|x;2|1|vx;1|2;4|*|2;4|+|2",b,dt)
z33(b,ay,dt)
end
function z33(b,ay,dt)
z2("2|1|y?2|1|y;2|1|vy;1|2;4|*|2;1|3~00e0d~00a080|2;4|/|2;4|+|2;4|+|2`2|1|vy?~04609~03c0c4|+|2",b,dt,ay)
end
function z34()
z2("2|0|cam_x?0|0;2|player|x~00b0aw;0|2;4|/|2;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~05908y?2|0|state;0|accident;4|==|2;5|1|5;~07b0dy;0|70~04e0bn|2;5|0|1;0|0")
end
function z35()
local was_grounded=player.q0 local old_x=player.x
z23(1)
local g=0.36
local dt=1/4
for i=1,4  do
local old_bottom=z3("2|player|y;~00b09h;4|+|2")
z32(player,g,dt)
if z3("2|player|x;0|8;4|<|2")then z5(player,"x:8|vx:0")end
if z3("2|player|x;~00b09w;4|+|2;0|184;4|>|2")then z2("2|player|x?0|184;~01109w;4|-|2`~01109vx?0|0")end
if z3("2|player|y;0|16;4|<|2")then player.y=16  player.vy=z3("0|0;2|player|vy;4|max|2")end
player.q0=false
if z3("2|player|y;~00b09h;4|+|2;0|108;4|>=|2;5|1|3~0240avy;0|0;4|>=|2")then
local gap=z18(player)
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
if z17()then break end
end
z24(old_x,was_grounded)
z34()
end
function _update()
if (stage>=3) z109()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z68()return end
local p_down=stat(28,19)
if z3("2|0|state;0|play;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"tutorial:n|deposited:100|charge:0|dialog:n")
z2("2|player|x?2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;~03509~01b0e-|2`~01b09y?0|108~02c0ah;4|-|2")z5(player,"vy:0|q0:t|q22:n")
z30()z34()p_before=true return
end
p_before=p_down
if (tutorial) z49()return
if state=="dead" then
if btnp(5)then start_round()end
return
end
if drone then z39()end
if state=="v13" then
frame+=1 z35()v13-=1
if (state=="dead") return
if (v13<=0) state="approach"
return
end
if (state=="approach") z31()return
if state=="title" then
frame+=1
if btnp(5)then start_lab()end
return
end
if (state=="accident") z43()return
if (state!="play") return
frame+=1
z35()
if (state=="dead") return
if z3("2|0|frame;0|36;4|%|2;0|1;4|==|2")then
z25(z21(rnd()),ports[next_port])
next_port=3-next_port
end
z103(batteries,false)
if z3("2|0|charge;0|20;4|>=|2;5|1|2;1|1;4|not|1",v11)then
v11=true z5(_ENV,"tutorial:sdelivery|v16:1")
f_before=stat(28,9)player.vx=0
return
end
z27(sparks,0.08)
if z9(9,"v8")then z37()end
z2("2|0|v14?0|0;2|0|v14;0|1;4|-|2;4|max|2")
end
function z36()
return player.q0 and z20(player,recycler)
end
function z37()
if (tutorial or not v12 or state!="play" or not z36()or charge<20 ) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0`2|0|v14?0|30")
z8(16)
if deposited>=100  then z29()end
end
function z38()
z55(recycler,false)
local lit=v14>0
z3("0|6;1|1;4|+|2;0|4;1|2~00e0917~01d0d5~01d0b1|3;4|rectfill|5;0|20~02e0d3~02e11pset|3",recycler.x,recycler.y,z3("1|1;5|1|1;0|7;5|0|1;0|11",lit))
if (lit) z3("0|6;1|1;4|+|2;0|8;1|2~00e0917~01d0b1|3;0|11;4|line|5",recycler.x,recycler.y,z3("2|recycler|y;0|8;4|+|2;2|0|frame;0|3;4|%|2;4|+|2"))
if not tutorial and z36()and state=="play" then
if z3("1|1;5|1|3;2|0|charge;0|20;4|>=|2",v12)then
z3("0|Press F: Deliver;1|1;0|-15;1|2;4|+|2;0|11;4|z51|4",z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;0|32;4|-|2"),recycler.y)
end
local progress="["..deposited.."/"..100 .."]"
z3("1|1;1|2;0|-8;1|3;4|+|2;0|6;4|z51|4",progress,z3("2|recycler|x;~00d0bw;0|2;4|/|2;4|+|2;1|1;4|#|1;0|2;4|*|2;4|-|2",progress),recycler.y)
end
end
function z39()
local side=z3("1|1;5|1|3;0|0;0|10;4|-|2;5|0|3;2|player|w~01c08+|2",v23)
local tx=z3("0|12;2|player|x;1|1;4|+|2;0|192;0|12;4|-|2;4|mid|3",side)
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|150;4|>~01a13270;4|<|2")then
tx=cam_x+64
end
local ty=player.y-15+z3("2|0|frame;0|25;4|/|2;4|sin|1")*3
if state!="accident" then ty=z3("0|26;1|1;0|103;4|mid|3",ty)end
z2("2|drone|x?~00a09;1|1;~00e0a4|-|2;0|0.16;4|*|2;4|+|2`~02308y~03b09y;1|2~03b09y~03b0c2~03b0c",tx,ty)
end
function z40()z13(z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|17;5|0|1;0|18"),z3("2|drone|x;2|0|cam_x;4|-|2;4|flr|1")-9,z3("2|drone|y;2|0|cam_y;4|-|2;4|flr|1")-6)end
function z41(speaker,text,c,portrait)
z3("0|0;0|72;0|127;0|127;0|0;4|rectfill|5;~026151|1;4|rect|5;1|2;0|41;0|78;1|1;4|z51|4",c,speaker)
if (portrait) local w=z3("1|1;0|0;4|==|2;5|1|1;0|16;5|0|1;0|32",portrait) z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;1|2;1|3;1|3;0|4;0|84;0|32;0|32;4|sspr|8~035080",portrait,z3("1|1;0|0;4|==|2;5|~011085|0|1;0|96",portrait),w)
local y=89
for row in all(split(text,"\n",false))do z51(row,41,y,7)y+=7 end
end
function z42(line)
z41("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function z43()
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
z27(smoke,0)
z27(debris,0.12)
if t<270 then
z2("2|player|x?~00b0a;0|0;0|2;4|-|2;2|recycler|x~00d0cw;0|2;4|/|2;4|+|2;~04309~01b0e-~01b0cx;4|-|2;0|2;4|mid|3;4|+|2")
elseif t<450 then
z32(player,-0.018,1)
z2("2|player|q0?0|1;4|not|1`~0180a1?~00c0b;0|1;4|+|2")
end
if z3("1|1;0|270;4|>=|2;5|1|3;1|1;0|450;4|<|2",t)then
for b in all(batteries)do
z32(b,-0.012,1)
if z3("2|1|y;0|0;0|16;4|-|2;4|<|2",b)then del(batteries,b)end
end
end
z34()
z2("2|0|fade?0|0;1|1;0|420;4|-|2;0|6;4|/|2;4|flr|1;0|5;4|mid|3",t)
if (t>=555) z5(_ENV,"batteries:e|sparks:e|debris:e|smoke:e|dialog:n|charge:0|state:stitle")
end
function z44()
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
function z45()
if z3("2|player|q2;0|0;4|>|2")then return "land" end
if (player.q0) return z3("2|player|vx;4|abs|1;0|0.1;4|>|2;5|1|1;0|run;5|0|1;0|idle")
if z3("2|player|q1;0|3;4|<=|2")then return "launch" end
if z3("2|player|vy;0|0;0|0.5;4|-|2;4|<|2")then return "rise" end
if z3("2|player|vy;0|0.5;4|>|2")then return "fall" end
return "apex"
end
function z46()
local pose=z45()
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
local id=(z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32"))[pose]
if (pose=="run") id=2+z3("2|player|tread;4|flr|1")%3*2
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|270;4|>=|2")then
z13(21+flr(z59(v0)*4)%4,z3("2|player|x;4|flr|1")-3,z3("2|player|y;4|flr|1")-3)
return
end
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
local flip=v23 if stage>=3 then flip=player.vx<0 end
z3("1|1;1|2;1|3;0|2;0|2;1|4;1|5;4|spr|7;4|palt|0",id,z3("2|player|x;4|flr|1"),z3("2|player|y;4|flr|1"),flip,z3("2|0|stage;0|1;4|>|2;5|1|3;2|0|gravity;0|0;4|<|2"))
end
function z47(h)
local group=z3("2|1|w;0|24;4|==|2;5|1|1;0|0;5|0|5;~0220860~022104~0220f92~022108;5|0|1;0|12",h)
z13(group+z3("2|0|frame;0|18;4|/|2;2|1|x;0|96;4|/|2;4|+|2;0|1;4|%|2;0|4;4|*|2;4|flr|1",h)+1,h.x,h.y or 113)
end
function z48()
z53(0,144)
for h in all(pits)do z47(h)end
pal(1,z3("2|0|fade;0|0;4|>|2;5|1|1;0|0;5|0|1;0|1"))z38()
for i=1,2 do
local p=ports[i] local phase=z3("2|0|frame;0|1;4|-|2;0|36;4|%|2")
z14(z3("1|1;0|3;1|2;4|-|2;4|==|2;5|1|3;1|3;0|6;4|<|2;5|1|1;0|emitter_fire;5|0~0150didle",i,next_port,phase),z3("2|1|x;1|2;0|1;4|==|2;5|1|1;0|13;5|0|1;0|2;4|-|2",p,i),p.y-8,i==2)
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
if (stage>=3) z110()return
if z3("2|0|state;0|lab;4|==|2;5|0|3;~01d0f_dead~0221eclear;4|==|2")then z69()return end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
if (state=="dead") z3("4|camera|0;0|0;4|cls|1;0|WALL-E;0|52;0|35;0|8;4|z51|4;1|1;1|2;0|54~0190d0|X: Restart;0|44;0|77;0|7~02308",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20)) return
if (state=="title") camera()z62(555)return
if z3("2|0|state;0|accident;4|==|2;5|1|3;2|0|v0;0|450;4|>=|2")then
camera()z62(v0)return
end
local shake=state=="accident" and v0>=90 and v0<115 and(z3("2|0|frame;0|3;4|%|2;0|1;4|-|2"))or 0
if state=="accident" then z58()end
camera(z3("2|0|cam_x;4|flr|1;1|1;4|+|2",shake),flr(cam_y))
z48()
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
for b in all(batteries)do
local a=asset["battery_"..b.value]
local sw=b.w local sh=b.h
sspr(z3("1|1;0|16;4|%|2;0|8;4|*|2",a),z3("1|1;0|16;4|/|2;4|flr|1",a)*8,sw,sh,flr(b.x),flr(b.y),b.w,b.h)
end
palt()
for p in all(sparks)do
z3("1|1;0|-4;1|2;4|+|2~00f083;4|+|2;4|z14|3","spark"..z3("0|0;0|12;2|1|life;4|-|2;0|3;4|/|2;4|flr|1;0|3;4|mid|3",p),p.x,p.y)
end
if state=="accident" then z44()end
z46()
z3("4|camera|0;4|pal|0;0|2;0|133;0|1;4|pal|3;0|3;0|134~0160c")
z40()
draw_charge()
if state=="play" then
if tutorial then z50()end
elseif z3("2|0|state;0|v13;4|==|2;5|0|3;~01d0capproach;4|==|2")then
z42()
elseif state=="accident" then
z60()
end
end
function z49()
if z9(9,"f_before")then
v16+=1
local count=z3("1|1;0|intro;4|==|2;5|1|1;0|6;5|0|1;0|3",tutorial)
if v16>count then
if (tutorial=="delivery") v12=true
tutorial=nil v8=stat(28,9)v10=stat(28,44)
end
end
end
function z50()
local key=z3("2|0|v16;1|1;0|delivery;4|==|2;5|1|1;0|6;5|0|1;0|0;4|+|2",tutorial)
if v15!=key then
decode_frame(tutorial_frames[1],0xc000,3584)
if key!=1 then decode_frame(tutorial_frames[key],0xc000,3584,true)end
v15=key
end
memcpy(z3("0|0x6000;0|72;0|64;4|*|2;4|+|2"),0xc000,3584)
end
function z51(text,x,y,c)
if (not ui_font_ready) decode_frame("!!>#>#3'''' && %% !! &&5*#*#*(*/.#.B.#)2#--./)#:#3#)2:#オ#*#$#./: xD4#t#(#| x+%#%#n#(2<0⧗2.-m#)#*#.1$#◝,#(#K#お*#n エ+(#(#N か+4 セ+_*-ム/)#>#)#$ I7i$Bエ めD#>#>i:0q*-q<M1&#1.#gC5]+#q*9230ト#S#o#S ッ+ '&%#(#め#`#ひ ID [& v=(?t, v&%#i,$_U/す#: |&/32C0X:B1*#1.01=B9#:#?は< I=F.#{:B1>-; わC?チ&( 4+ I=_:Bq,0… ^C わ= /,#V◝,, ◝8=れV▤+ は,i:-X<#9iE0◝:2E0z&Bロ#$#)#>2.#X=-gけM]:--#i$0ム xs82I#r,0]$0q)-1あ-か2G-XeB;#%#コ#% 5Cむ♥|+Vテ&ウ#(#c>#t#(#ネ?✽+82!MrG/フ1(/ニi./^#4#と ◝O+?ノ&/#(?つD1:#^#Z3jˇ/♥b,(#n#✽#0#4#n#% と+ い&_:#-#(#と#@2[(ソ @D#く◝+, %&L*#◝D#$ ん%?>7 (&@2S/]CBv#と 8D %%#* %D웃$#q>#す (D へ&VH=♥ョ&(?#+?ニ& る&(#LH#q:#ほ#0#8#FとWX$91$91$91$91$91$91$91$91$91$$&#",0x5600,0x800)ui_font_ready=true
print("\014"..text.."\015",x,y,c)
end
function z52(x,y)z13(19,x-12,y-2)end
function z53(page,height)
z3("0|0;4|cls|1;0|0;0|1;4|not|1;4|palt|2")
map(page*24,0,0,0,24,z3("1|1;0|8;4|/|2;4|ceil|1",height))
if cam_y<0 then
for y=-432,-144,144 do map(0,0,0,y,24,18)end
end
palt()
end
function z54(b,moving)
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
function z55(p,inverted)
z3("0|0;0|1;4|not|1;4|palt|2;0|0;0|96;0|24;0|28;1|1;1|2~0120b~03a0c1|3;4|sspr|10~048080",p.x,p.y,inverted)
end
title_frames={"! '''' && %% NNM< HH [[ [みX*✽_$(u#そな⌂7>#ャ7.7な;に ゅ,]:(せ#ソ !,1$-◝5#ぬ#❎D❎7❎に&5トJDオ=JCん#J=m7❎に,5◝IJ=❎=JC◝7#5)5⧗J)5せJカ#;+5カ5⧗J◝I5⧗m3 %<OMヌ%▤<h<0ぬ<lO#き%▤O#▤O'のき<h<@ル<lOの#▤OきO'h0p<h1*-ほテR !D#h◝4'#b0b<b◝6h<(h<bイち#o)2*(^>◝* け,pObO8h<%l<bO%A0KA2)0dト>Jャ)C5ナJ.5カ.5ン5カえJ$5◝A5ッm<そ$<Jッm.5v.J◝9J☉m#5◝A5ナm=そ*<JッJv たDpA+<bO#)▤<ヌ%▤O'#き<#ルO%h<hO#KAo<pOAき<ヌ%ルO'#▤ケ▤O%ルケK)b<p<)#▤ケ#の た&ぬもb◝4(ルO#Ao◝%A%ぬも#き<b◝4'%ぬケ%p◝6(ぬO#)pイAO%ぬケ@◝%h<p]&B-bO5せケ)?★+▤4イh<bO'-▤(b<^せ<A#b<#A<4▤^h<b<';h#l%h#ふ(p#pO)%oちK<b#h#l(b#ふ<h#ふ'#p%<l%p%ふ@K%pケヨ+%o<pF*9G◝-J る,#+O#ぬ#せO%+#hO(p#?◝'& o+l#o#せ<p#せOMbO#のhO(lO@せ<oObO%のb♥め&bO+%のpO(hL:#🐱7❎ @,#も+(ゆも0◝%4ナ%も@ゆも%ナ#<'◝0+0ゆ◝00イ/ナ%も0ゆ◝0%ナ%<'#K'くM='/Orゅ/]ネ-ソ#◝^ C,웃もM◝[]*/ャ77+ +,'L#Bq#-1$$2$91$91$91$91$91$91#5な😐😐😐 && (%ら@ら_#-1$$2*${>w>#c*#4*█$#f#(#█>#(#あ#ア*(#c**み#f#ょ#イ つみ%./S#.#ゆ◝L2>[(.#ア.メ,HGメあ*#*Gら#◝VG %=ア.サGHサ<TPら+サ.◝X+あHG◝`+ む+メアGら#e+L>#;;m;カ%∧G%;◝);f5ひオdYHd5ハオ;(.⌂*.;#☉;▒J セ,Y3T$ら#.#$F>B;;#4* ▒,セ#.#あ@のl@L:-セ は&?x&Oゃ3T2A#].ュ◝&%b'/b%, ノ!P3z.◝:,%+''#+%,02.-T%▒%◝% や(…5 チOサ や%Y.T2.5'df5ハ❎4…2./vあ%ヘ4◝)%あ#. ◝+Hゃ.?l%,#E2.-;#m#5 /7$HVS,58X3Pし%QA$Y#Q3SSY!d▒Wユ]e(- (&?キsTZ!$(+#El%F!$($?ョ++E%n%E !C ☉@K%.l,(>#2@wF3#Jf$uWd$Qけ5X)W◝GH/Hと%くは+2:/9さm; ふ7ふサSGあn#e(+(en [+♥ヌ%P3$3Y31ヤM-K)K%.oいリK)ふ,+L3(◝*(E+E(n. ン,;m ウD,+L35^Hとく5&$5R5#5$450G05$f2<-w;▒W$f(JY4*/#4G⧗$◆)Q</B%lくロ<%ˇ?◝,&>#Il>VaIe.#,%.a+a.%, 8&8K(?◝U}Va+/p#_3w; ラD✽+Z3Mマな#4*m#ufV◝(}ょ#4$4#J$43;♥ヒE t&#.▒+▒ %+ t&b(~2)Pね#5f$f◝#$423wˇ#,F3BqE#]3B;▒*Q3B9%ナ%ヲ `s/E#.#.#~(EF)W;#さ[> ュD t+~2)/◝Pカ. tHˇ8~(.*$~ ニIn ◝$CnFつMテに l,$*.HJ*.Hよ>%あK)/.#E%*#E !& ひ%シ%)%シ ☉H#Z|0q)★う◝*#S#Q)$/2C9w*42)WY%◝I ふU/ˇ#*$#EV◝NE4?トA ろ%Q&P◝1 へ%#シK)h-*G%.Kく-+.2░$Rd5☉◆ホ>; ウ, &&Q$#◆;ホd5yXO--$;$Qれ0zらjgれ5レホ#;m ひO,+リK)セ-e(. ト,く◝'♪よコ& き!G<L<MB?◝8=セ/ˇ5F♪5カ;▒/2ユ-Xや/★?ルみ?か= ふ+VむIセ,#.-◝LF&PQしji&うg$$2&Jニ#4#テR uG◝>さO わょ#HQGJa;5f◝ 0D%.◝ ✽+ わラモつS ろネSGg&W@웃❎か2&エ5&X$P7 ひEz3(ツ hDあ1き0JSGシX#5d#◆f#◆f はE2*({◜W##4.4. && %% (( =D+#eゃ#f#Y,+,#,HY#ゃ;あS#Y%,#ア#ア#,%L:0d#4#;▒ +, ノ,v:?u&;f +,# ラ&#eˇ#ユ#~L&(す#◝K1&(す'0~#~e%~,(~ ✽D l,#E,F#5;$]IJ:>(.(:(#4.(.(.(#4:(*█>* n7✽L:M]>(B ID ネ= II (} ◝7%#p%pF#-1$$2**2$9fmd:d: && %% (( IsLNjF$$7み(c[(c[ ==(c█n (Oa'(.F#-1$$2$#^#(744#f == !! !H(#イ#F$/X$$2**2*$`#.B$# |= HH [[ [e(#▒#…5;G [< !! @@ @~(#▒&u [7 HH [[ [A ウウ }♪%ゆゆゆもF:w◝9#A }<4$/<'''(<Z*Pヨ#(#さ#! }<0$웃>(◝- [E-*#.@$]$M◝-#!#◝-#8#◝&$R$8$R*8*8$R#8#8*え#ヲ bE;*#.%GX$Mカ$e とD%)4)L.-]$-m# 8D |+4<2.Jh#(#4#| }<#$^<0); 8░A0< 4Ig3M9r$BwgC[_.P<#Lb/ョQ♪#zK#j#R* ラDA?◝+&z>(⌂Qア-9LみMワク⧗<HVき& !Cクん!S","! '''' && %% !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !!B+ %=@<';+BA0k0k0)#2$$)-)/k0k1:5◝C#t a, &&)#)4)/)Q>(r*0◝;#ャ#&4◝)ょ#t$y ひD む+L&0マR)4トc##◝M は7 ロ= ✽&8 へ|;+q%#r&#ホ* &&ひ?[7-<?l% %% !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! %%B"}
tutorial_frames={"! ねねねね &&&'''''''v!😐😐😐😐😐😐😐◝9F*PZ$YL*Pヨ$を:23-◝B !,&#&%!4!%& nK#&/&L:/q*m$9#- さsx#&@&%&@F.#🐱7cc7777+$★#c<# !s#と'Q$jQ:P1$91:$◝.#8#웃*#m (E%)F*B{>J*8#8# && oG#ヘ8ヘ2.5^$`$ ░G%y(め%yF&5カ`#R /D웃:0^&スf まE03@&ヒ!@3_*Wユ#W=9#し SE/3#◝8#3?にN8◝;i$JRフ*て$ S♪(N)NL*Wま SS S♪-&@n@&웃*Y◝' KA;ソ1$Jh&リ K!Q$J94す }AVまb4と2:✽q◝!9L#Mそ2サ/X$YL*✽Z*✽こ77C*と$l#し K73@343#3%3%3#3#n_*MTシ }, a+( は(#NL*Jせ ゅ,F.-マ ヒ7''vよaH","! '''' && %% !! !! !! !! !! !! !! !! !! !!''Bk#)()/k%) (=;k()#)/)_*#っ#`#え#8#`*8$` xEA#L>B]*#◝Y#R$R$R#8#☉ ;s == !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! NNB","!!'''' && %% !! !! !! !! !! !! !! !! !! !!'';)'()()5A5) }&v)5);k-)#)%A/)%)Q$0;R#8 り,;);)#)4)L$#^#ハ$ =,Z$-q#-1>5タ$8$ ひ, b%i:/😐 hD bCM)%A( ⧗&A%)4A%)웃#--)%)(F%5]#-1$$2#-す#t#お:#お$ t,'?K&F=5u☉*R#t#R$え2%-j◝& ◝',r$/]<0z:M58 つ< ラ+ I%Q:#ツ77=*8* れ♪F#B]*01+-g*BgD#X:Y$$?ウ,/?5+ !&#?t+ b+?0& CC ++ l&8);)B)()-L>(ほ*8#え$8* ラ,@A%)@)()%)(A( ヒ+;)F%#マ2SB9R#` !,AF</q3#1>-z$B★ ◝+, @=Vわ& I=#A%?C=VきH%FKPs オ, ほ+_>-r#5X$PZ$91$91$91$91$91$91$91$91$91$91$91$P0#","!!'''' && %% !! !! !! !! !! !! !! !! !! !! IIM)#k NC4)(F$/◜*8#8# K70A%)#)%)L*YU),◝3,i$0B◝24◝3#◝24 K7Ek~3^3EA_*Y@84 nD %+ ゅ| nK 4o o%L*W_<j◝)#◝3#◝22$5zHYL#Bg$Wれ @C43😐 `%43~A.k.kEA2DPˇ#W4`4848 &&4`4☉4しVた<v3EL.5;4`fえ4◝1#VN,#AF~(ヲ#て やD と% つCVふI%3EA ミ= き= ✽C ろ+ へC😐y30A(F*Br*-❎#∧)?◝77QAwF#Bg$91$91$91$91$91$91$9を73#","! '''' && %% !! !! !! !! !! !! !! !! !! !!''-A'%A%A5)/)%) [+#)0)#)%A%)()L#--A#k0k#)@)(F>/ヲ$ る,#)L.#;`#R |D@ エ&F$-q#BX.0す$R$ 4AAF>Br3#X:#J 5D チ& ;+(A?K& &&4F>0d#R$` めD && %% ++-)8)()5 ◝O+z35'$y#え$8*8* …,42)/テ$웃e/gC5g$B1GMz*#❎ %< さ+8?o+(k ;&#) わ+?lC%A@ テ+0A(?mC#)i,0r70gみM5$` ゅD && %% !! &&5N HCv.2$0◜#Q*9D#▒;Q$/ヌ#u5]$W(58 KK KE bE tsq+$り$ り7 CC !! !! !! !! !! !! !! ==B","!!'''' && %% !! !! !! !! !! !! !! !! !! !!'';)''/) N+/)5);A()%)#)%)L*Je#8#ひ*8#8# && =,F:/き$8$R$`#y コA#F:/ツ# a,#)/ や+()(F3-{:Bg$Wi$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$91$9わ#","! '''' && %% !! !! !! !! !! !! !! !! !! !!''-A/)/)%)'(A%A;)/)(k'''5)4)4k#)@)%A/A%)();)()#)#)0)''';A0k4)%AF*/u☉#8# むD (=A(A'''vA()42*(r#Bへ* む, x& わ& &&# ⧗&v ロ& a&F*(d =D 5+F$-… xs% h&' && %% !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! ++#","! '''' && %% !! !! !! !! !! !! !! !! !! !!'';)4)^)%)')X#B⌂773*`#y#y*8#え#R$y*R !7 け&%)#)4A2#B;R$웃$B-*y# %, (% ゅ&#k()#A%Ai:0^ @D ゅH [+ ほ+L:0⧗2+#w ん<A%)i*#{>-1#-1$$2#-へ#お#お*#t#`2<(ぬ$8#え$R$R$☉$`$y$8*R$웃H(X=(B`2I/B`2+(17/B8#☉$` !D%2$#r*-13#1.#B?き,F.Br!/j* さY?h= (=0 ◝+C( ^&?tC /%% や+ && %% !! NN4. HCM.D/D oH1$PZ$P@ミ 0G;.DG◝?Y aIG♪_$Jさ%マ KK KER3 !C0. ⧗%v.#♪#♪#F=J♪ る7 CC !! !! !! !! !! CC(","! '''' && %% !! !! !! !! !! !! !! !! !! !!'';)'4k4)^)0A() S&^)#k%A%A0)/k%)8)%)()4)2$#dお77C#☉$R$y$t#R#8#y$8 コ< |+ !&# セ&B)F*(ミ#`#☉2&-5#☉2:59 [, れ+A% ▒=#L./u$y#ハ$R#t$웃7/1+#★$ ⧗D?[& CC ==27(]#B1EBワ*$8*☉*8#え#t$웃A(-*y#R2E(を,2s0に# 5,#?◝,+ %& チ&?*+2=#ト* めD?n+8)%)%L>✽_3B9?テ7A0Fs0]$01.$$ ゅD && %% !! II8… HC43y2$Wゃ▒` KA)Z$JRえ いゃ K! ほN8 NH ン% CC !! !! !! !! !! !! !! %%5"}
function z56()end
function z57(cx,cy,scale,angle,c,shout)
local turn=z3("1|1;0|4;4|*|2;4|flr|1",angle)%4
local id=z3("1|1;5|1|1;0|27;5|0|1;0|25;1|2;0|2;4|%|2;4|+|2",shout,turn)
local ox=turn%2==0 and(z3("1|1;0|0;4|==|2;5|1|1;0|20;5|0|1;0|23",turn))or 3
local oy=turn%2==0 and 3 or(z3("1|1;0|1;4|==|2;5|1|1;0|23;5|0|1;0|20",turn))
pal(7,c)z13(id,cx-ox*scale,cy-oy*scale,scale,turn>=2)pal(7,7)
end
function z58()
local f=fade
if (f<=0) return
z3("0|5;1|1;4|pal|2;0|13;1|2~0110b6;1|3~0210c;0|0~0100b2~0100f4;1|4~0100b3~0200f9;1|5~0500c0;1|6~0110b7;1|7~01008",z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|2;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|3;4|>=|2;5|1|1;0|0;5|0|1;0|5",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|1",f),z3("1|1;0|4;4|>=|2;5|1|1;0|0;5|0|1;0|4",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|9",f),z3("1|1;0|5;4|>=|2;5|1|1;0|0;5|0|1;0|6",f))
end
function z59(t)
local u=z3("0|0;1|1;0|270;4|-|2;4|max|2",t)
if u<60 then return z3("0|0.5;1|1;0|60;4|/|2;4|*|2",u)end
if (u<120) return 0.5
return z3("0|0.5;0|0.5;0|1;1|1;0|120;4|-|2;0|60;4|/|2;4|min|2;4|*|2;4|+|2",u)
end
function z60()
local t=v0
if t<270 then
local line=z3("1|1;0|90;4|/|2;4|flr|1",t)+1
z42(line)
if line==3 then z57(62,100,0.7,0,8,true)end
else
local u=t-270 local blend=z3("0|1;1|1;0|30;4|/|2;4|min|2",u)
local wx=z3("1|1;5|0|3;2|player|x;0|8;4|+|2;0|1;1|2;4|-|2;4|*|2~029161~01f094|+|2",v1,blend)
local wy=z3("1|1;5|0|3;2|player|y;0|25;4|-|2;0|1;1|2;4|-|2;4|*|2~02a171~020094|+|2",v2,blend)
local c=u<10 and 8 or(z3("1|1;0|20;4|<|2;5|1|1;0|9;5|0|1;0|10",u))
z57(wx-cam_x,wy-cam_y,z3("0|0.7;0|0.3;1|1;4|*|2;4|+|2",blend),z59(t),c,true)
end
end
function z61(t)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local settle=z3("0|1;1|1;0|20;4|/|2;4|min|2",dt)
local left=z3("0|1;0|0;1|1;0|20;4|-|2;0|45;4|/|2;4|max|2;4|min|2",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*left,sy+(66-sy)*settle,left
end
function z62(t)
if (t>=515) memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000) return
cls(0)
local dt=z3("0|0;1|1;0|450;4|-|2;4|max|2",t)
local angle=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local scale=1+z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)*1.65
local blend=z3("0|1;1|1;0|65;4|/|2;4|min|2",dt)
local cy=z3("1|1;5|0|1;0|45;0|1;1|2;4|-|2;4|*|2;0|26;1~00f094|+|2",v4,blend)
local cx=z3("1|1;5|0|1;0|64;0|1;1|2;4|-|2;4|*|2;0|64;1~00f094|+|2",v3,blend)
if dt<65 then
z57(cx,cy,scale,angle,10,false)
local rx,ry=z61(t)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;1|1;1|2;0|2;0|2;4|spr|5~025080",rx,ry)
else
memcpy(0x6000,z3("1|1;0|545;4|>=|2;5|1|1;0|0xa000;5|0|1;0|0x8000",t),0x2000)
end
end
function z63()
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
lab=z4("width:192|target:100|q14:20|seconds:180|q15:18|lift_travel:28|q11:32|q12:40")
function start_lab()
if (third_resources_ready) reload(0,0,0x3000)third_resources_ready=nil
z64()
z5(_ENV,"state:slab|tutorial:n|stage:2|frame:0|lab_time:0|gravity:1|has_device:f|v7:0|v9:f|v10:f|v8:f")p_before=stat(28,19)
z5(_ENV,"charge:0|deposited:0|batteries:e|sparks:e|next_port:1|v20:n")
player=z22(80,lab.platforms[1].y-16)
lab.lift=z4("x:150|y:98|w:32|h:4")
lab.pits=z15("x:10|y:217|w:60;x:122|y:217|w:60;x:50|y:0|w:92|h:8")
z5(_ENV,"v23:f|dialog:n|dialog_queue:e|drone:n")
lab_camera()
v18=1 v8=stat(28,9)z70()
end
function z64()
platform_gap=28 z5(lab,"height:225|lift_top:92|lift_bottom:120|q9:64|q10:132")
lab.platforms=z15("x:70|y:204|w:52|h:4;x:10|y:176|w:40|h:4;x:64|y:148|w:32|h:4;x:96|y:64|w:40|h:4;x:10|y:0|w:40|h:8;x:58|y:92|w:40|h:4;x:10|y:120|w:40|h:4;x:142|y:0|w:40|h:8")
lab.walls=z15("x:0|y:0|w:8|h:225;x:184|y:0|w:8|h:225")
lab.ports=z15("x:14|y:204|dir:1;x:178|y:204|dir:-1")
lab.device=z4("x:94|y:35|w:8|h:10")
lab.pod=z4("x:10|y:8|w:24|h:28")
end
function lab_camera()
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|192;0|128;4|-|2;4|mid|3`~04808y~0480ey~0480d72;4|-|2;2|lab|height~04f14")
end
function z65()
local out={}
for b in all(lab.walls)do add(out,b)end
for b in all(lab.platforms)do add(out,b)end
add(out,lab.lift)
return out
end
function lab_transport()
for m in all({lab.platforms[3]})do
local old=m.x local rider=player.q0 and z20(player,m)
local right=lab.lift.x-32
z2("2|1|x?0|64;1|2;0|64;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09flr~01e08",m,right)
if rider then z2("2|player|x?~00b0a;2|1|x;1|2;4|-|2;4|+|2",m,old)end
end
local l=lab.lift local q3=l.y z2("2|1|q3?1|2`2|1|y?2|lab|q9;2|lab|q10~00a089;4|-|2;0|1;2|0|frame;0|360;4|/|2;4|sin|1;4|+|2;4|*|2;0|2~01e09+|2",l,q3)
if player.q0 and z20(player,z4("!x:$1|y:$2|w:$3|h:$4",l.x,q3,l.w,l.h))then
z2("2|player|y?~00b0a;2|1|y;1|2;4|-|2;4|+|2`~02109vy?0|0",l,q3)
end
end
function lab_fail(reason)
state="lab_dead" v22=reason
v20=death_lines[z3("0|3;4|rnd|1;4|flr|1")+1] z8(21)
end
function lab_move()
z96(z65(),false)
if z3("2|player|vx;4|abs|1;0|0.1;4|>|2")then v23=player.vx<0 end
lab_camera()
for h in all(lab.pits)do
if z20(player,z16(h))then lab_fail("was shredded")return end
end
if z3("2|player|y;~00b09h;4|+|2;2|lab|height;4|>=|2")then lab_fail("fell out of the lab")end
if z3("2|player|y;0|0;4|<=|2")then lab_fail("fell into the upper abyss")end
end
function z66(kind,side)
z8(z3("1|1;0|1;4|==|2;5|1|1;0|19;5|0|1;0|22",side))return z25(kind,lab.ports[side])
end
function z67()
if gravity>=0 or not player.q0 or not z20(player,lab.pod)then return end
if (charge==0) return
z2("2|0|deposited?0|100;~0140d;2|0|charge;4|+|2;4|min|2`~0190a?0|0")
z8(23)
if (deposited>=100 ) state="lab_clear"
end
function z68()
local p_down=stat(28,19)
if z3("2|0|state;0|lab;4|==|2;5|1|1;1|1;5|1|2;1|2;4|not|1",p_down,p_before)then
z5(_ENV,"v18:n|deposited:100|charge:0|state:slab_clear")
z8(23)p_before=true return
end
p_before=p_down
if (v18) z71()return
if state=="lab_dead" then
if btnp(5)then start_lab()end return
elseif state=="lab_clear" then
if btnp(5)then z89()end return
end
z2("2|0|lab_time?~00d0c;0|1;4|+|2`2|0|frame?~00a09~01e0fv7?0|0;2|0|v7;0|1;4|-|2;4|max|2")
lab_transport()
if z9(26,"v9")then z95()end
lab_move()
if (state!="lab") return
if not has_device and z20(player,lab.device)then
has_device=true z8(20)
end
if z3("2|0|frame;0|18;4|%|2;0|1;4|==|2")then
z66(z21(rnd()),next_port)next_port=3-next_port
end
z103(batteries,false)
z27(sparks,0)
if z9(9,"v8")then z67()end
if z3("2|0|state;0|lab;4|==|2;5|1|5;2|0|lab_time;0|180;0|30;4|*|2;4|>=|2")then lab_fail("time expired")end
end
function z69()
camera()pal()
if state=="lab_dead" then
z3("0|0;4|cls|1;0|WALL-E;0|52;0|30;0|8;4|z51|4;1|1;1|2;0|49~0190f3;1|4;0|63;0|6;4|print|4;0|x: restart;0|40;0|83;0|7~0250a",v20,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v20),v22,z3("0|64;1|1;4|#|1;0|2;4|*|2;4|-|2",v22))return
elseif state=="lab_clear" then
z3("0|0;4|cls|1;0|lab charged;0|42;0|45;0|10;4|print|4;1|1;0|50;0|60;0|11~01d0b0|x: continue~0440880;0|7~0260a",deposited.."/"..100)return
end
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160d1|1;1|2;4|camera|2",flr(cam_x),flr(cam_y))z53(1,lab.height)
z13(20,75,17)
z52(86,104)z52(160,11)
z3("0|50;0|0;0|141;0|7;0|0;4|rectfill|5")
for i,b in ipairs(lab.platforms)do z54(b,i==3)end
z54(lab.lift,true)
for h in all(lab.pits)do z47(h)end
if (not has_device) local d=lab.device z3("0|0;0|1;4|not|1;4|palt|2;0|120;0|48;0|8;0|10;1|1;1|2~0110a4|sspr|8~037080",d.x,d.y)
local pod=lab.pod
z55(pod,true)
if z20(player,pod)then z3("0|f: unload;1|1;0|12;1|2;4|+|2;0|11;4|print|4",pod.x,pod.y)end
if z20(player,lab.device)then z3("0|w: reverse;0|-12;1|1;4|+|2;0|-8;1|2~00f097;4|print|4",lab.device.x,lab.device.y)end
z3("1|1;1|2;0|4;1|3;4|+|2;1|4;4|+|2;0|10;4|print|4",deposited.."/"..100,pod.x,pod.y,pod.h)
for side=1,2 do local port=lab.ports[side]
z3("0|emitter_idle;1|1;0|-8;1|2;4|+|2;1|3;4|z14|4",z3("2|1|x;1|2;0|1;4|==|2;5|1|1;0|13;5|0|1;0|2;4|-|2",port,side),port.y,side==2)
end
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
for b in all(batteries)do
z3("1|1;0|56;1|2;1|3;1|4;1|5~010094|sspr|8",z3("2|1|value;0|1;4|-|2;0|8;4|*|2",b),b.w,b.h,b.x,b.y)
end
palt()
for p in all(sparks)do pset(p.x,p.y,p.c)end
z46()camera()draw_charge()
local seconds=z3("0|0;0|180;2|0|lab_time;0|30;4|/|2;4|-|2;4|ceil|1;4|max|2")
print(seconds.."s",98,3,z3("1|1;0|10;4|<=|2;5|1|1;0|8;5|0|1;0|7",seconds))
if v18 then z72()end
end
lab_pages=z12("WALLE|Gravity sensor error!\nWhere am I?|10|0|0;Eva|Your sensor is fine.\nThe blast scrambled\nthe lab force field.|12|0|64;WALLE|How do I get back\nto work?|10|0|0;Eva|Forget scrap work.\nYou can escape this\njunkyard. Go find...|12|0|64;Eva|He is coming! Listen\non radio port 42.\nI sent you the key.|12|0|64;SIGNAL|[Radio static]|6|3|64;Dr.Red|The lab is a mess!\nFind the gravity\nsensor. W reverses\ngravity once found.|8|1|96;Dr.Red|Then restore power.\nCollect batteries,\nreturn here upside\ndown and press F.|8|2|96;SIGNAL|[Radio static]|6|3|64")
function z70()
v17=0
if lab_pages[v18][4]==3 then sfx(4,3)end
end
function z71()
v17+=1
local f=stat(28,9)local radio=lab_pages[v18][4]==3
if z3("1|1;5|1|3;2|0|v17;0|45;4|>=|2;5|0|7;1|1;4|not|1;5|1|1;1|2;5|1|2;1|3~01c08",radio,f,v8)then
v18+=1
if v18>#lab_pages then
v18=nil v10=stat(28,44)v9=stat(28,26)
else z70()end
end
v8=f
end
function z72()
local p=lab_pages[v18]
z41(p[1],p[2],p[3],p[4]!=3 and p[5])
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
if p[4]!=3 then z3("0|F: Next;0|96;0|121;0|6;4|z51|4")end
end
function z73(speaker,text,c,portrait)
if (not warehouse_portraits) decode_frame("! 66''😐😐6666^3ヨ3^.'v.66ツeきeU-3◝F3-.#と'Q*PN#∧8ウ る<●yeveU43ムA3Q*P⧗#∧え8し [s%K4K%eU@3ヨ;ヨ3_*ュH#てお:8う た~A'N%F:Sf#Wお*$4$8W#4,ハ,8 p,@ˇ?い&%3)0░8░0)3%.%y(め%yF:J◝D#か8◝H#か8レ ✽<#ろ 0+⌂@I%r:B⧗◝H> いD03@&ヒ!@3_:J])Wす#W=9#し#VS& つDA@░8░_H0…#/=-#i~-^I%r!5◆?ろ,8◝;iG/ヘもな?キG8!@n@F*jFみ9)$★$/Rう @<IGいK%ˇ@ら_o#ム$★> コY♥|= いe:もJ◝#メ#シ8シ#は#フ*て#ス たE4)N#3ヘ3#N)4.-g:(◝F たU;ソ1*wR#◝28W た,5ろ;.66U@ˇ%◝]% aOQ:Yか#◝18う aDE&Q:/マょ:ょヤ:f$ pe♥ソ+ いHB3ち3g*-ME%E%ユ4ˇ@Uv3A3r*mU7#c.31つ-9T.f,😐f [D せD (Gクu&",0xc000,2048)warehouse_portraits=true
z3("0|0;0|72;0|127;0|127;0|0;4|rectfill|5;~026151|1;4|rect|5;1|2;0|41;0|78;1|1;4|z51|4",c,speaker)
poke(0x5f54,0xc0)z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018121|1;0|0;0|32;0|32;0|4;0|84~0130b4|sspr|8~037080",portrait)poke(0x5f54,0)
local y=89
for row in all(split(text,"\n",false))do z51(row,41,y,7)y+=7 end
end
warehouse_pages=z12("Dr.Red|Damn it, WALLE!\nYou wrecked my lab!|8|64|0;Dr.Red|Drones! Bomb that\nscrap heap!|8|64|1;Dr.Red|Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.|8|64|1;Eva|WALLE! Batteries\nincoming!|12|32|2;Eva|Charge the bay at\nthe top right to\nopen the warehouse\ndoor!|12|32|3;Eva|Don't worry about me.\nTake the gravity\ndevice. Get out!|12|32|0;WALLE|We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.|10|0|0;Dr.Red|You came back?\nMeet me in the lab!|8|64|0")
function z74(first,last)
dialog=warehouse_pages v19=first dialog_last=last f_before=stat(28,9)
end
function z75(edge)
if (not dialog) return false
if edge then
v19+=1
if z3("2|0|v19;1|1;5|0|2;1|2;4|#|1;4|>|2",dialog_last,dialog)then
dialog=nil dialog_last=nil
if (state=="capture") state="choice" choice_ready=false
if state=="summon" then z76()end
end
end
return true
end
function z76()
if start_lab then start_lab()z5(_ENV,"v18:n|stage:5")end
state="boss_entry"
end
function z77()
if z3("2|0|stage;0|3;4|!=|2;5|0|3;2|0|state;0|play;4|!=|2")then return end
state="capture" scene_age=0 z5(_ENV,"dialog:n|radio:n|bombs:e|batteries:e")
del(platforms,exit_floor)gate=nil z92()
z85(z4("x:228|y:48|w:24|h:4"))
if not eva then eva=z4("x:206|y:52|w:10|h:6|dir:1")end
music(-1,300)
end
function z78()
scene_age+=1
if z3("2|0|state;0|capture;4|==|2;5|1|2;1|1;4|not|1",dialog)then
z2("2|eva|x?2|eva|x;0|0;0|2;4|-|2;0|224;~01c08~01409;4|mid|3;4|+|2`2|eva|y?2|eva|y;0|0;0|1~0300962;~01b08~013081~0430e")
z5(_ENV,"cam_x:128|cam_y:0")
if scene_age>=90 then z74(6,6)end
elseif state=="choice" then
local a=stat(28,4)local d=stat(28,7)
if (not a and not d) choice_ready=true
if choice_ready and(a or d)then
choice_ready=false
if a then state="normal_end" music(-1,300)
else
checkpoint=z4("!x:$1|y:$2|charge:$3|gravity:$4",player.x,player.y,charge,gravity)
z80(false)
end
end
elseif z3("2|0|state;0|summon;4|==|2;5|1|3;1|1;0|60;4|==|2",scene_age)then z74(8,8)end
end
function z79()
if dialog then
local page=dialog[v19]
if type(page)=="string" then
z3("0|0;0|72;0|127;0|127;0|0;4|rectfill|5;1|1;0|4;0|90;0|7;4|print|4",page)
else
z73(page[1],page[2],page[3],page[4])
if page[5]==1 then
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~0181464;0|96;0|18;0|12;0|86;0|42;0|36;0|24;4|sspr|8;0|112~032086;0|9~0130958~01309~02f094|palt|0")
elseif page[5]==2 then z3("0|112;0|100;0|48;4|spr|3")
elseif page[5]==3 and gate then
z3("0|top right bay;0|65;0|40;0|11;4|print|4;0|20 / trip   200 total;0|30;0|52;0|7~0300a")
end
end
z3("0|f: next;0|96;0|121;0|6;4|print|4")
elseif state=="choice" then
z73("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
elseif state=="normal_end" then
z3("4|camera|0;0|0;4|cls|1;0|normal end;0|44;0|55;0|7;4|print|4;0|the truth leaves the warehouse;0|7;0|69;0|6~0380a")
elseif state=="boss_entry" then
camera()cls(0)
if z69 then z69()camera()else
palt(0,false)map(32,0,-32,-96,24,29)palt()
z54(z4("x:38|y:108|w:52|h:4"),false)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;0|56;0|92;0|2;0|2;4|spr|5~027080")
end
z3("0|96;0|0;0|127;0|9;0|0;4|rectfill|5;0|0;0|35~0240984~02514gravity lab;0|42;0|45;0|10;4|print|4;0|dr.red awaits;0|40;0|61;0|8~0280dboss encounter pending;0|22;0|78;0|6~0310a")
end
end
function z80(retry)
local entry=checkpoint
z89()
stage=4 third.target=100 z5(_ENV,"eva:n|dialog:n|radio:n")
charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
z5(player,"vx:0|vy:0|q0:f|ride:n")
gate=z4("x:5|y:8|w:18|h:20")del(platforms,exit_floor)
add(platforms,z4("x:4|y:0|w:20|h:4|q19:t"))
walls[3].y=184 walls[3].h=8 walls[3].w=256 del(walls,walls[4])
slots={z4("age:0|next:60"),z4("age:0|next:90"),z4("age:0|next:150"),z4("age:0|next:120")}
for i=1,4 do slots[i].craft=z91(i)end
z90(slots[1].craft,movers[3].clock)
structures[2].h=22
add(structures,z4("x:76|y:168|w:4|h:16"))
break_walls={structures[3],structures[2],structures[#structures]}
opened=false fog={}scene_age=0 z92()z82()
if not retry then z74(7,7)end
z2("2|0|cam_x?0|0;2|player|x;0|56;4|-|2;0|128;4|mid|3;4|flr|1`~03a08y~03a0ey~03a0e64~03910")
end
function z81(i)
if i==3 then return z4("!x:7|y:4|w:12|h:6|axis:$1|lo:4|hi:166|dir:1|speed:0.3|vertical_fire:t","y")end
return z4("!x:104|y:94|w:12|h:6|axis:$1|lo:96|hi:204|dir:1|speed:0.45","x")
end
function z82()
if z3("1|1;4|not|1;5|1|3;2|player|x;0|152;4|<=|2~01e10y;0|168;4|>=|2",opened)then
opened=true
for wall in all(break_walls)do z85(wall)del(structures,wall)end
z92()
end
local cx=z3("2|player|x;0|8;4|+|2;0|8;4|/|2;4|flr|1")local cy=z3("2|player|y;0|8;4|+|2;0|8;4|/|2;4|flr|1")
for y=z3("0|0;1|1;0|3;4|-|2;4|max|2",cy),z3("0|23;1|1;0|3;4|+|2;4|min|2",cy)do
for x=z3("0|0;1|1;0|3;4|-|2;4|max|2",cx),z3("0|31;1|1;0|3;4|+|2;4|min|2",cx)do
if z3("1|1;1|2;4|-|2;4|abs|1;1|3;1|4~0160f4|+|2;0|4;4|<=|2",x,cx,y,cy)then fog[y*32+x]=true end
end
end
end
function z83()
for y=z3("2|0|cam_y;0|8;4|/|2;4|flr|1"),z3("0|23;2|0|cam_y;0|127;4|+|2;0|8;4|/|2;4|flr|1;4|min|2")do for x=z3("2|0|cam_x;0|8;4|/|2;4|flr|1"),z3("0|31;2|0|cam_x;0|127;4|+|2;0|8;4|/|2;4|flr|1;4|min|2")do
if(x<3 or x>=27 or y>=21)and not fog[y*32+x] then
rectfill(x*8,y*8,z3("1|1;0|8;4|*|2;0|7;4|+|2",x),z3("1|1;0|8;4|*|2;0|7;4|+|2",y),0)
end
end end
end
function z84()
if (state!="play") return
if z107(gate)and player.q0 and gravity<0 and charge==20 then
z2("2|0|charge?0|0`2|0|deposited?~00e0d;0|20;4|+|2")sfx(23,3)
if (deposited>=100) state="summon" scene_age=0 z5(_ENV,"bombs:e|batteries:e")music(-1,300)
end
end
function z85(b)
add(flashes,z4("!x:$1|y:$2|life:12",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",b),z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2",b)))
z26(b)
end
function z86(c)
z3("0|0;0|1;4|not|1;4|palt|2;0|15;0~01811")
if c==eva then
z3("0|96;0|96;0|16;0|24;1|1;1|2~0120d3;4|sspr|9",z3("2|1|x;4|flr|1;0|3;4|-|2",c),z3("2|1|y;4|flr|1;0|7;4|-|2",c),c.dir<0)
else
local size=z3("2|1|vertical_fire;5|1|1;0|1;5|0|1;0|2",c)
z3("0|64;1|1;0|18;0|12;1|2;1|3;1|4;1|5;1|6;4|sspr|9",z3("2|0|frame;0|4;4|%|2;0|2;4|<|2;5|1|1;0|96;5|0|1;0|112"),z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2;4|flr|1",c)-9*size,z3("2|1|y;2|1|h;0|2;4|/|2;4|+|2;4|flr|1",c)-6*size,18*size,12*size,c.dir<0)
end
palt()
end
function z87()
z3("0|2;0|133;0|1;4|pal|3;0|3;0|134~0160f0;0|1;4|not~01808t|2")map(48,0,0,0,32,24)palt()
for b in all(platforms)do z54(b,false)end
for b in all(movers)do z54(b,true)end
for b in all(structures)do
z3("1|1;0|5;4|z28|2;0|1;1|2;4|+|2;1|3;0|-2~0130d4;4|+|2;0|-1;1|3~019095~019090;4|rectfill|5",b,b.x,b.y,b.w,b.h)
for y=b.y+3,b.y+b.h-1,16 do pset(b.x,y,6)end
end
for b in all(walls)do z28(b,5)end
z47(z4("!x:$1|y:$2|w:$3|h:$4",shredder.x-1,shredder.y,shredder.w+2,shredder.h))
palt(0,false)
if gate then z3("0|0;0|96;0|24;0|28;1|1;1|2;1|3;1|4;4|sspr|8",gate.x,gate.y,gate.w,gate.h)end
palt(15,true)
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
for c in all(z102())do z86(c)end
if z3("2|0|state;0|capture;4|==|2;5|1|1;1|eva")then
for i=1,3 do
z3("0|9;0|8;4|pal|2;0|0;0|1;4|not|1;4|palt|2;0|15;0~018140;1|1;1|2;0|2;0|2;4|spr|5~025080;0|9;0|9~06608",z3("2|eva|x;0|12;4|+|2;0|256;0|280;1|1;0|18;4|*|~021081|2;0|2~01409-|2;4|min|2;4|max|2",i,scene_age),z3("2|eva|y;0|8;4|+|2;1|1;0|1;4|-|2;0|8;4|*|2;4|+|2",i))
end
end
if z3("2|player|immune;0|0;4|==|2;5|0|5;2|0|frame;0|4;4|%|2;0|2;4|<|2")then z46()end
end
function z88()
if (not third_resources_ready) decode_frame("! '''' && %% !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !!66bょl7▤ N&ツ,は,ツ+█NちN∧,そ2*0;'t'…-:-ほ'5'8◝.🐱8て▥, @<N●,█めGは,∧+73ヘ3U.@.1:(ミT/T◆T9!-な'5うy*8/'4#9 け7こ#.7)#)7.$チ,こ+3A#)@)#A32)J◝/';-4🐱8-k😐-◆'5/8*j*B# エ,e2Dw%d9▒9o▥-u'5/◝&#8W▥iH#か'd-まあTdT a&'/ハ#8し'Q!0j'd★🐱░T5T-d'5'-%.8#ウメ- コ7&こみおみこ&,U+U+sa:3UヤUふF:9s'a-ˇ'a-◝/ 0DK:@:7ス りN◝#cZ:0^/'W8s8'-%へGえ'◆ ◝'◝?373k$AUC)CハU,Zs$s🐱ち🐱◝/?@+/Tう8% つD7,Q:Mミ'dを▥?◝(&a'てR'ュ8◝_t た7け{U51*Bに█#e●F:#◝-'なリVl&aTうR'W';#9u い7こ,ねけ,こ* a7H @G∧,█◝8,∧+●NA7C█Z*jネ!C7ろ,⌂+●n)3C●あ●)웃:#◝E'4Miゃ0ス-;T;す'オ▥◝$ @<●N.C3#37.GQ:P=7◝)♥れ=7)NU.>C!>.!G#!,F:Bな'えね웃め(Mて'9P(る-F:0ヌねX:#◝H'-;P('な-u ░DK)Q:$Gu ░G6r*/◝N'◆-◝( KGャ,!,r$JU6'そ😐っ8 !s ░%のの",0,0x2000,true)third_resources_ready=true
decode_frame("! !,#+#:>D#= %Dv2*#キ#=#7#:>#$,#G:>*$= C,_$BJ0%B-4%@0%0(0a == !! @@ // ;; ;; ;; りa/%M#(%M2█-せ#=#3♥I,#★#こ777773#%#★#B;v$;v#/;^#9;#P;#(;R#;8#M-4#B-4#5-@$-ゃ#-F3/m#%#レ#^;#v58$54#-X:P█C#%#Q$0ワ7>#L*5◝<7. NN ░░#(s#M(/#M(0#8(/#8(0#;(/#X#--(0 けS 0!g:-q>#g>91:9= @D 0[ -%%_&#m?3&^;/4^;(#'-/4'1$$#( @N x% @( (De3.e*#<&3.<& %% ░E [% ░| |,L75ろ$=D@&,3D@&.+D }e I+ xI 4◝@Vに<?ニ░Vに4 %& (&Vに/ B<?ん,8;/48;(#^-/4^Vウ& %C @I x% @( (( -◝@V◝7S}>#}>2#BB)C3#= &&2$Mエ @E%'i*#z:j2>✽F:$웃.jZ:-◝973#: x+ M( `N う! pK a[ ░I テC C&$7 }, &&ZC(◝E7> ッ&2む◝*@-4-q$#ンDFD0す ヲDZG0{k0ス2$#X#-1$#gE#rsj$?ヲ+/#X#-1}Yz:#]kj2Y5r3j웃x#'_KW0-;0qsM1$#qH51$#1:*2*$2>*2&)rU5◆?🐱H?ろH?◝B}?エ| ▒} ノ| れN && %% %,?っ<?ョ,@'0 ョEVMx い< ◝Q♪Vッ%V◝.K?4! まYくひ<2れSrしY1A/z:w1D-z*かj tC?ンむ♥◝Gヌク◝,♪◝J🐱% %% !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! !! II^>C&.DC&.#7&.)7&◝SM%%*0>$&$+$3$#*>Vか%4:0=&+$:,+$+,=GK$&+3 けCv:0&<&#:<3#|> ノC/&0&<+#=<+#7<+#>C& aC(.0",0x3100,0x1200)
end
third=z4("width:256|height:192|gap:28|q13:32|q12:40|target:200|wall:4|left_inset:24|birth_x:24|birth_width:56|birth_wall_x:76|left_floor_width:80|birth_y:146|low_y:164|ceiling_width:56|mover_lo:112|mover_hi:184|lower_lo:112|lower_hi:184|upper_mover_y:0|lower_mover_y:122|right_x:216|right_y:48|left_drone_y:80|right_drone_x:164|right_drone_lo:0|right_drone_hi:154|eva_y:52|eva_lo:28|eva_hi:206|eva_interval:30")
function z89(seed)
srand(seed or 31415)
z5(_ENV,"state:splay|stage:3|frame:0|gravity:1|charge:0|deposited:0")third.target=200
z5(_ENV,"batteries:e|bombs:e|flashes:e|sparks:e|radio:n")
player=z22(24+6,146 -16)
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|eva:n")
slots={z4("age:0|next:60"),z4("age:0|next:90")}
for i=1,2 do slots[i].craft=z91(i)end
platforms=z15("x:24|y:146|w:56|h:4;x:140|y:164|w:76|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|q19:t;x:216|y:0|w:40|h:4|q19:t")
movers=z15("x:112|y:0|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q19:t|q20:t;x:112|y:122|w:32|h:4|dir:1|axis:sx|lo:112|hi:184|speed:1|q20:t;x:80|y:168|w:32|h:4|dir:-1|axis:sy|lo:0|hi:168|speed:1|wait:60|hold:60|clock:0|q20:t")
structures=z15("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
walls=z15("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4")
z92()
shredder=z4("x:168|y:160|w:48|h:4")
gate=z4("x:228|y:28|w:16|h:20")
z5(_ENV,"cam_x:0|cam_y:64")
z88()music(0,0,7)
z90(slots[1].craft,0)
exit_floor=platforms[3] z74(1,3)
end
function z90(c,clock)
local phase=z3("1|1;0|60;4|+|2;0|456;4|%|2",clock)
z2("2|1|dir?1|2;0|228;4|<|2;5|1|1;0|1;5|0|3;0|0;0|1;4|-|2",c,phase)
local travel=z3("1|1;0|228;4|<|2;5|1|1;1|1;5|0|3;0|456;1|1;4|-|2",phase)
z2("2|1|x?2|1|lo;2|1|hi;2|1|lo;4|-|2;1|2;4|*|2;0|228;4|/|2;4|+|2",c,travel)
end
function z91(i)
if z3("2|0|stage;0|4;4|==|2;5|1|3;1|1;0|3;4|>=|2",i)then return z81(i)end
return z4(i==1 and "x:28|y:80|w:12|h:6|dir:1|axis:sx|lo:28|hi:204" or "x:164|y:0|w:12|h:6|dir:1|axis:sy|lo:0|hi:154|q18:-1")
end
function z92()
solid_cache={}
for group in all({platforms,movers,structures,walls})do
for b in all(group)do add(solid_cache,b)end
end
end
function z93(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function z94()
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
z11(m,m.speed,true)
local delta=m[m.axis]-old local blocked=false
if rider then
if (m.axis=="x") horizontal_rider=true
player[m.axis]+=delta
if z3("2|0|gravity;0|1;4|==|2;5|1|3;2|player|y;0|0;4|<|2")then blocked=true end
for s in all(solid_cache)do if s!=m and z93(player,s)then blocked=true break end end
if (blocked) player[m.axis]-=delta
elseif z93(player,m)then blocked=true end
if blocked then
if (m.axis=="x") horizontal_blocked=true
m[m.axis]=old m.dir=old_dir
elseif rider then
player.vy=0
if z3("2|player|y;0|0;4|<|2;5|0|5;~01b0b~00b09h;4|+|2;0|192;4|>|2")then z98("crushed out of map")end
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
function z95()
if z3("2|0|v7;0|0;4|>|2;5|0|6;2|0|stage;0|2;4|==|2;5|1|2;1|1;4|not|1",has_device)then return false end
z2("2|0|gravity?0|0;~0100b;4|-|2`2|0|v7?0|30`2|player|q0?0|1;4|not|1")z8(61)
for b in all(bombs or{})do b.counter=true end
return true
end
function z96(solids,rooftop)
local was=player.q0 local old_x=player.x
z23(gravity)
local dt=1/4  local tolerance=z3("1|1;5|1|1;0|0.01;5|0|1;0|0",rooftop)
for i=1,4  do
local ox=player.x local oy=player.y
z2("2|player|x?~00b0a;~00b09vx;1|1;4|*|2;4|+|2",dt)
for b in all(solids)do
if z93(player,b)then
if z3("1|1;2|player|w;4|+|2;2|2|x;4|<=|2",ox,b)then z2("2|player|x?2|1|x;~01109w;4|-|2`~01109vx?0|0",b)
elseif z3("1|1;2|2|x;2|2|w;4|+|2;4|>=|2",ox,b)then z2("2|player|x?2|1|x;2|1|w;4|+|2`~01d09vx?0|0",b)end
if (not rooftop) player.vx=0
end
end
z33(player,0.36*gravity,dt)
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
z24(old_x,was)
end
function z97()
z96(solid_cache,true)
z2("2|0|cam_x?0|0;2|player|x;0|8;4|+|2;0|64;4|-|2;0|128;4|mid|3;4|flr|1`~04408y~0440ey~0441864~04310")
if z93(player,shredder)then z98("shredded")end
if z3("2|player|y;0|0;4|<|2;5|0|5;~01b0b~00b09h;4|+|2;0|192;4|>|2")then z98("lost in space")end
end
function z98(reason)
if (state!="play") return
state="dead" v21=reason music(-1,200)z8(62)
end
function z99()
if z3("2|0|state;0|play;4|!=|2;5|0|3;2|player|immune;0|0;4|>|2")then return end
charge-=3
if charge<0 then z98("walle destroyed")
else player.immune=30 z8(62)end
end
function z100(c)
local b=z25(1,z4("!x:$1|y:$2|dir:$3",z3("2|1|x;2|1|w;0|2;4|/|2;4|+|2",c),z3("2|1|y;2|1|h;4|+|2;0|6;4|+|2",c),z3("2|1|q18;5|0|1;2|1|dir",c)))
if c.axis=="y" then z2("2|1|x?2|2|x;2|1|w;4|-|2;0|2;4|-|2`2|1|y?2|2|y;2|2|h;0|2;4|/|2;4|+|2;2|1~0160f-|2",b,c)end
if c.vertical_fire then z2("2|1|x?2|2|x;2|2|w;2|1|w;4|-|2;0|2;4|/|2;4|+|2`2|1|y?2|2|y;2|2|h;4|+~02809~02208vy?2|1|vx;4|abs|1`2|1|vx?0|0",b,c)end
z2("2|1|counter?2|0|gravity;0|0;4|<|2",b)
del(batteries,b)b.owner=c z5(b,"life:360|age:0")add(bombs,b)
end
function z101(c,credited)
if (eva==c) return
for s in all(slots)do
if s.craft==c then
z5(s,"craft:n|age:300")
if z3("2|0|state;0|play;4|==|2;5|1|5;2|0|stage;0|3~01b0a0|1;1|1",credited)then z2("2|0|charge?0|20;~0100a;0|5;4|+|2;4|min|2")end
z85(c)
return
end
end
end
function z102()
local out={}
for s in all(slots)do if s.craft then add(out,s.craft)end end
if eva then add(out,eva)end
return out
end
function z103(list,harm)
local roof=stage>=3 local laboratory=stage==2
local solids=roof and solid_cache or laboratory and z65()or{}
local dt=1/4  local g=z3("0|0.012;2|0|stage;0|1;4|==|2;5|1|1;0|1;5|0|1;2|0|gravity;4|*|2")
for b in all(list)do
if roof then z2("2|1|life?~00908;5|0|1;0|600;0|1;4|-|2`2|1|age?2|1|ag~0260a~02408+|2",b)end
for i=1,4  do
local removed=false local picked=false
if z3("1|1;4|not|1;5|0|2;2|2|rest~01708",laboratory,b)then
z32(b,g,dt)
if laboratory then removed=z10(b,solids,nil,true)end
end
if z3("1|1;5|1|21;2|2|y;2|2|h;4|+|2;2|lab|height;4|>=|2;5|0|5~02c130|0;4|<~023083;2|2|x;0|8;4|<~0390dx;2|2|w~03909184;4|>|2",laboratory,b)then removed=true end
if harm and eva and z20(b,eva)then
z85(b)z8(17)del(list,b)break
end
if not removed and z20(player,b)then
if harm then z99()removed=true
elseif charge<20  then
z2("2|0|charge?0|20;~0100a;2|1|value;4|+|2;4|min|2",b)removed=true picked=true z8(16)
end
end
if harm then
for c in all(z102())do
if(c!=b.owner or b.age>6)and z20(b,c)then z101(c,b.counter)removed=true break end
end
end
if roof then
if (z10(b,solids)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.life<=0) removed=true
elseif z3("2|0|stage;0|1;4|==|2;5|1|2;1|1;4|not|1",removed)then
removed=(b.y+b.h>=108  and not z18(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if removed then
if z3("1|1;5|0|3;2|0|stage;0|1;4|==|2",laboratory)then
if not picked then z26(b)end
elseif harm then z85(b)z8(17)end
del(list,b)break
end
end
end
end
function z104()
if z3("2|0|stage;0|3;4|==|2;5|1|3;2|0|frame;0|885;4|==|2")then radio=z4("!text:$1|life:60|x:78|y:48","eva approaching")end
for i=1,#slots do
local s=slots[i] local c=s.craft
if c then
local axis=c.axis
if z3("1|1;0|x;4|==|2;5|1|3;1|2;0|1;4|==|2",axis,i)then z90(c,movers[3].clock)
else
z2("3|1|2?3|1|2;2|1|dir;2|1|speed;5|0|1;0|0.45;4|*|2;4|+|2",c,axis)
if z3("3|1|2;2|1|lo;4|<|2",c,axis)then c[axis]=c.lo c.dir=1 end
if z3("3|1|2;2|1|hi;4|>|2",c,axis)then z2("3|1|2?2|1|hi`2|1|dir?0|0;0|1;4|-|2",c,axis)end
end
else
s.age-=1
if s.age<=0 then
s.craft=z91(i)z2("2|1|next?2|0|frame;0|60;4|+|2",s)
if i==1 then z90(s.craft,movers[3].clock)end
end
end
c=s.craft
if c then
for solid in all(solid_cache)do
if z93(c,solid)then z101(c)z8(60)break end
end
if z3("2|1|craft;5|1|3;2|0|frame;2|1|next;4|>=|2",s)then z100(c)z2("2|1|next?2|0|frame;0|60;4|+|2",s)end
end
end
if z3("2|0|stage;0|3;4|==|2;5|1|3;2|0|frame;0|900;4|==|2")then
eva=z4("!x:28|y:52|w:10|h:6|dir:1|next:$1",frame+30)
z74(4,5)
end
if eva then
z106()
for s in all(slots)do
if s.craft and z20(eva,s.craft)then z101(s.craft)end
end
end
for c in all(z102())do if c!=eva and z20(c,player)then z99()end end
end
function z105(tx,ty)
local dx=tx-eva.x
local d=z3("0|1;1|1;1|1;4|*|2;4|sqrt|1;4|max|2",dx)local step=min(1.2,d)
local next=z4("!x:$1|y:$2|w:$3|h:$4",z3("2|eva|x;1|1;1|2;4|/|2;1|3;4|*|2;4|+|2",dx,d,step),eva.y,eva.w,eva.h)
local m=movers[3]
local sweep=z4("!x:$1|y:$2|w:$3|h:$4",m.x,m.y-7.2,m.w,m.h+14.4)
local crossing=z3("2|eva|x;2|1|x;2|1|w;4|+|2;4|<|2;5|1|5;~0260aeva~022092|1|x;4|>|2",m)
if z10(next,solid_cache)or not crossing and z93(next,sweep)then eva.q21=true return false end
eva.x=next.x eva.q21=false
return z3("1|1;4|abs|1;0|1.3;4|<|2",dx)
end
function z106()
if z105(z3("2|eva|dir;0|1;4|==|2;5|1|1;0|206;5|0|1;0|28"),52)then
z2("2|eva|dir?0|0;~00e09;4|-|2")
end
if z3("2|0|frame;2|eva|next;4|>=|2")then
local kind=z21(rnd())
z25(kind,z4("!x:$1|y:$2|dir:1",z3("2|eva|x;2|eva|w;4|+|2;0|4;4|+|2"),z3("2|eva|y;2|eva|h;0|2;4|/|2;4|+|2")))
z2("2|eva|next?2|0|frame;0|30;4|+|2")
end
end
function z107(b)
return z3("2|player|x;0|8;4|+|2;2|1|x;4|-|2;2|1|w;0|2;4|/|2;4|-|2;4|abs|1;0|26;4|<|2;5|1|12;~05109y~0510fy~0510bh~05123",b)
end
function z108()
if (state!="play") return
if (stage==4) z84()return
if z107(gate)and player.q0 and charge==20 then
z2("2|0|charge?0|0`2|0|deposited?2|third|target;~01d0d;0|20;4|+|2;4|min|2")z8(63)
if z3("2|0|deposited;2|third|target;4|>=|2")then z77()end
end
end
function z109()
local edge=z9(9,"f_before")
if btnp(5)then if stage>=4 then z80(true)else z89()end return end
if z75(edge)then return end
if z3("2|0|state;0|capture;4|==|2;5|0|3;~0210dhoic~0201bsummon;4|==|2")then z78()return end
if (state!="play") return
if frame==30000 then
frame=15000
for s in all(slots)do s.next-=15000 end
if eva then z2("2|eva|next?~00b0a;0|15000;4|-|2")end
end
z2("2|0|frame?~00a09;0|1;4|+|2`2|0|v7?0|0;2|0|v7;0|1;4|-|2;4|max|2`2|player|immune?0|0;~0140f~03612")
if radio then radio.life-=1 if radio.life<=0 then radio=nil end end
if z9(26,"flip_before")then z95()end
if z9(19,"p_before")then deposited=third.target end
z94()z97()
if stage==4 then z82()end
z104()
z103(batteries,false)z103(bombs,true)
if edge then z108()end
for b in all(flashes)do b.life-=1 if b.life<=0 then del(flashes,b)end end
z27(sparks,0.08)
end
function z110()
z3("4|camera|0;4|pal|0;~013130|0;4|cls|1")
if z3("2|0|state;0|boss_entry;4|==|2;5|0|3;~0240cnormal_end;4|==|2")then z79()return end
camera(cam_x,cam_y)
z87()
if stage==4 then z83()end
for s in all(slots)do
if z3("2|1|craft;4|not|1;5|1|3;2|1|age;0|30;4|<=|2",s)then print("!",s==slots[1] and 20 or 228,20,8)
elseif z3("2|1|craft;5|1|5;2|1|next;2|0|frame;4|-|2;0|15;4|<=|2",s)then z3("0|!;1|1;0|-6;1|2;4|+|2;0|10;4|print|4",s.craft.x,s.craft.y)end
end
if radio then print(radio.text,radio.x,radio.y,7)end
if gate and z107(gate)then
z3("1|1;0|-8;1|2;4|+|2;0|-14;1|3~010097;4|print|4;1|4;0|-20~0320e7~031190|w: reverse~06b085~0390a8;1|6~03914",deposited.."/"..third.target,gate.x,gate.y,z3("2|0|charge;0|20;4|==|2;5|1|1;0|f: deliver 20;5|0|5;2|0|deposited;2|third|target;4|>~0400fexit;5|0|1;0|need 20 cells"),player.x,player.y)
end
camera()draw_charge()
z79()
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
