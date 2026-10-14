pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
cg={}
function z0(ac,...)
local ak=cg[ac]
if not ak then
ak={}
for aA in all(z3("@ '+!◝けX%n%◝XU*%$ふエ%$ろ◝▤⧗◝◆う5",ac))do
local p=z3("@!'+<qU +!✽V+!◝い▤◝⧗◆Vな",aA)local op=p[1]
if op=="j" then z0("@ 1!'🐱'+ ,!◝}█#$◝さう◝❎∧◝えˇ%*%$Y#",p)
elseif op=="p" then p[2]=z3("@ '+ ,!◝}█#n%◝TW$ろ◝▤⧗◝◆う#",p)
elseif op=="s" then p[2]=z3("@ '+ ,!◝}█#n%◝TW$ろ◝▤⧗◝◆う#",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("@ 1!'◝T['+ B!◝}█#$◝さう◝❎∧◝えˇ%*%$Y#",p)end end
add(ak,p)
end
cg[ac]=ak
end
local ai={...}ai[0]=_ENV local i=1 local bD={}local n=0
while i<=#ak do
local p=ak[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],ai)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bD[n]=z2(p[2],ai)i+=1
elseif z3("@!'+<m⌂!▤#I-59%n%◝UT$す`P",op)then
local ag=p[2] local ap=bD[n]
if op=="s" then ap=z2(p[3],ai)end
if (op=="p") bD[n]=nil n-=1
if z3("@!'+ +!◝}█#*%$す`P",ag)then ai[ag[2]]=ap
else
local al=z3("@!'+', ,!◝}█&TKH a'い2.◝WA",ai,ag,_ENV)
if not al then al=_ENV for aV in all(z3("@ '+ ,!◝}█#n%◝XV*%$ふエ%$ろ◝▤⧗◝◆う5",ag))do al=al[aV] end end
al[ag[1]==3 and(z3("@!'+', B!◝}█#&T0H a'い2.◝WA",ai,ag,_ENV))or ag[3]]=ap
end
i+=1
elseif op=="r" then return z2(p[2],ai)
else z2(p[2],ai)i+=1 end
end
end
di={"@ (Gゅ4H',(Gt◝z]!✽V+H'a(Gy3%y3%さ$Y#$つ#&ね/G&76('☉!◝`さ,H'l3-ゆ◜ +!▤&ム6<|ほ'+!た#*-◝OR&◝WS6 i>bお*%$}#&ソA8&ソ|","@!g◝S⌂◝YZ◝⌂す)/◝☉S◝⌂T◝ZY>&[x◝♥⌂け?)けg◝Y⌂ミ.b◝ZXらテ:.テ◝⌂U◝⌂●&w6◝U⌂6?86gれ◝⌂す.8ち?テK)テgちテ◝⌂U◝⌂Tテg◝⌂VらテR.◝Z♥g◝ZTテ?◝⌂Zこ>@◝Y♥O◝✽♥)◝Z✽g◝ZV◝Z웃◝⌂♥テg?◝ZZ2◝✽W◆◝✽Z)◝ZZg◝ZX◝Z♥◝⌂웃テ◝⌂☉?◝ZY.◝✽♥l◝✽Y)◝ZY◝⌂Zセ◝✽Z◝Z✽gSテ◝⌂●?◝ZY)◝✽⌂77◝✽Y)ひ◝⌂Y◝ZX◝✽Y◝ZZgちテ◝⌂✽?◝ZX.◝✽⌂◆l◝✽X)◝ZV◝⌂X◝Z✽◝✽X◝ZX◝⌂W◝ZV◝✽Wテ◝⌂Z?ひ)G7◝Z✽7◝✽W)セ◝⌂X◝Z●◝✽X◝ZX◝⌂V◝ZX◝✽Vテ◝⌂Y?◝ZX&タQL6ム◝XZハ◝WZ◝X⌂◝UZ◝Z✽◝VZg◝X⌂6DK◝●S6◝●SKD6ム◝WZ◝☉✽◝WZ◝W⌂◝VZ◝Z✽◝VZg◝W⌂6DK◝♥S6◝♥SKD6v2D◝●✽◝✽U&タ◝R●◝T✽ヒケ=v2ワj)ア7◝Z☉7◝✽V&◝S웃|&◝YSKFK◝●S@ツ2c◝●☉&◝♥웃xあANひXANs웃ケA&◝U♥0◝✽S8ま:bこ[D8ち◝✽Tひ&◝S✽xオNこ2N◝●Z◝✽X◝ZZ◝⌂SS◝VTちNSぬ◝VTち◝✽⌂◝⌂V&えmム◝YZ◝V✽◝ZZテ◝SZ=K◝UZK6&え/え◝VZN◝VZい>Dテ◝ZX◝Z●ら&ス6◝SZj6れXOs◝XUgひ◝Z●?◝VTSしS◝VTオ◝V⌂◝⌂X&モm◝V⌂◝⌂Z◝UZ◝●⌂Kj]ねけ=◝UZ]i>)ツM)◝♥Wgオ◝Z♥?N?F◝✽SせSせち?◝V⌂◝⌂✽웃◝XYm◝X⌂◝⌂Z6gれね◝W⌂j◝S⌂=웃◝♥Y[テ◝☉Zgムj◝Y⌂=Kgこlイ◝T●◝⌂ZこかDfタsv◝UU8シ.ワ◝♥Tと?mgg◝W⌂7T&://gミスsムg◝⌂W?.しD&:]gf◝T✽.◝TT?◝X웃?◝X⌂◝⌂Sらし/&:xAj◝すT◝●S0◝すT◝⌂♥Rム[◝U⌂😐◝U⌂[◝X⌂😐◝X⌂=OTl&:z.O=gこソ.▥む?◝웃Tsら◝WY?◝웃T◝YWらしDi)@イむ◝V⌂◝⌂✽◝すUb]テO20)T)02Oテ&Mz◝V⌂jix)◝⌂SA◝V⌂◝⌂●◝すV◝S✽]◝●⌂20702◝Y⌂[&zK[ムjXxD◝⌂S/ミ:8f◝VYN◝Y●ら◆sね?★むら◆slらDL웃オけシ◝V웃D◝Z☉◝⌂Uタ?ニ◝⌂Uう?◝W⌂gg◝⌂V◝すW7Q]◆◝웃⌂◆ggg◝☉す◝WV7ツ)/◝✽V◝すW8Q&.Kf◝W✽cツ)/◝✽♥◝すW◝☉Ym◝すX)M♥😐.あ)ソs.웃◝T♥|&:◝WYi▥むい)ソsAせ◝すT◝V✽|&:◝WY.O=i◝TZぬい)ソsむせ◝すTクj&:◝WYji@むミ)ソsあE◝YYい@◝YX◝●S.?X]◝♥X8しDX😐◝UY7Fみ😐◝WXシ@Nf@◝YX◝WSD/むあ◝VZ😐lあw◝UX◝●Rj◝すTRノ◝すY[g◝すY[g◝すY[g/あs◝W⌂◝⌂すE8まs◝W⌂◝⌂すs◝W⌂ら◝すY[gしis◝W⌂◝⌂すEb◝●⌂ggg◝⌂Z◝⌂W&R6gggf.lEセNこ.D◝웃✽?E)い.D◝웃♥?)いO)◝✽⌂gg◝⌂●?)い.ぬ♥:Df:ぬ◝S✽&スけこ.Nツ.c◝✽♥◝⌂Wテgg◝⌂U&◝VUQ&◝VYK◝✽⌂◝ZZg◝V⌂ヒEgあ:か◝VZ◝⌂●テ◝⌂S◝⌂YF]◝⌂U&う]&😐K◝Y⌂◝UZケ◝VZgれ◝VVけj&◝XWM&◝X✽K◝X⌂◝TZ◝V✽◝TZg]◝UV◝VZjgv=イ◝ZX◝⌂Tひ◝✽SS◝W⌂◝⌂Uせち◝✽Sちせ◝W웃&えm&◝TWK◝W⌂◝SZ◝X✽◝TZgヒけ◝T✽けヒ◝웃す6lい6Dま>lミOか◝☉Tひ◝✽Tこ68◝✽T◝V☉&え|&◝TWKあ]cち◝⌂T◝VV&◝ZY◝R●&◝Z♥K◝V⌂◝UZ◝T✽◝UZgれ◝UV◝TZ♥6ぬこ6c◝♥●テ◝⌂U◝⌂✽&モ◝R☉&ER◝ZZg◝Y⌂◝WV◝⌂す6.ツッD◝♥Xテ◝⌂●◝⌂T◝V⌂?&◝WSね◝✽⌂◝SZgggi>.◝⌂す>@◝✽⌂gg◝⌂すMlシ6D◝웃す)m=?Fらあ.D◝웃Z◝⌂SFま.む:ら◝✽Vら◝✽V&E]◝☉⌂ケ◝W⌂KX>)◝⌂す◝YWlf.sf>Nb◝すV/[◝すY◝TWケ&◝T웃x◝すX◝☉Yq◝す✽◝XUw&クR◝すXオケOX◝X●.おみ]bシ◝XVlみ◝W웃Nf.ぬみ>c◝웃す◝W✽むf.s♥T8◝⌂す◝WW.ミ.ぬf|◝UUまヤワみ27◝✽⌂◝⌂Z◝す✽◝⌂S|&うz&◝웃W7gこ◝☉UlLiw8◝웃⌂◝⌂Z◝す♥◝웃Wmi[c◝☉⌂◝⌂Zと[lgこ◝♥Sワミ6siz2i)A0◝⌂A","@  4 +!✽V+!るフ#*%aX.sl%9#959Z9W9█959そ$ろ◝い▤ネf>78","@ '+','B'U'U'a!◝い▤ネd!るフ-","play","lab","walle destroyed","@ ◝Bき◝[E'は◝ESさ◝[Er◝♪[◝EU","dead","@  ◝NR*5)$ん◝えい◝◆♥#","cinematic","level3","level4","@!◝Bき◝[E'は◝ESさ◝[Er◝♪[◝EUくチ◝EVくは ◝✽▤◝[E◝WA","@ '+', ◝NR9%$Y#95$Y&けKv.Sセ&K6a!り◝♥う◝⌂◆◝⧗⧗W","gift_intro","v13","title","@ や◝[い◝✽♥◝♥◆ヤ◝∧うく◝Q[ ◝●r◝[웃","@! ◝NR*%74!◝ˇえ◝い◆◝♥さP","vy:0|q0:t","accident","x:8|vx:0","lab_dead","lab_clear","aH:0|dialog:n","vy:0|q0:t|cw:n","approach","@ ◝☉c◝[いヤ◝⧗◆◝お웃◝あくく[J","v8","@  d'+!^, U'v)cちミ.き◝☉V&◝R☉Q'B!り◝♥う◝⌂◆◝⧗⧗W*#X2c◝☉T&◝S웃A◝▤い◝웃う5","@  d'+!^, _'v)cちミ.き◝●R5*%+!◝⧗◆ロW","@  ◝rあ◝웃い◝いA◝h[◝Af◝웃⧗◝◆お◝웃あ9%*}j9#$Y#*%+!◝😐😐Z","@! ◝h[◝Ap◝웃き◝う] ひ*%l*█$t◝😐さ◝UA","@!'+','B ほ!◝♥◆◝あ♥◝⌂◆◝⧗⧗Zナ.き◝✽U*%X.c◝☉A","@ '+ j*}+'+!^,',!^v.cs4!◝⧗◆ロW","@ '+ 4 ◝NR9%$Y#9#$Y#*#4 4!り◝♥う◝⌂◆◝⧗⧗W*-*%$ふエ%$◝さ▤ラV, j*&wA","@  けd'+ M*Z*#$ろャW","land","run","idle","launch","rise","fall","apex","@!◝◆☉◝⧗웃h◝さ⧗◝✽∧◝☉[わヘ◝え∧◝♥♪J ◝あ◆◝い웃J(◝⌂✽◝⧗⧗J!◝✽▤◝웃きヌP","@ '+', ◝NR9%$Y#95&K6U +!り◝♥う◝⌂◆◝⧗⧗W","@ !ハ◝ˇ웃◝あ✽-*-$て◝⧗い%*◝さy◝cn◝nN◝g] し*5a _!◝😐😐Z9%9#*W♥.8b◝さh◝[A◝t웃◝いうュ◝う] ◝UU*そ⌂ ⌂!◝😐😐Z","@! 4 +!✽V+!るフ#*%aX.sも","f_before","intro","delivery","@! ◝WT*のU ◝XS*%>*W$キ◝웃♥◝う⌂◝◆⧗ンa&タ|d!り◝♥うW*█U /, ★&Q64!◝⧗◆ロW*◝さc*█d ひ*そ$t◝😐さU ◝YV&◝V웃0セ&ノケ&タj&ノx◝YW&◝XZ6◝ZT&ノ[◝f] ◝YY&ノm◝WT*%O&70Aあ/ちこ2★i/ぬ▥U ◝YX&Q6&◝YWx◝ur◝ce◝gす/cs0&◝Y●z◝lえ◝ˇ▤&◝웃WKこ.き◝●A","@! 4 +!✽V+!るフ#*%aX.s◝UY*Wd ⌂ A*%A*%:&jK!◝いいャ░&◝TZ0へ","@  4 +!✽V+!るフ#*-*のd う*#_ ◝ZX*%:*%, q$ろ◝い▤ネf>N8","@ ◝Bき◝[E'は◝ESくチ◝ETくは◝EU;◝h[[ に◝EV","@ :):)O?&2◝T웃N2)2)272D=)=b=)TX)8◝●W)L)E)D)L&EK@)7)/)◝VW)い28◝●V)TD2).シ28ま)@◝YSD2)&◝☉U6♥=8◝●S&◝WY0)=f.)◝●웃)7)ケ)◝X⌂2)タ&◝YWK&:0[&◝♥SK&:0◝XW)い28◝⌂XDT):)T).&q]み.bfAc8&ッKソ&スQ&😐Q&ヤ0웃◝US6&FQ&:6&NQ&😐/&ニx8272N2vxbま|D◝♥S):8T7Tf.@ツ/b◝⌂U)Ov|Dまx)s)O&Sm웃◝⌂W0F)いK@◝●WXッD◝웃Wみ2)ま[bシAb◝YT웃◝VY]&qRi=)◝⌂す>bf[bシ0bシ◝R●イ♥.@◝♥T&◝T♥Q&セ6웃セQ웃◝Z♥6DT&DRX◝S●cまR8◝♥VみモNま=8こMb◝⌂すR8fj@◝♥TXj@◝웃す0bシ])fけ@f=)fR8ショcこ)@◝●W&q]◝すT◝YWR&qR웃@R&セ6とbmと◝ZYRと◝U♥0◝すTう0웃モR◝TWと◝VUK&:0ソ◝すTッK◝すUオ6웃:0?♥ム8◝✽U◝웃す@bお웃◝Y웃z웃[0ョとOz◝WW&◝VWQ&◝⌂웃0fRcまjc◝YWX◝US8◝웃Sf>)お)♥OイヒみスNま[Nノ7:웃え0み😐Nま>@シ◝UTぬO8>&◝☉U0)=f◝STc◝⌂すQ)◝●V)2&7QE)iKイX/@◝⌂す2)◝YTX◆Dまzbき)◝WYと◆]&/]v.)◝●X&/Q&@0あ2)ツ0@fl7シ◝T웃c◝YSX/)ま◝R웃Df◝S✽ワX2)こ>)◝YY◝すV◝VWQ◝すW◝✽♥@&2◝♥S8","@  4!◝♥⧗◝いさ+ 4 +!✽V+!るフ#9&◝R☉6&:0う9#$ん◝✽▤█","@! 4&:0'+ う*%_!リ◝▤さ◝WA","@  [*%d'+!^, + +','B +'U!◝いいャ░","@ '+', B'+!^,', d!◝⧗◆ロW","@  [*%d _ U'+','B'U!◝いいャ░","@! 4 +!✽V+!るフ#*-*のd う*#_'+'v.7ツ>Nイ5$ろ◝い▤ネ/&◝UY0へ","@! a'+!るン, m9#&AQd'い2/◝♥] X.)◝●S&/]U'♥.)◝●T&7]ほ'あ=)b9█&AQ⌂'ミ.)◝YA","@ ◝✽eCね◝さ⧗◝◆⌂◝う🐱◝う❎◝▤[オ◝さ⧗◝◆⌂◝う🐱◝●❎◝うう◝❎ˇJ7ゅ◝Z[ニゅ/Jえ","@ チL{C:さ◝[V(◝♪[Uチ/{J◝XWさゃ ◝♪[Uチニ{J◝UYさヌ&😐0ひ{⧗♥2L◝♥Y{hさ◝[V ◝♪[_チ◝VY{◝[Zv2@イ はMX.@◝☉T<は ◝か[◝UYよ◝[Y","@ チ は ◝か[わ◝♪[◆aチw♥.か| は7わ◝か[しよJミ.F◝✽UさゃよC+チAf.F◝⌂さ◝⌂⧗◝◆▤◝[う","@!チq{C:;に+チ|f./◝✽Nも","@ チセ{ヌH◝か[わ◝♪[/","@ チ/{◝[YさC!◝♪[😐","cc:0|aI:n","@! ◝NR*%F4!◝ˇえ◝い◆◝♥さP","@  4 j)*そ$ん◝えい◝◆♥5","v9","@! , mB +!るンB B m♥.D◝☉R%9#$て◝✽ˇ◝웃あˇP","@! + ,!るン, 4 +!✽V+!るフ#*Z_ /*Z*W4 j*そ$ん◝✽▤█*Z*%)*%◝ST*%T*W$キ◝웃♥◝う⌂◝◆⧗ンあ2★F*█$◝さ⧗っ◝웃さa j*&◝YWq4 ス*そ_ , ,!◝い▤ネあ2L8*5+ ◝XV*WB ◝ZV*░$キ◝웃♥◝うす0Eセf07◝ZV+ XK8ワ%$p◝◆⧗◝⧗▤%&◝TT|&◝VU0◝⌂◆◝⧗⧗W&◝S⌂6へ","@! /_ /U Aあ)D◝✽S$キ◝웃♥◝う⌂◝◆⧗ンa /ほ /a A♥)D◝ZX$キ◝웃♥Va ヨ A4&◝VZ04!ャっV◝UA","@! 4 +!✽V+!るフ#*-*のd う*#_ /, /U M*%U!◝いいャ░&◝T●0へ","@  ,'+ Ma'+',!◝⧗◆ロW","capture","@ チ/ はしさJ ◝♪[<ュJ","@  4 +!✽V+!るフ#*%aX.sソU ひ*%_ M*のX.@◝YTd う$ろ◝い▤ネ_ Av)Dひ*の*%w*%/&q6&▥6!るフ-","@! A, A4 /_!◝い▤ネな","choice","@  ◝{q◝wt◝Ae◝jq◝ke◝gA◝a] ョ*#U ⌂!◝😐😐Z","GET OUT","RETURN","@! ◝rあ◝웃い◝い] , /B ⌂!◝😐😐Z*#B /+ ◝SZ*%6*そ$キ◝웃♥Va ◝c] ね&◝T☉q▥&◝T☉6◝TX&◝T☉[◝f] ◝TT&◝T☉M'+ ◝TZ&◝VXq8&◝VX6◝YW&◝VX[◝h] fxA◝Vう◝❎A◝♥♪◝❎❎◝い웃*░f2lも","to select,","normal_end","@!!ハ◝ˇ웃◝あ✽-*-$て◝⧗い%*ふ◝❎あリ◝⧗A◝웃∧◝☉] ◝UU*Wa ⌂!ャっVU ◝う♪コ◝うあ◝えう◝♪A◝⧗웃◝✽お◝웃い◝Aう◝♪웃◝Aかュ◝웃♪◝❎え◝い웃*そ*█ほ み>8◝✽A","@!◝おきhくは ◝▥Q◝[⌂t◝z[◝∧A","@!◝BきCE{◝[V!◝か[Mよ⧗;◝●[◝いく◝さ⧗◝❎[◝VUよ♪[<ュJゆ◝j[◝QOr◝お웃◝あう◝◆♥ラ◝🐱⌂◝◆あ◝웃[◝うA","@ ◝Bき◝[X{J◝WWさJ(◝♪[<◝✽●◝[い◝くさ◝⧗❎ゃよ♪[<ュ◝[N'◝●jh◝OTく◝웃あ◝う◆ハ◝⧗🐱◝⌂◆り◝[う","@ ◝BきJ:{◝[Z!◝か[Mよ⧗;◝●[◝いき◝さ⧗◝❎[ひよ♪7!ュJゆ◝j[◝QO◝UV","@! U U ◝ST*%◝YX*W$キ◝웃♥◝う⌂◝◆⧗ンa lほ し*#せ&😐◝R●U qほ ◝XV&ウケq4 [f=おこ2ち◝UA","fourth_end","@!◝✽jh◝さ☉◝◆✽◝⧗❎◝😐[◝∧さ◝●◆◝[웃;◝∧[コ","0|-1;4|music|1","table","@ ◝B☉◝❎∧◝웃[◝ER◝さ☉◝♪[◝ESt◝g[◝ETよラ◝⌂[◝EUゆ◝▤[◝EVゆにね","@ ◝Bき◝[E'は◝ESさ⧗よ⧗","reward_e","v8:t|f_before:t","reward_f","f_before:t|v8:t","@!'+', 4'+!^,'B!◝Lす.8オ&wmほ!り◝♥う◝⌂◆◝⧗⧗Wナ:◝ZT◝✽X$キ◝웃♥Va'U','♥>A◝●Y$◝さ⧗っ◝웃すTD◝ZV&◝XWけ'あ>/◝☉A","@!'+ ソ*W4'+!^, ◝YS9#$キ◝웃♥Va i2)◝☉U⌂ ◝UZ&スzi>@◝☉A","!x:$1|y:$2","@! _ /$◝さ▤ラ#*%U こ./◝YA","0|4;0|3;4|sfx|2","CHANNEL 42","@!◝uk◝ip◝cn◝Ak◝pv◝gt◝hg◝tg◝pe◝gA","@ ◝Bき◝[E'は◝ES;◝h[Mp◝☉[◝ET","@!'+ 4',!^,'い)Nセ&ッけ M$◝さ⧗っ◝웃さ◝VA","@! ひ*のd う*%d'+'v.7◝☉T$ろ◝い▤ネ◝ZA","@  ニ9%*%_ M9#95&MxU!◝いいャの","@ チ😐{◝[Y ◝か[Mよ⧗;に'◝✽●◝[いル◝⧗❎Cわ◝♪◆C:","@ チ[!は ◝か[Mよ⧗;に'◝✽●◝[い◝くさ◝⧗❎hよ♪j!◝▥R◝Y[◝NR","@ ◝Bき◝[E'は◝ES;に◝ET◝さう◝웃ˇ◝▤❎◝あ✽◝あく◝[う","vy:0|vx:0","y","aF:360|bC:0","!x:$1|y:$2|ar:1","@ クhふ◝웃き◝う🐱◝▤❎◝あうJt◝d[ ハ◝ˇ🐱は ◝⌂z◝[⌂","@!gg??◝⌂V◝⌂VggggおO◝VXOお=?き=gg◝●⌂け◝☉✽けれ8O◝●XO8=)◝WY?あ2か[)◝W⌂L◝WW&◝UUxム◝XVけきけれFO◝⌂X|Oあ2かセ)◝W⌂◝XTLニ&うm/ケFケ/けれEO◝VXS◝VXOい2◝웃SM)◝WT◝X⌂>L◝WS&◝S웃ね|?[/i>◆せ)む◝X⌂2.F.Lむ)F6◝XX6L&◝T✽6Eヒ웃ス0/OT@モLモ@TO/=/◝XV7◝UY/◝XVi>ぬ◝●T)◝♥SL◝♥V)◝♥SL◝♥T&◝USx)◝YY&@KテEq/◝☉す>bセ◝♥V:&スQ@OE0◝X웃wEOい>ぬこTむ◝YV)むRs)ニと◆K&◝T웃Q|EモLモいM@ひ)DR8)みね8おq/◝☉すwN◝ZT웃◝YY6L◝웃YみwN◝✽U◝☉Zあ◝R☉ワ|.◝YT2◝WT.&モAとョ/Lw7[T[v>)◝☉Rかmかぬ>◝VT>◝ZTとN]Lw7♥>◝WSi▥bシ>かSス◝☉✽qムSO◝ZXOS=80EタE0ミ2ワ◝VV)★D)◝WZLD.D◝XV)◝VYR&えQミ2ワ◝⌂ZK◝YY&◝S웃|/O◝XXOi2c◝Z✽0◝YZ)◝V⌂gら◝⌂T>せxちX>l◝☉V&えッ7O◝VXOv>7◝●RF◝YV&◝TWQjEヒスLヒ/i>ぬこ◝T✽8ま>かモ)◝WTL◝W♥&😐z.せ.せ=◝VV>◝VT.◝⌂☉)むL◝W☉&◝S✽l??=?F◝WY◝すT◝웃Y0れ/◝VV/テ◝VVi2@ツ6Nツ2.i◝VZ7◝YA","@ ◝Bき◝[E'は◝ESくチ◝ETくは◝EU;◝h[A k◝EV","@ や◝[いヘ◝●さ◝☉c◝[∧;◝☉[(クh◝さ⧗◝✽●◝🐱う◝◆ˇ◝웃[ ◝●♪Jtは◝⌂さ◝おXhく◝Z[◝⌂さ◝おR◝Q[◝⌂さ◝おY◝[⌂","@!◝⌂z◝[⌂◝さ☉◝◆✽◝⧗❎◝😐[◝∧さ◝☉◆ラ◝❎😐◝🐱▥◝え웃◝え웃◝[웃p◝j[◝∧A","HALF TARGET","vx:0|vy:0|q0:t","@ ?&2g]]].せ.A@7F7L◆え7★ELえ◆★)◝VU@▥うE@EねE@Oi:@8)&ソ◝R☉T◆mqO&◝UYmこ:8ぬ)F)/@/@L.★lえ◝XSELE◆★▥@◝VUかEうEかねE@/◝YV&◝UYw7.7★7えv:N8★l★X:イlA◝YS/fM7N)あ:c◝♥S7◝XT◝ST&◝U✽RE@E)◝USMEうEFEタ◝TT/8/8&◝Z웃67=:A:2)えTv:◝♥S◝XU/s&◝UY6E▥)=@=)か=.)=/▥)む)▥)A)むミRc◝⌂T@F:F)◝VU@)@F.◝VT@◝VW@◝VW@◝VY◝UTA◝U⌂X=b◝✽S/せ)F)◝VT.F)し2i)s◝XS&0]&E0&0x/▥??)XMNこOcN)SFSし)し)FS)こO@8/8/&wMFシ>8◝YSあ2)◝☉Z=7&0Q)せ.웃◝✽S6.6l0=か=6)=)R7=7R70iOD◝YYAX.か67Rみ.Dク7v)8◝♥V/XッNS8>/b◝YS/8SF)F)せS)F.Sし)Af.)fQcf.@◝☉S&ス0MQ웃え0ッ&[6F&RA)60l??i|7fwDN&◝Y♥Q)S)bF)◝VV)SFち.A웃◝⌂U0SFち)l&◝웃U0S7お웃◝⌂웃0&[K/8mFbF8/SFS>&◝YYxA웃◝VU0&:07R7=DRvTNbRvT8オ)◝●R&◝XUx70AOヒRA)Rと◝XU0😐6wR◝UYけッ6R◝SZR◝SZR6)◝TT6R◝SZ0606R◝SZ😐6Rけツ.)オイオ◝YVイ8Sイ◝ZT◝Y⌂])E◝UTE◝XU▥lL7★7◝XT7◝XS7L@◝XU)lE◝VT)A♥ムNぬE◝UVE7◝XS◆え7L7E@EF2F★Eし.A◝U⌂)D▥D▥DLD▥◝WTムT웃え6j◝すV◝웃✽K◝S✽=7Q=>[◝TX?8j7X2@お)Nらせ.ツか7◝Y⌂R)FX◝U♥7◝✽⌂)◝⌂S)Fぬ◝●Rせ>あ2かFね)うj/A:.?Sね):&😐xし)しAせ>れ6)せ.&うz2◝すV◝☉SK&◝ZY6S=/v28きしX:イX27◝☉V)◝VX=)◝VX?X◝V☉c◝✽VA)▥=.?.)い.@◝●TM.し/)/=M)◝VXれTF=◝V⌂2と◝✽YK@)@◝VT@)れ)L◝WTL▥LDLか/Fm★むえL@2m◝XSDえL◝UTれ.◝VT.せ◝UU)あ◝W♥b◝ZV◝すV[0か).?=@:)./&◝VW0:v◝W⌂Dオ)@2/し2/@AXO)s◝STL@A◝XS7◝X⌂>)F)か)◝UT&D◝R☉웃ハ0:7=.)iOlF7L◆L◝US/L7/◝U⌂.2F/F@)せ◝すU◝WW0れ)@>bsシOcb)イき8き8イ&◝XSK@A◝♥Sき8b/)◝USれ).あ◝X☉8◝YS/♥T8まz)◝●V&cK)R7:)R)ョ&◝XU6き)か/@b)オfウN◝Z♥)l:R.ョ.?):.:lq.◝UU.:?=XzNGR&◝XU6)@fT@N◝YS)◝すY◝V✽0シTD◝●R07.)&S0v0cS.おN◝●⌂)@A◝USAミT8fz88)/か/ツ[)◝ZV.x:)x&◝X웃ケRX0)S)き&ノKイi.cS0.QKQO?:.◝UU|li/)f◆@s:.と◝VU0◝VYR0Lqx)▥R:67Aqx)◝TTR:R:mMq0:&qKム:ヒ)j.◝WV:.◝UU.iO@こTDノ&◝XSQ0:いTD◝웃T&◝XWj)8.▥とzK&[6◝T●:▥:ち:Aql)=A:A:?jみT)◝✽♥♥Oc◝●Sイ?b@オsi.7おwけM:)◝T♥れR)ョA:か:A◝VU.:iq)8=X.7こT)◝⌂Uか=:Lq.7mとS0▥&MKq)え◝VU&R6F◝UVF)/>8)あモ)8♥◝U♥@◝YS/◝U⌂2◝VV&◝W♥KXOb◝♥T)&◝W♥]Em:>Tえ&◆MTしT2)]j]T2:かq)=)いT.う=いTう◝S●)ムTQ:む=)♥◝T✽7◝Z●♥x8S.L:)=う|웃◝XW0▥&q0ウ7ヒ&◆j=F)vqb◝YX@)◝VV◝U⌂.◝V●◝すU◝♥Y0し/@F|)/F2A)/F=/F2けv.NオXKNfmD◝YX]ッ]T2??Lし◝XX◝⌂Sえ=/j)M=/j?)j/lj7A:Tjx0ッ:.??)◝♥X)T>@T)=]=2jx2=]ヒxj]=/=x&う0&◝WS0T=/l=T◆m:Tね)vO7S◝X●7)◝XVF★)/)★)F◆)◝XVXQ8ち&◝VWx7あ◝V웃)f=N◝ZT◝すX◝V✽0◝すYM0)2Tb◝XX/Qョ=◆😐◝USXGN◝YVA&RK?TM=qA=&◝VU/v=7◝✽V2b2T◆)T/AOM).◆=あO)◝●T/F.れ)★vQ7こ=ワA/)れ])LF◆◝XV)◆&◝WW|こOl◝XSvO)NiNbまO7ら)=lT)m.)m)>.:▥mX◝☉Rc◝Y●Ax)vむcf.D◝✽ZあT.)m:>j/.)A??./l2TAいO@オ/▥/Tと◝●♥0zれ)◝XS◆/@FX◝웃☉Nf◝ZZb◝YX)★l◝XS)せME@7F@せ/EL◝TX.★lE/>しと◝UU0.せ)L.◝XT◝TT◝XTヒ★◝UX=LソL)い=b8Lせ2FME@l2/EF|.★◆ELせ.あjDfひcセ):)|◝TT:ウ◝TT:◝UXqL:◝UX=T◝VT:>?Lm2=T2XOb◝✽TねlT>LT2T2◝STT2j)=>:>ね/:.:&◝♥웃jFvODNE/せ7L2せAE@E/)/F웃え6&◝W웃R◆T7Tね7=)2&◝WW/◝UX2=웃◝TWQME7L.し♥モcこけ@◝☉すO7◝YT◝TT★7@EDえ◝WS◝す♥◝YS0&0KNEDぬDお◝XX)DらDぬD◝⌂VLE◝X⌂T)▥/E7Llし/@E@EAXxNワ7◝XTEか7★7FEN?ぬ./おN?N2&R/FらDNLD◝●X)DEぬDNEしお./F◝●⌂T2EA7★>A&◝⌂♥6とMK8j)ス)ね)j2K]7.◝R●ケ/A◝R●K]/A◝R●=)ねq=L=)ヒ)=◝R●)l]Q?L◝TT/T/.:Ai◝R☉か★7◝XT▥◝XS7★7Nし2お◝✽S)MおNせ)M◝●Rし.け)웃◝⌂S0Fお/./お?◝●WL◝UV)L◝TWLョ:F)F]◝VVF)F:F)せ.&:れ=6ッ6?◝WT:TX◝♥⌂N8m:◝UX>T★:む:らせ:む:.qi)かおFA@i=b◝✽Wか◝TWLヒ/@w◝U⌂jw@A◝UV&:Q▥&◝T✽0◝TZ?&◝웃WK◝VX>T◝XV)みzDひF)せ=&:]=7=?◝VU>:Q|Q|]TO][]O>Q=ニ=)ねウjしワ)◝YX◝US=T)|◝US)TF◝VT:T.:A)MT?😐◆=0:QTOQT>QO>K>O]O/▥)A)=7◆&◝WW0◝XSXO8お>7)◝XV>E/&◝W웃mれヒ]0q=う):=)i◝♥S@◝YV)qA:=./=E◝YVワと)K=)◝VV|)T2/M)◝WXmAiOワE◝YT◆8@/2/F/とノ0)FA&◝W웃]/|XxbSl★lL7◝XV7L.◝XS◝SZ.m&◝W♥m&2g&2K◝⌂X◝⌂T◝ZT◝VUN◆◝T웃◝✽Tシ.N◝YTQ?◝ZV8◝ZT?Sせ◝ZT/◝✽X◝⌂S◝WT◝⌂Tみ.@◝YS/♥>78?◝XW?ひ8>8S◝⌂T◝ZT/N◝⌂W◝XV?◝WTL◝WS◝⌂T&ス][ム6◝S⌂◝UYA◝VY>7ヒK◝X⌂タれOT/ウOれ=7ね&ョ62らDら◝ZTらs|87ニ)F◝✽T◝⌂UむL?D★)b2LD?しXTb◝♥U?)F?L)L?Fけ87L◝WT)Fぬ◝⌂Tニ★◝WS)bL.★Dし)/)&◝U✽Qム60=]ウ02◝X⌂😐2|O7=KRタ◝WX=T7R/ウO=7A)&ソK◝S⌂6wj😐M◝✽⌂2ウO/=2R[◝XX=Tあ>イ|>◝●R★あ:7N◝⌂U◝SZ◝⌂TちcえFNb◝WY&◝T웃Q◝W⌂K?LQT◝R●mA??れ6w◝S⌂◆◝♥⌂R)6zOT.=KRAL&◝♥S0@.◝VY]K?Lい:@きノ◝⌂S◝TX◝⌂SE◝⌂TSD★/ぬらヒ7★◝WS8@?)Llスぬ&◝Y웃0◝XSvR8s?S◝YT?え8ヒ?え8Eし)7▥Fぬら◝✽T▥lLcら8@s?7ヒ&しz&◝Z✽xム◝UT◝V⌂◝UT=7&◝Z✽0◝U⌂6れ[zA06◝R웃け]zム6い:NおEv:b◝웃す6ワlむ/◝✽V?ち◝⌂UL◝웃T?ワ★?セ&セx◝す●◝XU0れ6wいm)Sせ)LDL)/◝✽W?Sむ◝웃T◝XT◝웃SL?◝ZV&◝UY/웃◝⌂YQgれ=)ウ.).KムTタ◝웃X◝W⌂Kと◝WWRョgョ6◝S⌂K◝X⌂|ム◝SZK◝S⌂i2N◝☉T?◝ZV◝YZ◝⌂V8◝ZT?◝✽Xら◝XSらS◝YSち&モ]◝U⌂6◝⌂Yョ6♥2Nオちむ)&◝S✽]◝W⌂6◝S⌂◝♥Y6み=@◝♥T[/=&モAワ8c◝⌂Y8◝ZZ?◝✽Y?◝XT?SEDs)F◝XX&えQ◝V⌂=zOTO]=◝XY6]け0◝V⌂K◝Y⌂◝VXxョx&◝TWzム[=zO)O]=Aあ>N◝☉Z◝⌂ULきs/8◝☉Y&◝T♥Q]T[れ=:zw:=wA)w6i:7◝Z✽◝⌂U◝XT◝웃Z&◝T✽z◝WT?sか7◝UU8i>lON)ま>@◝♥V?8Sか7?◝ZV8オ&EQケTあ>.Aオ&モAg◝☉す2D◝●♥?◝ZT8◝Z♥&ケA◝☉⌂6w6◝☉す.ぬれg?◝✽⌂◝⌂V◝⌂WL&wm&モ/◝⌂✽◝⌂✽","@!w6)K)>:Q)R&/QきX2)ヤ)R)])>:).6)A>:2.R&z6い.bぬ@/b8F/E@/@7@え&Rg&Rg&R◝ZYD/c)7/cX◝S⌂8◝Z✽)R)O◝すTq6)◝YS)◝U⌂X)7◝✽W)/)◝YS)bSき.Sき)DSお)sS)かS)7S★)SL)c8F)b8F)N8E.8▥)8iOD◝✽S)/)◝♥T)おS)きNL.NF)8ま>か◝S⌂z)/)あ.@◝♥⌂]:)v2N◝웃⌂]=&[◝UXEz2O)z2:)T2O)T2:)62O)K&0Q@&ョ◆&@wシ>8ツ:)シ:sf>sR&8|&b😐/い0)◝✽S웃O0おSDFおS7)?8DF?f..あ>.♥2sX>2X2)◝●RSDせS7)き8DFきf..♥2イi2かX2イシ.bこ]N◝ZY.RQE06OQE0=KQ&◝R웃け&qK&😐q&F◝U●と◝✽Wx웃◝웃Wモと◝✽WF&/0&70と◝✽WD&bx웃◝✽♥6LSDFLS7)お8DFツタDこ.)◝웃す>.♥2sX>2X22シ0>◝⌂す◝S✽◝웃Slc@&OmTzO)R&0Q@.cみ>.せ]O&7z&◝T♥/&◝UUl&E|&◝V♥q&ョxF?D)い28まz2XTlみOlf>ぬま>◆♥2イ♥x@◝웃す)c8/◝⌂す.cこ)8シz7◝YV]:◝すU◝W✽◝Z♥0=0Q&/xD◝●R&◝●U0あx7ツ|7◝⌂すウ@◝ZXX.)ま)s♥j)◝☉すmイ.と◝●Yzま)8ツウ◝♥T♥lN◝☉すOイミ😐)?いケむ@8S@ツmcf.)ツMNf.)f>2X2.X:2X0T◝☉すれN◝ZT웃◝⌂SM◝すT◝ZY😐웃◝YWう◝すT◝●Wう◝すT◝⌂Wッ◝すTノl◝すTセwE◝⌂す◝WV7◝●T]:と:0とc◝TW◝すU😐q&◝웃♥qと◝☉♥/と◝웃Uケ◝すV◝V✽7◝すU◝XYタと◝웃SK◝すV◝WSう◝すW◝USw◝すV◝W♥モ◝すV◝WW◝T✽&◝XW6웃◝☉Wソ◝すT◝♥U◝웃✽◝すV◝●웃◝R●◝す♥◝⌂S/&2g&2g&2◝VWERK]=R6].6)z.2)z.R0x)wx)O0x):0x)>0Q)O0Q).0Q&w0/06)206&z6♥)c◝ZX).0T&z0i)b◝YV)20=&z6み)cぬ)8E)@8▥X)むDF)8M)セ)@c8Fおc8F)?8FL?8あA8ワ)う)@/8/N/D/)7♥◝TZぬ=)ス)b8N/ESN/NSイAN/8Nみ>8◝웃☉)ス)8き8)EきD.b♥=c◝웃W)ノ)8きN)bきN)?きN)@cf>7◝웃S)◝VUへ","gB:0|cam_y:64","ap:3|w:8|h:13","|","s","level2","v10","x","p_before","flip_before","p",":","gX:n|q0:f|cw:n","q0:f|q1:0","@!'+', ◝NY95$Y#*█$t◝😐さ◝UA","@  4 +!✽V+!るフ#*%aX.sl%*-*5v)Fノ*░♥.E◝●Uろ◝い▤ネf>L8","\n","@ '+','B , ,'U'a!◝い▤ネ⌂!るフ-","@!'+', ◝NY95$Y#9Z$p◝cさ◝UA","emitter_fire","emitter_idle","@ '+', B'+!^, U',!^,'B!り◝♥う◝⌂◆◝⧗⧗W","@  ◝NR9%$Y#*Z9#&z6&ッzあ.b◝☉V$キ◝웃♥◝う⌂◝◆⧗ンa'+ み2E◝●R%95*%,!◝⧗◆ロ&😐j ⌂!◝▤い◝웃う5","@! 4 +!✽V+!るフ#*%7*Z_ _ /9%9#&AK!◝いいャ░&◝TX0へ","@! ◝⌂[◝Aえ◝∧⧗◝❎✽◝☉]'+ M9#$Y#*%+!ャっV◝UA","@  ◝か[◝Aあ◝웃お◝웃あ◝い웃*}M9%$Y#*}_'v)?◝ZX$◝さ▤◝あ◆◝∧うZ","@  ◝웃ˇ◝◆う◝う웃◝あ🐱◝◆☉◝⧗웃9%*}_',!^,'B!◝⌂cZ","@ '+ ◝VW9#959Z9W&/6!◝いいャ░","@  U'+ MB'+ _!◝⧗◆ロW","@ ◝Bき◝[E'は◝ES;◝j[◝ETゆ◝♪[◝EU","@ 1( u( り◝か✽◝あ☉◝🐱♥◝♪❎◝◆♥◝웃]<m4r',!◝😐l5","deploy_s","@! 4 ひ*#U 😐9%9#959Z$ろ◝い▤ネ◝YA","@! A, A,'+','B'♥.)セろ◝い▤ネ◝YA","@! ,'+!^, U'v)c◝ZY$◝さ▤◝い웃Vな","@  4 +!✽V+!るフ#*%aX.s◝VZd ◝NRd'+!^, ◝NY9#&]6U ,!◝い▤ネあ>c8","@!1( u('☉('∧r◝😐t#$◝さ▤◝い웃Vな","@ ◝BきCわはしさJ ◝♪[<ュJふ◝웃き◝う[◝ER","@  ◝B]'+ 7*░$◝さ▤◝あ◆◝∧うZ","@! ◝B]'+ ◝NW9#$Y#*%4!ャっV◝UA","@  ◝⌂[◝A☉◝웃⧗◝◆お◝웃あ9%*そ9#$Y#*そ$◝さ▤◝あ◆◝∧うZ","`",".","@  +'+ ◝WV$レ#$んっ#","@!'+ ,!ヲ,!◝⌂⧗ネも","@! ◝QO)+'+ ,!ヲ, ,!◝▒さ,i)cこ.8◝웃UY#$ろ◝▥あV+!リルP","@!(G{3;ˇ◜!^,('∧!o,!◝✽●◝いさも","@ (G{3%{$}#3%よ$}#$;◝●い%","@ (◝✽…{3;◝…さ◜!^, B!^,( ハ◝ˇ🐱∧ [$Y#$ん◝✽き#","@ ( ク*5$◝さF#*%$}#","@ (Gゅ4H',(Gt◝z]!✽V+H'a(Gy3%y3%さ$Y#$つ#&ね/G&76('☉!◝`さ,H'l3-ゆ◜ +!▤&ム6<|ほ'+!た#*-◝OR&◝WS6 i>bお*%$}#&ソA8&ソ|"}
ci={}
dj={["empty"]=function()return{}end,["[]"]=function(a,b)return a[b] end,["+"]=function(a,b)return a+b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z1(ak)
local af=aL(ak)
for s in all(af)do
if s[1]==6 then
s[1]=0 s[2]=z7(di[s[2]])
elseif s[1]==4 then s[2]=dj[s[2]] or _ENV[s[2]]
end
end
return af
end
function z2(ak,ai)
ai[0]=_ENV
local st,n,i=ak.st or{},0,1 ak.st=st
while i<=#ak do
local s=ak[i] local op,a,b=s[1],s[2],s[3]
if op==0 then n+=1 st[n]=a
elseif op==1 then
local v=type(a)=="string" and _ENV or ai
n+=1 st[n]=v[a]
elseif op==2 or op==3 then
local al=ai[a] or _ENV[a]
if not al then al=_ENV for aV in all(split(a,".",false))do al=al[aV] end end
n+=1 st[n]=al[op==2 and b or ai[b] or _ENV[b]]
elseif op==4 then
local bl=n-b+1
local ap=a(unpack(st,bl,n))n=bl st[n]=ap
elseif(not st[n])==(a==1)then i+=b
else st[n]=nil n-=1 end
i+=1
end
return st[n]
end
function z3(ac,...)
local pr=ci[ac]
if (not pr) pr=z1(z7(ac))ci[ac]=pr
return z2(pr,{...})
end
function z4(aW,...)
return z5({},aW,...)
end
function z5(af,aW,...)
local dk={...}
if sub(aW,1,1)=="!" then aW=sub(aW,2)end
for aA in all(z3("@!'+<md +!✽V+!◝い▤◝⧗◆Vな",aW))do
local cj=z3("@!'+<qU +!✽V+!◝い▤◝⧗◆Vな",aA)local v=cj[2] local ck=sub(v,1,1)
if ck=="$" then v=dk[tonum(sub(v,2))]
elseif ck=="s" then v=sub(v,2)
elseif v=="t" then v=true
elseif v=="f" then v=false
elseif v=="e" then v={}
else v=tonum(v)end
af[cj[1]]=v
end
return af
end
bE=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
dl="00~00110182005020880f0044009a050070a60060d30700390110c0~0fffc00b218~15e0121~a151~181170e1d22142~5~41527113169~~22419326131a~f14~1a1f91b03a3~255ac~d09f354ac1e128b~926~a2f~293f262c5f6a6f729a~35482932a3842535994347~f2f41c274674757fa3c22f39559697afcaf3f91b4958667395a5a6d~f5fa~44f6276b1dee~~536445657687a8598aad1da3e63848899fd1e2333484d6477789ca7adc3d3~82d43475d696e8facd8e2e6f6456c8386a8b2babfdddfe3eaf8~62e4c87898aa4a9b6d4f7fb373c656d7b9bc5d2~75c5e797e8c9db3c8cfd5d9dcfc3d4e677d8d8eb5b7bcbec4c6c7ccd6d7e8e9effe~c2b3b7c8b9eaeb4b8b9cee4ecedee~a4b5babbdc9cbcddbe5e7~9~b"
function z6(ac)
if not bc then
bc={}for i=1,#bE do bc[ord(bE,i)]=i-1 end
end
local af,i="",3
while i<=#ac do
local b=bc[ord(ac,i)] i+=1
if z3("@ '+',!◝Dさ+ +!o,!▤#",b,bE)then b+=bc[ord(ac,i)] i+=1 end
af..=sub(dl,z3("@!'+ ,!ト, +!^P",b),z3("@!'+ ,!ト, ,!^P",b))
end
return sub(af,1,#af-bc[ord(ac,2)])
end
_sp="0|4||2;4|1~01|2|00;01;2;|0011008s:02;20;|3092080;104|a6|0503f040113;:2603050aa5|;5:10a7012a0062 0b0c90074;t||50~|+|4160f+|8;=|5;c0e06;`s8~ff:01~15c:2113;6-||f143|81|g_:2~180d|x0e|y17|-|z|62`2:|8no`c4~x;~17;28i:22j:71:6a|y;`j==315~3~2432b041d0|v199~|w52|=51|7z391|<|c~23 r:a125|9y:96|n0 9;a~6~61|>1 ae|b|hf1repa1f|s8|1`|min:4|q`iadc127ot920`|rcc1ae 3`c~34944626x:b~9f*|;~64:3r|84ca35ltlaat`~7~3fd|2cde|*w;almax||/nee1/|l|1cprar38h;"
function z7(data)
if sub(data,1,1)!="@" then return _ut(data) end
if not _sl then _sl={} for i=1,#bE do _sl[ord(bE,i)]=i-1 end end
local out,i="",3
while i<=#data do
local b=_sl[ord(data,i)] i+=1
if b==215 then
out..=chr(_sl[ord(data,i)],_sl[ord(data,i+1)]) i+=2
else out..=sub(_sp,b*2+1,b*2+2) end
end
return _ut(sub(out,1,#out-_sl[ord(data,2)]))
end
function _ut(ac)
local bF=split(ac,"~",false)ac=bF[1]
for i=2,#bF do
local p=bF[i] local dm=#ac-tonum("0x"..sub(p,1,3))+1
local aB=tonum("0x"..sub(p,4,5))local bG=sub(ac,dm)
while aB>0 do ac..=sub(bG,1,min(aB,#bG))aB-=#bG end
ac..=sub(p,6)
end
return ac
end
dn=split("59,60,61,19,20,62,22,63")
function z8(id)
sfx(ad==3 and dn[id-15] or id,3)
end
function z9(aq,au,dp,bm)
local dq=bm and aM or aN
for b in all(au)do if b!=dp and dq(aq,b)then return true end end
end
function fq(aq,bH,bm)
local ab=aq.ab local az=z3("@ r',('ュ95$ユ#$Y#",aq,ab,bH)
if z3("@!'+((◝♪◆$め#I-W95I%5ナ2/◝☉_`P",az,aq,bm)then az=aq.hi z0("@ 1('ュh-*%$}#",aq)end
if z3("@!'+((◝⧗❎$つ#I-W95I%5ナ2/◝☉_`P",az,aq,bm)then az=aq.lo aq.ar=1 end
aq[ab]=az
end
function aL(ac,cl)
ac=z7(ac)
local af={}
for aA in all(split(ac,";",false))do add(af,cl and cl(aA)or split(aA,"|"))end
return af
end
fr=aL("@!◝YT5(う░*%A#!_ A◝Zさう░3!A'う░*Z◝XさMわ_ ◝VV%😐░*█rMわ_ ★%😐░$◝Xさ え5,◝XZ-5(え*そ◝Zさえ5,えそ◝Zさえ5, M◝Xさ'+'M◝Xさ'+(M◝Xさ'+rM◝Xさ'+◝UX5(w%,◝WV5(w%,ニそ◝Zさね#a  ◝UXZ◝XA")
function fs(id,x,y,bn,aC)
return z0("@ ♪( ◝ˇ❎◝う◆◝⌂い◝🐱あ◝웃✽◝☉く$ふエ%ゃ●⧗#*-◝き웃)4 sオ$t◝❎さサ◝いす>ぬ◝R[X>b◝Y░…◝U░1'◝W[r◝⌂あ%eJZJZI-59█*5$◝さ}◝█さ▒k ◝Qき◝V⌂◝VU*-◝き웃4!◝▤❎◝★웃#●⧗&E6+!◝}█#9█*#&]KU'd ♥.E◝✽S959W&◝XTx&l6!た░&◝X✽]&◝XX6",id,x,y,bn,aC)
end
dr={
emitter_idle=88,
emitter_fire=92,
ft=112,
fu=113,
fv=114,
fw=119,
fx=120,
fy=121,
fz=122,
}
function fA(ds,x,y,flip)
return z0("@!1'◝V[r◝☉あ%eJ█JW*%)$つ#I%%*#I-%*%●⧗Z9W9#959█9Z$~r◝WA",ds,x,y,flip)
end
function aD(ac)
return aL(ac,z4)
end
aX=z4("ag:50|br:25|jump:0")
z0("@!1(◝✽zゅ◝Y[ [*#$ユ#eC;◝zさ◝…え◝ˇ▤h#*-◝OTd!ト,(◝✽zゅ_ ◝QO=$Y&ョ0$ろ◝▥あVも")
fB=aD("mass:1|ap:1|w:6|h:9;mass:2|ap:2|w:7|h:11;mass:4|ap:3|w:8|h:13")
function fC(aV,cm)
local bI=false
if aV==9 then
while stat(30)do
local ch=stat(31)bI=bI or ch=="f" or ch=="F"
end
end
local cn=stat(28,aV)
local ah=z3("@!'+H +',H',rrU!✽Vも",cn,bI,_ENV,cm)
_ENV[cm]=cn return ah
end
function aN(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bJ()
return z0("@!♪( やnW$◝さB`,H'B&w6み.8N53;ˇ◝😐▤*-$め#ヌ◝░あ◝[░…サ1( ◝✽jC-;◝j] /$}#ょ&qK4!◝^さ🐱m&[0◝☉] +!▤#◝[Y●ゃp◝gさカ…i>N◝Z☉*#&う0A●⧗そ$tVを…M&MK◝|さを…jeC;ˇ◝😐▤h5カk l$~わも")
end
function bK(au)
for h in all(au)do
if z3("@ 'G9%$◝さ☉◝えさ+!◝✽p#",h)then
bJ()
z0("@!1(G{C%{*%8$め#I-そ3-;◝☉] B!▤#I%59%9p◝😐す.DNそナ:Df:@ぬ53-ゆ◝♪す.★▥{3;ˇ◜!o,H あ.SちよI-%*░$Y#eC;ˇ◝おくC;ˇ∧('∧!◝^す=8S-3;◝zさ◝…え◝ˇ▤&◝VZQi.D◝✽A",h)z3("@!'Gn%◝UV$~HP")
return true
end
end
end
fD={"was destroyed.","was chopped up.","was shredded to bits."}
co=aD("x:16|y:26|ar:1;x:176|y:36|ar:-1")
aE=aD("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function du(h)
return z0("@!に<_('☉ +!^,('∧H + AB('ヨ ,!o,('◝♪す27◝ZY$~!◝VA",h)
end
function cp(b)
for h in all(aE)do
if z3("@ ('☉((☉!◝`_#I%そナ.Ssさ$Y#3#y3#&M6!◝^_#",b,h)then return h end
end
end
function fE()
return z0("@!♪( やnの$す`🐱サに❎ヌeC-く7C-p◝f] B!◝あ∧メ+!◝⌂⧗ネ+ +!^,!◝}█#eC-;◝웃[<◝Z░1(Gゅ◝Q[ +!✽Vを1( ◝☉◆ラ◝❎😐h&え0◝m[カ♪( ア*Z$◝さB`🐱A●⧗%4!た%❎Jも")
end
function _init()
run=nil
z0("@ 1( u ◝Qき◝V⌂◝S☉*%$◝さ▤◝❎★◝웃さ▒&◝R웃0!◝⌂h-")
if z3("@  d!◝いうホ%n%+!▤#")then
z5(_ENV,"dA:n|fI:t")cq=true
bo=100 dv()
elseif z3("@! d!◝いうホ%n%,!▤#I-Zナ.ら>$す`P")then
bL()
if z3("@  d!◝いうホ%n%B!▤#")then cr=z4("aH:0|bh:1")reload(0x3100,0x3100,0x1200)z3("@! ⌂ 4 ⌂!◝ˇえ◝い◆◝♥さな")bM()end
elseif z3("@! d!◝いうホ%n%ョ$す`P")then
dw()z3("@! ⌂ 4 ⌂!◝ˇえ◝い◆◝♥さな")
end
end
function fF()
if (bd) reload(0,0,0x3000)bd=nil
if (ae!="dead") run=nil
z5(_ENV,"ad:1|bh:1")
aa=z3("@  8*の,!◝☉d#")
z5(_ENV,"an:e|bP:e|aH:0|bo:0|v8:f|p_before:f|v10:f")dz=0
fG=z4("x:84|y:80|w:24|h:28")
z0("@!1( u'+<Ma!◝けV#マ.Sノ◝さ☉◝jさへ",_ENV)
fH=z3("@ </ほ(Gy*#d!^,(G{*%_!o,!◝けU5")
z5(_ENV,"ae:splay|v20:n|dialog:n|v0:0|ee:44|gd:104|ge:e|gc:e|fade:0")
v1=nil v2=nil
z5(_ENV,"dA:sintro|v16:1|fI:f")
cq=false f_before=z3("@! 😐*の$ろ◝う✽VP")
bN(1)
if (run.bp.intro) dA=nil
if (run.bp.delivery) cq=true fI=true
z0("@ 1( u!◝😐★-マ)?◝●∧-")
z3("@! 4 E4 ⌂!◝ˇえ◝い◆◝♥さな")
end
function aM(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fJ(n)
return z0("@ に'+ ◝QOa!◝^さ,H'+ +H ⌂&70f2)◝⌂SI-%*5",n)
end
function dB(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|q0:t|tread:0|q1:0|q2:0|gp:0",x,y)
end
function cs(dC)
local ar=0
if z3("@! 😐*Z$ろ◝う✽VP")then ar-=1 end
if z3("@! 😐*そ$ろ◝う✽VP")then ar+=1 end
z0("@ 1(Gく◝きす)8_ 4 ◝QO_!o,'+ ◝TO,!ト,&😐0!ov2N◝Zˇ◝◆☉5$Y#",ar)
if z3("@! ◝UUn%◝TZ$p◝eさ,H'+(Gゅへ")then
z0("@!1(Gくは 4'+!o,(◝✽z◝さ…◝えˇ◝▤]!トP",dC)z3("@!'Gn%ソ$~HP")z8(17)
end
z0("@!1(Gゅ🐱 4(Gゅ, +!o,!リルP")
end
function dD(be,bO)
z0("@!1(G◝さうりア&QQ3;ˇ☉!^,'+!o, d!◝FさP",be)
if not aa.q0 then z0("@!1(Gゅi)8_ +!^P")end
if z3("@!(Gゅ4H','+!✽Vも",bO)then aa.q2=5 end
end
function fK(dE,p)
return z0("@ 1'◝T[r◝⌂d%eJZh#*-◝OZ_!ト,(rリ◝いい$レ#$ろ◝▥あVを1'◝V[<q3#y35さ*#&◝S✽6o,((∧(r◝♪す.イ◝TTさ35よ3#;◝あ]'♥T8◝●✽◝▤]!◝けUそ●C-;◝∧]'a!アメ▒♪((◝う웃◝ˇ▤◝❎あュ∧!✽V◝R[◝X░k!◝웃q-❎◝[X◝░あJW",dE,p)
end
function ct(b)
b.dF=b.x+b.w/2 b.dG=b.y+b.h/2
for i=1,6 do
add(bP,{x=b.dF,y=b.dG,
vx=rnd(2)-1,vy=-rnd(2),aF=12,c=10})
end
end
function fL(au,g)
for p in all(au)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.aF-=1
if p.aF<=0 then del(au,p)end
end
end
function fM(b,c)
return z0("@!k<j3%y3%{3%さ3%よ9#$~r◝WA",b,c)
end
function dv()
return z0("@ ♪( やnW$◝さB`🐱サに❎ヌeヌキ◝え∧◝O☉◝❎∧◝웃さアh$ふエ%ょCキ◝え∧◝O●◝▤さ◝😐◆◝⌂う◝いす.S◝Y[AeC-;◝웃[<[eC-t◝◆⌂◝う🐱◝✽😐◝웃[ X.E◝Yrh%●hZ$~わをに❎&◝UT/◝X░1( ◝おR◝T[ E")
end
function fN()
return z0("@ ♪(◝あえ◝∧O◝●▤;ク◝◆☉◝웃∧◝う[◝U░1( や⧗%◝Y░に❎ゃ●J-n%ほ!◝けV#eC;ˇ◝おきh-●⧗#4!た%")
end
function fO()
return z0("@ 1( クC-て◝♥] +!^▒♪(Gて◝か[◝X░k( G*-◝OTd +!◝♥え5●ゃ◝さ☉◝jさX2@◝Yg$ゆ◝mさをに❎◝[XeJ%Cp◝iさ☉(◝⌂iさ*#$レ#$Y#3;ま.L◝⌂N#eJ#C;ˇ◝き░1(GyC;ˇ☉ 4X2お_'+(Gy$}#*#$ん◝◆☉5$Y#&か0◝おす:7ち&◝WZQ(G◝さうりア&QQ3;ˇ◝おき$Y#*█$◝さF&EKは(G{3;ˇ◝おく웃◝R웃K&◝☉⌂z&8z◝くす)8f2?f[?◝☉く3;ˇ◝♪すT@ち0$め`🐱w&◝X✽K /f2b◝✽N#웃◝✽VK<l$~H▒…w웃◝✽UK◝◆す]bぬ$}#$;◝●い%*%$つ#I◝さすqc◝Z▥◝Q[◆●ゃp◝pさカ…◆")
end
function cu(b,ay,dt)
b.x+=b.vx*dt
cv(b,ay,dt)
end
function cv(b,ay,dt)
b.y+=b.vy*dt+ay*dt*dt/2
b.vy+=ay*dt
end
function dH()
return z0("@ 1( ◝😐dh-3;ˇ☉(Gさ*#$レ#$Y#*█U!o, け, M_!o,!◝ˇ◆メサ1( ハ◝ˇ🐱は( やn#,!▤#I%WナOb◝Zく*そX:E◝●∧#I-%*-")
end
function fP()
local bO,be=aa.q0,aa.x
cs(1)
local g=0.36
local dt=1/4
for i=1,4  do
local dI=z3("@!(G{3;ˇ◜!^P")
cu(aa,g,dt)
if z3("@ (Gy*░$つ#")then z0("@ 1( u'Gn#B!◝けV#")end
if z3("@!(Gy3;ˇヨ!^, wU!◝`さP")then z0("@!1(Gyh%ノ3;ˇヨ!o▒1(Gくチ へ")end
if z3("@!(G{*%d!◝^さP")then aa.y=16  aa.vy=z3("@! 4(Gく∧!リルP")end
aa.q0=false
if z3("@!(G{3;ˇ◜!^, /_!◝`_#I%53;ˇ◝おく*-$め`P")then
local bQ=cp(aa)
if z3("@!(Gてヨ!✽V+H','i.7◝☉T9#*%0$つ`P",bQ,dI)then
z0("@!1(G{h%03;ˇ◜!oP")z3("@ 'Gn#+!◝けV#")
elseif bQ then
aa.cw=bQ
end
end
if aa.cw then
local h,av=aa.cw,aa.x
z0("@ 1(GyC%y3;ˇ☉&x0'ヨ!^,(Gさ$}#$ん◝◆☉5",h)
if (aa.x!=av) aa.vx=0
end
if bK(aE)then break end
end
z0("@!1( u'+',!◝☉f#マ.Lノ◝さ☉◝jさへ",be,bO)
end
function dJ()
return z0("@!♪( ア*5$め`🐱◝U░k!◝♪웃-◝░あ◝[░…◝U░♪( やn█$す`,H B&w6う&けwa!▤#◝[Y●ゃt◝きす=8◝YYeJ%h#_ け$ろ◝う✽VvT/シ>?_H'+'+H',( ◝▤🐱◝●웃◝⌂❎り$ふエ%C▒1( ◝☉cheC-ゆ◝❎[(◝✽z;◝😐░k'4<タ$~H▒1(GyCp◝iさ☉(◝⌂iさ*#$レ#$Y#3;ま.L◝⌂N&◝T웃Kは /_(Gよ$}#●C-;◝✽]<ウ&◝W⌂Kr◝あえ◝∧O◝☉❎ロ;◝☉[XQN◝Y░k!◝⌂p-●ゃ◝さ☉◝jさ&◝●웃0&◝웃T0&◝S●Qに❎&◝웃✽K&l6'を◝◆す]き◝YS◝X░k!◝😐✽웃◝W웃0ウ웃◝VWRこケワ★fケc◝YTiR7f>)ら%3-p◝h]H +( ◝☉か$p◝|す6き◝YT&◝Y✽0◝⌂jヌ◝U░k!◝⌂v-❎ヌと◝U웃x|&◝W⌂0ソeC-てk( ク*%$Y#●ゃp◝rすAE◝Zおm&00*%$}とスz&や0ゃをに❎ゃ&S0◝おRB 4!◝^_#ゃ◝U░1( や⧗#◝Y░…◝UU◝░あ◝[░…ソ&しRvA8◝ZVカk!◝⌂q웃◝VZ0F&◝SZxv2Sセ●ゃp◝yす2Sこ]お◝☉V$◝さB`🐱◝VX◝░あ◝[░…◝VX웃2◝R●1(Gt◝▤[ 4(Gt◝▤す]き◝✽]!リ◝きすMNシ/ワソサに❎⧗サ◝◆すOE◝✽Td!◝Fさ, i2N◝ZX●ゃキ◝∧☉-$p◝lさ+r◝♥❎ふ◝웃き◝う🐱◝▤❎◝あう$p◝mさとノ0&|6◝[すうcf2S◝♥N#❎⧗ミね/◝Y∧*%と◝♥웃0$よま◝R●?◝✽j3;◝zさ◝●あ$めと★0,( ◝♥▥◝すT◝웃X6◝XV웃モ0◝▥すスE◝☉R-n#こ◝T☉cbp◝すT◝UT6#_ ◝すU◝WZQ1(GくチXケL◝YX◝V░k( ◝●r*-◝OQ_!◝⌂n#ょhのn54!◝⌂e#◝[X◝Z░k!◝⌂t-❎◝[Xこ◝UXき◝Yけh-3-◝さ☉◝けすケむP")
end
function fQ()
return z0("@ に(Gゅ4H'B( G3-p◝i]!◝✽o#")
end
function fR()
return z0("@!♪( ◝☉cI-#3-p◝k]!✽V+H B( やnW$◝さB`,H ,!◝⌂s-&◝S☉q◝j] 4!◝^_#ヌ◝░あ◝[░…サ1( ◝●❎C;◝zさ◝✽😐3-ゆ◝❎す>EノY#$んっ#eC-;◝j[ カ1( ◝☉けh5カk [$~わを♪&◝UX6◝✽z;◝😐]!◝`_#Jカk!◝☉お-❎Jへ")
end
function fS()
z0("@!1( u'◝⌂i*%$ふエ%$◝さ웃◝…さP")
local cz=dz>0
z3("@ <▥3p◝iさ☉(◝⌂i{9%I%%*そI-%*%+!たZ",cz)
if (cz) z3("@!<え3p◝iさ☉(◝⌂i{&T0 _!^,( ク*5$◝さF#$Y#$~r◝UA")
if z3("@!( ◝☉c$ふエ%I%%$p◝sさ4H'B( やnW$す`P")then
if z3("@!( ◝⌂kI%53-;◝j] 4!◝`さP")then
z3("@!<◝TT3p◝iさ☉(◝⌂iさ*#$レ#$Y#*5,!o,(◝⌂i{$~rな")
end
local bR="["..bo.."/"..aX.ag.."]"
z3("@!<q⌂'+(◝⌂iy3p◝iさヨ ,!ヲ,!^,'+!◝Dさ+ ,!ト,!o,(◝⌂i{$~r◝UA",bR)
end
end
function fT()
return z0("@ 1'◝R[( ◝⌂zI%5*-*%4!o,H B(Gさ&w0^▒1'🐱 M3;ˇ☉'+!^, け, M$}#$ん◝◆☉5ょC-;◝웃]<◆$す`,H'B( ◝おQ*%F$め&ケmウ4!◝^さ🐱◝V░1'🐱( ◝😐d*█U!^▒…◝V░1'◝T[(G{*%a!o,( ク*#a!ヲ,!◝い◆◝∧さ+ B!ト,!^vKs◝RB`🐱◝Z░1'◝T[ タ95*%>&◝☉♥6…◝Z░1(◝⌂jyCp◝jさ☉',(◝⌂jy$}#*-◝ORみOb◝☉いCp◝jさは(◝⌂j{953p◝jさ◝くす>@◝♥S&スR")
end
function fU()z0("@!1( u( ク*Z$◝さF#*#$つ#I%%*%⌂H + w3p◝jさ☉( ◝😐d$}#$p◝⧗あ%*の$}#3p◝jさ∧( ハ◝ˇ🐱◝くす2ち[&MK◝いさな")end
function cA(bq)
if (not dK) z0("@ 1( u<Md ◝Qきb)*#:_!◝😐❎5")dK=true
z0("@ 1( u ◝Qき◝V⌂◝VU*-◝き♥4!◝▤❎◝★웃#")z3("@!<q_'+ 4!▤#I◝さす./◝YV-W9%*█♥2.>,HX.き◝✽けrP",bq)z0("s:2|0|_:0|0x5f54;0|0;4|poke|2")
end
function cB(dL,bS,c,bq)
z3("@  4 ◝XS*%ウ&O64!り◝♥う◝⌂◆◝⧗⧗Wナ2むせ%$キ◝웃♥Va', か*そ_'+!◝😐😐Z",c,dL)
if bq then cA(bq)end
local y=89
for aA in all(z3("@!'+<qほ +!✽V+!◝い▤◝⧗◆Vな",bS))do z3("@!'+ か9#*そ$t◝😐さ◝UA",aA,y)y+=7 end
end
function fV(aG)
return z0("@ k'+ +!◝}█#9%*#&]zい)?◝웃U&]0!◝♥dZ●⧗5U!た%",aG)
end
function dM(line)
cB("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fW()
z0("@!1( ◝おQC-く4 +!^▒1( クC-てシ.N◝✽A")
local t=v0
if (t==270) z0("@!1( ◝おRh█,( ◝😐d$Y#eC-く🐱 /4( ハ◝ˇ🐱∧!^P")
if (t==450) z0("@!1( ◝おTC;ˇ☉ _!^,( ◝😐d$}#eC-く◝U[(G{3-て◝✽ˇ◝🐱く$}#*#あ2お◝웃V&し0&◝UYqみ:s◝XA")
if t==180 then z3("@  ⌂ M)*そ$ん◝えい◝◆♥5")end
if (t==90) dN(18)
z0("@!1( u'◝😐♥*-$p◝nさ▒&wQ◝웃] ◝QOM$p◝nさP")
if t<270 then
z0("@ 1(GyC;ˇ☉ 4 ,!o,(◝⌂iy3p◝iさヨ ,!ヲ,!^,(G&|]◝Nす.L◝Yき$}#*#$ん◝◆☉5$Y#")
elseif t<450 then
z0("@!1( u'G*-*-◝OQw$}#*%$て◝えさな")
z0("@!1(Gゅ◝Q[ +!✽Vを&[0i)8_ +!^P")
end
if z3("@ '+ ウ4!◝`_#I%59%*ZF$つ#",t)then
for b in all(an)do
z0("@ 1( u'+ 4 ◝QO.,!o, +!◝♥え5",b)
if z3("@ ('∧ 4 [$}#$つ#",b)then del(an,b)end
end
end
dH()
z0("@ 1( ◝⌂✽ヤh-9%*Z7$}#*█$レ#$p◝⧗あ%*W$ん◝◆☉5",t)
if (t>=555) z5(_ENV,"an:e|bP:e|ge:e|gc:e|dialog:n|aH:0") run.bp.accident=true ae="title"
end
function dO(x,y,r)
z3("@!<ヒ9%9#9595*#$レ#$~r◝VA",x,y,r)
end
function dP()
return z0("@!1'◝R[( ◝おQょJ%*の4!◝^さ🐱み.Eひ$◝さF#*5$つ#◝[V●⧗5d( ◝웃웃3-t◝☉]!た5❎◝[V❎J◝V░k<◝TX&ね[1'🐱( ◝웃웃eJ5◝[す2s◝QL#*%$}#ょJ#95$つ`🐱m●⧗5_',!た#eJ#J#*5,!^▒…◝Z░k!るフ-●h%⌂&?Qo, 7$t◝●さな")
end
function dQ()
return z0("@!♪(Gゅ, 4!◝`さ🐱サに<◝TZ❎ヌマ2/8⧗◝░あC;ˇ◝おき$;◝●い%*-◝OR$め#I%%nZ4H +<か❎⧗&◝UU6+ B!◝^_#◝[Z◝░あ⧗Z▒…こ27◝Yお∧ 4 ◝QOa!o,!◝^さ🐱M◝░あ⧗Zサ…M&◝S⌂z◝OV$め#J◝V░に<◝UU❎&R6◝VA")
end
function cC()
if z3("@!( ア*%$め#I%53;ˇ◝😐▤*-&wQa( ク*Z$◝さF#*#$め`P")then return end
local cD=dQ()
if z3("@!(Gく☉!◝✽●◝いさ+ ◝QO+!◝`さP")then z0("@ 1( ◝⌂zC;ˇ◝おき*-$つ#")end
local id=z3("6|46;4|z4|1")[cD]
if (cD=="run") id=2+z3("@ (G◝さうりア$p◝⧗あ%")%3*2
if z3("@ ( やn#,!▤#I%53-く4 ウ4!◝`_#")then
dR(aa)
return
end
z3("@! 4 +!✽V+!るフ#*%aX.sも")
local flip=fX if ad>=3 then flip=aa.vx<0 end
z3("@!<j4'+(Gy$p◝⧗あ&]0◝くす)?ち#3-;◝☉] +!◝`さ,H'B( ◝●♪*-$つ#$~r◝WA",id,flip)
end
function bT(h)
return z0("@!k<◝UX3%y3%{I-%*%m3%さ&w|◝♪す.7◝ZY$Y#*%$}#$~r◝V░1'🐱('◝き░1'◝T[&◝WZK◝かす>せカ♪','B!◝^_#◝[X●C%さ*#U!▤#I%%*-&86U( ク*%_!ヲ,('☉ ひ$レ#&◝W웃x◝Fさ, U!ト,!◝⌂⧗ネi27◝☉L#9#&◝⌂●m Mfm/ツR8s#&◝⌂☉6◝ˇ◆◝∧さ,('◜!◝⌂い웃Q6', M_!^▒…な",h)
end
function fY()
z0("@ 1( u 4 qU!◝😐◆#")
for h in all(aE)do bT(h)end
z0("@!1( u +( ◝⌂✽ヤ*-$め#I%%*-I-%*%$◝さ▤ラ#マ>おノp◝uさへ")
for i=1,2 do
local p=co[i] local dS=z3("@!( ク*%$}#*5d!◝FさP")
z3("@!<j+'+ B( ロ◝きう◝🐱▤◝❎あ◝う]!o,!▤#I%59#*█$つ#I%%n%しI-%n%◝VT35y9%*%&かR+ mI-%*#$}#35{9&q6▤#$~r◝VA",i,dS,p)
end
end
function dT()
local aB=aX.br/5 local aO=4+aB*9
rect(3,2,aO,10,7)rectfill(aO+1,4,aO+2,8,7)
for i=1,aB do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aH/5 and 11 or 5)
end
end
function fZ(dU,dV)
if z3("@  ほ<E$p◝eさ,H'U'+ +!✽V+!◝B_#",dV)then dU()end
end
function bU()
return z0("@!k<◝UY3-く7*█♥)きセ◝さD%*#$ユ#$}#$~rな")
end
function dW()
if (ad>=3) dX()return
if z3("@ ( やn█$す`,H B&w6う&けwa!▤#")then dY()return end
z3("@! , mB +!るンB B m♥.D◝♥A")
if (ae=="dead") bU()return
if (ae=="title") z0("@!1( u!ハ◝ˇ웃◝あ✽-マ.E8W◝VV$t◝ˇさも")return
if z3("@ ( やn#,!▤#I%53-く4 ◝UV4!◝`_#")then
z0("@ 1( u!ハ◝ˇ웃◝あ✽-マ.E◝YS-く4!◝😐ˇ%")return
end
local dZ=z3("@ ( やn#,!▤#I%53-く4 S$め&けmAa!◝^さ,H',<w,!た%I-%*-")
if ae=="accident" then ea()end
z0("@!1( u( ◝😐d$p◝⧗あ%9%$Y#3-て◝✽ˇ◝🐱く&ッ6!ハ◝ˇ웃◝あ✽#マ>cノp◝{さへ",dZ)
z3("@! 4 +!✽V+!るフ#*%aX.sも")
for b in all(an)do
local a=dr["battery_"..b.ap]
local sw,sh=b.w,b.h
z0("@ 1( u'+ [$◝さF#*░$ユ#ナ.S◝●P#$p◝⧗あ%&lx,'B(!◝きす2)オZ{&zxヨ(!◜!◝いいャ░",a,sw,sh,b)
end
palt()
for p in all(bP)do
z3("@ '+ ◝NU9#$Y#&]0B!^,!◝⌂c5","spark"..z3("@! 4 M3%;◝h]!o, B!ヲ,!◝⌂⧗ネ+ B!◝ˇ◆メな",p),p.x,p.y)
end
if ae=="accident" then dP()end
cC()
z3("@ !ハ◝ˇ웃◝あ✽-$◝さ▤ラ-*#*%◝TT*%$◝さ▤ラ5*5*%ス&[R")
z0("@!1( u!◝⌂w-マ)?ア◝vさへ")
if ae=="play" then
if dA then eb()end
elseif z3("@ ( やn%⌂!▤#I-5ナ.Sオ_!▤#")then
dM()
elseif ae=="accident" then
ec()
end
end
function ga()
return z0("@!♪ ほ<F$p◝eさ🐱meC-く[&00*%$Y#eJ%C-◝さ☉◝c]<せ$す`,H'+ dH + サ◝◆す:/ち%$め#J▒◝◆す:)◝●S$す`🐱◝X░1( ◝⌂kh$ふエ%❎◝[Xeヌキ◝え∧◝O●◝▤さ◝☉c&ッQ1( ◝☉ch&◝●R0◝Y[ 😐*の$ろ◝う✽VvRbS&ッ0◝UU&◝R☉K…M❎Jな")
end
function eb()
return z0("@ 1'◝R[( ◝おRd( ◝☉cnW,!▤#I%%*█I-%*-$Y#●ヌt◝⌂さ+!◝⌂x%ょJ%*Z$す`🐱◝V░k<◝VT$~rを…i2D◝✽V&タ0◝Y░k<◝VU&タjf2Dsをk<◝VV&ウR")
end
function dN(y)
z5(_ENV,"gc:e|ge:e")
for i=1,12 do
z0("@!1( u'◝😐♥nWd( ◝웃웃3-t◝☉]!◝あ∧メ+!^,'+ f.D?-◝OV&q6 ◝QOね$}#*-*-◝OR&スRo, _ ミ:N◝⌂U~!d!アメP",y)
end
z0("@!1( u( ア*5$め`,H'+ ◝VYI-%*█4 B!◝い⌂ルP")
for i=1,32 do
z0("@ 1( u'◝😐웃n%ウ3-◝さ웃◝웃]( ◝😐☉$キ◝∧☉%$Y#9%*W&[6 ◝SOa!o, v.8ち#*5$◝さF#*-$す`,H'+ /I-&◝U웃6◝けU█$;◝☉☉#",y,i)
end
end
function gb(y,t,ed)
for p in all(gc)do
z0("@!1( u('☉('∧('◝あ] [4('◝✽h$}#*-◝OQヒ$ユ#$Y#&l0 D$め#I%%*WI-%*%$て◝◆あ◝♥⌂◝◆⧗ン◝UA",p)
end
if t<40 then
local r=z3("@  + ◝US9%*-◝OY$ユ#$}#$ん◝✽き#",t)
for x=ee+8,ee+gd-8,ed do
dO(x,y,r)
end
end
for p in all(ge)do
z3("@ <jU('☉('∧('◝♥]!たZ",p)
end
end
gf=aL("Dr.Red|Hey.|8|96;Dr.Red|WALL-E!|8|96;Dr.Red|Move it. Or do you\nwant to end up in\nthat shredder?|8|96;Dr.Red|Use|8|96;Dr.Red|Go collect those\nscrap batteries.|8|96;Dr.Red|Move, move!|8|96;Dr.Red|Got them all, huh?|8|96;Dr.Red|Take them to the\ncharging station.|8|96;Dr.Red|Press F to deliver\nat the station.|8|96")
function gg(bS,x,y,c)
if (not ef) z0("@ 1( u<◝VX*-◝きVD4 ◝Qき84!◝😐❎5")ef=true
print("\014"..bS.."\015",x,y,c)
end
function gh(x,y)z0("@ 1( u け9%*%,!o,', &z0!◝⌂い5",x,y)end
function gi(aG,aC)
return z0("@ k<◝VY9%*#U!ト,', _!ヲ,!◝♥웃◝◆⧗%$~rサ♪( ハ◝ˇ🐱∧ 4!◝^さ🐱◝Z░1'◝T[ 4 ◝UT,!o▒1'◝U[ 4 qU!o▒♪'B'U!◝^_#◝[Y●⧗Wほ'B!た#eJ5J5&◝T●6^▒…◝U░…◝Z░k!るフ-",aG,aC)
end
function eg(b,eh)
if (b.ei) return
z3("@  4 +!✽V+!るフ#")
if b.w==4 then
for x=0,3 do z3("@ <D9%3#y3#p◝⧗◆◝▤]H'B B'+!o,H +'+!^,((∧((◜!たW",x,b)end
z3("@!<む3%y3%{$~rな",b)
else
z3("@!<◝WS3%y3%{3%さ3%よ$~r◝VA",b)
end
palt()
if eh then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("@!<ja'+((∧((∧ ほ!^,( ク*#$◝さF#$Y#$~r◝UA",x,b)
end
end
end
function ej(p,ek)
z3("@!<◝WT3%y3%{9#$~r◝UA",p,ek)
end
gj={"!!++++!))!$$!VVD5!EE!YY!Yゅ_(☉g#&s くちl=, ム='=ち9て!ラ.W8&█ フ!%.B#*ん ら あ@あ=あて)/トG@ロ;GLテ G;u=あて./◝CG;あ;GL◝N /1/😐G1/█Gり 92/り/😐G◝C/😐u4!$5MDモ$け5i5-ら5|M る$けM けM+にる5i56ホ5|Mに けMるM+i-f5iB(*よンT!%@ i◝8+ n-n5n◝,i5&i5nソュ ●1<(&e,ワ!♥.fMnM7i5$|5nM$K-bK<1-dト,Gム1L/ミG'/り'/◝B/りたG#/◝!/◝2u5く#5G◝2u'/k'G◝0G❎u /◝!/ミu;く(5G◝2Gk!ヨ@fK25nM 1け5モ$けM+ る5 ホM$i5iM bK●5fMKる5モ$ホM+ けシけM$ホシb1n5f51 けシ に!ヨ)らイn◝8&ホM K●◝ K$らイ る5n◝8+$らシ$f◝,&らM 1fソKM$らシ6◝ i5fW)?*nM/█シ1I░2け0ソi5nM+*け&n5e█5K n5 K50けei5n5+9i |$i や&f fM1$●ュb5n i |&n や5i や+ f$5|$f$や6b$fシめ2$●5fF(J:コG!み. 2M ら █M$2 iM&f I◝K)!●2| ● █5f █MDnM にiM&|M6█5●MnM$にn▒ア)nM2$にfM&iP8 …=あ!6. イ2&っイ-◝ 0ミ$イ6っイ$ミ 5+◝42-っ◝4-ソ3ミ$イ-っ◝4$ミ$5+ b+ぬD;+3Mとラ3W◝5*フ ◝`!L.◆イD◝_W(3ム==2!2.+P ?r *B##<#JB#JB#JB#JB#JB#JB /ちななな!))!&$え6えg *B##<(#v,p, {( 0(う# H & う, & w ⌂(& {((ゅ H 웃 ソ!れゅ$'3N ' っ◝7<,Y&' ⌂'さ.E:さw( (:え ◝Q:!$;⌂'す:Eす5`Rえ2す'◝]2wE:◝E2!∧2さ⌂:え Z2P, 99u9り$}:$9キ9H/オロdAEd/エロ9&'l('9 ❎9SG!レ.A4`#え ' #F,?99 0(!S.レ ' w6に|6P8*レ!せ)Iq)M^4`<K W'ナ◝)$n+3n$.!◝(%R4へ'メ.$2++ 2$.-<'*`$S$◝ !◝'&か/!◝PMす!◝'$A'`<'/+dH/エあ0か<'3kw$き0キ$w '!◝OE^'I|$. C<'*9 u /!3=#EXN./7_4Rウ$QK#A Q4NNA%dS]おWZ&*!&)IふU`a%#&2 C|$F%#&#I◝V22C$y$C!%L!❎6b$'|.&, <6pF4 GH#s]d#Q♥/_1]◝>E3Eも$ぬせ2<83J🐱u9!や=やすN:wy Z&2&Zy!Y2▒モ$R4#4A4BセD*b1b$'●♪ルb1や.2P4&ワ&C2C&y'!◝B.9u!そ@.2P4/eEもぬ/)#/T/ /#0/-:-/#H<5*p9S]#H&GA0(3 0:😐#✽1Q53?$|ぬ◝?5$mI◝=), O|,X[OZ' .$'[2['$.!7)7b&IヲゃX[23f g4p9!チ@☉2a4Dひち 0(u sHXカゃ웃 0#0 G#049▒◝*C!は) 'S2S!$2!は)n&h<1Rヤ /H#Hス#0<4pm .F4?rC W4?9S(Q4?J$ミ$◝%!~U3C ' ' h&CF1]9 🐱Y,!ナ@!は2h<13◝aり'!はEm7h&'(#h!ニOy!ノLyFれDンて!|.#('EG('Eユ,$wb13' C$( C!%)!オ$タ$1$タ!❎E a⧗-r1░のワ N Q1#3<LJp(0<1]A$◝C!やc3m (# CX◝<C0IトK!を$Q)R◜!わ$ タb1i*(:$'bぬ*2'<z#Td/❎✽つ,9!そ.!))Q# ✽9つd/▤_M**#9#Qむ-へえojむ/ケつ 9u!オM.2ルb1レ*Z&'!ト.ぬ◝Kしユま)!る%:5P5D?I◝.;レ3m/Fし/り9S3<お*_◝'3░IホゅIい;!や2X∧Oレ. '*◝7F)RQウot)のj##<)Gニ 0 ンT!s:◝&🐱M!◝+웃 EQ:G[9/Hサ-@$'サ☉2!◝+チ◝cれN!を◝5N:j)]6◆あい<)ヒ/)_#R=!オCへ4&マ!i@wBる-GN:タ_ /d ✽H ✽H!せC<(&v◝3]  0'0'!))!$$!&&!;@2 Z^ H A.2. .EA ^9wN A$. ⌂ ⌂ .$P8-d 0 9S!2.!◝(.k8Is)9H!2. !チ) Zm お hP)&ゆ ネB)&ゆ+-h hZ$h.&h!☉@!|. C.F /9#WOG8,&'&8& 0'&'&'& 08&(う,(!y=☉P8DW,&?!O@!◝5;!OO!&ゃ!◝N$ f$fF *B##<((<#JHud8d8!))!$$!&&!OUPVoF##=ゅ&{Y&{Y!;;&{うy!&M[+&'F *B##<# e &=00 H!;;!%%!%E& ソ F#3_##<((<(#~ '?# !⧗;!EE!YY!YZ& S か/9:!Y5!%%!66!6h& S)s!Y=!EE!YY!YK!そそ!ゃし$っっっイF8p◝0 K!ゃ50#35+++&5a(Rめ & 🐱 %!ゃ5-#◆,&コ!YC*( '6#W#Dコ % コ(◝)#T#7#T(7(7#T 7 7(た ◝%!∧C9( '$:_#Dり#Z コ た ▤ ~!🐱.1 1$1&<4?r#?つ k!むC/( ' #j#Dk し コ#◝)!7シK-5!0Oj4DJと#?pj5メv'#5 Pす/◝V0コ ◝!I/.!i2$P4/ひ◆b*◝9!れ.なほを)EXヨ;vせ-りPz/B#*へ⌂o░&","! ++++!))!$$!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%?2!$;65+92?K-ˇ-ˇ-1 <##1*13ˇ-ˇB8/◝# は![.!))1 10131Q,&と(-◝D ム )0キ웃 は#▤!オ@!∧2P)-ひT10ト{  ◝Z!せ=!◝?;!☉)7!わ⧗92r$ と) つ(!))オIY=*5I|$!$$!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!%%!$$?"}
function gk()
el=aL("@! 4'4(4r4 +!+ ,!, B'B(BrB U(U ara d!d<+◝Xさ4わ4◝Zさ4/-n#n5nZ◝]X5◝]Y5◝]Z5nWn█nそ◝]X█◝]Y█◝]Z█9 dM-9<+M%9<,M#9<BM59<UMZ9<amW9Haq█9わ4け-3 4l-3(4w%9わ,w59◝ZさB753'BwZ9わaw█9◝Zさd7█3'd◆█3!4ね-3<+ウ-3!+😐%3!,😐#3!Bね53<Uウ53!UタW3!aウW3!d😐█◝]T'4え-◝]Tr4ス-◝]T +E#◝]T'Bえ5◝]TrBスZ◝]T!aE█◝]T'dえ█◝]Trd◝TW%◝]T◝Xさ4ョ-◝]T◝Zさ4@-◝]T<,◝TW5◝]T<U◝TX5◝]TわB◝TZ5◝]T<a◝TW█◝]T<⌂◝TX█◝]Tわd◝TZ█$ d◝UT-$r+◝UT#$rB◝UTW$r◝WA")
end
function gl(cx,cy,aY,aP,c,em)
local ca,sa=cos(aP),sin(aP)
for p in all(el)do
if (p[1]<43 or em) local dx,dy=(p[1]-20)*aY,(p[2]-3)*aY local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aY-1),y+max(0,aY-1),c)
end
end
function ea()
return z0("@ 1'◝R[( ◝⌂✽ヤょJ%*-$つ`🐱◝U░に❎ゃ●⧗█U'+ ,!◝`_#I◝さす>)◝YV-%*%&◝ST◆a'+ い2えう&◝WZ◆&◝ST◝R●&◝✽⌂0あ2▥◝✽Z&◝ST◆d!た░")
end
function en(t)
return z0("@ 1'🐱 4'+ ウ4!o,!リル▒♪', D$つ#ゃ◝░あh-◝OVナ.S◝●P#$ユ#❎ゃ&ス6M&ヒ0ミ>F◝Y░◝…す)b◝✽]&O0+&ER◝Nす=★◝Qˇっ&◝V⌂0$Y#",t)
end
function ec()
return z0("@ 1'◝R[( ◝おQょJ%*#L$つ#◝[YeJ#J%*の4!ヲ,!◝⌂⧗ネ+ +!^▒k',!◝☉o%ょJ#*5$す`🐱◝X░k ◝WS*%)*-◝OX*-*░*$ふエ%$tン◝W░…◝X░…qeJ5&セxo▒1'◝U[ +'B い6D◝✽ˇっ#eJWC-く+H B(Gy*░$Y#*%9Z$}#$ユ#&ねM'U!ト,!^▒1'◝W[( ◝おS&◝VZR∧ ね$}&◝V✽ッ&タx&◝V●q◝X['B /$つ#I%%*░I-そ95*#&れ/ほH + /●JW3-t◝dすObひ3-て◝✽ˇ◝🐱く&◝✽W6◝QO⌂ ◝QOい0イ4'+!◝웃∧%9そ웃NA")
end
function eo(t)
local dt=z3("@! 4'+ ◝UV4!o,!リルP",t)
local ep=z3("@  +'+ 7$レ#$んっ#",dt)
local bs=z3("@! + 4'+ 7$}#*Za!ヲ,!リル,!◝ˇ◆◝∧さP",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bs,sy+(66-sy)*ep,bs
end
function gm(t)
if (t>=515) z0("@!1( u ◝QきD)9%*W◝UV$め`,H'+ ◝QきN)I-%*-◝きY)4 ◝Qき7)$ん◝웃ˇ◝♥▤◝くさな",t) return
cls(0)
local dt=z3("@! 4'+ ◝UV4!o,!リルP",t)
local aP=z3("@  +<|d'+!た#$Y#",dt)
local aY=z3("@! +<|d'+!た#*%◝OWa!ト,!^P",dt)
local cE=z3("@  +'+ ◝WV$レ#$んっ#",dt)
local cy=z3("@ ( ◝おUI-%*Za +'+!o,!ト, タ9%$ユ#$Y#",cE)
local cx=z3("@ ( ◝おTI-%*█U +'+!o,!ト, ニ9%$ユ#$Y#",cE)
if dt<65 then
z0("@!1( u'+','B'U /*%$ふエ%$tン◝WA",cx,cy,aY,aP)
local rx,ry=eo(t)
z3("@! 4 +!✽V+!るフ#*%aX.s@9%9#*#*#$ろャW&ね0へ",rx,ry)
else
z0("@!1( u ◝QきD)9%*W◝UV$め`,H'+ ◝QきN)I-%*-◝きY)4 ◝Qき7)$ん◝웃ˇ◝♥▤◝くさな",t)
end
end
function gn()
return z0("@!k( ◝😐…*%$◝さ}◝█さ, ◝Qき8)*-◝きS)4!◝😐❎5●h-◝き✽&◝R●0&う/◝ˇ웃◝ˇ♥◝▤く5マ=F◝●S&◝VVR&◝T✽67)*$ふエ%$t◝❎さ◝UA")
end
function go(ac,cF,ao,bt)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bt then memset(cF,0,ao)end
for i=1,#ac,2 do
local cG=tonum("0x"..sub(ac,i,i+1))
local aB,c=z3("@ '+ [$レ#$p◝⧗あ%",cG)+1,cG%16
for j=1,aB do
local cH=z3("@ '+<|⌂',!た#$Y#",cF,az)
poke(cH,bxor(peek(cH),shl(c,z3("@!'+ ,!◝Fさ, U!トP",az))))az+=1
end
end
end
lab=z4("ag:100|br:25")
function dw()
if (bd) reload(0,0,0x3000)bd=nil
z0("@!1( u!◝😐▥-マ)?s%n%😐$~HP",_ENV)p_before=z3("@  😐*%ほ!◝いうホ#")
z5(_ENV,"aH:0|bo:0|an:e|bP:e|next_port:1|v20:n")
aa=dB(80,lab.aZ[1].y-16)aa.gp=0
lab.cI=z4("x:150|y:98|w:32|h:4")
lab.aE=aD("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("@!1( u ,!◝●p%マ.Es%n%◝SZ$~Hv.Sセtネへ",_ENV)
aI=1 if run.bp.lab then aI=nil end
v8=z3("@! 😐*の$ろ◝う✽VP")
if aI then cJ()end
end
function gq()
return z0("@ 1( ◝▤⧗ホ◝⌂❎◝あˇ◝🐱😐◝✽▤h#◝Y░k( ヘ◝●]<◝WV$~H▒1(ヘ◝●さ◝✽|⧗█d!◝✽f%&|K◝l[<◝WX&|/◝♥❎⧗█f.★z1<◝WZ$~♥:F◝♥s⧗そ4!◝けU%")
end
function gr()
return z0("@ 1( ◝😐dh-3;ˇ☉ _!^, ニ$}#*%オ*%😐$}#$ん◝◆☉5eC-て◝✽ˇ◝🐱く&ソK◝くす:D◝☉X,!o,(ヘ◝●さ◝✽e&◝UZq")
end
function cK()
local af={}
for b in all(lab.aJ)do add(af,b)end
for b in all(lab.aZ)do add(af,b)end
z0("@ 1( u'+(ヘ◝●さ◝♥k$;◝☉☉#",af)
return af
end
function gs()
for m in all({lab.aZ[3]})do
local av,bu=m.x,aa.q0 and aM(aa,m)
local aO=lab.cI.x-32
z0("@!1('チ ニ9#*█U!o, +( ク*5D$レ#$ろっ%$Y#$ユ#*#&◝R웃6◝⌂⧗◝あす.c◝YA",m,aO)
if bu then z0("@!1(GyC;ˇ☉('☉',!o,!^P",m,av)end
end
local l=lab.cI local q3=l.y z0("@ 1('◝▥TJ#eC%{C◝さ⧗◝✽●ゅほ(ヘ◝●さ◝▥RX)N◝YZ$}#*%3-て◝♥] ◝TW4!ヲ,!◝い◆◝∧さ+!^,!ト, v.c◝ZL#",l,q3)
if z3("@ (Gゅ4H'_'Gn░3%y9#3%さ3%よ$~!a!◝✽o#",l,q3)then
z0("@!1(G{C;ˇ∧('∧',!o,!^▒1(Gくは へ",l,q3)
end
end
function gt(bV)
return z0("@ 1( や⧗#◝U░1( ◝おS🐱'i)cSC-p◝f] B!◝あ∧メ+!◝⌂⧗ネ+ +!^,!◝}█#●h#+!◝けY%",bV)
end
function gu()
return z0("@ k!◝♥m-*%$ふエ%$t◝yさ▒♪(Gく☉!◝✽●◝いさ+ ◝QO+!◝`さ🐱◝U░1( ◝⌂z&ウ6 4!◝^さ▒…◝U░k!◝😐あ-●C◝さ⧗◝✽●;◝g]!◝●m%")
end
function gv()
return z0("@ ♪( ◝●♪*-$め`,H ,(Gゅ4!✽V+H U( G3◝さ⧗◝✽●;◝s]!◝✽o#&ね0ヌ◝░あ◝[░…サ♪( ◝✽j*-$す`🐱◝W░に❎⧗eC-ゆ◝❎[(ヘ◝●さ◝✽😐3-ゆ◝❎]( ◝✽j$Y#$んっ#eC-;◝j[ カk ◝ST$~わを♪&◝TZ6ヘ◝●さ◝✽😐$め`🐱M●ゃt◝かさカ…M")
end
eq="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gw()
return z0("@!1!◝あえ◝∧O◝☉❎ロ#h$ふエ%eC-;◝웃[<ねeC-ゆ◝⌂[(◝あえ◝∧O◝●▤ゆ◝あ◆◝☉😐◝웃]H'+ ◝UV4H + カk'4<★$~Hv:/◝Y❎C◝さ⧗◝✽●;◝😐すO/◝Yjh-●⧗そ,!た%ょ&◝WX/Jをk!◝😐v&モ0い2b◝Y…Jも")
end
function gx()
return z0("@!1'◝R[ 😐*%ほ!◝いうホ#ょC-;◝웃]<d!▤#I%%9%I%#3-◝さ▤◝🐱●◝웃⌂◝❎あ◝웃]!✽V◝R[◝X░k!◝😐か-●h#B!◝けY%e◝[す>)kX>7◝Y░に❎◝[X&7/'i0F◝YkJ▒k!◝😐け-◝░あ◝[░…iK7◝☉SU!▤#J◝W░k( ◝☉か$p◝|す=?◝YSこ>)◝☉V&E0◝SZeC-てk( ク*%$Y#eC-ゆ◝⌂[ ◝UV4( ◝●⌂&7K$んっ웃モ6◝●⌂*Z&◝V✽Kサk!◝😐v-●⧗そB!た%❎Cい>@c$め`🐱タeCキ◝え∧◝O●◝▤さ◝●あ◝◆☉◝😐すMN◝♥…C&c0◝いうュ◝う🐱◝う♪◝◆あ◝☉す6Sま:N◝✽]!◝⌂|#&◝⌂☉61(Gt◝▤[ 4(Gt◝▤] +!o,!リ◝きす]E◝Z⧗◝✽●◝🐱う◝◆ˇ◝웃す)き◝☉すAちim▥◝✽お◝X[ 4( ◝おX&◝WWmk!◝😐い-ょh#d<◝XU$p◝eさ🐱◝TX●ゃp◝◆さカ◝…す)c◝Y😐◝えさX◝SZ▥◝QB`🐱か◝░あ◝[░…♥◆き◝Y😐◝くすMc_H'B( G3◝さ⧗◝✽●◝さ웃◝い]!◝✽o#ゃ◝V░1( ◝😐く웃むQk 7と◝●S0…◝UVょ&◝웃VQ_!◝Fさ, i◝R웃L◝YVカk!◝あ∧メ4!◝⌂l%◝]T◝さ⧗◝✽●◝O♥◝❎さロ◝きう◝🐱▤◝❎あ◝う]!◝⌂m#●C-&|Q&◝UZKI%%*%ほH + ◆*5$ろ◝⌂すけbま>き◝Z[ B&◝U⌂z!o▒…F●C-;◝∧] iA7セよま0D◝Z●◝r] 4!◝⌂n#ょhのn5XwS◝YV◝V░k!◝😐お-❎◝[V◝VA")
end
function dY()
z0("@ 1( u!ハ◝ˇ웃◝あ✽-マ.E◝✽▤ラ-")
if ae=="lab_dead" then
bU()return
elseif ae=="lab_clear" then
er()
return
end
z3("@!<◝XV3-t◝d]!◝⌂⧗ネ+( ハ◝ˇ🐱◝くす.7セ~rな")z0("@!1( u +(ヘ◝●さ◝✽e$t◝◆さP")
for h in all(lab.aE)do bT(h)end
z0("@ 1( u 7*そa |$p◝いさサ&◝R웃K◝YW*の_!◝😐♪#&けQ[4 /&ケ/(ヘ◝●さ◝✽l*5$◝さ}◝█さ, a!◝⌂o#")
for i,b in ipairs(lab.aZ)do z3("@!'+', B!▤#$◝さ웃◝😐さP",b,i)end
for i=4,5 do eg(lab.aJ[i])end
z0("@!1( u(ヘ◝●さ◝♥k*$ふエ%$◝さ웃◝😐さP")
if (not gy) local d=lab.es z3("@ <jd('☉('∧!た5",d)
local aQ=lab.aQ
ej(aQ,true)
if aM(aa,aQ)then z3("@ <j⌂('☉('∧!た5",aQ)end
if z3("1|aa;2|lab|es;4|aM|2")then z3("@ <j_('☉('∧!た5",lab.es)end
z3("@ '+', U'B!^,'U!^, /$◝さ▤◝あ◆◝∧うZ",bo.."/"..lab.ag,aQ.x,aQ.y,aQ.h)
for cL=1,2 do local et=lab.co[cL]
z3("@!<jほ('☉', +!▤#I%%*%BH + ,!o,('∧', v>)ノ~r◝UA",et,cL)
end
z3("@! 4 +!✽V+!るフ#*%aX.sも")
for b in all(an)do
z3("@!<[4('◝✽▤*%$}#*░$ユ#3%さ3%よ3%y3%{$~r◝WA",b)
end
palt()
for p in all(bP)do z0("@ 1( u('☉('∧('◝♥]!◝▤い◝웃う5",p)end
z0("@ 1( u!◝♥e-マ)?◝●✽◝ˇ웃◝あ✽&mx◝☉v-")
if aI then eu()end
end
function er()
local bW=z3("@!( ◝●⌂*の4!ヲ,!◝⌂⧗ネも")
cls(0)
if bW>=2 then
z3("@ <◝XW3-て◝♥] d!◝Fさ, B!◝^さ,H'+ ◝Qき◝V✽◝V✽I-%*-◝き✽◝V✽a!た#")
if z3("@ ( ク*の4!◝Fさ, j$つ#")then z3("@! ◝}A◝At◝ge◝█] セ*WU ⌂!ャっVU /+ ◝VW*%*░$て◝◆あ◝♥⌂◝◆⧗ン◝UA")end
end
z3("@! 4 /_ Mミ)DS$キ◝웃♥◝う⌂◝◆⧗ンa , , Mあ)Dオ$キ◝웃♥Va ◝tg◝fA◝rt◝qv◝qe◝qn◝AP◝Ae◝co◝NQ⌂ d _ _!ャっVU'+ d i.お◝⌂A",z3("@!'+<md +!✽V+!◝い▤◝⧗◆Vな",eq)[bW+1])
if (bW>=4) local x=z3("@! 4 w$}#3-ゆ◝⌂] ◝TW4!o, ◝ROa!ヲv2NbZ,!◝ˇ◆メな") z3("@! 4 +!✽V+!るフ#*%aX.sソU ひ*%_ M9%*█v.E◝●Uろ◝い▤ネf>.F%/9%$}#&◝T♥/&◝XWR◝いいャの&◝X⌂0へ",x)
z3("@!<[+( ク*W4!◝Fさv)お◝YL#$~rP")
if (bf>=450) z3("@  ◝TZ*%M*Z⌂ M4 ⌂!り◝♥うW*p*Z, AU ⌂!ャっVU ◝e❎◝∧うっ◝え웃*W&うz◝😐😐Z")
end
bX=aL("WALLE|Gravity sensor error!\nWhere am I?|10|0|0;EVE|Your sensor is fine.\nThe blast scrambled\nthe lab force field.|12|0|64;WALLE|How do I get back\nto work?|10|0|0;EVE|Forget scrap work.\nYou can escape this\njunkyard. Go find...|12|0|64;EVE|He is coming! Listen\non radio port 42.\nI sent you the key.|12|0|64;SIGNAL|[Radio static]|6|4|64;Dr.Red|The lab is a mess!\nFind the gravity\nsensor. W reverses\ngravity once found.|8|1|96;Dr.Red|Then restore power.\nCollect batteries,\nreturn here upside\ndown and press F.|8|2|96;SIGNAL|[Radio static]|6|4|64")
function cJ()
ev=0
if bX[aI][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gz()
ev+=1
local ah,ew=z3("0|9;6|30;4|fC|2"),bX[aI][4]==3
if z3("@ '+H'B( ◝웃お*Za!◝`_#I-Z9%$ふエ%I%%9#",ew,ah)then
aI+=1
if aI>#bX then
run.bp.lab=true
aI=nil v10=z3("@  😐*ZU!◝いうホ#")v9=z3("@  😐*#d!◝いうホ#")
else cJ()end
end
end
function eu()
return z0("@!1'◝R[r◝●z;◝k░k'+ +!◝}█#9%*#&]zい)?◝웃U&]0 B!◝B_#I%59%*W&70!◝♥dZょ◝[す>sA$す`🐱◝V░k<◝XX$~rを…|&▥qv>/◝YY●⧗そf>M>&▥0|eJ#h%eJ5hWょJ#95$つ`🐱[eJZhそU( ◝웃お*そ$ユ#9#*%B!ト,!^, ◝UU$◝さF&A0●⧗そほ'UiQ8◝ZF#*-$す웃◝S●0+ aH + 4!た5eJ#J웃◝ST6^▒…izむ◝웃B`🐱7●⧗5♥A8◝✽Sへ")
end
gA=aL("Dr.Red|Damn it, WALLE!\nYou wrecked my lab!|8|96|1;Dr.Red|Drones! Bomb that\nscrap heap!|8|96|2;EVE|Don't worry,\nI'm on the way.|12|64|0;EVE|Reverse gravity to\nreturn fire.\nDrone down:\n+5 energy.|12|64|1;EVE|WALLE! Batteries\nincoming!|12|64|2;EVE|Charge the bay at\nthe top right to\nopen the warehouse\ndoor!|12|64|3;EVE|Don't worry about me.\nTake the gravity\ndevice. Get out!|12|64|0;WALLE|We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.|10|0|0;Dr.Red|You dare come back?\nWithout her to gather\nscattered batteries,\nyou stand no chance!|8|96|1;Dr.Red|You damn thing.\nTry this!|8|96|1")
function ex(bl,ey)
return z0("@ 1'🐱',H +'を♪r◝あえ◝∧O◝●▤%◝[ZょJ%9#$つ#◝[V●J%*%$Y#9#$◝さ웃ル▒…◝X░1( ◝☉◆ラ◝❎😐heC-t◝f['v>F◝✽░に❎◝[Z&◝S☉z( ◝😐c&えRi2/◝☉🐱ヘ◝いう&や]1( ◝⌂🐱◝●웃◝⌂❎りh#_ ほ!◝いうホ#",bl,ey)
end
function ez(ah)
return z0("@!♪( ◝☉◆ラ◝❎😐Jカ♪'◝R[◝Y░1r◝あえ◝∧O◝●▤t◝f[4!✽Vを1( ◝😐fC-t◝f] +!^▒◝◆す.Ef=/◝✽🐱ヘ◝いう$め#◝[Xe&◝W●Rカ…◝X░…◝Y░◝あす=c◝●…Jへ",ah)
end
function eA()
return z0("@!♪( ア*5$◝さB`,H B( やnW$◝さB`🐱サに❎ヌeゃキ◝え∧◝O☉◝❎∧◝웃さ◝T[4!✽Vを1( や⧗░X)c◝YかC-;ヨH ,<s$~♥>)◝Z😐◝e[(◝✽かy3-t◝d]!◝^さ,H ⌂&ケ6◝✽かさ$Y#&ウ0 M_!^,!◝`さ,H'd X>L8Wほ!ov2c◝Zˇ◝◆☉5I-%3-t◝d░k /$◝さ웃ルも")
end
function eB(ah)
if ae=="capture" then
z0("@ 1( ◝😐dC-t◝d] U!o,( ◝😐eナ.8◝☉L#$ん◝◆☉5")
if (gB!=gC) return
if aw then
if (gD!=8) ex(7)return
ba={aw}
z0("@ 1(◝✽かyC;◝かさ☉(◝✽かさ*#$レ#$Y#eC;◝かさは(◝✽か{3;◝かさ◝♪す2★◝Y✽◝h[ [カ1( ◝웃웃&◝V웃0 う$}#eC-t◝☉[ ◝UY")
z3("0|-1;4|music|1")
z0("@!1( u(◝✽か{*%$Y#$◝さ☉◝pさも")aw=nil
z0("@!1( u'◝✽|9t◝w]!ヤンP")aj=nil bv()
else
local f=ba[1]
f.aF-=1 z3("1|gc;0|0;4|fL|2")z0("@ 1( u'◝😐웃*-◝OR,!◝⌂n#")
if (f.aF==0) reload(0x3100,0x3100,0x1200)z3("@  ⌂ j)*そ$ん◝えい◝◆♥5") ba={z4("x:236|y:56|aF:0|fd:t")} ae="choice" cM=false choice=nil
end
elseif ae=="choice" then
local a,d=z3("@! 😐*Z$ろ◝う✽VP"),z3("@! 😐*そ$ろ◝う✽VP")
if (not a and not d) cM=true
if cM and a!=d then z0("@ 1( ◝♥♪◝❎◆◝♥웃J%I%%*%I-%*#",a)end
if ah and choice then
if choice==1 then run.gE[3]=true ae="normal_end"
else
cr=z3("@ <[,(Gy3;ˇ∧( ◝✽j3-ゆ◜!◝けUW")
bM()
end
end
end
end
function eC()
return z0("@ ♪( ◝☉◆ラ◝❎😐Jカ1'◝R[r◝☉◆ラ◝❎😐t◝f░k'+!◝⌂x%ょJ%*W$◝さ}◝█さ, +!▤#⧗●⧗░,!た%❎◝[Z&Eqv>)◝YZ●⧗░い>)◝♥…J◝Y░♪( やn░♥2cs◝V░k<◝YV&◝S⌂0k( ◝♥♪◝❎◆◝♥웃n░d<◝YX$t◝lさサk<◝YYn░ほ!た#&◝V♥AS&◝V♥6◝Y░k<ち&◝Y●Kw")
end
function bM(gF)
local bg=cr z5(bg,"x:228|y:32")
bf=true bL()
ad=4 bN(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("@  😐*%ほ!◝いうホ#")
aH=bg.aH bh=bg.bh aa.x=bg.x aa.y=bg.y
z0("@ 1( u'Gnの,!◝けV#")
aJ[5]=nil aJ[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("@!1( u'◝✽|9t◝w]!ヤンP")
aJ[3].y=184 aJ[3].h=8 aJ[3].w=256 z3("@ '◝✽l9;◝l] U!◝}█#$◝さ☉◝웃⧗#")
am={z4("bC:0|next:60"),z4("bC:0|next:90"),z4("bC:0|next:150"),z4("bC:0|next:120")}
am[5]=z4("bC:0|next:120")
for i=1,5 do am[i].as=cN(i)end
bw(am[1].as,at[3].bx)
eD={bY[3],bY[2]}
ba={z4("x:236|y:56|aF:0|fd:t")}
eE=false cO={}bv()z0("@!1( u!◝웃h-マ)?◝✽😐◝sす)?お░*の$◝さ웃ルP")
z0("@!1( ◝😐dh-3;ˇ☉ ◝VW$}#*%😐$ん◝◆☉5$p◝⧗あ%eC-て◝✽ˇ◝🐱く&ョK◝くす>8◝웃W♥>★へ")
end
function gG(i)
return z0("@!♪'+ a!▤#ヌ◝░あ⧗のB!◝けU%❎ヌマ2F◝YT$す`,H'B(Gy*#U!◝^す.8◝웃く*%◝WW$つ#⧗◝░あ◝[░…み:◝●R◝R[◝Z░に<セ&LK◝Z░に<◝ZV$~!も",i)
end
function eF()
if z3("@ ( ◝웃g$ふエ%I%53;ˇ☉ j,!◝^_#&ケR∧ [_!◝`_#")then
eE=true
for eG in all(eD)do z0("@!1( u'+4!✽V+!◝♥☉#マ.き◝✽●◝{]'+!ヤンP",eG)end
bv()
end
local cx,cy=z3("@ (Gy*░$Y#*░$レ#$p◝⧗あ%"),z3("@ (G{*░$Y#*░$レ#$p◝⧗あ%")
for y=z3("@! 4'+ B!o,!リルP",cy),z3("@  ◝ST9%*5$Y#$んっ#",cy)do
for x=z3("@! 4'+ B!o,!リルP",cx),z3("@  ▥9%*5$Y#$んっ#",cx)do
if z3("@!'+',!o,!◝✽●◝いさ+'B'♥.D◝⌂UY#*Z$つ`P",x,cx,y,cy)then cO[y*32+x]=true end
end
end
end
function cP()
return z0("@!♪( ア*5$す`🐱◝U░k<ひ$~rをに❎ゃeJ%C-て◝✽ˇ◝🐱く*░$レ#$p◝⧗あ%eJ#h#B&ウRM⌂!^v>▥,!◝ˇ◆◝∧さ▒♪'+',!◝^_#Cを1'◝T[( ◝😐d&◝W웃|◝U[ ▥ナ2@こO◝●S◝YT9Z&◝W●0けょJ5*5$つ#I-595*#⌂!◝`_&[Q+ l&[R⌂'B /&か6i2おちf2おぬ░3-て◝q]'+ え$ユ#95$Y#$◝さ}◝█さ,!✽V◝R[|eJWJ%*░$ユ&◝♥X6 い=きシQ@f08◝Y[j&◝T☉6a j4!リル▒…j●J5&◝VWK9Wナ.7c◝さすjEf0)◝☉す.8おW$キ◝웃♥◝う⌂◝◆⧗ン◝V░◝…すQ@◝YTJ5*%$Y#❎◝[ZeJ%J%&wx◝WA")
end
function eH()
return z0("@!1!◝あえ◝∧O◝☉❎ロZh$ふエ%eC-;◝웃[<◝ZXeC-ゆ◝❎[(◝♥{;◝😐░k'4<◝ZY$~H▒k<◝ZZ$~rも")
end
function bN(n)
return z0("@ ♪( ◝あえ◝∧]!◝うく◝▤웃%n%)$◝さB`🐱サ◝いす27◝Y[</+!◝웃ˇ◝▤う◝くさX)◝✽S◝●け!◝W░…サ♪(◝あえ◝∧さ◝😐qI%Wナ)?ち%*%$}#&◝X웃0◝X░1r◝あえ◝∧O◝😐gキ◝え∧◝O😐◝q[4!✽Vを◝いす:き◝Z[カ…ミ=c◝Z☉◝❎∧◝웃す=A◝R}◝█さ,H'd(◝あえ◝∧さ◝☉♪&う[!✽Vi2b◝☉😐◝gす2イ◝☉[/&◝Y웃R&◝S●x❎&◝R웃0 ヘツ)8_H 웃◝U웃QeC;◝zさ◝●あCキ◝え∧ゆ◝あ░1(ヘツ.@ら#J%*W4!ト,r◝あえ◝∧O◝♪✽◝⧗⌂%I%%*#I-&◝Y✽6ヲ▒◝◆す6N◝●_`🐱|&◝XX0◝✽😐J#❎Ci2Lオ&ウ07&◝Y●6&😐R1(◝♥{&m01( ◝✽m◝[すzき◝Y✽◝t[(◝あえ◝∧さ◝♥❎◝⧗⧗◝웃♥◝う]H'U</,(Gy3;ˇ∧!◝けU5&お0eC-t◝p[ i◝R웃cきキ◝웃かュ◝☉🐱◝♥♪◝❎◆◝♥웃h",n)
end
function gH()
return z0("@!に( ア*%$す`,H'+(◝✽z;◝😐]H a&タ6v2む◝Q⧗◝✽●&ウ0+(◝♥{;◝😐A")
end
function gI()
return z0("@ ♪( ◝●❎$t◝jさ4!◝^さ🐱サに❎ヌょC-;◝☉] +!▤#⧗●ゃ◝さ☉◝おさカ…i2@◝☉S&う0◝Z░k!◝😐か&うmい2@s▒k!◝웃c&ね0k!◝웃j-")
end
function eI()
return z0("@!1'◝R[ _</B!◝⌂e#ょC-t◝p]!✽V◝R[/ょJ%&A0I-#3キ◝え∧t◝qす.L◝☉R3-◝さ☉◝cす)き◝●✽◝kす.N◝♥◆ラ◝❎😐I-そ3-;◝웃]<a!◝B_#I%5&wKd!◝B_#◝[V◝░あh&◝YSK❎◝[VeC-t◝p[X.L◝ZいC-キ◝웃かュ◝☉🐱◝♥♪◝❎◆◝♥웃h&[zりア◝くす:b◝☉♥J-n%:$~H▒…/◝░おh#_ U!◝いうホ#&qKミ.@◝✽▤J5◝░▤J#ょJ#웃AQ','いqお◝✽X&◝Y웃j&◝☉YQ|ょ&◆AI%5ナ:c◝✽B`🐱vxお◝⌂♥◝♪❎◝◆♥◝웃[',H'+XけFS#❎Cカ♪ ほ</a!◝⌂e&モ6&◝UYM◝UUeJZ◝[す◝R웃S◝Y░1r◝あえ◝∧O◝☉♪Z&◝XZM&◝●Yz◝♥♪◝❎◆◝♥웃*%$す`🐱タ&か6◝♪✽◝⧗⌂;◝☉す]S◝☉T◝X░♪'♥>E◝☉ZeCキ◝え∧ゆに F&◝SZzv2S◝YTv2S◝Z웃◝rす=★◝YT&◝S웃6あ2c◝Z☉◝웃▤◝⧗❎웃◝YSz◝TX&◝R웃6◝♥❎◝⧗⧗◝웃♥◝うすタlケ◝t[</,(Gy3;ˇ∧!◝けU5&◝T웃6◝😐qheJWC-;◝t░k( ア$ゆ◝pす:cイW◝すTえR◝tす◝SZF◝●Wと◝ZV0k!◝😐k-❎ゃ◝U░◝あす6F◝✽A")
end
function eJ(x,y,ao)
return z0("@ k</⌂'+','B'+'B ,!ヲ,!^v2)S5&wx!た█",x,y,ao)
end
function eK()
z3("@ !ハ◝ˇ웃◝あ✽-*-$て◝⧗い%*◝さe◝jq◝qu◝gA◝{q◝wt◝Ai◝kh◝v] ス*#, ⌂!◝😐😐Z")
local eL={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z3("@!<[B'+(◝あえ◝∧さ◝😐q$~ な",eL)
z3("0|A/D: SELECT  F: CHOOSE;0|20;0|103;0|7;4|gg|4")
end
function gJ(eM,bs,aO)
return z0("@!1'◝U[ を1'◝V[ ▒♪'U'a!◝^_#Jカ1'◝W[ /9Z*%$}#*W_!ト,!^▒1'◝X['+'U!▤#I%%*%4H + ◝X░k</_'d'⌂!た5eJ░◝[すODま:/◝●R#I-%95●J░9█*#a!^,'_!◝Dさ+ v6S◝ZN#*█,'⌂!◝😐😐ZeJZ&◝WYQ^▒…P",eM,bs,aO)
end
function cQ(eN,b)
if aX.br<=aH or not aM(eN,b)then return false end
aH=min(aX.br,aH+b.ap)del(an,b)sfx(ad==3 and 59 or 16,3)return true
end
function eO()
if (not run.eP) return
local bZ=0
for b in all(an)do bZ+=b.ap end
while bZ>25 do local b=an[1] bZ-=b.ap del(an,b)end
end
function eQ()
if z3("@ ( ◝✽t$ふエ%I-53-;◝j](◝✽zゆ◝あ]!◝`_#")then return end
local ag,cR=nil,32767
for b in all(an)do
local dx,dy=b.x+b.w/2-aR.x-3,b.y+b.h/2-aR.y-3
local cS=z3("@!'+ ,!ヲ, ,!◝▒さ,i)cこ.8◝웃UY#$ろ◝▥あVも",dx,dy)
if (cS<cR) ag=b cR=cS
end
if (not ag) return
local dx,dy=ag.x+ag.w/2-aR.x-3,ag.y+ag.h/2-aR.y-3
local d=z3("@ <|_'+',!た5*#$ユ#",dx,dy)local bH=min(1.6,d)
z0("@!1(◝✽tyC;◝tさ☉'+',!ヲ,'B!ト,!^▒1(◝✽t{C;◝tさ∧'♥2ワ◝✽A",dx,d,bH,dy)cQ(aR,ag)
end
function eR()
return z0("@ ♪( ◝✽t$ふエ%ヌ◝░あ◝[░…サ1( ◝⌂j⧗%63;◝tさ☉ B!^,(◝✽t{&AQ!◝けU5●⧗%/$~rをk!◝⌂w-●h-$◝さ▤ラ%&◝V웃K( ◝⌂j")
end
function by()
if (ad>=3) return aS
if ad==2 then return cK()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eS()
eO()
local aT=by()local g=0.012*(ad==1 and 1 or bh)
local bn=ad>=3 and 256 or 192 local aC=ad>=3 and 192 or ad==2 and lab.aC or 128
local cT={}
for h in all(ad>=3 and bz or ad==2 and lab.aE or aE)do add(cT,du(h))end
for b in all(an)do
for gK=1,4 do
for ab in all({"x","y"})do
local av=b[ab] local ao=ab=="x" and "w" or "h" local cU=ab=="x" and "vx" or "vy"
if ab=="x" then b.x+=b.vx/4 else cv(b,g,0.25)end
for s in all(aT)do
if aN(b,s)then
if av+b[ao]<=s[ab] then b[ab]=s[ab]-b[ao] elseif av>=s[ab]+s[ao] then b[ab]=s[ab]+s[ao]
else b[ab]=av+b[ao]/2<s[ab]+s[ao]/2 and s[ab]-b[ao] or s[ab]+s[ao] end
local cV=ab=="x" and s.eT or s.eU
b[cU]=2*(cV and s[ab]-cV or 0)-b[cU] break
end
end
end
if (b.x<4 or b.x+b.w>bn-4) b.x=mid(4,b.x,bn-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aC) b.y=mid(0,b.y,aC-b.h)b.vy=-b.vy
local cb=false
for h in all(cT)do if aN(b,h)then cb=true break end end
for eV in all(bi or{})do if aN(b,eV)then cb=true break end end
if (cb) ct(b)del(an,b)break
if cQ(aa,b)then break end
end
end
end
function cW()
local ah=z3("@! ◆n%ニ$p◝eさP")
if aK then
local cX=false
for s in all(by())do if s==aK then cX=true end end
if z3("@!'+!✽V+H +',H ⌂( やnW$◝さB`,H'い.8◝✽W$◝さB`P",cX,ah)then aK=nil return end
z0("@!1(GyC;◝mさ☉( ◝😐n$Y#eC;ˇは(◝✽m{3-t◝o]!^P")
z0("@!1( u'Gn%▥$~HP")
elseif z3("@!'+H'+(◝あえ◝∧さヤ◝▤⧗◝❎く&m6Gゅへ",ah)then
for s in all(by())do
if z3("@!(Gy3%y3%さ$Y#$つ#I%Wナ2F◝Z✽ま2)オ%y$め#I%%⌂(G{3;ˇ◝♪す2L◝●く$}#$;◝●い%*-◝OすO/N░&◝T✽K&◝S☉K('◝♪す>ち◝✽A",s)then
z0("@ 1( ◝✽mJ%eC-t◝n[(Gy3%y$}#&ッ0◝o[(G{3%{$}#",s)break
end
end
end
end
function eW()
aa.x=aK.x+gL aa.y=aK.y+gM aa.vx=0 aa.vy=0 aa.q0=true
if ad>=3 then bK(bz)else bK(lab.aE)end
end
function eX()
if eI()then return end
if (ae=="gift_intro") eY()return
if z3("@ ( ア*%$め#I%そ3-;◝웃]<a!▤#I-5&wKみ.8ぬ#9◝さ☉◝◆✽◝⧗❎◝😐]!✽V+H',( ◝✽k&j0")then
cW()
for s in all(by())do s.eT=s.x s.eU=s.y end
end
dJ()
if z3("@ ( やnW$す`,H B&w6d!▤#")then
eQ()
if aK then cW()end
end
end
function eZ()
if (gN) eK()return
if aK and ad==4 then fa()else dW()end
if ae=="play" or ae=="lab" then
camera()if run.gO then eJ(112,3,7+sin(cc/30)*2)end
if not aK then eR()end
end
if ae=="gift_intro" then fb()end
end
function eY()
return z0("@!1( ◝😐◆◝⌂う◝🐱✽◝😐웃&xx*%$Y#eJ%hのnW4!◝⌂e#ょC-t◝r] +!▤#I-5ナ.8◝ZV$す`🐱f2cf=き◝✽Ua!◝`_#◝[XeC-t◝rす=7◝웃L#&ケ0&ぬ0 カ…◝X░…jょJ%Jあ>◝⌂S◝웃すQLツ6?ち◝U░k<A+!た%❎J♥ODf>)ひ&E07eCキ◝え∧◝O●◝▤さ◝😐◆◝⌂う14!✽Vを1( や⧗%&◝☉♥0◝おR◝T[ E❎Cへ")
end
function fb()
local aG=gP
if z3("@!'+ +!▤#I-59%*W$す`P",aG)then
z0("@!1( u<A,<AB M$て◝dさな")
for i=1,5 do local y=z3("@! ◝XU3-t◝◆⌂◝う🐱◝✽😐◝웃] ⌂!ト,'+ m$ユ#$Y#*ZU!◝Fす./◝YA",i)z3("@ <◝XZ9%9#*#$◝さF#*-$す`,H'+ aH + 4!た5",y,i)end
else
cB("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[aG-1],12)
z3("@! ⌂ a!るン, み.)らv./◝♥A")cA(64)z3("@! 4!るン+ ◝h[◝Ap◝웃き◝う] ひ*%l*█$t◝😐さ◝UA")
if aG==3 then z0("@!1( u /_ /+ M$◝さ웃◝lさな")end
if z3("@!'+ U!▤#I%W3-t◝◆⌂◝う🐱◝✽😐◝웃] d!◝Fさ, B!◝^さP",aG)then z3("@!<◝TW3-◝さ웃◝웃]( ◝😐☉$~rな")end
end
end
function gQ()
camera()cls(0)palt(0,false)
for y=0,23 do for x=0,31 do
local id=mget(48+x,y)
sspr(id%16*8,flr(id/16)*8,8,8,x*4,24+y*4,4,4)
end end
memcpy(0xe000,0x6000,0x2000)
end
function fa()
camera()pal(2,133,1)pal(3,134,1)memcpy(0x6000,0xe000,0x2000)palt(0,false)
for y=0,23 do for x=0,31 do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not cO[y*32+x] then rectfill(x*4,24+y*4,x*4+3,27+y*4,5)end
end end
for s in all(aS)do
if not s.ei then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bz)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,cc%4<2 and 7 or 6)end
end
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bj in all({an,bi})do for b in all(bj)do
sspr(bj==bi and 112 or(b.ap-1)*8,bj==bi and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bA())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.ar<0)end
sspr(0,0,16,16,aa.x/2,24+aa.y/2,8,8,false,bh<0)palt()
if aR then pal(8,10)pal(14,9)sspr(64,96,18,12,aR.x/2-3,24+aR.y/2-1.5,9,6)pal(0)end
dT()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(bo.."/"..cY.ag,aj.x/2,y,7)
if fc(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
gR=split("9,9,9,9,10,10,10,10,7,7,7,7")
function cd(b,fd)
return z0("@!k( ◝●✽n%q3%y3%さ*#$レ#$Y#3%{3%よ&ッA',!◝けUZ$;◝☉☉#●J%$てVも",b,fd)
end
function fe(c)
return z0("@!k<◝UZ$~rを♪'+( ◝✽か$す`🐱AeJ#h%eJ5h5ょJ#95$つ`🐱◝Z░1'◝U[('☉('ヨ ,!ヲ,!^,('ュ*%+', ,!◝Kす2)こ)b◝YN#●⧗%j9Z3%{9#&z6ュ*W3-て◝♥] B!◝Fす:sU!たWeJ#J#*%$Y#❎ゃ●⧗%[ナQ★◝♥Up◝⧗あ%*%&◝VW0('∧('◝♪す2ら◝●Y&◝S웃Qュ*-$つ&◝ZV0◝U░…izS◝YX&クKU!◝FすAc◝Z^#I%%*のdH + AvQ◝US◝XZ&◝●T◝S☉みQ▥◝☉V●ゃ◝さ▤ラVへ",c)
end
function gS()
z3("@  , mB +!るンB B m♥.D?*%$ふエ&w0V, ◝UY*-&:Qえ*#U!リ◝▤さみ2b8")
z0("@!1( u @*%し$t◝♪さ▒&ケK◝ST, ◝ZX$t◝♪さP")
if ad==4 then cP()end
for h in all(bz)do bT(h)end
for b in all(aS)do z0("@ 1( u'+('◝▥S4!◝웃😐#",b)end
if ad==3 then cP()end
z3("@  4 +!✽V+!るフ#")
if aj then z3("@ <[a(◝✽…y3;◝…さ∧(◝✽…さ3;◝…さ◜!たW")end
z3("@! j*$ふエ%$◝さ▤ラVP")
for b in all(an)do z3("@!<[4('◝✽▤*%$}#*░$ユ#3%さ3%よ3%y3%{$~r◝WA",b)end
for b in all(bi)do
z3("@ <[d('ヨ('◜('☉('∧!たW",b)
if z3("@ ('◝●e*░$◝さF#*Z$つ#",b)then z3("@ <[⌂('☉('∧!た5",b)end
end
palt()
for f in all(ba)do
if f.aF>0 then
if z3("@!( やn░4!▤#I%#9;ヨ!✽Vも")then z0("@!1( u('∧ [4('◝✽h$}#*░$t◝●さな",f)
else z0("@ 1( u ほ B M3%;◝h]!o, B!ヲ,!◝⌂⧗ネ+!◝ˇ◆◝∧さ,!^,('☉ [$}#3%{&AR!◝⌂い5",f)end
else z3("@ <[_('☉('∧!た5",f)end
end
for p in all(bP)do z3("@!<[ほ'+('◝✽h$~ な",p)end
for c in all(bA())do fe(c)end
if z3("@!(Gt◝▤] 4!▤#I-W3-て◝♥] U!◝Fさ, ,!◝^さP")then cC()end
end
function gT()
if (not bd) z0("@!1( u<m, 4 ◝Qき7)*$ふエ%$t◝❎さ◝UA")bd=true
if bf!=true then z0("@ 1( u<mB ◝Qき▥)*-◝きR74!◝😐❎5")end
end
cY={ag=150}
function bL(ff)
srand(ff or 31415)
z5(_ENV,"ae:splay|ad:3|cc:0|bh:1|aH:0|bo:0|an:e|bi:e|ba:e|bP:e")
aa=z3("@  う*█$Y#*%ソ*%d!o,!◝☉d#")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
am={z4("bC:0|next:60"),z4("bC:0|next:90")}
for i=1,2 do am[i].as=cN(i)end
aZ=aD("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|q19:t;x:216|y:0|w:40|h:4|q19:t;x:4|y:0|w:20|h:4|q19:t")
at=aD("x:112|y:0|w:32|h:4|ar:1|ab:sx|lo:112|hi:184|bH:1|q19:t|q20:t;x:112|y:122|w:32|h:4|ar:1|ab:sx|lo:112|hi:184|bH:1|q20:t;x:80|y:168|w:32|h:4|ar:-1|ab:sy|lo:0|hi:168|bH:1|wait:60|hold:60|bx:0|q20:t")
bY=aD("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aJ=aD("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|ei:t;x:140|y:168|w:112|h:20|ei:t")
bv()
fg=z4("x:168|y:164|w:48|h:4")
bz={fg,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("@!1( u'+<mU!◝けV#マ.Sノt◝vさへ",_ENV)
if not bf then z3("@! 4 4 ⌂!◝ˇえ◝い◆◝♥さな")end
if bf!=true then bN(3)end
bw(am[1].as,0)
gU=aZ[3] z3("0|3;0|4;4|ex|2")bf=nil
end
function bw(c,bx)
return z0("@ 1'◝T[', D$Y#*Z◝VW$◝さF#eC%;に'B ◆_!◝^さ,H'+ +H B 4 +!o▒1'♥>か★5&ス6◝UVd'い>Dオ%yC%◝さ⧗◝❎]('◝♪◆3%◝さ⧗◝❎]!o,'U!トv=S◝ZP#$Y#",c,bx)
end
function cN(i)
return z0("@ ♪( ア*Z$す`,H'B'+ B!◝`_#ヌ◝░あJ%$t◝iさを◝…す./S%&◝TZR+<A_H +<Aほ!◝けU%",i)
end
function bv()
aS={}
for bj in all({aZ,at,bY,aJ})do
for b in all(bj)do add(aS,b)end
end
end
function gV()
local cZ,da,fh,db,dc=at[1].x,at[1].ar,aa.x,false,false
for m in all(at)do
m.q3=m.y
if z3("@ ('◝か✽◝◆うI-%*-*-$め#",m)then z0("@ 1('◝か✽◝◆う&66*%$}#eC%ゆチ('◝●きI-%*-*%$Y#*Z◝VW$◝さF#",m)
else
local av,ce=m[m.ab],m.ar
local bu=z3("@!(Gt◝z]'+!▤#I-5n%◝YT9%$~rP",m)
z0("@!1( u'+('◝●j*$ふエ%$p◝▥さな",m)
local bt,aU=m[m.ab]-av,false
if bu then
if (m.ab=="x") dc=true
aa[m.ab]+=bt
if z3("@ ( ◝●♪*%$す`,H'B(G{*Z$つ#")then aU=true ce=1 end
for s in all(aS)do if z3("@ '+',!◝B_#I%59;◝✽]'+!◝✽p#",s,m)then aU=true break end end
if (aU) aa[m.ab]-=bt
elseif aN(aa,m)then aU=true end
if aU then
if (m.ab=="x") db=true
m[m.ab]=av m.ar=ce
elseif bu then
aa.vy=0
end
if z3("@!'+!✽V+H'B((ュ95$◝さB`P",aU,m,ce)then z0("@!1('◝か✽◝◆うC%よ◝❎⧗◝☉]H + へ",m)end
if not aU then z0("@!1('◝●きC%ゆ☉H + 4 +!^, ◝UVd!◝FさP",m)end
end
end
if db then
at[1].x=cZ at[2].x=cZ
at[1].ar=da at[2].ar=da
if (dc) aa.x=fh
end
end
function fi()
if z3("@!( ◝おX*-$め#I-█3-;◝☉] ,!▤#I%#3-t∧!✽Vも")then return false end
z0("@!1( ◝●♪h-3-ゆ◜!o▒1( ◝おXh5カ1(Gゅ◝Q[ +!✽Vも")z8(18)
for b in all(z3("1|bi;5|0|1;4|empty|0"))do b.fj=true end
return true
end
function gW(aT,bB)
if (aK) eW()return
local fk,be=aa.q0,aa.x
cs(bh)
local dt=1/4  local dd=z3("@ '+H'+ ◝QO.I-%*-",bB)
for i=1,4  do
local ox,oy=aa.x,aa.y
z0("@!1(GyC;ˇ☉(Gく☉'+!ト,!^P",dt)
for b in all(aT)do
if aN(aa,b)then
if z3("@!'+(Gさ$Y#3#y$つ`P",ox,b)then z0("@!1(GyC%y3;ˇヨ!o▒1(Gくチ へ",b)
elseif z3("@ '+((☉((ヨ!^,!◝`_#",ox,b)then z0("@ 1(GyC%y3%さ$Y#eC;ˇ◝おきh-",b)end
if (not bB) aa.vx=0
end
end
z0("@!1( u'G*-◝OTd( ◝●♪$ユ#9%$て◝おさな",dt)
z0("@!1(Gくは 4 _!o,(Gく∧ _!◝ˇ◆メサ1(Gゅ◝Q[ +!✽Vも")local de=false
if (bB) aa.gX=nil
for b in all(aT)do
if z3("@ (Gy3%y3%さ$Y#$つ#I%Wナ2F◝Z✽ま2)オ%y$め#",b)then
if z3("@!(Gく∧ 4!◝`_#I%#3%ゅけ$ふエ%I%%+',(Gよ$Y#3%{3%ゅBH +('∧!リル,'B!^,!◝^すO)◝YV3;ˇ◝くす:イ◝UUめ`P",b,oy,dd)then
z0("@!1(G{C%{3;ˇ◜!o▒1(Gくは X)c◝Y▥X)8_H B( ◝●♪*%$す`P",b)
elseif z3("@!(Gく∧ 4!◝^_#I%%+'+((∧((◝▥TI-&m6!◝ˇ◆◝∧さ,((◜!^,'B!o,!◝`す:S◝YV3;ˇ◝くす:おツ>)ノつ`P",oy,b,dd)then
z0("@ 1(G{C%{3%よ$Y#eC;ˇ◝おくh-&z0◝▥Q&00I-W3-ゆ◜ 4 +!o,!▤#",b)
end
if z3("@!'+H'+(Gゅ4H',',!✽Vも",bB,de)then z0("@!1(Gt◝z[('◝▥S4H'+'+H +へ",b)de=true end
end
end
end
dD(be,fk)
end
function gY()
return z0("@ k( ◝✽u*$ふエ%$t◝yさ▒1( ◝😐dh-3;ˇ☉ _!^, ニ$}#*%😐$ん◝◆☉5$p◝⧗あ%eC-て◝✽ˇ◝🐱く&◝USK◝くす:l◝YW♥:AッC-ゆ◝け]!◝●m%")
end
function gZ(bV)
return z0("@!♪( やnW$◝さB`🐱サに❎ヌeC-くlJ%●ゃp◝gさカk l$~わも",bV)
end
function fl(c)
return z0("@ 1'🐱 +<M4('☉('ヨ ,!ヲ,!^,('∧('◜!^, み.b◝●▥wI-%3%;◝あ]!◝けUZ$p◝mさ▒♪('◝お웃◝あう◝◆♥ラ◝🐱⌂◝◆あ◝웃[◝W░1((チ&◝XZR((ヨ!ov0せカ1((は&◝Y☉q&う0k',<M+!◝けV#❎Jカ♪('◝✽●n%◆$す`🐱/&◝YVA&◝X⌂/◝NすTちミMl◆&[]◝NすTb◝YいC#p…( ◝●♪*-$つ#●C-;◝∧]',!ヤ◝⧗すOc◝Z✽◝⧗['ix)◝●T&き0k( ◝●◆9#$;◝☉☉#",c)
end
function df(c,fm)
if (aw==c) return
for s in all(am)do
if s.as==c then
z5(s,"as:n|bC:300")
if z3("@!( ア*5$す`,H'B( やnW$す`P")then z0("@!1( ◝✽jC;◝zさ◝●あ3-;◝j] a!^,!◝ˇ◆◝∧さP")
elseif fm then
for b in all(bi)do
if (b.al==c) z0("@!1( u'◝●◆9%$◝さ☉◝웃⧗#マ.Sぬn%ヒ$~あ.S◝☉✽◝∧]'+!ア◝☉す.S◝●U◝さ웃◝qさへ",b)
end
end
cd(c)
return
end
end
end
function bA()
local af={}
for s in all(am)do if s.as then add(af,s.as)end end
if aw then add(af,aw)end
return af
end
function ha(au,bb)
if (not bb and run.eP) eS()return
local cf,bk=ad>=3,ad==2
local aT=cf and aS or bk and cK()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or bh)
local dg=bb and bA()
for b in all(au)do
if (cf) b.aF=(b.aF or 600)-1 b.bC=(b.bC or 0)+1
for i=1,4  do
local ax,dh=false,false
if not bk or not b.hb then
cu(b,g,dt)
if bk then ax=z9(b,aT,nil,true)end
end
if bk and(b.y+b.h>=lab.aC or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ax=true end
if bb and aw and aM(b,aw)then
cd(b)z8(17)del(au,b)break
end
if not ax and aM(aa,b)then
if bb then bJ()ax=true
elseif aH<aX.br then
aH=min(aX.br,aH+b.ap)ax=true dh=true z8(16)
end
end
if bb then
for c in all(dg)do
if(c!=b.al or b.bC>6)and aM(b,c)then df(c,b.fj)del(dg,c)ax=true break end
end
end
if cf then
if (z9(b,aT)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.aF<=0) ax=true
elseif ad==1 and not ax then
ax=(b.y+b.h>=108  and not cp(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if ax then
if bk or ad==1 then
if not dh then ct(b)end
elseif bb then cd(b)z8(17)end
del(au,b)break
end
end
end
end
function hc()
for i=1,#am do
local s=am[i] local c=s.as
if c then
local ab=c.ab
if z3("@!'+<q4!▤#I%59#*%$す`P",ab,i)then bw(c,at[3].bx)
else
z0("@ 1r'🐱r',('ュ3%ゆ◝j]H + ◝QO◝UV$ユ#$Y#",c,ab)
if z3("@ r',('◝⧗❎$つ#",c,ab)then c[ab]=c.lo c.ar=1 end
if z3("@ r',('◝♪◆$め#",c,ab)then z0("@!1r'🐱('◝♪◆eC%;に 4 +!oP",c,ab)end
end
else
s.bC-=1
if s.bC<=0 then
z0("@ 1('◝✽いJ#$て◝pさを1('ロ◝きうC-て◝♥] D$Y#",s,i)
if i==1 then bw(s.as,at[3].bx)end
end
end
c=s.as
if c then
for fn in all(aS)do
if aN(c,fn)then z0("@ 1( u'+!◝☉⌂%マ.E8%⌂!◝けY%",c)break end
end
if z3("@!('◝✽いI%53-て◝♥]('ロ◝きう$め`P",s)then fl(c)z0("@ 1('ロ◝きうC-て◝♥] D$Y#",s)end
end
end
if z3("@!( ア*5$す`,H'B( ク*5)$す`P")then
aw=z3("@ <|4( ク*54!^,!◝けU#")
z0("@ 1( u a d!◝웃き#")
end
if aw then
fo()
for s in all(am)do
if z3("@!('◝✽いI%59;ヨ('◝✽い$;◝oさP",s)then df(s.as)end
end
end
for c in all(bA())do if z3("@!'+'◝✽か$◝さB`,H'B'+'G$;◝oさP",c)then bJ()end end
end
function hd(tx,ty)
return z0("@!1'◝T['+(◝✽かy$}#eJZh%9595$ユ#$ろ◝▥あV+!リル▒1'◝V[ ◝RO,'U!◝ˇ◆◝∧さ▒1'◝W[<f=8s59Z$レ#9W&し6^,(◝✽か{3;◝かさヨ(◝✽かよ$~!◝V░1'◝X[( ホ*5$◝さ}◝█さ▒1'◝Y[<_(◝Xさ☉(◝Xさ∧ ◝XO,!o,(◝Xさヨ(◝Xさ◜ q◝OU$Y#&◝V✽R◝Z[(◝✽かy&◝UVQ◝かす2D◝Z^#I%W&◝♥W0(◝✽か&76(◝Xさ☉!◝`さ▒♪'d( ◝✽u$~◝Zさ,H d'ほ!✽V+H'B'd'_!◝✽p#Jを1(◝✽かゅlh&◝S☉0◝░あh%&z6◝…す28◝●きC█y&◝TXx&◝S●Qに'B!◝✽●◝いさ+ ◝ROB!◝^さP",tx,ty)
end
function fo()
return z0("@ ♪(◝✽か;◝あ] +!▤#I%%*#OI-%*#_ し$よメ🐱サ◝いす>N◝Y[ 4&ソ0!o▒…サ♪( ク3;◝かさロ◝きう$め`🐱◝Y░1'◝R[!◝あ∧メ4!◝⌂l%●J%n%う3;◝かさ☉(◝✽かさ$Y#*Z$Y#3;◝かさ∧(◝✽かよ*#$レ#$Y#$~!B!◝⌂m#&◝✽X0ロ◝きう&ち0 E$Y#❎◝[Y")
end
function fc(b)
return z0("@!に(Gy*░$Y#3%y$}#3%さ*#$レ#$}#$;◝●い%*#d!◝^さ,H'M3;ˇ◝くす:き◝⌂く&◝U☉Q◝♪す:◝☉Sな",b)
end
function fp()
return z0("@ ♪( やnW$◝さB`🐱サに❎ヌょC-;◝…]!◝⌂♥%I%%3;ˇ◝▥QI%53-;◝j] 4!◝`さ,H'⌂( ア*5$す`,H B( ◝●♪*-$つ#J◝U░1( ◝●❎Cて◝{さ◝✽😐3-ゆ◝❎す=おノY#$んっ#eC-;◝j[ カk ◝ST$~わを♪&◝TZ6◝♥{;◝😐]!◝`_#J&ハ6&ちRJをk!◝웃c-❎J▒k!◝웃j-❎Jサ…q")
end
function he()
local ah=z3("0|9;6|50;4|fC|2")
if z3("@!( やnの$す`,H'+'も",ah)then if ad>=4 then bM(true)else bL()end return end
if z3("@! けn%か$p◝eさP")then
if ad==3 then eA()elseif ae=="play" then eH()end
return
end
if ez(ah)then return end
if z3("@!( やn░4!▤#I-5ナ.S◝✽U$す`P")then eB(ah)return end
if (ae!="play") return
if cc==30000 then
cc=15000
for s in all(am)do s.next-=15000 end
if aw then z0("@!1(◝✽かふ◝웃き◝うす)N◝✽] j)4!oP")end
end
z0("@!1( クC-て◝♥] +!^▒1( ◝おXh-3-く⌂ +!o,!リル▒1(Gt◝▤[ 4(Gt◝▤す2sP")
if z3("@! タn%◝US$p◝eさP")then fi()end
z0("@ 1( u!◝😐x-マ)?◝●{-")
if ad==4 then eF()end
z0("@ 1( u!◝♪♥-マ)?s;◝∧] +!✽V+!◝♪✽#&7Q◝●◆*&◝R웃]")
if ah then fp()end
if (ae!="play") return
for b in all(ba)do z0("@!1('◝✽hh-3%;◝h] +!o,!リルP",b)if z3("@ ('◝✽h*-$つ`,H',('◝⌂☉$ふエ%",b)then del(ba,b)end end
z0("@ 1( u'◝●r*-◝OQ_!◝⌂n#")
end
function dX()
z3("@ !ハ◝ˇ웃◝あ✽-$◝さ▤ラ-ナ.▥E-$て◝⧗い%")
if (ae=="dead") bU()return
if (ae=="fourth_end") return
if z3("@ ( やnの4!▤#I-5ナ.S◝ZYU!▤#")then eC()return end
z0("@ 1( u( ◝😐d3-て◝✽ˇ◝🐱く$て◝✽ˇ◝웃あˇ▒&う0!◝😐u-")
for s in all(am)do
if z3("@!('◝✽い$ふエ%I%53%ゆ◝e] E$つ`P",s)then z3("@ <|+'+'◝✽ˇ*%$◝さ}◝█さ,!▤#I%%*#4H + ◆_!た#",s)
elseif z3("@ ('◝✽いI%W3%ふ◝웃き◝う]( ク$}#*%a!◝^_#",s)then z3("@ <|,('☉('∧!た5",s.as)end
end
if z3("@ '◝✽…I%█3-;◝☉] U!▤#I-#9;◝…]!◝⌂♥%")then
local bR=bo.."/"..cY.ag
local y=z3("@!( ア*Z$す`,H',<w+!た%I-53;◝…さ∧ ⌂!oP")
z0("@!1( u'+(◝✽…y3;◝…さヨ ,!ヲ,!^,'+!◝Dさ+ ,!ト,!o,', ⌂!ャっV◝UA",bR,y)
if z3("@!( ア*Z$す`,H','◝✽…$p◝♥さも")then z3("@!<|B(◝✽…y9%$~rな",y)end
end
z0("@!1( u!ハ◝ˇ웃◝あ✽-マ.Eア◝vす)?ヤ◝eさへ")
end
function _update()eX()end
function _draw()eZ()end
function dR(p)
local aP=en(v0)
local ca,sa=cos(aP),sin(aP)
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
