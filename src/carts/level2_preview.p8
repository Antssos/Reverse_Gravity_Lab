pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aU in all(z3("$クぬ5▒む~26⌂カノmifq◆",ac))do
local p=z3("$クむ~03⌂カノmifq◆",aU)local op=p[1]
if op=="j" then z0("$pる/~ツへ}XY~}qlkrj▒⌂き",p)
elseif op=="p" then p[2]=z3("$クへ}XY~む~フノmifq~",p)
elseif op=="s" then p[2]=z3("$クへ}XY~む~フノmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pる/◆ツん}XY~}qlkrj▒⌂き",p)end end
add(ak,p)
end
bZ[ac]=ak
end
local al={...}local i=1 local bC={}local n=0
while i<=#ak do
local p=ak[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],al)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bC[n]=z2(p[2],al)i+=1
elseif z3("$クむ~えネれ19😐キ62ネ",op)then
local af=p[2] local ao=bC[n]
if op=="s" then ao=z2(p[3],al)end
if (op=="p") bC[n]=nil n-=1
if z3("$ク⌂}XY~⌂ネ",af)then al[af[2]]=ao
else
local am=z3("$クらへ}XY|モ★3や3ホ…ろ4",al,af,_ENV)
if not am then am=_ENV for aV in all(z3("$クへ}XY~む~27⌂カノmifq◆",af))do am=am[aV] end end
am[af[1]==3 and(z3("$クらん}XY~|モ✽3や3ホ…ろ4",al,af,_ENV))or af[3]]=ao
end
i+=1
elseif op=="r" then return z2(p[2],al)
else z2(p[2],al)i+=1 end
end
end
da={"$░そ^Jゅ~◝eeカゅな◝uよuよtきセ~…3♪▤…🐱70おuヤ~ゅ~/も^E⌂};;あc☉4~31てチ~ち,/エえ7z/あ`け.⌂まふ4テ2ふ4ョ","$ね0c67c|ろみ0c176ワ😐4み`cフcしフね6c5😐`☉5cフcをろ7ね2c_😐6☉2c☉c✽🐱7ね/ね😐6☉/c☉c★🐱7ねc7フね2c17ねね3cフcつろ7`ね717ねた77あ2✽`◜^`🐱7^ね737bc`7ねね☉7.0^400^7🐱77ね757`cb7ねac☉6ろ^`わ^6🐱76c772^77^ね7☉ね_c☉6🐱^cええ^6🐱74c675^677ね7フね^c☉キ/^c00わ^キ☉3c57^^575c473^47ね7c☉4🐱^^え7^え^4🐱72c57_^575c375^37ね6c☉5…4けキ☉1c57`^475c277^37ね5c☉4🐱▤え7_え^4🐱71c47a^474c377^37ね4c☉4🐱^`え7`え^4🐱70…4け^^2…4/_1^13/^め0…bく3🐱^aえ7aえ^3…bョ|6え^3🐱▤02け…bけa|`bみ3い/^☉4.い/^✽/い/^くふ`✽^ヒ★ふ`☉い44✽☉/^174…^み70^☉…^け7^577c07め17/^☉★ト17/^ね3あわ11c673^777c07め★27★☉あわワ037^め71あ4☉c757_c/あ2☉07ト☉/c.エ6ョ2ね747_cめ17め07め1703ね5…`ラ3ね727_c★トた03フめ27た/あ🐱_いえつ4ね707`c★ため★03フめフ/cめね^い56ラ5ね7☉ね/c034cト0cめい`6イ7ca7ね1cト6cめ★ね7オ/`ラ_c77y2イ✽オ46テy226つ😐b/`1オcろ1ねね4cえモ|を♪♪ね5y126ラねね4c🐱ト04.|をたね6y1^ろ11cモbcモね0cトわ.|をみくトy1_え6y1c`つ1cイ2cヒ2cイ5cヒ5cめ◜モわ|をほろ◜めね7y24ろ1イ/cほ16/cイ6cほ164cト04ろ|をつイトね^y2`🐱c7c◜.え6しキル.え47c😐えb3cト/|a🐱cわトね_y30^た_c.え6え✽.ヒcイ|ほ★イ1cト.|a4たわモふ6✽y36^✽_cテヒテ3cモイ/cテヒテ/cイモ.い7わ7`y3b4☉ac204c◜2c202c◜ねねね3y4えけた00bc00ねねねay43え_|ろ★3y46🐱_|ろ★6y4^bけy4`2つy4a6テyキろ02オ6ろ3|を46♪/い1`ョ|を46/y1イラ|を46くト/y13^ョ|を46ろ◜め/y17^ラ|を46イト/y1``ト|を46ト/y2◜ョ|を46トy1✽61y2✽5_え/c🐱|c`56め04🐱オ626え3◜オ645`y2★✽y2✽5404ろ◜トy37ヒわ3y37モ`トy1つ62y6イねy6イねy6イねy6イねy6イねy6イねy6イねy6イねy1つ/`ねねねね7c4|つ☉ねねね6😐わ1☉2^☉😐4ほ^cワし1😐4ほ`cし1エ🐱^ねねね_cし1😐^メふ4✽ふ^テ^あ2フ7😐^け😐b★`c47ねねね2ケ2けケ6★^c77ね3c131たc3ふ2ト7c_7ね0c63🐱ね2…2た…6★6c27/^37ね/c33フトソ4テソ^★5c173^17ねた2337トね0ケ`フ5c174^07◜ね23フ/^07トイbあわ1あ4★4c075^17ね13フ1^フ13b|7わ1|74★あわ5エ2/a174^17|76★13aあわ5あ4★3|cb☉/c133|76/_|7`★3c271^27ね/c23172|7^フ|7bつ_7ね2c^…`/aあ🐱`77ね6c43c|7ろ_い`4つ57ね_c13ね.エ003^c07ねねね/あろcオb2♪い0わ`y10bイ|ろヒ3cめたトy13わ.03★😐4♪2c/^3c/^3あ🐱cac/^4c★.あ🐱cy64わ6😐6/6あ^つy3♪ョy614/^あbみy5a6メy^52/6|``つy57わ^◜.y5_ろ_◜|c`つy53わ4y4b^✽😐^イあbほy4^4/6😐6メソ6たy44ろ5😐^/6い522^yabbイy3^6♪y^cわ2…2ほ|b4えね7ya2わキ/い66ほね7y`b4ラ/い4bみね7オイわね7y`0bョ|76く|b.わ|ろ♪6c","$ッ⌂カミコq~⌂39.😐6テクらホ♥せ♥な♥ヌホ♥x5ノpmoシあえ6.","$クらホ♥せ♥せ♥なノmoヌミコqの","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/ん🐱ムrpf`~","cinematic","$qrqlofコ8kxsテ8q","level5","level3","level4","aF:0|aH:1","$z5ち█5ムrpf`◆","level2","ad:1|aH:1","$^p8bx`g8bx^C▥d@▥s68cxm[_bclょ8cxs♪8c","$u86{v86ztユ{eユ6","$`N▥kbuq[mloq●xdn▥`^j[v▥s018c","!x:$1|y:$2","$レ8pmi^vxsえ8kxafコld8kxs.▥aN82{s02●をxcL8bxcK8bxc^ab8.","$qrqlofコ8pナqolxsイ●xsテ8c","$ッん🐱█5ムrpf`◆","$#u8%/xv8%░t8%1xe8%{su8%3xsv▥^l8%4","$クら█+/てきホ})😐7★0😐7☉2|★☉3}ょ`qcfiiな","gift_intro","v13","title","$レ8p^``fabkqxs.▥`g8b","$z+/⌂え.ムrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofコ8pabifsュvxsイ●","v8","$z4てきニら|ほ☉ョ😐aみ3😐aけ/◆}ょ`qcfiiなへ.…bみ1…bくmpbq◆","$z4てきャら|ほ☉ョ😐aけ/◆⌂/}iナbな","$zMょpp!C8!Abifsュて█+トらき⌂/っNせ","[","/","]","$クら█+6ホきンっNせ","$ッ█50⌂05|◜☉.}ょ`qcfiiな9…4トク}ょ`qならニ/█56てっNせ","\n","$クニ/ら█5っNせ","$zC8!Kbuq█74⌂わンっNせ","$クらホ█7}`fo`cfiiせ9😐a★2⌂.😐bみ","$ク⌂3█+/てきらき😐b✽♪}iナbな","$クち█+/てきらきへ.ち}ょ`qcfiiなち⌂カミコq~⌂39.😐6く","$zフ4て⌂0ニへノmoな","land","run","idle","launch","rise","fall","apex","$faib▥i^ka86xi^rk`e●zofpb●░cコi●{^mbuマ0","$クら█+/てきホ|★☉2⌂}ょ`qcfiiな","$クら█+6ホき♥せっhせ","emitter_fire","emitter_idle","${`^jュ^のち}`ip▒█T>II+B█30ん3ャっNせてら█32😐6つzC8!Obpq^oqニ2█55█5っNせ","$z0⌂11⌂ミコ◆ん⌂12😐4つ","$ッ⌂カミコq~⌂39.😐6く","battery_","$ク█+2らき|た✽1きっh◆","spark","${`^jュ^のミコのへ⌂11⌂ミコ◆ん⌂12😐4つ","f_before","intro","delivery","$z41█72█50⌂ワ█3}ょ`qcfiiな9…4ョ4}ょ`qなン2⌂.0█5/|け☉.}iナbな█>ン4█74█5っNせャ3ケb✽72|62/^…4ト|62み64ソ7☉71|62イAャ6|62ラ41⌂◜…ルく3い☉フ…5くい★ラメャ5|け☉|64みPM>@Bいほ✽♪6|6_ほGrjm|b4★7😐aけ","$ッ⌂カミコq~⌂39.😐6メ6█34█5⌂/⌂く⌂を😐3★{ppmoシあ7✽.","$ッ⌂カミコq~ち█74へ2へ6█75⌂を⌂0⌂2ノpmoシあ^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$をし2し4c.|.01b^🐱え🐱え🐱0え.04🐱3し3`🐱3しキ|✽け4🐱キ🐱1し4しキあ🐱^2しえ🐱♪🐱34🐱1…6け3し54🐱え🐱/`…6★|を✽04🐱え.|a2☉2ケ6け0エ6✽し36😐🐱_b🐱え🐱/^🐱5c.え.04|64★|を✽イ|`え^|を✽54🐱1…6た54🐱キ🐱2しキ🐱/😐2た4😐`✽い/b✽.😐`★24あ2け…6け|ab✽い2え7ケ🐱_|を☉|^🐱_…6♪エ2み6🐱0え.0^🐱00|a`★い54つえ🐱26🐱5えモ6😐2けいつた2し40い54★|aル♪🐱4|7ろ1いc4✽3し1|^2け4い`4た44…🐱^い4`つい/`✽1い36た😐2つ/ケ🐱cあ`✽い4`つ|6`つい_`メ😐2つ1あ`け|72☉い72けい7`☉4🐱5エ🐱`オ_bけ|`6つ34オ`^★ケ6☉い0`た|`6✽い32つ1い32た|6`つ|cルい72✽ケル|`6つy16b☉|をけ4😐2たy164つ😐2つい2🐱`|72☉オ`ろ1オ76つオ2`✽y102✽い0`つ14オ32★|を✽24y1/`★y27え7いを✽cをy1c6★2by2つけい6bたいイ✽16オ◜ほ44ケ4け|cb✽6|`b★い3b✽4y2ヒたヒあ🐱_し2エ`ラ34y12^★い4^✽2えをい1え64オ6^★あ2つy21^♪46🐱1オ2え`6オ1bた|_🐱_3し0…🐱_1し/|^`♪いをた…ル1オ04け|b`みし46オ0えc😐🐱c0😐🐱_5😐🐱_ふル3…🐱_|62✽オテつy1bb✽えいし^いb4✽オ^b♪…🐱7あル6y334けy4^`2.|.0`ヒ.","$ッ}`ip▒ち⌂カミコq~♥😐a☉|を✽02らム^mヌ","$ッ9|を✽クへ2⌂6ム^mヌ","$ッ⌂カミコq~","$zイ⌂4てき⌂⌂らホ⌂♥せノpmoシ","$クらんてきらン}iナbな","$zイ⌂4ャニてらホ♥せノpmoシ","$ッ⌂カミコq~ち█74へ2へ6てら😐え_あ^つ/◆ノpmo▒.ふ6✽.","$z3てミコ~⌂1ら😐♪_4ホ…♪`ち😐🐱_0😐🐱c2♥せ😐🐱_1…🐱c7♥なケ🐱`.♥ヌ😐♪_5♥x5😐ル","$レ8piそqrqlofコ8kx^aと`N▥i▤[qfjb▥^E●xdk8cxs5▥s78cxs♪8cxs68c","$^Aユ03xifcq[qlm87░ifcq[_ゃqlj●えxn02さ{n03●10","$u8キxvユをxt83░e829u●zv●54xt82ze829uさ{v●26xtマ…6✽74xvさ2…キ`6xv▥t83ze869u836xv870…2つ♪xv●え😐2み14xv▥t826xe86","$u▥v▥t86xeユ039u●62😐2くキxvユ✽xt83░e●5😐3★{tるeユ/9u●/6😐3たxcifm8q","$u●{vユをx^n●9u●56😐♪^+/","$u87{vマ3xt86xe●.","$u●zv86xtユ{eユ6","cQ:0|v18:n","$z+/⌂3🐱ムrpf`~","$ッ⌂3🐱█5ムrpf`◆","v9","$z/へミコ~ち⌂カミコq~ニ6⌂.ニ█3.⌂3█5ム^mヌニ⌂🐱⌂01⌂モ█3}ょ`qcfiiな…5ト.ン}iナbな⌂39.|64メ.ん2█56へへノmoな…キ6.ん/█53█31█73ャ}ょ`q|61☉26|6え73/ち|^6ほクっfiim▒あ1ョケ2✽cfiiな…c☉.","$z♪6⌂を⌂ト|◜★0}ょ`qcfiiな⌂☉⌂め⌂メ|◜☉5}ょ`qな█t⌂♪9ケ7✽.ミoナqせ","$ッ⌂カミコq~ち█74へ2へ6⌂.0⌂を⌂0⌂2ノpmoシあ_✽.","$z0て⌂03てら}iナbな","capture","$u●🐱xv83░t●zeさx^n●","$ッ⌂カミコq~⌂39.😐6メ42█74⌂6⌂0█7.😐2✽14へ2ノpmoシ⌂テ|◜☉4█7⌂/6⌂♪😐2☉あ♪7{mコqの","$zく0⌂♪⌂✽ノmo◆","choice","normal_end","${`^jュ^のち}`ip▒█klojコ!bkaニ2█33█5ミoナqせ█qeb!qorqe!ib^sbp!qeb!t^ょelrpb█5ン7ンあ6★","$su▥sv▥^J8cxee8k","$#u85xv●44xt●░eさx^^8pvxilるef●44x^n8+/x_D8.,1xsュqf`コ[cfょ8q","$#u●をxv87{t●░eさx^^8puxil874xefユをx^n●x_D8.,23","$z2ニへ1⌂65█3}ょ`qcfiiなへフ█30へ3/…6/_2⌂27█53…5/^メ.⌂46ケ_☉…7メ","!run:$1|aF:$2|aH:$3","table","$#alkb8%/x`W8%░dp8%1x`k8%{_lユ3","$#u8%/xv8%░tさxeさ","reward_f","v8:t|f_before:t","$z/てきら⌂3😐1けz6ら|ほ☉/}ょ`qcfiiなて⌂…1ほ4ふ🐱a5ふろ_","$z5てきんら|ほ☉0ホ}`fo`cfiiせ█3あく_7😐`み2😐`け/◆}ょ`qcfiiなニ…aみ3ふ7み♪😐aフ/◆}iナbな9|`ろモ…7くmpbq◆","$zC⌂0てきへら|ほ☉5っNせ","GET OUT","RETURN","$ク█33へ6てき█キら}ょ`qな","$クらン/█5っNせ","$z6⌂.ミコ~⌂2█7😐♪6","$z6ャミコ~⌂2⌂2😐え6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|eA:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","ad:5|ag:splay|cQ:0","$u●3zv87░tマ░e82","aS:e|as:e|cj:e|fN:e|fO:e","$u●4zv854xtユ{e●4xbkュdv▥n♪▥ci^pe8.","$♪3◆7む░61♥✽▒テ♥3z60","$u87/xvユ5xn5とtユ6xeユ{n4ユ🐱xme^pb●xae8.","$s5▥s018cxsえ8k","4,7,9,19,22,26,44","$z5⌂え.█5ムrpf`◆","$Ao,Obax>d^ナ= Tfqe!qe^q!grkh=シx749T>IIBxBSB,!F'j!eュb, F'ii!pqlm!efj,▒ッ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfょ, C8!dfcq,▒/の","$BSBxVlr!`^jb!_^`h# Vlr!ょコiv😐4★,▒░429T>IIBxTb!ib^sb!qldbqeュ, Kl!jlょ!nrゃ^p,▒ッ","was destroyed.","$zわんノcu~","$#u8%/xv8%░tさxe87xsu▥sv▥^>ユ2zn78c","$zフんノcu~","$#u8%/xv8%░au8%1xav8%{_?8.","$zえんノcu~","q10:12|flash:3","$#u8%/xv8%░tさxe87xsu8+/,4xsv▥^>ユ2zn68q","$z00んノcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01んノcu~","$z0てき⌂/ら|た☉01😐bほ3😐bみ3}ょ`qcfiiな9ふ`0c😐bほ4}iナbな█3…^み0ふキb/ふ5/`|71くふ_1^4}ょ`qなン…^み1ふキb.😐aみい02ほ7|7くろ5…bみ6…bみ1ち}`fo`cfiiせあ002/あ1✽…c005ミpbq◆█+/|_^ほ2…_みメふ6/_い46くふ`0a😐aほ5いc_つふ6♪ソキb|72/a.ふ6ほオ6aほい_1ほ+7😐aみ7いc7ト|a`けふ`ほ|_cほ😐b♪|73/6","$ク⌂1らきホ⌂3😐1けz♪}iナbな","$z+メてきンら|ほ☉1⌂.}`fo`cfiiせ","$z76ニ.へ1ち}`fo`cfiiせ9…ろフ}`fo`😐`たイへあ`/^イ⌂ケa✽せャ5😐a☉☉|け✽7}iナbなあc✽07|★✽3/…♪a","$zbjfqqュ[faibて█+6らきホっhせ","x:18|y:20","gq:0|cam_y:0","${`^jュ^の⌂3}`ip▒","x:92|y:4","$ッ⌂カミコq~⌂39.😐6メ6.ニん4⌂4█74ん0|め✽イノpmoシ","x:111|y:56","$ッ⌂カミコq~⌂39.😐6メ.ちん0|め✽42😐1た{ppmoシ😐1✽…cほ74…c/^ふ_くz42|たみあ🐱_","$ッち⌂ヒ⌂ヒてらホホノpmoシ","$zイ⌂4ャニてらホ♥せノpmoシち⌂カミコq~⌂39.😐6く","0|8;0|8;4|pal|2","$z74ん0|め✽イてらホ♥せノpmoシ","$z6⌂.ミコ~","$ッちン2ン2てらホホノpmoシャャミコ~","$z6⌂.ミコ~⌂2█7😐♪`.0█3.⌂6⌂0てらホ♥せノpmoシャャふc♪メ😐え6","$z74ちん0|め✽+0てきへ3ら|た★2へ2ノpmoシ","$クら⌂4⌂4ホ♥せ♥な♥な♥ヌ♥x5ノpmo▒.","$zAO,OBAへへ/ャミoナqせて█7/😐`✽5😐`けz0⌂3⌂03⌂6█3}ょ`qな","$z1⌂4て⌂5ら}ょ`qcfiiな","$クへ⌂テ⌂/ミoナqせ█pm^`b8!cfょ!!!p8!bufqあ♪6わ█5あ🐱^","shells ","$ッ}`ip▒█QORB!BKAニ6ん0⌂/っNせち⌂カミコq~⌂39.😐6メ.ん3█34へへノmoな","${mコqの█Tb!ib^sb!qldbqeュ,ん.ャ6█5っNせ█C8!Mi^v!レ^ナん6⌂✽ンっNせ","$ッ⌂カミコq~⌂39.😐6テクらん0ん0ホ♥せ♥な♥なノpmoシ","$#u8%/xv8%░^>●░bQ8%1","$クちらきホ|★☉2😐`フzテ}iナbな","$z74█74へ2⌂4てら😐えa1ノpmox7","$z42て⌂6⌂0らホ😐えa2ノpmox7","$uユ6xv86zt●░eさx^n●x^^8puxilユ6xefユを","$u●4{v▥t●░eさx^n●x^^8pvxil▥ef●3{n118+/","!x:$1|y:$2|aq:$3|temporary:t","vy:0|vx:0","y","aA:360|bB:0","!x:$1|y:$2|aq:1","${`^jュ^のミコの9😐1ラッ}`ip▒","fourth_end","$z#てへ.ャミoナqせ","$z#て█+4らき⌂.ミoナqせ","$zc8!abifsュて█5らき█5ミoナqせ","$ねねcたた3c3ねねねね_🐱43キ4_🐱3cみ🐱3ねね_cフa^フ/c6🐱4_キ46🐱3🐱46cめ…2く4🐱4cキ44ふ2み1c53フaろ7/c3🐱4c5ョ◜3…2フ2🐱4c51キ42…2ラ♪/^3ろ^♪フ/c1🐱4357めキ41…bわえ◜15cワキ40…b03ョcろ4♪/あ003♪◜ョc.えト🐱ョ◜♪め🐱75キ7キあ^☉1ワ3い12✽♪◜モ2.0`キ0`2🐱キ4♪め♪53え26♪53/あ^/_1🐱`0キ`3🐱`0キ`1ふえaル6ふ🐱^7c1ろ2♪aあ`☉2`3をあ2け2🐱41ル5b/61🐱41あ^フソ4/63🐱4♪`6♪◜2オ0え^あbけョ1.0`キ0`1い02☉4🐱4🐱`6し4オ36けろ2♪aい6^☉1い66☉キb64い6^★2a73いabくキ/61.041ろ…`くオ16♪キ/6えイモイ0あ🐱aメく12/^♪131ワ71オ^🐱cキ/6え2あ4わy1/`つあ2フワ2a^メ1c7🐱47キ47🐱36ル1.041ル5…bト3🐱5イし47キ4🐱イモ3🐱36つあえ_5…b/c7★66…bョ♪◜5キ4/…b☉^✽67🐱3ねね/c1ワ3♪a7♪あわa3あわ`え◜3キ40あえ_ト✽3あ4けト1ワ312キ13♪/あ^フy1^6★あ2テ`🐱41キ4`…6ほろ3♪ト♪333ワ31ろca🐱4ョ◜a…^わcた🐱3cめ◜6y1b6✽/c♪33♪7c33/…2け|7^け…ろ/y37え6","$#u8%/xv8%░su8%1xsv8%{^>●♪x`8%3","$s018cxafコld8kxafコld[nrbrb8bxdO8k","vx:0|vy:0|aM:t","$c.|.0ねたたたろ3♪くメ.え3.えキ0010え5ラモワ0005♪め22ワテ21をワ.031を🐱4/ふ2✽しふ4/aモ0わ1メ◜ふ6ラ7ふ6★♪めし♪2ろをモ🐱ョテラ0501モワ.005ラメめ22ラ.021をテ31をろ✽3ふ6/6えろえ5テワ00ふ^✽モテョ♪ふ`テく/6わ✽い0え^し3ふbつ0え5101ふ^つ1をワし2わ01.021めワ.0411♪6ろ✽.|7b☉えめをくを.えワえ50ふ`052♪6/ふ6☉1ワ♪🐱32🐱3🐱2♪3ろし3♪1♪◜♪ワ♪ろ♪◜ョ|`bた12め🐱23し322し2め🐱ト12め42め42め621く2c.ケ`★わめ♪めし31ろ3し3えわ|✽ョ0|✽たあル|✽み♪1/cたし.い0^☉エb★し7め☉めえめえめ☉し7エ2✽ろ✽ろ.😐6テ3つあ6✽03…🐱a7めえ|✽け🐱3♪/い^え7ろ☉わ✽め2♪3☉し3し`えめえつえ✽/エ4✽6く.😐2♪7えつ4😐4つ`え0|✽つ3♪.い`^☉✽🐱1♪`✽わ✽☉めし3し3フし3🐱フめえろ/6😐ル|_b✽😐2み0あ2✽テけい1え6/`😐4☉3.|つくし7✽わcたろい5え6い64★.|6`け🐱7し`めし33🐱7め☉♪く/いc2✽7め☉♪.わ|b2✽7.え_.いcb✽😐4★♪6ろ13つめ✽ろ☉め☉🐱1|66みくい32✽|を✽えつえめ4🐱`0ソ^つ🐱`0ソ6☉えけ/ソ2みえ✽く◜13つくし`オ52✽ヒ☉/6つ26フ/`☉つ07つ07つ☉🐱11☉つ07✽☉✽☉つ07ヒ☉つフ_😐🐱70`フヒ3`/6☉つフ16cた🐱1を11モ21テョ.え5テモ1え50えキ2モ2🐱わ1め1🐱く2y1c^★ラを31.え500010えキえ1をワめ🐱03モラめえくメc🐱4ワイワイモ◜ワイ11cモい1え7トy3b^★0^めえけめワイ15c✽ろ3え.…2けし^たト♪/_y2テ✽cつ🐱3🐱y2`え^c🐱cえめ★/_ト♪13…2ト.03🐱02ト♪くをろc☉.03し2…6み3えめわト♪1/c☉🐱3♪/…2ほ.0y3aえ^|76☉7🐱3♪0…6みめえふ`♪…えa3🐱3キ3🐱35c🐱y3ab★3く🐱1♪3ろc🐱♪ワ😐2け1テろ3わし♪めテ🐱35/cモ3🐱33c.0オ^6★2し2め12し/c🐱キ41キ1ョ◜モをくめろ15イラ0キ2🐱わ1504ワ0キ21/cろ31ろ3メ2🐱3y4``☉3y3イ✽2♪🐱/c🐱32🐱2しく.ケ4✽を0y4c4☉えを🐱わめえわをろ♪エルテ1キ2ろョ0え5cワ🐱3し2♪を1エろaい`^✽をえめろ🐱/エわ3.えキ00キ2わモ.え♪2cろ.03ろめをし3/y244✽/c🐱2🐱1`✽/`エbつし`/a✽み✽つ/ソえ^2ろ/`0a✽つろし2わcしトy5a6✽わをソ6★|b🐱_3|b🐱^し`えをし`🐱16ソ2☉aし2くをつし7ヒオ5^☉`🐱わをつろ16ろcしをろをわメろ22ろをc🐱3.|b^★^つソ2☉🐱2✽ソ2★✽0y63^★`ソ4け♪6えろ🐱|7ル0|6b☉🐱/_★けc🐱2ろメわョソ6✽|b6✽し♪2くけい4🐱73ろみをしaソb/^つ.|6🐱7しa.|62★`く😐b☉ルろけ★け◜c🐱2ろ22ョわ/いし6オ02✽♪2ろオ32✽36つ✽キメみ🐱1♪`を☉えくメみ🐱11つをつをラテメ✽を😐2★1cを13🐱トろ43をろ22ろ/エ2☉ソ4✽2ソえ_✽を1ソ4ほ1ソ4トル🐱ラ/オほ★😐4☉1_を1♪27♪2くメわし3くをくをcろ34ソ🐱^`2エbけ0`/cつを☉ヒく😐え_ろ6フテを🐱1`/cつ🐱16くを2♪2く32ろを/い2ル🐱3.😐え7ソ🐱c22♪3をキメろえラオ7ル1/😐え^メ🐱1032|つ☉3を33し♪ワ6し3オ`ルをy2`2✽わをc.033エ`★.エ`つ1🐱エ`た1ろ1をワモ10…わえ53えキえ🐱cトたモ.え22く2し3🐱1ソろ02め1ソ020_🐱1cモけを4♪3🐱2y1^え7_2|a6☉🐱ョ🐱2し302ョい54✽1/😐2✽05え13…わ3め3し0い2`✽52し332cろ3_y2`6✽3わをめろキろめ🐱わ♪ろめ🐱3♪3🐱わ70😐^☉え|^^✽い14✽キc/`たモ.0cたモめ055c01え3♪ト🐱テめ♪トcしト♪わトえくをモトみ✽/`y554✽🐱`キ🐱キ12🐱キ🐱3ため.わ3み.え3た13みトため♪めみ…2✽エえ6モめ♪わめモ0わ1をモ03🐱0エえ7モ_え🐱533モ♪ろし5♪め.0えモ3.|_6☉/ケ4みえ3y3bルケ^☉1y53^✽y6テ✽しえ5`モ5♪け16め00ヒ20y^^^☉3く|つ★c🐱5テめメくめケ2♪0ケえ^3.0`🐱え50え🐱5♪く◜テしテえ33エ🐱_1♪3🐱くc🐱5テ|_え7ケbくくy7テ✽モめ.0053🐱00エ4ョ7エわ500エ🐱^ろy^つ★エえc♪🐱3わモ🐱ラろ🐱ラし1ろを1く1ya/b☉_くみ🐱0y4/b✽😐4★73ソろ🐱ラをワト♪ろ🐱くcた🐱く.わ.え5く1エ2☉わワく🐱5オ_`✽ほ/c🐱500わをめ🐱yba^✽y77`✽キモテョえめく01を.え3をめくワモワキョテラろ🐱130オ22✽ろ3♪モ🐱ョ11151135メキ3キ24キ🐱1ケ`✽モめ♪03ろ01を.わ.わワめろキョテ01モめ♪トい34✽y74b☉2し2🐱ョ11を0511を25メキを2キ3モ31をワcモろ1.え3モ.えエ`★103わモワキモ.えキ001モ.わ3し3ワをワ03♪をろを|`bト3.0エ4★ワろめテモ🐱03くラをワろし♪3.い1え7エbつ0え5えモ03えめし0エ4♪2キえ3い14けテ1.えキろ302オ`b☉い72みエえ61115テをワ◜ワ040y`6え6|✽★^ワ◜★イけモキ◜たイ★イた3キ1モcモ🐱1くワ.えキわ3わをワをワろ♪|a^ほテモ11をテモテめワ★た★♪くけ★た★🐱0|つ♪3たイ★モ◜けキ◜ワ★イ★ワめ0_🐱くめけcモ.01ろテモ♪1く|c`☉オテ★6ろ3🐱12🐱03🐱ト.え^たえろ/_/^♪く/_★た♪く/_め🐱03メめキめ🐱13し3/_🐱わたけcモワ1♪モ♪ろをく/いa2ョテモ11ョ0え5テ★めえ0_★えろ0_★め♪ろ0_トえく7🐱いcえ63けろ🐱くけたけ4キ23🐱キ14キ16を3し3🐱c333し3🐱23し3♪/|を/cめ☉/`☉c◜1をモy`c^☉ろ1を2キ1モ5♪24♪2cト♪24♪2ろメ/|を/_めろメろケ`★42ラ4キ13♪2ろ62cト/62ろメ3|をけ1/あ^✽17c.|b4★3キ1モ53🐱4|b4☉43し3♪3|をためえめcめ2ワをけョけョたモ◜たイた◜ワけめ42め🐱0305ト30b♪✽52え3モ🐱ョ2え🐱53め1をモろをく🐱テモc.ヒ0え3✽をけモ◜けモワけ◜ワ★ワ◜た◜♪1♪ろ♪🐱3え00エ4✽5えエ6け🐱1え🐱53ワ1ろ.エbラ/c13た✽メめ02し2め🐱/y`02✽3🐱メくをめろ♪め1✽3b/オし^め🐱33ョしキわろえ◜5ラく/エbラ✽10ヒをろ🐱わめろ.ycイ★3ろ/エbた♪ョ.|a`☉.わ5テョ.え53えキろ5007ろラエ`ラ|.0ね|.え^c5c17132^.001b^1`😐^✽1けc☉36☉1c☉めフ1♪^5c041c14😐2✽わをあえ6たモ4c☉46🐱16☉た171♪^た453c◜1キ40c1あ2たイ1c☉0c26く36ワえ13★5c04/c◜モ♪0キ4/cめえ03あ6☉.0cイたフ1c/6く56.え42🐱3★1c24ョた◜モ♪つ🐱0キ4ためえソ`つ2cし3たモしキcめろ76.えキ41🐱3★/c1425イえつモ🐱ョイめえろしふ^け1c☉✽めた0キ6.05cヒ.わキ4えめ★つ044キ3モえつ♪0キ4めえく🐱ふ4★0c☉/6トヒテ^c.00キ4♪め.え`イ5キ3モ3あ`くキ1_ョトふえ^た207c17/bワ03★つ◜6あbけ4c★cモ🐱_モ/_ラくcたろc☉/60c00`cつし7ほ◜モろめ★つくキ|`え62🐱ト6た★cモワふ2み✽2c015c01た17◜モく★/cラ3え5イヒをたしキわ12^/|6b✽500|`6✽/c☉✽1cワヒワ3cワヒワめえ.え1ト★/c/^11テョほた/6を✽/c.え13ケえb|7^み1c213c21めえ|7^✽2c☉/cイほく✽☉/bフたほ1c☉1ふ^けワ.0ふ`ほ|7bテイく★3c☉/c2キb1cほョ/c☉2|72みy_52✽/c☉/61い1🐱7め♪モ◜モし♪^4c☉◜/b151b0キc☉3ふ6♪いc6けね/cめ🐱0キ♪🐱♪^1cモ04b54c★オ44つ16ね16☉0c★5cョ1c07★0c/…^み1c☉367c36☉1c★5cョ0cフ✽07/…`た2c☉c616☉2…^☉07イ♪.…^た4c☉0c`6☉4ケ2つ1イ♪め…`くb/6ほた66☉7c★6cモ1c☉ワ◜✽♪めモ5あえ_3cめほ◜モ◜ため56☉たフ✽3c★6c3キa16みあ4ほ1cイめほ◜し4ためく3あ^み7c2キa✽く✽み6あ`けたモイ/cめをほ/6をめ/6く🐱/6☉/ふえ7^c251b7あ^ほ41c✽メテを26ろあわ◜^し^あ2つ3c✽☉をテた☉36☉0あ🐱_/^モ3あろく70…`くねa…4け`c☉16☉`😐^くac☉/6☉a😐^くねね★ね3c4キ😐6ラ…`♪c^c^","$/6☉し^し1をけし`😐🐱_a🐱…🐱abし`しcし1をし♪7🐱くワを.え♪`|ほ☉1😐`★メろつ✽めろワをろを.え2ワ0|つね|つね|つ764ろほしえ♪b🐱オc6☉^し`し4y1メ☉ルえをc.|.え^4🐱♪ルえつ☉み🐱フみし4☉けし6フし2フしえ7モ♪☉モしb✽めし`✽めし^✽ワ🐱/6ワ♪✽ろエ4★えろし`1🐱_☉しa★モ🐱/^めし6★あ2テcほ🐱♪🐱3😐2つcたを🐱0…^ほcため😐4251🐱b.え4しb.え2しキえ4しキえ2し7.え4し^|✽け2.あ600ふろ6`あ6けふ🐱`ふ6/6あ6♪`|6ろ5|`.ヒ♪1|6🐱^0い◜✽_☉◜めけ☉.え🐱c✽◜めた✽😐ろ3あろ2…6♪あ.え…🐱_フ◜めフ.え🐱a✽◜めみ✽😐ろ2…`く…2♪…`/`😐`☉|c^☉6ろつけ1ル☉◜け1ルめ★け😐bフ😐2★…6メケを_オ^4みいb40`オ^43.😐ル…ルオ^44.|`🐱aい^`☉キ7◜めモ☉.え🐱_✽◜めけオ44☉😐🐱bあろ2…6♪あ.え….0`|6ワcオ^b0わbを.|◜ラモほ◜し`|✽け2🐱/b◜あろ3♪c◜…🐱bあ`♪ふ2わあろ5ケ`メあ6み3た◜し1…6★|b.えソわ4エわ6あ^/^あ002…`メ|a2ほ|ほ✽ろた😐b☉|✽つ|bえ63たをy24^7`✽め✽け😐🐱a4け/|_2✽3|aえ_い5えcオ52☉キ😐🐱^|✽メい3🐱aい1`♪/オ_6ほ^|✽けオ5`12オ/^みエ`ョオ6🐱cワい^4メ✽☉をけい1b✽😐🐱_い0^✽😐ルあ.え…ろ.ふ.え|6モaいc^☉1いcわ0y176ヒい6402y1_402y1c4/`y162わy172/61たy43え_1たをオを✽オbワ4y2ヒメ|b`メオa`♪オb2/^y33^えy25604y3400by42わ6y34`0`y3441^ソ4☉いa424y1`2b^y3_b/_y`cわ.|.0ね|.0ね|.0341🐱`★ためつ☉たろ☉しbろ.え🐱bろつ✽み🐱/6みし4✽みし2✽みし1✽けし4✽けし♪6け😐6✽♪✽☉しえ6☉|ほ☉2|ほ☉キ🐱♪6モ|ほ✽/|つ✽3しえ6め|ほ☉4|ほ★♪✽ワし2✽ワ♪|◜イめし6ろえ☉2🐱2ほ✽めけほ✽めしc✽めモた✽めい/6ほ♪.02🐱2ろ✽ろ★ろ◜ろしえ2y17^♪3🐱12🐱`✽★ろワ☉★ろ★☉つく/^ろ✽★◜あ6ほa🐱12ルみ✽し1み◜🐱/`をケbほ4ル2ルみ★し`み★しcみ★し2ほ✽あえbえめ2.","gq:0|cam_y:64","ao:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hh:n|aM:f|q37:n","aM:f|q16:0","$ッ⌂カミコq~⌂39.😐6テクちん0|め✽2ャ2😐1け{ppmoシあキ6.","$クらホへへ♥せ♥なノmox5ミコqの","$クらんてきニらきホ}ょ`qcfiiな","$z+/てきニら|ほ☉😐`ほ3😐`み3}ょ`qcfiiなてン…1けクホ⌂0}iナb…6トz5ミpbq◆","$z0⌂11⌂ミコ◆ん⌂12😐4みクら}`^jュ^~","$ッ⌂カミコq~⌂えニ6ャ⌂.てら😐♪^{ppmoシあキ6.","$zc8!rkil^aて⌂0らき⌂/ミoナqせ","$zt8!ょsュpb█+テてき█+6ら|た☉5ミoナqせ","$クらニホき♥せき⌂.ミoナqせ","$ク█34らホ♥せ♥な😐🐱7{ppmoシ","$z2て⌂01てャ}iナbな","!x:$1|y:$2|aF:$3|aH:$4","$クへ1ン.█5っNせ","deploy_s","!x:8|y:$1|w:176|h:8","$ッ█74へ2へ6てらホ♥せノpmoシ","$zく0⌂テてらホ♥せ😐🐱7{ppmoシ","$z0てきニら|ほ☉6ミpbq◆","$ッ⌂カミコq~⌂39.😐6ト74█+イてき█+6ら|た☉2へノmoなあb✽.","$#uユ6xv83░t●zeさx^n●xkbuq8%/","`",".","$z/てン3}-~ムナ~","$クへ}-~っio▒","$ッ,🐱/てへ}-~へ}Z~♥|ほ☉😐6ほ{うノnoq▒ム^u~","$░そv◝eきよvま}▤p▒","$░そvよvまよeま}▤p▒","$░そ^Jゅ~◝eeカゅな◝uよuよtきセ~…3♪▤…🐱70おuヤ~ゅ~/も^E⌂};;あc☉4~31てチ~ち,/エえ7z/あ`け.⌂まふ4テ2ふ4ョ"}
cb={}
db={["empty"]=function()return{}end,["[]"]=function(a,b)return a[b] end,["+"]=function(a,b)return a+b end,[".."]=function(a,b)return a..b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z1(ak)
local ae=aJ(ak)
for s in all(ae)do
if s[1]==6 then
s[1]=0 s[2]=z7(da[s[2]])
elseif s[1]==4 then s[2]=db[s[2]] or _ENV[s[2]]
end
end
return ae
end
function z2(ak,al)
al[0]=_ENV
local st,n,i=ak.st or{},0,1 ak.st=st
while i<=#ak do
local s=ak[i] local op,a,b=s[1],s[2],s[3]
if op==0 then n+=1 st[n]=a
elseif op==1 then
local v=type(a)=="string" and _ENV or al
n+=1 st[n]=v[a]
elseif op==2 or op==3 then
local am=al[a] or _ENV[a]
if not am then am=_ENV for aV in all(split(a,".",false))do am=am[aV] end end
n+=1 st[n]=am[op==2 and b or al[b] or _ENV[b]]
elseif op==4 then
local bj=n-b+1
local ao=a(unpack(st,bj,n))n=bj st[n]=ao
elseif(not st[n])==(a==1)then i+=b
else st[n]=nil n-=1 end
i+=1
end
return st[n]
end
function z3(ac,...)
local pr=cb[ac]
if (not pr) pr=z1(z7(ac))cb[ac]=pr
return z2(pr,{...})
end
function z4(aW,...)
return z5({},aW,...)
end
function z5(ae,aW,...)
local dc={...}
if sub(aW,1,1)=="!" then aW=sub(aW,2)end
for aU in all(z3("$クむ~フ⌂カノmifq◆",aW))do
local cc=z3("$クむ~03⌂カノmifq◆",aU)local v=cc[2] local cd=sub(v,1,1)
if cd=="$" then v=dc[tonum(sub(v,2))]
elseif cd=="s" then v=sub(v,2)
elseif v=="t" then v=true
elseif v=="f" then v=false
elseif v=="e" then v={}
else v=tonum(v)end
ae[cc[1]]=v
end
return ae
end
bD=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
dd="00~00110022008058040500409a060f0070d060a70903003110f0cff0~150ba1~1c0e012215117818~5~16220e521~411d912~1314719f9~323~1f~2183192b0b~c11961a~1a4af14~5ad0243a3f6~c~5fa225~3282a3582e1~426429aaff253566a~51c546274757f7~9394de292c347284f44476c2ca1e38464f689798a3a5d1d~~85558a6b1d3f~23272f6c6faaade~f5333e47597396a83957666e8595bfc3daf9fa2e49888f99d4f31b3643484c63647778f6fd2d375e7a869ca4a7acb2b6bac6cfd23c697b838c9db3c8e2eaf7fc~7~c454d5c5d6d7987899bb7c5d5d9dcdfe3f865677c7e8a9ea9b5dde4e6e8fe~62b3b4e7d8db9beced6d8fb~9~a8b8ebcc4ccd7e5edef~f4b5babaeb4b8bdc7c9ecee~d"
bk={}for i=1,#bD do bk[ord(bD,i)]=i end
function z6(ac)
local ae,i="",3
while i<=#ac do
local b=bk[ord(ac,i)]-1 i+=1
if z3("$クら}$▒⌂まネ",b,bD)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dd,z3("$クへ}(~⌂き",b),z3("$クへ}(~へき",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.7░z█/|//.x1|0.^8웃]p93]`^_8z|1y/)~0.▒x]g}う//._;~84🐱.90x2▤x.c█..`♥▒8░x3+~}wccx.ˇ●9░|2█0.b}に.a94.39웃xzか8すお♥~]f8{∧や./0/.2█1}clq∧▒obkゃ/4}ア|4y0ウ▒5./▒|3^i;こx6p⧗}:|5❎るぬ1●▒/0/3fk█2x4}サ}p❎さ06/7ˇ⧗♥◆81}m}j/2.5}<80▥./1れ/🐱6^dとそ.1]o█4z.█6bo/5.4ひそ"
function z7(data)
if sub(data,1,1)!="$" then return _ut(data)end
if not _sp then
_sp={}
for i=1,#_sb do _sp[i]=sub(_sb,i,i)end
for i=1,#_sd,2 do add(_sp,_sp[bk[ord(_sd,i)]].._sp[bk[ord(_sd,i+1)]])end
end
local out=""
for i=2,#data do out..=_sp[bk[ord(data,i)]] end
return _ut(out)
end
function _ut(ac)
local bE=split(ac,"~",false)ac=bE[1]
for i=2,#bE do
local p=bE[i] local de=#ac-tonum("0x"..sub(p,1,3))+1
local aC=tonum("0x"..sub(p,4,5))local bF=sub(ac,de)
while aC>0 do ac..=sub(bF,1,min(aC,#bF))aC-=#bF end
ac..=sub(p,6)
end
return ac
end
df=split("59,60,61,19,20,62,22,63")
function z8(id)
sfx(ad==3 and df[id-15] or id,3)
end
function z9(ap,an,dg,bl)
local dh=bl and aK or aL
for b in all(an)do if b!=dg and dh(ap,b)then return true end end
end
function fg(ap,bG,bl)
local aa=ap.aa local az=z3("$1お0よ^nホ}(~き",ap,aa,bG)
if z3("$クひ░efヤ~れ3ホゅ◆9…♪aサ",az,ap,bl)then az=ap.hi z0("$pユお^nヨ⌂ま",ap)end
if z3("$クひ░ilセ~れ3ホゅ◆9…♪aサ",az,ap,bl)then az=ap.lo ap.aq=1 end
ap[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aU in all(split(ac,";",false))do add(ae,ce and ce(aU)or split(aU,"|"))end
return ae
end
fh=aJ("$61◆░0{6⌂く~{6⌂フ~{6す{く/~{6ニ5▒ヒシ█33▒ヒシン1▒ヒシ█5クヒシ925や1░10957や1░10█57◆░1091░57◆░10⌂05お/て05お/ひテ5お/91▒05お/925◆░/6▒0む3◆░/6▒0む{57~3~3ちせ5せ5")
function fi(id,x,y,bm,aD)
return z0("$f⧗jゃfcp[ょ^avカ82ハ~ちubしャフ0}d^◆ˇあ^く8.あ`✽ゆ2はヌマxce▒はせ●せれ1♥ヌん}XY~❎ヨu3c32ちub.ミlhb~ハあ🐱7/}XY~♥ヌへ|た★2♥ヌニ😐1★0ホ♥なソ1み…♪7{w1シソ^たソキ7",id,x,y,bm,aD)
end
fj={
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
function fk(di,x,y,flip)
return z0("$p●なマxcg▒はヌ●な⌂🐱セ~ゅ▒へリ⌂ハせ♥ならホ♥ヌ♥せチヌ",di,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
bd=z4("af:50|bo:25|jump:0")
z0("$pと_axn01▥イへ}(~ˇと_axgrjm▥0ち,14}(~9あ3✽ち,め})あ7✽ノnoq▒")
fl=aE("mass:1|ao:1|w:6|h:9;mass:2|ao:2|w:7|h:11;mass:4|ao:3|w:8|h:13")
function fm(aV,cf)
local bH=false
if aV==9 then
while stat(30)do
local ch=stat(31)bH=bH or ch=="f" or ch=="F"
end
end
local cg=stat(28,aV)
local ai=z3("$クリらゅ~91◆せカ",cg,bH,_ENV,cf)
_ENV[cf]=cg return ai
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bI()
return z0("$f⧗レむな}#こゅ◆9😐6☉4😐6★z1◝daちヤ~マヲ8ゆ1ヘ^C⧗^C⌂.まり😐2★.セ~●4😐4✽a⌂ネ86タcmのゆト…2つ3…2✽くタdD…3ラ0…3☉2ハx5}de▒ゆト😐え7eh▒ゆ/6ˇロda▥1.❎▥わぬ6▒")
end
function fn(an)
for h in all(an)do
if z3("$/x▤て}ah▒}^I~",h)then
bI()
z0("$pロvユおv⌂6.ヤ~れ5も^aんネゅ◆て♥xbT😐4★z59ふ4✽ふ2★/◆も^E😐5ラ/xv◝eまれ3😐7☉/xeリャきˇロsvロvよvセケ6☉ッひ_axgrjmケ7け/😐4★",h)z3("$/x▤む~04ぬ3~")
return true
end
end
end
fo={"was destroyed.","was chopped up.","was shredded to bits."}
dj=aE("x:16|y:26|aq:1;x:176|y:36|aq:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dk(h)
return z0("$oさシよu⌂きよvリ⌂ラよtへまよe…え76ぬ{3",h)
end
function dl(b)
return z0("$p●◆⧗_kはせ▥/り●せホ}$▒セこ87は~マ◆せりユおuひ░uヤこゅx59😐7✽/xtきひ░uひ0😐え7{:こ85ヲ●~ゆ5はせ●せ⌂きゆ0",b)
end
function fp()
return z0("$f⧗レむx7ネマヲ8ゆ1ヘsえ⧗clん}oka▒っio▒⌂き}XY~ヘレさx7ˇロ^J▥/カヘafコld8.あえ6F8.り⧗^aニ}#こ●/ハ▒.チ▒ゆく")
end
function _init()
return z0("$スork8.❎ヨu3c0a⌂ミlhb~タcnのり▥4ノq^q▒む▒/ネ87❎●のむ▒0ぬ3~ヘsく8.カヘd@▥♪.タctのゆ03エろ11エルテタdA…`/^2ネれ29😐c♪3ふ_✽わタ`@|aわ3…キ^.ヘbkさ▒4ぬ{/❎ヨu1♪.9|☉みテ🐱}ょil^a◆ハ▒5チ▒タ`?のゆ0|`わ76ソ`☉3タd`のふ6たgユ3")
end
function fq()
return z0("$f⧗_K82❎ヨちちu1し}ょil^a◆ˇ…7✽.ゆ2り⧗レむx7}#こ85ヘork8.ゆ5❎●のむ▒7ぬ3~ヘcfcqe[rf[レb8.ヘ▤▥6.█70}aj~ふ♪7えふ♪bsメ▥あ^✽ょ`v`iュさ~/ぬ{/あ_★0あ_✽`るasあ4☉dOさ~1◝uへ4き◝v⌂6まぬ{1ケ2★2|6c♪|`4☉s08.…6★3…6♪/▥/カいほ✽[_bclょ▥ヒ█7ノq^q~❎▥/}`A▒りとork,`kxナqolユ4ヘqrqlofコ8.ゆ04…^つabifsュvマ|^え7く8.|61たsテ😐2けgマ.タcRのタcWのハ~4チ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fr(n)
return z0("$oツち,3セ~ゅ▒⌂れ59…ル6…🐱c0リん",n)
end
function dm(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fs:0|gd:0",x,y)
end
function dn(dp)
local aq=0
if z3("$zヒニノq^q~")then aq-=1 end
if z3("$zヒ█5ノq^q~")then aq+=1 end
z0("$pロsu|✽✽ちち,6まてん,0}(~9…6✽{に…^☉jfa◆き",aq)
if z3("$z22む▒41っj~ゅ▒◝^J")then
z0("$pロsvヨてまひ_axgrjm}(~",dp)z3("$/x▤む~05ぬ3~")z8(17)
end
z0("$pロcpヨ◝cp⌂まム^u~")
end
function dq(bJ,dr)
z0("$pロqょ^a|けけ◝uきてまン}&~",bJ)
if not ab.aM then z0("$pロnイ|☉☉⌂き")end
if z3("$░そ^Jゅ~てカ",dr)then ab.fs=5 end
end
function ft(bK,p)
return z0("$p●◆マxci▒はせ▥0ち,76}(~ひ1xj^pp}-~ノnoq▒はなさ~5ひ░uひ1xtへ…^☉にひ░vひ1xe😐`ラ1xtひ1xeひ░^n♥せソ6け^lぬ{5❎⧗^p♥な}^aa~りと░qbjmlo^ovカ85タbwのゆ5ヲ●な",bK,p)
end
function ci(b)
b.ds=b.x+b.w/2 b.du=b.y+b.h/2
for i=1,6 do
add(cj,{x=b.ds,y=b.du,
vx=rnd(2)-1,vy=-rnd(2),aA=12,c=10})
end
end
function fu(an,g)
for p in all(an)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.aA-=1
if p.aA<=0 then del(an,p)end
end
end
function fv(b,c)
return z0("$`さ~6よuよvよtよeらチヌ",b,c)
end
function fw()
return z0("$f⧗レむな}#こマヲ8ゆ1ˇマxork,alkbx^a8.カりとork,`kxdfcqp😐7✽●/ヘレさ~7ヘdfcq[レbヨ😐1✽>▥/❎▥2ぬ6▒ヲ8かふ1た1あルsラ▥1.")
end
function fx()
return z0("$fとork,`kx^``fabkq82ヘレさ◆/ヲ8ゆ2❎●のむ◆0ぬ3~ˇロsuヨハ◆1チ▒")
end
function fy()
return z0("$ス`N⧗`N⌂きりロn1585❎⧗▤ち,14⌂}`h◆タasの❎⧗_kっk▒ヲ8ゆ5は▒とょ`v`iュxu9|みけtへ}-~きひ▤😐キcには~ロuˇロuロuち9.…_✽て◝uまへムfa◆きふ♪6sふえ7/エ7け░そqょ^a|けけ◝suきン}&あ🐱^vロv◝svい0^★|acほ|6🐱bv|✽✽…c✽い5`みv◝eソ2☉♪6ヤこ●6ソ^★z♪6…`★にい_♪^4◆2ぬ3~ゆ/6い_🐱^f|c`★/ま}▤p▒⌂セ~∧xい2b☉^Jユ0タcuのゆ00")
end
function ck(b,ay,dt)
b.x+=b.vx*dt
cl(b,ay,dt)
end
function cl(b,ay,dt)
b.y+=b.vy*dt+ay*dt*dt/2
b.vy+=ay*dt
end
function dv()
return z0("$スdnヨ◝u◝tへ}-~きン2ま⌂70⌂ヒまムfa◆ヘ`^j[v⧗レむ◆3ネゅな9エ`☉v█キふ1けk~リち")
end
function fz()
return z0("$sロ^J]sロu]m●~]mツ❎▥/}ak▒は◆ヨ,14はせ▥/ニ}-~はな▥/はヌ▥2り●な♥ヌセこ827はx5ロv◝eき❎⧗▤ホ♥せ}`h◆りロuャセ~●3…b★4◆4ぬ3~ゆトあ🐱^░そtき⌂62ヤ~●7ˇロu▥/62…_★に😐`✽suヨゆフケ2✽v⌂4セ~ユ1…^✽v▥イあ6☉vヨ◝svム^u~かあ♪_^J▥/カケb★い♪つ⌂✽ヤこゅ◆ケ2☉ッヤこマ2はシいた✽{aiケ1★n15エ4✽ゅ~♥シ😐えa1♥x5エ`☉:こマ.|a7み✽|76★+い^6つ4◆2い5^★11り●シマ|bキ7n15●シゆ11ゆ12|7キ_822オ5キ6n15オ6えb♪]m●xい^4け░7いa♪6u9|み✽7いaa☉い_cつムfaオ16つク.}#こ82|7a☉いac☉21ゆ22り⧗_kっk▒825ゆ27ゆ25はな●な⌂きゆ7❎●~て}an~タasの")
end
function dw()
return z0("$f⧗^aんヤこ82タemのヲ8ゆ2り⧗レむヌネれ19😐6☉15😐7/66ネ86タdiケ6✽6は▒▥ヒ⌂7ノq^q~ソ♪`3ケ6★クてゅ~もm[_bclょカユ0ヘqrqlofコ8.ヘd@と_ax^c❎●のむ◆7ぬ3~ˇロuとょ`v`iュxu9|みけtへ}-~きひ▤😐キc+ふ^★v▥♪6◝eま❎⧗▤むせ.ソ_★1xork,alkbx^a8.|``✽タcuのタasx|`^✽|c3✽…_けo8か|c`★…♪7クりいたほ05タcHい64✽05い4bつ7い`4/6/い`4✽1/|`6✽あ🐱cクもcnリもd`っG|^1✽1|7ルdOマ2タcAのゆ1オ44み1.エc✽24ヘ`N⧗`N⌂きタcwいフ☉sラ|✽✽⌂}+オ2`ほ|^b✽82/ヲ8ゆ2|7ルsラちセこ822ヘレさせ/ゆ22ヲ8ゆ24ケえ`2い/6☉3.タcvい37✽3.|aえaオ`6✽832タcD…7☉|c_み3}#こ835ヲ8ゆ35い.わ_pロdaヨ◝da|ca★ム^uい0^ついほメ41ヲ8ゆ41りエ1★14}&~█|b3☉45タokaのっo▒91xagxkbuq[mloqっqxオ6^✽😐キ78オ2b✽…7つにゆ45オ3♪6p⌂オa2✽}eiい_c★Cひ_ax_lヤオ5♪60もs/あ3☉853オつ☉/y12_み/のむせ0y1cえ`zcy12_☉~6█y261けpロsu8.い^7✽53❎⧗`gち,✽っr~り▥7むせ1っj~857タc?のゆ57|7キ72ヨもsメい^^テ")
end
function fA()
return z0("$oロ^Jゅ◆も▤もょ`v`iュ}^H~")
end
function fB()
return z0("$f⧗qrqlofコれ0もsテカれ1もレむな}#これ0っ>の…aメCちセこマヲ8ゆ1ヘd@と_ax^cもd@あ1✽{うムナ~ヘ^Cヨヘsメ▥1.❎▥イぬ6▒り8ふ6☉_ax^cヤこ●.タctのゆ♪")
end
function fC()
return z0("$`⧗ょ`v`iュ⌂カ}aS~は▒⧗sメちヤ~ハせ2すあa☉xu|みつvてゅ▒█5リ⌂/チせりツさハせ3ふ7/_|みみz6きも`Nん}&~きケb✽gさり⧗qrqlofコ|a7☉3お/っ>のゅ◆もレむなネ●1り⧗sテ…3つCいワ★●.ハせ4|_aフtへ}-|7c☉z10ま|a6ほ{w1◆ゆ♪は~させ5もd@},,~むせ6|つ✽░_ax^c😐_け7},,~ハな.♥エ2ほ|77/c/~}$▒へ}(x|^6/^2ゆラ")
end
function fD()
return z0("$pツ⧗s01ゅ◆ち⌂.まれ1◝t😐6✽うは~▥テ◝uてき⌂70⌂0まムfa◆り⧗レむ◆3ネゅ◆もs.⌂3.ヤ😐^ラ0キセ~83は~⧗dnン2きゆ3は◆ロv⌂3まも`Nへ3}-~ノナ▒ん}(~き|^6く#こ87は◆▥04ホ⌂ワ|a`☉g87ˇとdOxuとdOxuらひdOxuまち,イエ`みpとdOxvとdOxvホひdOxvあ2つ0あ2つ")
end
function dz()z0("$ス[⧗`Nニ}&~へセ~ゅ▒⌂5リ⌂6ひdOxuもdnまっio▒█7まひdOxvも`^j[v…7く4😐え^f◆")end
function dA(bL)
if (not dB) z0("$ス[さ~くちu`しへを6}d^◆")dB=true
z0("$ス[ヨu3c32ちu`.ミlhb~")z3("$4~ヒてちネ∧x😐♪63や3てン2…ろワ0∧の😐a★w1~",bL)z0("$ス[ヨu3c32ちミlhb~")
end
function cm(dC,bM,c,bL)
return z0("$`さな/ホてチ◆り●せ82❎●せ}a>▒ゆ2はな▥67はx5●~むな0⌂カノmifq◆はシ▥/り●シ♥x5}$▒セこ●1はヌマx5シハな1♥ヌ♥な|6c✽p●な●な█5きはシ●シ⌂きゆ5",dC,bM,c,bL)
end
function fE(ar)
return z0("$`ツ⌂}XY~てへ|たほ1|たほ2|た✽{`jせハな2チ▒",ar)
end
function fF(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fG()
z0("$スs.⧗s.⌂きヘ`N⧗`N😐^★")
local t=v0
if (t==270) z0("$スs/▥40もdnきヘs0▥♪.も`^j[vき")
if (t==450) z0("$スs1ロuャきもdnまヘs2ロvも`^j[vまへ3…_ほ3ケえ6ふ6メ4ふ6ョ")
if t==180 then z3("$z5⌂え.█5ムrpf`◆")end
if (t==90) dD(18)
z0("$ス[●xcKちっr~]😐6けLち,テっr~")
if t<270 then
z0("$pロuロuちへまひょ`v`iュxu|みつtへ}-~きひ▤😐キc+😐キ6uまへムfa◆き")
elseif t<450 then
z0("$ス[●x▤ちち,ろ6ま⌂}`h◆")
z0("$pロ^J▥/カˇロnイ|☉☉⌂き")
end
if z3("$クへキヤこゅ◆てニ3.セ~",t)then
for b in all(as)do
z0("$ス[ツちち,ろ0ま⌂}`h◆",b)
if z3("$0おvち⌂4まセ~",b)then del(as,b)end
end
end
dv()
z0("$スc^abヨてニえまン}-~っio▒█3ムfa◆",t)
if (t>=555) z5(_ENV,"as:e|cj:e|fO:e|fN:e|dialog:n|aF:0") run.cn.accident=true ag="title"
end
function dE(x,y,r)
z3("$4な3てらホホへ}-~チな",x,y,r)
end
function fH()
return z0("$pツ⧗s.りツ█7.セ~さ😐1☉4}&~んセ~83ハな4もaNもs02チ◆ゆ3ゆトハな5…4ョp●~⧗aNは◆8…7くう⌂まり●~ホセこ●1ハな6らチ~は~●~ん0きゆ7タmコqの❎▥ョ9|c1けにへ.っJ◆")
end
function dF()
return z0("$fロcpちヤ~マヲさな7ゆ1りロ^Jさヲロsu}▤p▒ち,/ヤ~ゅ▒むヌ.リむヌ/ゆ4ふ2✽nイんセこ87ヲさヌ0ゆ7…1✽svちち,3まセ~●0ヲさヌ1ゆテ…cほ,3ヤ~●3ヲさヌ2か|つ☉3")
end
function dG()
if z3("$웃^a⌂ヤ~ゅ◆◝daち😐6け3も`Nニ}&~へヤこ")then return end
local co=dF()
if z3("$░そsu}▤p▒ち,/ヤ~")then z0("$スs01ロsuちセ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░そqょ^aっio▒")%3*2
if z3("$웃レむ◆3ネゅ◆もs.へキヤこ")then
dH(ab)
return
end
z3("$ッ⌂カミコq~⌂39.😐6く")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~07て◝uっio|た✽v|た☉/~も^a⌂ヤ~ゅ◆も^Eちセ~チヌ",id,flip)
end
function cp(h)
return z0("$`さヌ5よuよvリ⌂ラよt😐6ョe😐え76き⌂まチなは~ユおuは◆8エ7★tあ3♪り●~ホセこ85❎ユおtへ2ネゅ▒ち|6🐱72も`N⌂6}-~よu█74}-~エbみ&~ニ}(~っio▒…えaうら|c_ラzテ6い1♪_|`6✽/~|ca☉jナ~よeっfいけ☉/~⌂ヒきゆ1",h)
end
function fI()
return z0("$`ヨ⌂22っP~は~⧗_kは◆▥/り●◆ら}$▒セこ86は▒マ~◆❎ツ}`m▒は◆●◆⌂きゆ1❎▥/もc^abちヤ~ゅ▒ちリ⌂ミコ~タc@のはせ▥/はな▥0り●せ♥な|74✽/6はヌマxagせはx5⧗`N⌂まん4}&~ハヌ6♥せんもkbuq[mloqまネゅ◆♥x5ンセ|_^☉4ヌ7リむxキひ4xu♥せ⌂あcつ/⌂1|b4☉0まひ4xv♥せ9.エc★{w1なはせ8ふ`★うゆテ")
end
function dI()
if (ag!="play" and ag!="lab") return
dJ(114,6)
local aC=bd.bo/5 local aN=4+aC*9
rect(3,2,aN,10,7)rectfill(aN+1,4,aN+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fJ(dK,dL)
if z3("$z7むせ1っj~ゅせて⌂カ}#こ",dL)then dK()end
end
function dM()
return z0("$`さx5/もsえン2|み☉{$▒へ}(~まチ◆")
end
function dN()
return z0("$f⧗^aんヤこ82タenのヲ8ゆ2り⧗レむヌネれ19😐6☉15😐7/66ネ86タdjケ6✽6ハx50チ▒エ4つ7あ2✽ラタaJあ3✽ラ…6つ1/…7☉6タ`^jュ^の❎▥333っV▒ヲ8ゆ/6あ`み3|_え^/◆もs.ニ3.いけ✽01ケ4♪웃s.ケキa01は▒ケ_017ケ^✽😐7♪く3セ~ゅなも`Nん}&~⌂まリち|`aトユ5タcTのゆ05❎⧗dnっio▒てきも`^j[v😐`☉|b`☉0タcFのハx51い^4✽p●◆⧗^pはせ▥/り●せホ}$▒セこ820は~マ◆せはな⧗cgむx52ひ░^l},,~}XY~]sと░t]sと░e]m●x5]m●ヌ❎●な⌂4い/^☉6}(~9😐7け-~|a2☉…♪`4♥x5ひ░u…🐱7░░い.え^░░tひ░eノpmoシはせ●せ9.い1a✽ゆ10タmコqのはx7⧗`gは▒.い/^☉♪♥x7い/_ほ3.はシマx7▒.ハx53むx54ち⌂0ひ6x^>まん|a_く1ムfa◆い21✽░6xuひ6xvぬい54✽♪ツ.|`🐱a23オ21イ31タcEのか|ほ✽aDオけ✽5オけ✽`るawのタaFオ7えbふb☉40り⧗qrqlofコさ/タcIのゆ4/ゆ4y17_ほ.y22aョ2y1c🐱743タcCのあcテソ`★6タcUのゆ46")
end
function fK()
return z0("$f▥7むx56っj~●1ヘsイ|✽✽⌂きは▒⧗qrqlofコむx57ネゅ▒ンリんりふキ7クヤ~●0りふ4♪6.ネ85|61☉08.カゆ5ˇマxork,`kあ^☉…え_pケ1み8.ふキ66▥ヒ█7ノq^q~エえ7.😐`✽22😐a★g●0ゆラ")
end
function fL()
return z0("$pツ⧗sイもqrqlofコむシ.ネゅ▒ンリちき❎マxcM▒っB▒りツニネ83ハシ/チ▒ゆ/…4★3…4✽6ハシ0…4ト6…4✽くハシ1…キ`")
end
function dD(y,dO)
z5(_ENV,"fN:e|fO:e")
for i=1,12 do
z0("$ス[●xcKむシ2もaNもs02}oka▒きてャ😐4たッ,3😐2☉ッ,03まちち,/あ2つにャ█5ふ^た{w{4}^aa~",y)
end
z0("$ス[ツれ5も^aんヤこゅ▒█36リン.んノcu~",dO)
for i=1,32 do
z0("$ス[●xcLむ~テもaNもs02}oka▒きて█3😐4☉z0,3まへ😐6☉/~ん}&~ちネゅ▒⌂.∧のふb☉w{4}^aa~",y,i)
end
end
function fM(y,t,dP)
for p in all(fN)do
z0("$ス[ユおuよvよo⌂4.よ^>まち,ワ3}(~き…♪6z4.ヤ~ゅ▒█3リ⌂}`fo`cfiiせ",p)
end
if t<40 then
local r=z3("$z/ニ0てち,6}(~まム^u~",t)
for x=dQ+8,dQ+v24-8,dP do
dE(x,y,r)
end
end
for p in all(fO)do
z3("$4~1.よuよvよ`チせ",p)
end
end
fP=aJ("$Ao,ObaxEbv,シx749Ao,ObaxT>II+B#シx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!ナ qe^q!peょaaュ=シx749Ao,ObaxRpbシx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qqュfbp,シx749Ao,ObaxJlsb*!jlsb#シx749Ao,ObaxDゃ!qebj!コi*!ere=シx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odナd!pq^qflk,シx749Ao,ObaxMょpp!C!ql!abifsュ ^q!qeb!pq^qflk,シx74")
function fQ(bM,x,y,c)
if (not dR) z0("$ス[さシ3ちu34🐱ちu6🐱}d^◆")dR=true
print("\014"..bM.."\015",x,y,c)
end
function fR(x,y)z0("$ス[▥フて⌂0まら█|ほ✽{cf◆",x,y)end
function fS(ar,aD)
return z0("$`さシ4てへ2}(~らャ}-~}`bfi▒チ◆り⧗`^j[vちセ~87は◆ヨニ10まはせヨ⌂22まり●◆♥せセこ86ハシ5ホチ~は◆●◆あ_☉うゆ2ゆ7タmコqの",ar,aD)
end
function dS(b,dT)
if (b.dU) return
z3("$ッ⌂カミコq~")
if b.w==4 then
for x=0,3 do z3("$4シ7てひ░uひ░cifmゅ◆んてまリてきひ░vひ░eチな",x,b)end
z3("$4x7.よuよvチ◆",b)
else
z3("$4x7/よuよvよtよeチな",b)
end
palt()
if dT then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~1/てひ░vひ░v█7きも`Nへ}&~きチせ",x,b)
end
end
end
function dV(p,dW)
z3("$4x70よuよvらチせ",p,dW)
end
fT={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fU()
dX=aJ("$ッ♥のひ.91の⌂}/へ}0んホひ191◆ニひ2█391なン}4む▒95の96の97の♥ッむ~む◆むせ95◆96◆97◆むなむヌむx595ヌ96ヌ97ヌ♥z4♥░.♥4▒♥░/♥4~♥░0♥4◆♥░1♥4せ♥░2♥4な♥1な♥3な♥{4♥6の♥7のすッす/のす░.♥6▒♥6~♥6◆♥7◆すz1す/◆♥6せ♥6な♥6ヌ♥7ヌすz4す/ヌす░4す{.す3のす4▒す5のす{/す6▒す{0す6~す{1す3◆す4せす5◆す{2す4なす{3す5なす{4す6ヌ91/の91░.911の91{.91z/91z091/◆91░1911◆91{291{391z491/ヌ91░4911ヌ914▒915の916の917の92ッ914~914◆914せ915◆916◆917◆914な914ヌ914x5915ヌ916ヌ917ヌ92z4921の921▒921~921◆921な921ヌ")
end
function fV(cx,cy,aX,aO,c,dY)
local ca,sa=cos(aO),sin(aO)
for p in all(dX)do
if (p[1]<43 or dY) local dx,dy=(p[1]-20)*aX,(p[2]-3)*aX local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aX-1),y+max(0,aX-1),c)
end
end
function fW()
return z0("$pツ⧗c^abりツちセこ82ヲ8ゆ2ハx71てへヤこ∧xあル3や/⌂…1003てん…1002エ700…1/_2て█3…1/^7…1004チシ")
end
function dZ(t)
return z0("$p●~ヨてへキまム^u~り●~ン.セ~82ヲヨ,39😐7け-~}(~ゆ2あ2☉テあ3✽5あ3✽か|つ★9|◜✽/9あ🐱`+ケ5♪jナケc✽き",t)
end
function fX()
return z0("$pツ⧗s.りツへキセ~86は~ツ█7.}-~っio▒⌂き❎●~っC▒り●~んネ85❎▥40⌂🐱ち,5ちャ9.カっSヌゆ5ゆメは◆|72みにはせ▥/ホん|74★jナ~はな⧗s/れ1◝uャき⌂♥せま}(~…3テ/せ}(~きはヌ⧗s0ケ7つvへ3}+ケ^/`…4みケ_メ5●◆⌂.セ~ゅ▒ャれ5ホへ😐c♪7リ⌂.❎●なもdnエ`☉4も`^j[v|^4☉.,5ち,1|6`♪て}aW▒♥x5い^ろ/")
end
function ea(t)
local dt=z3("$ッてニ3.まム^u~",t)
local eb=z3("$z/てへ.}-~ムナ~",dt)
local bp=z3("$z/ちてへ.まニ3}-~ム^u~ムナ~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*eb,bp
end
function fY(t)
if (t>=515) z0("$ス[ヨu4して█323ヤこゅ▒ちu^しリちu6しちuえ🐱ムbj`mv◆",t) return
cls(0)
local dt=z3("$ッてニ3.まム^u~",t)
local aO=z3("$z/む~3.てチ~き",dt)
local aX=z3("$z/む~3.てチ~⌂,43}(~き",dt)
local cq=z3("$z/てン3}-~ムナ~",dt)
local cy=z3("$웃s2リニ3⌂てま}(~へ4て}(~き",cq)
local cx=z3("$웃s1リン2⌂てま}(~ン2て}(~き",cq)
if dt<65 then
z0("$ス[ツらホ♥せ⌂.⌂カっSヌ",cx,cy,aX,aO)
local rx,ry=ea(t)
z3("$ッ⌂カミコq~⌂39.😐6メ.てらへへノmoな…3✽.",rx,ry)
else
z0("$ス[ヨu4して█323ヤこゅ▒ちu^しリちu6しちuえ🐱ムbj`mv◆",t)
end
end
function fZ()
return z0("$`⧗cQ⌂}XY~ちu6しちuえ🐱}d^◆❎ヨu^😐_✽…2♪jbj`mv◆]ケ3け0ケ3つあ^☉え🐱9.カ}d^せ")
end
function ga(ac,cr,av,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,av)end
for i=1,#ac,2 do
if z3("$クゅならン2}&~⌂ネ",gb,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$ク⌂4}-~っio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$クむ~3/らチ~き",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$クへ}&~ニ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gc()
if (bN) z3("$ッちちu1し}ょil^a◆")bN=nil
z0("$ス[るdbの]|た✽クむx72ぬ3~",_ENV)p_before=z3("$zヒ⌂7ノq^q~")
z5(_ENV,"aF:0|gC:0|as:e|cj:e|next_port:1|v20:n")
ab=dm(80,lab.aY[1].y-16)ab.gd=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$ス[▥0}`A▒]😐1✽クむ~ラぬ3~😐7☉{dcの",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zヒ█7ノq^q~")
if v18 then cv()end
end
function ge()
return z0("$スmi^qcloj[d^m▥ヒ❎⧗i▤むx73ぬ3~ˇとiそ^Vさx74}^B▒😐キ^Wさx75😐5♪agさx76😐5♪bbさx77ぬ2😐キ__cさ▒🐱ぬ{/")
end
function gf()
return z0("$スdnヨ◝uャきン2ま⌂70⌂ヒまムfa◆ヘ`^j[vふ4★vふ4み50まひiそ^Aふ7メ")
end
function cw()
if z3("$웃^a█3ネゅ▒て",bO)then return bO end
local ae={}
for b in all(lab.aZ)do add(ae,b)end
for b in all(lab.aY)do add(ae,b)end
z0("$ス[ツひiそ`r}^aa~",ae)
return ae
end
function gg()
for m in all({lab.aY[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pユおu▥42らン2ま⌂も`Nん4.}-~ノナ▒き}(~へ😐b☉cio😐b✽",m,aN)
if br then z0("$pロuロuよuらまき",m,aG)end
end
local l=lab.cu local ba=l.y z0("$pユお_^●~ˇユおvとiそn029|★✽3|★☉2ま⌂も`Nん4.}-~ノナ▒き}(~へ😐b☉う",l,ba)
if z3("$░そ^Jゅシ♥x▤むシよuらよtよeぬ{3}^H~",l,ba)then
z0("$pロvロvよvらまきˇロsvヨ",l,ba)
end
end
function gh(be)
return z0("$スレさ◆5ヘs00ツ|ほ☉.⧗clん}oka▒っio▒⌂き}XY~❎▥わぬ6▒",be)
end
function gi()
return z0("$`る`tの⌂カ}ed~りロsu}▤p▒ち,/ヤ~82ヘs01…6☉ッセ~ゆ2タdcの❎とiそ_kっk▒")
end
function gj()
return z0("$f⧗^Eちヤこれ0◝^Jカれ2も▤ひiそ_c}^H~…3✽マヲ8ゆ1り⧗^Cちネさヲ8ゆ4ヘd@とiそ^cもd@も^Cきムナ~ヘ^Cヨ❎▥01ぬ6▒り8あ7☉iそ^cヤこ●0タdhのゆテ")
end
ec="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gk()
return z0("$pるork,alkb~8.カヘレさ◆6ヘ_dとork,`kx_ofadbゅ▒ニ3.リち❎●のむ▒ろぬ3~ヘd@とiそ^cエえ6Cヨハ▒.0チ▒りエ7♪●/タea…a☉1…a✽g●/")
end
function gl()
return z0("$pツ▥ヒ⌂7ノq^q~り⧗レむヌネゅ▒てゅ~もm[_bclょカ85タdhの❎▥01ぬ6▒ˇ8あ🐱`8.あえ6ヲ8ゆ5…ろろ▒り⧗s/6●0タdlのヲ8ゆ/|^1み15ネ●4❎⧗d`っGエル13あ🐱a6あル13ヘ`N⧗`N⌂きヘ_d▥23.も_d…🐱^ムナい0a☉😐_☉サユあc✽d_⧗ea}`l`ょ^qb▒ゆ0あ7✽d_ユ7|_キ6_}`lょprjb▒}^ppュqいほ☉d_}`lpq^qrp▒むx7ソ1☉6ソ1★.ハ▒ワチ▒ゆヒゆ07|^bつ23.ヤこマ0ˇとork,`kx_ofadい^3つgマ0❎⧗`@い★★ふ♪^っG~い4b☉pロdaヨ◝da⌂まム^uい42☉i▤[qfjb|みみい6^くい^2/^s5ヨもs5エ4ラ`るddのり▥04む▒をっj~821タbVのか|ほ✽dfのy1◜♪#こ825ヲ8ゆ25い7え6kい04✽ゅ◆も▤ひiそbb}^H~83y1を✽dkい37け`▥えy103✽g83いb7✽`N⌂6}&~オ3^つ34タokaのっo▒91xi▤,agxkbuq[mloqっqxい_2✽😐キ^ふ7★ゅ▒⌂7リへ0んノcい7a★あa☉▥19ふcほ{にゆ3y156✽^p⌂いテ☉{ei|64☉`gちっr~り▥7むせ1い67✽4/タdgのゆ4/")
end
function gm()
z0("$ス[る`^jュ^の]😐1★mコの")
if ag=="lab_dead" then
dM()return
elseif ag=="lab_clear" then
ed()
return
end
z3("$4~10もdnっio▒も`^j[v😐え7{w1◆")z0("$ス[▥/ひiそ^AっP~")
for h in all(lab.bn)do cp(h)end
z0("$ス[▥え█53⌂5っf◆]😐b★64█76っO~😐7けイ.⌂.😐^♪░iそ^Wん}XY~█3っs~")
for i,b in ipairs(lab.aY)do z3("$クらんネ}aP~",b,i)end
for i=4,5 do dS(lab.aZ[i])end
z0("$ス[とiそ`r9.カ}aP~")
if (not gn) local d=lab.ee z3("$4~11よuよvチ◆",d)
local bf=lab.bf
dV(bf,true)
if aK(ab,bf)then z3("$4~12よuよvチ◆",bf)end
if z3("$/x▤ひiそbb}^H~")then z3("$4~13よuよvチ◆",lab.ee)end
z3("$4~14もd@むせ6},,~ひiそ^c😐🐱^/xuよvよeチな",bf)
for cz=1,2 do local ef=lab.dj[cz]
z3("$4▒5/よuら⌂ネゅ▒⌂1リへまよvらへあル{w1せ",ef,cz)
end
z3("$ッ⌂カミコq~⌂39.😐6く")
for b in all(as)do
z3("$4~15よ^l⌂まャ}(~よtよeよuよvチヌ",b)
end
palt()
for p in all(cj)do z0("$ス[ユおuよvよ`ミpbq◆",p)end
z0("$ス[るaDの]|た★`^jュ^😐1みaFの")
if v18 then eg()end
end
function ed()
local bP=z3("$웃_d█7.}-~っio▒")
cls(0)
if bP>=2 then
z3("$4▒めも`Nン}&~んセ~ゅ▒ちu3^3^リちu^3^3チ~")
if z3("$웃`N█7.}&~⌂3セ~")then z3("$zX!!OB@Y█72█32█5ミoナqせ⌂ろ█34⌂ャ}`fo`cfiiせ")end
end
z3("$ッ⌂✽⌂05|◜☉.}ょ`qcfiiなへへ⌂03|◜☉0}ょ`qな█OBA!MOLQL@LI!-!@>J+モンャャミoナqせてン⌂😐_た",z3("$クむ~フ⌂カノmifq◆",ec)[bP+1])
if (bP>=4) local x=z3("$ッ⌂6まも_dん4.ま⌂,3}-~…^つz20ムfa◆") z3("$ッ⌂カミコq~⌂39.😐6メ42█74⌂6⌂0てン0😐1け{ppmoシあろ3zく.てまあ`♪ソ4つppmox7ソc✽.",x)
z3("$4~16も`N█3.}&~|け✽うチ~")
if (bg>=450) z3("$z17⌂テニ5⌂え█5}ょ`qな█cニ0⌂メ█5ミoナqせ█@lkqナrb█3…2ほcNせ")
end
bQ=aJ("$T>IIBxDo^sfqv!pbkplo!ュolo# Teュb!^j!F=▒ッの9BSBxVlro!pbkplo!fp!cナb, Qeb!_i^pq!p`o^j_iba qeb!i▤!clo`b!cfbia,▒웃429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ッの9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cナa,,,▒웃429BSBxEb!fp!`ljナd#!Ifpqbk lk!o^afl!mloq!20, F!pbkq!vlr!qeb!hbv,▒웃429PFDK>IxXO^afl!pq^qf`Yヌせヌ29Ao,ObaxQeb!i▤!fp!^!jbpp# Cナa!qeb!do^sfqv pbkplo,!T!ょsュpbp do^sfqv!lk`b!clrka,シお749Ao,ObaxQebk!ょpqlょ!mltュ, @liib`q!_^qqュfbp* ょqrok!eュb!rmpfab altk!^ka!mょpp!C,シ~x749PFDK>IxXO^afl!pq^qf`Yヌせヌ2")
function cv()
v17=0
if bQ[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function go()
v17+=1
local ai,eh=z3("0|9;6|43;4|fm|2"),bQ[v18][4]==3
if z3("$クゅ◆もsョニ3ヤこれ2てカゅ▒ら",eh,ai)then
v18+=1
if v18>#bQ then
run.cn.lab=true
v18=nil v10=z3("$zヒニ2ノq^q~")v9=z3("$zヒへ4ノq^q~")
else cv()end
end
end
function eg()
return z0("$pツマx_Nxs/6❎ツ⌂}XY~てへ|たほ1|たほ2|た✽z1}#こゅ◆て█3…ル{`jせり8あ6く/ネ83ハ▒◜チ▒ゆョあわ20あえ66ハ▒モあ0え1あえ6ョは~▥/は◆▥3り●~ホセこ●4はせ▥52もsョ█5}(~ら⌂1}(~きニ2}&😐♪6ハ▒✽♥せ♥|__☉&~ち};い0c✽/█3リちチ◆は~●い0キ7うゆ/|b6/b#こユ.ハな2い/^★え")
end
gp=aJ("$Ao,ObaxA^jk!fq*!T>IIB# Vlr!tょ`hba!jv!i▤#シx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#シx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsュpb!do^sfqv!ql ょqrok!cfょ, Aolkb!altk8 )3!bkュdv,▒░4{/9BSBxT>IIB#!?^qqュfbp ナ`ljナd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ょelrpb allo#▒░4{19BSBxAlk'q!tloov!▤lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeュ# Eュ!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltュ!qeb!ibcq!_^v,▒ッの9Ao,ObaxVlr!a^ょ!`ljb!_^`h= Tfqelrq!eュ!ql!d^qeュ p`^qqュba!_^qqュfbp* vlr!pq^ka!kl!`e^k`b#シx74▒9Ao,ObaxVlr!a^jk!qeナd, Qov!qefp#シx74▒")
function ei(bj,ej)
return z0("$p●~●~リてりマxork,`k▒87りツらセ~83❎ツ⌂きら}bf~ゆ5ヘafコld8.ヘsフ●~あ4★ヲ8ゆ7…bほ웃dmあ1み/…えa[i^pq|_🐱cスc[_bclょ▥ヒ█7ノq^q~",bj,ej)
end
function ek(ai)
return z0("$f⧗afコld●.りツ86ˇマxork,`kxsフ8.カヘsフ|✽✽⌂きり😐2☉ケ3★[i^pqヤ~85ˇエcつ.ゆ5ゆ6ヲエ♪_g●.",ai)
end
function el()
return z0("$f⧗^aん}#これ1もレむな}#こマヲ8ゆ1ˇるork,alkb◆8.カヘレさ▒☉|た✽t⧗^tれ0む▒♪ぬ2あえ7doと^txuもdnセ~れ59😐^☉^txtき…キ6zテ6きヤ~ゅヌちあキ6z37ま…b☉jfa◆リもdn❎▥♪}bf▒")
end
function em(ai)
if ag=="capture" then
z0("$スdn⧗dnニまもdo9😐6みうムfa◆")
if (gq!=gr) return
if aw then
if (v19!=8) ei(7)return
bb={aw}
z0("$pと^txuと^txuひ^txtへ}-~きˇと^txvと^txvひ^txe…5/6^>▥イ.ヘaNケb✽z02まヘs02▥26")
z3("0|-1;4|music|1")
z0("$ス[と^txv⌂き}aA▒")aw=nil
z0("$ス[●x^V♥xeb}abi~")aj=nil bs()
else
local f=bb[1]
f.aA-=1 z3("1|fN;0|0;4|fu|2")z0("$ス[●xcLち,テっr~")
if (f.aA==0) z3("$ッu1♪.9|☉みテ🐱}ょil^a◆")z3("$z5⌂3🐱█5ムrpf`◆") bb={z4("x:236|y:56|aA:0|eT:t")} ag="choice" cA=false choice=nil
end
elseif ag=="choice" then
local a,d=z3("$zヒニノq^q~"),z3("$zヒ█5ノq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$ス`elf`bツゅ▒⌂リへ",a)end
if ai and choice then
if choice==1 then run.gs[3]=true ag="normal_end"
else
en=z3("$4~17◝u◝vも^Cも^Eぬ{3")
cB()
end
end
end
end
function gt()
return z0("$f⧗afコld●.は▒マxafコldxsフ❎ツっB▒りツ█3}XY~⌂ネさハ▒くチ▒ゆ7あく20あ♪67ハ▒テあ♪`g●4り⧗レむ▒ラあルラ❎⧗`elf`b}bs▒あわ12あえ7|72✽3エ1★イ")
end
function cB(gu)
local aP=en z5(aP,"x:228|y:32")
bg=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zヒ⌂7ノq^q~")
aF=aP.aF aH=aP.aH ab.x=aP.x ab.y=aP.y
z0("$ス[●x▤む▒イぬ3~")
aZ[5]=nil aZ[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$ス[●x^V♥xeb}abi~")
local eo=aZ[3] z5(eo,"y:184|h:8|w:256")z0("$ス[●x^W♥x^Wニ}XY~}abi~")
at={z4("bB:0|next:60"),z4("bB:0|next:90"),z4("bB:0|next:150"),z4("bB:0|next:120")}
for i=1,4 do at[i].ax=cE(i)end
bt(at[1].ax,au[3].bu)
ep={bR[3],bR[2]}
bb={z4("x:236|y:56|aA:0|eT:t")}
eq=false cF={}bs()z0("$ス[るュの]|た★d?|たけz6█7}bf~")
z0("$スdnヨ◝u█34ま⌂ヒムfa◆っio▒ヘ`^j[vあ6★vあ6ほ42あ5♪")
end
function gv(i)
return z0("$fツんネゅ◆◝uへ2セ😐6ほv⌂44セ~マヲ8ゆ1]ふ_♪さヲさ▒ョぬ{/か😐1☉6ぬ{/",i)
end
function er()
if z3("$웃bnカゅ◆◝u⌂30セこ😐^つv⌂46ヤこ")then
eq=true
for es in all(ep)do z0("$ス[ツ9.カ}_T~]😐a★_Oて}abi~",es)end
bs()
end
local cx,cy=z3("$░そuャきャ}-~っio▒"),z3("$░そvャきャ}-~っio▒")
for y=z3("$ッてんまム^u~",cy),z3("$z01てんきムナ~",cy)do
for x=z3("$ッてんまム^u~",cx),z3("$z1/てんきムナ~",cx)do
if z3("$クらま}▤p▒ホ♥せ😐4た{うニセこ",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f⧗^aんネ82ハ▒フチ▒ヲ8ゆ2は▒⧗`^j[vャ}-~っio▒は~▥019…キ`テ5きあ1テムナ~りツらセこユ/は◆⧗dnエbョ2▥1/9…2☉エ_ヒ1♥せエ_✽フり●◆んセ~れ1ホへ5ヤ;😐4け/へ/😐4つ5ホ⌂.ふ♪7/…_☉/6…_★/シも`Cてん0}(~ホき}XY~カ●5はなツャ}(|`キ7z1ケaつ|_2✽|66✽●3あa☉3⌂3.ム^u~ゆト❎●◆ケ4★♥な9😐えbzい31✽|6🐱a😐6けz3}ょ`qcfiiなか|_2✽1●◆⌂きゆ7は▒ツ😐6み4")
end
function et()
return z0("$pるork,alkbせ8.カハ▒えもorkも^Cも^Eぬ{2}dA▒")
end
function cD(n)
return z0("$f⧗ork}qvmb▒む▒わ}#こマˇ…え6さ▒00}bjmqvの|★わw{3ゆ1りとorkxmbkaナdゅな9😐2ほク⌂まソb✽5ˇマxork,dpxork,mbkaナd8.カˇケ`ほ8.ゆ5ソえ7alkbケ_くXY~ゅヌひorkx`W…2イ{ア▒…`みdp…`/a●.|71くあ🐱aか…1✽zi▤|✽✽リい1c★ˇと_ax_lとorkx_lˇとi▤😐2た/~ツ█3.}(~りソ1けサ●5ケル^c●~ゆわ…キ70…キ6えエ2☉…6つpとbM😐1✽ス^F8|`4✽^Nとorkx`liib`qゅせむ▒01◝u◝vぬ{1リ9ふルdw▥/いa♪azょt^oa[c▥ヒ█7ノq^q~",n)
end
function eu()
return z0("$f⧗dwカさりとorkxmbkaナd😐^✽れ3も^a⌂ネゅ▒もqrqlofコ…_♪0…_テs/6リもafコld😐♪_cfcqe[pqlovれ5もレむな}#ふa✽1😐6★4😐6★|^6/`{c>のリ/|^1ト.ケ4✽a█3あbつ1も▤ひiそ_c}^H~リ.あ4★1ふbョ2ふbつ0も^g}bN▒83ヘょt^oa[c▥ヒ█7ノq^q~ヲ▥/い7♪6ゆ3ゆ4は▒▥7む▒02っj~]いa_くラり●ふ♪^●/ケわく/ヘdw8.😐6け1あ`く4ヲ…えaイは~オ1bほˇマxork,`W~あ🐱_p…キb8.ソキ_|7♪_f●~い`3けユ3あ_☉_l▥3.ˇと_a|たみi▤😐🐱7|_`☉0いbキ_ユ6ふ6☉b>|b^メ0い`キ_マ|_♪^abmilvあわ.😐b✽`liib`q|b7たz^Nさ▒01◝u◝vぬ{1❎●のむ▒03ぬ3~ˇるz7ふ7けい4bけ")
end
function dJ(x,y)
return z0("$pツツャまは~●~ニまハ▒04てらチ◆は◆とorkxmbkaナdゅx5もcfcqe[rf[レbリも`Nん.}&~⌂3セ~ゅ▒⌂/リンハ▒05ソ^☉/◆チせりソ^ほ86ハ▒ヒ|^5♪g86",x,y)
end
function ev(bv)
z3("${`^jュ^のミコの⌂4へ6⌂く█77⌂}ょ`qcfiiな…4フ0}ょ`qな⌂5へ7⌂♪█76…1テ7ん/⌂✽█74…1く00ん3ん4|★✽テ}iナb…え_5|7ル15█5…♪`73█7/⌂.|け★ふ2み♪/ャ7…2☉67ふ4♪61ニ0|★✽6|▤☉…え^5█36⌂をャ2█5}lsコい1^☉63ニ3⌂◜ン1…4ト5ニ7ふ`☉37ち…4♪7.█30█71█3い/a☉い^`み76…4✽♪/…5/^63ン2ャ6█55ンソわろを…4✽♪5…キ6|_cほ")
if ag=="choice" then
z3("$zVLRO!@ELF@B=へ0ニ0█5っNせ")
z0("$ス[ツむ▒07む▒1.}dt◆",bv)
z3("$z>-A8!PBIB@Qへ1█53█5っNせ")
else
z3("$z00ニ/へ6ニ5█7}ょ`qcfiiな9…3イ5}ょ`qなへ3…♪73…♪66}iナbふえ_1ふえ71…く.DFCQ!OB@BFSBAん.ニ0█5っNせ")
local ew={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z3("$4~2.てひorkxmbkaナd}XY~チ~",ew)
end
local c=z3("$クゅ▒⌂0リ█5",bv)
z3("$z01ャ1█55█70て}ょ`qな█C8!@LKCFOJん.ャ4█5っNせ",c)
end
function ex()ev()end
function gw(bv,bp,aN)
return z0("$p●せ▥/はな▥0り●せ♥なセこ●.はヌ▥わ♥せ⌂まん.}(~きはx5ツ♥せネゅ▒⌂0リ█5ハ▒1/♥ヌ♥x5チ◆はシ8エ4★ふ♪_/xふル/◆ハ▒10♥シ♥ヌ⌂2き♥シ}$▒へ|7c☉にエ3つ2エ3けうゆ0",bv,bp,aN)
end
function cH(ey,b)
if bd.bo<=aF or not aK(ey,b)then return false end
aF=min(bd.bo,aF+b.ao)del(as,b)sfx(ad==3 and 59 or 16,3)return true
end
function ez()
if (not run.eA) return
local bS=0
for b in all(as)do bS+=b.ao end
while bS>25 do local b=as[1] bS-=b.ao del(as,b)end
end
function eB()
if z3("$웃^Nカれ1も^Cひ_ax_lヤこ")then return end
local af,cI=nil,32767
for b in all(as)do
local dx,dy=b.x+b.w/2-aQ.x-3,b.y+b.h/2-aQ.y-3
local cJ=z3("$クへ}-~へ}Z~♥|ほ☉😐6ほ{うノnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aQ.x-3,af.y+af.h/2-aQ.y-3
local d=z3("$4~30てらチ◆へ}(~",dx,dy)local bG=min(1.6,d)
z0("$pと^Nxuと^Nxuてら}-~ホ}(~きˇと^Nxvと^Nxv♥せ…b/^",dx,d,bG,dy)cH(aQ,af)
end
function eC()
return z0("$f⧗^Nカマヲ8ゆ1は▒⧗dOヘdOさ~1ひ^Nxuんきひ^Nxv😐♪_{w{1ハ▒11チ▒タawのハ▒12😐6✽ケb☉ク")
end
function bw()
if (ad==5) return bO
if (ad>=3) return aR
if ad==2 then return cw()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eD()
ez()
local aB=bw()local g=0.012*(ad==1 and 1 or aH)
local bm=ad>=3 and ad!=5 and 256 or 192 local aD=ad>=3 and ad!=5 and 192 or ad>=2 and lab.aD or 128
local cK={}
for h in all(ad>=3 and ad!=5 and bT or ad>=2 and lab.bn or bn)do add(cK,dk(h))end
for b in all(as)do
for cL=1,4 do
for aa in all({"x","y"})do
local aG=b[aa] local av=aa=="x" and "w" or "h" local cM=aa=="x" and "vx" or "vy"
if aa=="x" then b.x+=b.vx/4 else cl(b,g,0.25)end
for s in all(aB)do
if aL(b,s)then
if aG+b[av]<=s[aa] then b[aa]=s[aa]-b[av] elseif aG>=s[aa]+s[av] then b[aa]=s[aa]+s[av]
else b[aa]=aG+b[av]/2<s[aa]+s[av]/2 and s[aa]-b[av] or s[aa]+s[av] end
local cN=aa=="x" and s.eE or s.eF
b[cM]=2*(cN and s[aa]-cN or 0)-b[cM] break
end
end
end
if (b.x<4 or b.x+b.w>bm-4) b.x=mid(4,b.x,bm-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aD) b.y=mid(0,b.y,aD-b.h)b.vy=-b.vy
local bU=false
for h in all(cK)do if aL(b,h)then bU=true break end end
for eG in all(aS or{})do if aL(b,eG)then bU=true break end end
if (bU) ci(b)del(as,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ai=z3("$z00む~2/っj~")
if aI then
local cP=false
for s in all(bw())do if s==aI then cP=true end end
if z3("$クカリられ5もレむな}#こゅ◆😐6★4}#こ",cP,ai)then aI=nil return end
z0("$pロuと^Fxuもduきˇロvと^Fxvもdvき")
z0("$ス[●x▤む~メぬ3~")
elseif z3("$クゅ▒ひorkxabmilv😐1☉そ^J",ai)then
for s in all(bw())do
if z3("$░そuよuよtきセ~ゅな9…3☉▤…🐱70おuヤ~ゅ▒5◝v◝e…キ_vま}▤p▒ち,エ♪^z6あ^★…a★0おeあ7/^",s)then
z0("$ス^Fツヘduロuよuま😐`✽vロvよvま",s)break
end
end
end
end
function eH()
v10=stat(28,44)
ab.x=aI.x+gx ab.y=aI.y+gy ab.vx=0 ab.vy=0 ab.aM=true
end
function eI()
if (ad==5) eJ()return
if eu()then return end
if (ag=="gift_intro") eK()return
if z3("$웃^a⌂ヤ~ゅx5もレむなネれ1😐6★4😐6★/~♥xafコldカゅ~もs/6😐4✽")then
cO()
for s in all(bw())do s.eE=s.x s.eF=s.y end
end
dw()
if z3("$웃レむなネれ19😐6☉4ネ")then
eB()
if aI then cO()end
end
end
function eL()
if (ad==5) eM()return
if aI and ad==4 then eN()else dN()end
if ag=="play" or ag=="lab" then
if not aI then eC()end
end
if ag=="gift_intro" then eO()end
if gz then ex()end
end
function eK()
return z0("$スdfcq[レb|みみ⌂きは▒▥7むx56っj~り⧗d>⌂ネれ19😐6☉3ネ86…b✽ケa★23ヤこ85ヘd>ケえbう😐^✽|^♪6ッゆ5ゆトりツゅx5ソ1★2}#|6_たソ3★1.ソ3✽トソ40b|bbけ|a4☉メハ▒13チ▒ゆメ|7a✽あ🐱74あルわˇとork,`kxdfcqp8.ウx😐_☉xmbkaナd▥/ヘレさ◆.ヘsラ▥1.ゆわ")
end
function eO()
local ar=gA
if z3("$ク⌂ネれ1て█3ネ",ar)then
z0("$ス[さ▒14む▒15⌂0}`j◆")
for i=1,5 do local y=z3("$z52もdfcq[レb█5}(~て⌂1}(~きニ2}&😐♪6",i)z3("$4▒✽てらへ}&~ちネゅ▒█3リちチ◆",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[ar-1],12)
z3("$z5█3ミコ~ン😐🐱cテ😐♪`")dA(64)z3("$ッミコ▒█C8!Kbuq█74⌂わンっNせ")
if ar==3 then z0("$ス[▥く2⌂✽}aG~")end
if ar==4 then z0("$ス[▥く2⌂✽⌂.0⌂もdfcq[レbん.}-~ムナ~}(~ま}aG~")end
if z3("$クニネゅなもdfcq[レbン}&~んセ~",ar)then z3("$4な4もaNもs02チ◆")end
end
end
function gB()
camera()cls(0)palt(0,false)
for y=0,23 do for x=0,31 do
local id=mget(48+x,y)
sspr(id%16*8,flr(id/16)*8,8,8,x*4,24+y*4,4,4)
end end
memcpy(0x8000,0x6000,0x2000)
end
function eN()
camera()pal(2,133,1)pal(3,134,1)memcpy(0x6000,0x8000,0x2000)palt(0,false)
for y=0,23 do for x=0,31 do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not cF[y*32+x] then rectfill(x*4,24+y*4,x*4+3,27+y*4,5)end
end end
for s in all(aR)do
if not s.dU then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bT)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,cQ%4<2 and 7 or 6)end
end
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bh in all({as,aS})do for b in all(bh)do
sspr(bh==aS and 112 or(b.ao-1)*8,bh==aS and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bx())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.aq<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aQ then pal(8,10)pal(14,9)sspr(64,96,18,12,aQ.x/2-3,24+aQ.y/2-1.5,9,6)pal(0)end
dI()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gC.."/"..eP.af,aj.x/2,y,7)
if eQ(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gD(aP)
return z0("$pツツリ}bjmqvのヘorkユおorkリもorkり😐6☉{ア▒さˇるork,alkbせ8.😐_✽❎ふa✽む▒16ぬ3~ゆ4ˇとorkxalkb|けけ|7ろ3orkx`W|☉☉…2/^k|☉☉…2フd|☉★…2くfとorkxmbkaナdゅ◆9😐2ほz2}#こ●2ˇマxork,dpxork,mbkaナdい.え_エb✽😐^☉ゆメエ^☉alkbニ}XY~ゅせ9|b7☉😐^け{ア▒…えadp…わ1●5ソ4テせか😐7✽zcfcqe[bkqovさ▒17よ^Cリちよ^E😐♪7/よu😐🐱76.よvぬ{3タdBの",aP)
end
function gE()
return z0("$`ヨちちu1し}ょil^a◆❎ヨu1♪.9|☉みテ…6ほス_K8.❎●のむ▒2.ぬ3~ヘ^Eとcfcqe[bkqovx^Eヘi▤るbjmqvのˇと_ax_lとorkx_lリへ3ˇとiそ_l…キ6ソa✽L8.タdbの…キ7`rさ▒2/ぬ{/あc★kるdJのあb★{`t😐🐱^k…7☉|aえ_0|aえ^クとiそ^V⌂}XY|b`★_|b`たu9😐🐱bvれ1よv⌂4ま}ajふキ^C|b3✽あcた^Cムナ…^☉d@8.|_a☉qroょqさ▒21|c7つz_lpp[olrqbさ▒22}^G😐b☉`Oさ▒23あ2つ`Oxemと`Oxn4い_🐱7pュ8エb✽^F|け★Nとorkx`liib`qゅせむ▒01◝u◝vぬ{1いa^✽|`4✽w▥/ウ|74☉ょt^oa[c▥ヒ█7ノq^q|c`☉s♪😐`✽22😐a★い_キ^4い_キ`1さ▒25ノmifq▒はせ▥/り●せホ}$▒セこマ5は~マ◆せˇマや0▥ヒら|7🐱`/せ●せ⌂きゆ1|^7✽cfcqe[rf[レbい^cけabmilv[p|`3✽0ケえa웃kbuq[mloq8.いョ☉prmmiv[`il`hふaけ_lj_😐3く^qq^`h😐キ_`るdc|☉✽Rのハ▒26チ▒りとork,`kxcfcqe[ナqolい7^✽827ハx57}dC▒ゆ27")
end
function gF(bK)
return z0("$スcfcqe[pqlovツ]😐4つmレb8.😐3ラpツむx57ネゅ▒む▒27リむ▒3.}^G▒",bK)
end
function gG(be)
return z0("$f⧗レむな}#こマヲ8ゆ1ヘレさx7ヘsえツリむ▒3/…キ6F8.ヘdw▥/カハ▒30チ▒",be)
end
function gH()
return z0("$pツさ▒31ひ`Oxu⌂/きひ`Oxvひ`Oxeきぬ{1❎⧗^Pて}^aa~ハ▒32チ▒")
end
function gI()
local aB=bO local g=0.012*aH
for b in all(aS)do
b.aA-=1 local ah=false
for cL=1,4 do
eR(b,g,0.25)
if(b.q8 or b.q9)and by(b,cR)then
z0("$ス[●x^Pて}abi~]😐7★/}`f▒",b)z0("$pと`Oxemヨひ`Oxemへまム^u~ˇと`Oxae▥2")z3("$zわんノcu~")
if z3("$░`Oxemちネ")then eS()return end
ah=true break
elseif not b.q8 and by(ab,b)then z0("$ス[る_Fの]|た✽ク}`f▒😐1け^Pて}abi~",b)ah=true break
else
if cL==4 then for s in all(aB)do
if by(b,s)then z0("$ス[ツ}`f▒]😐1★^Pて}abi~",b)ah=true break end
end
end
end
if (ah) break
end
if z3("$クカゅ▒/ひ░^>ちセこれ1ひ░v😐キ6😐4た░iそ^Aヤ~",ah,b)then del(aS,b)end
end
end
function gJ()
return z0("$pツ⧗_lpp[olrqbひ`Oxn5}XY~]sツ⌂}XY~ひ`Oxuま⌂2}+…7け0…7みv…7★0ま]m●◆]m●~はせ●~ホ}dK~り●せち,23セこ●/ˇと`Oxu|7く.|62けpと`Oxv|6_♪ソbけpと`Oxn5|✽✽ニ}&~⌂きゆラソ♪^░`Oxuら♥せ}-~|^🐱^(~})ソcつ░`Oxvホあテ3aeヨひ`Oxae⌂まム^u…6★me^pbと`Oxemひ`Oxn4へ}-~セこ∧x|ね✽3や/⌂ヘ_lj_[`il`h|たた|c_けス^qq^`h…`け😐♪`…bみ/な|7bけへ};|66つ4.|67☉7.りソ_♪/なヤこユソc✽|^7けッタdEのゆ00り⧗i^pュカゅ◆9|^7ラわ.ケb✽13|aaメッ]sいb1✽zメき😐2✽vオ1a✽う]m●x5]m●ヌ]sロuャき♥ヌy1み☉░そv😐aみ5y1ろョ6▥/9y1めほいc_みzi^pュさ▒33♥ヌ♥x5ら♥シ}-~ホ|ほけ{w{3ゆ13い0cつ830ˇとi^pュx_?|けけいa2けf😐キb23ネ82.ハ▒34チ▒ゆ2.い★メふ♪6uい♪/^…1✽vいイけ♪]m●x7は▒/●x7…6☉au}(~て.😐4★vy13♪a|__メ<オ6`✽1て/█オテ✽😐4ほ1えy12えa.9ソcみエ7✽ソcほ|73✽y1_ル▤p▒█7セ~826タ_Fのゆ26|^わ1オ4🐱^オ^7✽3y1_ルi^pュ8.ゆ3/ゆ3オc`✽▤も`O}^I~833エキ`33")
end
function gK()
return z0("$fとqroょqxbkュdvちセこれ19…♪7n♪ちヤ~マヲ8ゆ1ˇふ1♪ケ1ラ/ま❎⧗qroょqむ▒35ぬ3😐^☉^Pむ▒36ソ3★u⌂4ま😐4★vへきぬ{1}^aa~ハ▒37チ▒")
end
function eS()
return z0("$f⧗レむな}#こマヲ8ゆ1ヘレさ▒4.|た✽F8|け✽i^pュ|ほ☉^Pるbjmqvのˇと`Oxem▥…♪6_i^pq[`^j[uヨひ`Oxu⌂2きン2ま⌂70⌂ヒまムfax|74✽ふa★vふa★v⌂0ふa★.まひiそ^Aケろ2")
end
function gL()
return z0("$スレさ▒4/ヘ_i^pq[レbヨヘaNと`Oxu⌂0まヘs02▥26ハ▒40チ▒❎と`Oxvあえ6うン.}aA~")
end
function eJ()
return z0("$fるbrのマヲ8ゆ1ヘcfcqe[rf[レb😐く/⌂きは▒⧗^Fゅ◆ニ2む▒41っj~]s▥7█7😐♪`04へ4😐1つフ⌂…4☉m●せ]m●◆]m●~り⧗レむx7ネ●5り●~●3タdBのゆトヲ8ゆョあ4つイ2あ6✽0あ6✽03❎ヨちちu1し}ょil^axいテ✽jゃfcp[ょ^av8.ヘmloqo^fq😐6♪ork8.タcnのゆ03ヲ8ゆ0|6c✽cfcqe[pqlov83.り●~826い5cみmい5aほmい5_ほふ6つmレb9|たほp}$▒ヤ~82ソ6ラむ▒43い♪✽12ˇとork,`kxcfcqe[ょp`rb8.カゆ13…5テナqol…4けエ^/c22りとorkxmbkaナd█い76☉2.ˇるork,dpせケキ_pあ3ほ8.か…bつalkbなあ🐱czレさ▒42ハ▒26チ▒ゆ22い4bみpqloい`え^s♪▥ヒニ2ノq^q~ゆ25ゆ26ヲ8ゆ3.オ3bほ.|`4✽3い`^✽dn⧗dnニまも_i^pq[`^j[u9…♪aうムfオ5^★`^j[v|★★ふ7フv9…2♪ふ`つf|66✽ソb♪{サゅ◆ふえ_ケ`♪|a7✽4タdIのゆ34ヲ8ゆ36い✽ほ/…c✽4い✽✽_i^pqy22b☉|ほ☉オa🐱_`⧗cKちっr😐2★Lち,テ😐キ6fふ3テ4.ヤこさ4いc^ほ3❎8オ6ルdC▒ゆ44ヲ8ゆ46り●せ850タbPのヲ8ゆ50い5a✽N⧗`Ny2c3た3とiそ^Vん}XY~ˇと3xbBと3xuˇとi▤,`rxbC|つ★vタddのˇとqroょqxu…♪^u⌂.エb☉…1☉vふ2け⌂4まタ`Lxオ_`☉5ヨもs5⌂まム^u~ˇロdaヨ◝da…6ラf●◆863タbVのか|ほ✽dfxオc_み3}#こ867ヲ8ゆ67り●~870タdLのゆ7|a🐱aci^peヨ9😐1ほ|_2ョqroょqxn♪あ2ほn♪|_bトy47キ_/て875タdHのゆ7y4/_み|`え7♪.ヲ8ゆ♪.タdG|b`ョ♪2…^✽2タdF…^フ6…^✽y1く✽prmmiv[`il`h😐く/y3b5く😐aた02オbb✽く3ケく2ッはヌるokaのっo▒91xi▤,agxkbuq[mloqっq~ˇと4xsvヨ,オね✽…4☉▥19😐えaまゆく3❎⧗^p⌂y36♪6}ei~タb?の❎⧗`gy1bえ_")
end
function gM()return{z3("$4~20ひiそ^Aャまぬ{0"),z4("x:8|y:0|w:176|h:8")}end
function gN(dx,dy)
return z0("$oツニ}-~へ}Z~ら😐6ト{うノnoqあ_☉(~",dx,dy)
end
function gO()
return z0("$f⧗^Eちヤこれ0◝^Jカれ2も▤ひiそ_c}^H~…3み1も^Cちセこマヲヨゆ1は▒8…2☉3.ひqroょqxbkュdvまムナ~りツふaつ5ふa☉5ˇ8あaた😐ろ.てきヘ^Cソ`✽クまハ▒44チ▒ヲツ")
end
gP=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gQ(x,y)
local a=z3("$웃`N⌂🐱}-~てらき█7😐7✽{う",x,y)
x=cR.x+14+x+sin(a)*0.5 y=cR.y+12+y+cos(a)*0.5
if z3("$クもdnまち⌂.まセ~れ39…`ララ6ヤ~れ5らも`^j[vケえa4ケく3…bメラ2ヤ~",x,y)then return end
gR=z4("!x:$1|y:$2",x,y)dz()
end
function gS()
return z0("$sとqroょqxu]|みけv]m●~]mツハ▒45てらチ◆は◆ヨはせ▥0り●◆♥せセこ●あc✽6て█3きホ█3}(~😐2☉0て█5…4/_{w1せは◆●◆⌂きゆ5り|`キ^ci^peちヤ~●2ハ▒47|``♪g●2")
end
function gT()
return z0("$`▥/ひiそ^AっP~は~とiそ_kは◆▥/り●◆ら}$▒セこ86は▒マ~◆❎ツ}`m▒は◆●◆⌂きゆ1ハ▒キチ▒❎▥64█76っO~❎▥イ.⌂.😐2★░iそ^Wん}XY~█3っs~はな…3✽Vはヌ|_^☉4♥な|_^ほわはせマなヌり●せいた✽Vエ2つ{#こ●7❎●せ⌂カ}aP~ゆフはヌ●ヌ|c🐱aメはx5▥2はシ▥3り●x5♥シ|6c☉5❎マxi▤,^Wx5}aP▒はx5●x5ケ3み01い♪☉_c9.|6cつS~はx7▥/は▒.▥0り●x7て.ソ1✽13は▒/マxi▤,agx7ハ▒5/ひくxu♥x7⌂ネゅ▒⌂1リへまひくxv♥x7へあ♪6{w1せはx78ふa★うゆ1.")
end
function gU()
return z0("$`るmコのヘjゃfcp[ょ^av8😐3✽mloqo^fq😐6★`ヨ}a>▒❎ヨu31🐱ちu♪🐱んえムbj`mv◆]sと`Oxu|☉✽v]s⧗dn]s⧗`^j[v]m●せ]m●◆]m●~]mツ❎⧗`Oむ▒50ぬ3~❎●のむ▒51😐1★4▒52チ▒はな▥/はヌ▥4.り●な♥ヌセこユ2はx5●なち,4/6}(~はシ●なン.}-~ノnoq▒へ4}(~❎●x5}`lp▒♥シ}(~♥x5ノナ😐4み{dN~はな●な⌂きゆ/6]sとqroょqxu|みつv]mツ.]m●x7❎⧗qroょqむ▒53い✽★{dPのい7b✽c32ちu4.ミlhbい0`☉4い0`✽…^ほ…キ^スdOさ▒55ぬ{/タawエく0`エく/6エテつるmコqのˇ|c6け●x7😐♪`vツソル2オ4c✽4.オ56つオ5え_pツ/ヨは▒0▥1りツ/て0いcb✽3.❎ツ/へ}&~⌂0い`え^😐_☉-~っio▒…1み{`^jュ^い57✽Qい/6☉6しふえ6.uえ🐱あ1☉う|`えb0|`わ4ク/オえみ22ˇと`Oxuツ|み✽v●い^b★n●◆ˇy13_★●せ")
end
function gV(s)
return z0("$ス_Sツリ⌂ヘe^ツゅx5⌂ヒ⌂70て}(~まへ}-~ふ1☉.りツ83タ`^jュ^のゆ4❎⧗dnっio▒も`^j[v😐え7あえ70ハシ6チ▒は~ヨは◆▥1り●~ホセこ●2❎ヨu3c32ちu6.らちuえ|_^☉うミlhb~ハ▒57もe^♥|a4☉&~⌂ヒ}(~も_Sふ3み…a★-~|`3☉あ3フzテ6ふ6♪w1せは~●~⌂きゆ7|`cた|_3★p●せとiそ^Vん}XY~ハx7/|`b✽░{u|_^メ░{v|7b♪|7`たz2|^aラ3はなとiそ`rハ▒6.ソ1★3ソ1/63ソ117`ヨu♪🐱ちu31🐱んえムbj`mv◆❎⧗^p9.█34}dW😐キ^P⌂テ⌂テ😐`★4▒6/オ44✽エキc`|☉✽♪.エ^た😐cみ21…6フ4x51ケbほオ7`☉`いa🐱_`さ▒60い22★qroょqxu⌂y14a✽い32トqroょqい37テ1オ5`テ4い3_トf⧗レむ▒4/}#こゅ◆9😐^け3😐^フ2}#こマ2りと`Oxaeちヤ~マ|ac✽い☉☉g😐2★2|c1★`Oxu⌂6|bc/``Oxvへ.…3メz4オ1cメ2か|7`✽z^Nマ5ハ▒63ソa★^Nxuンソ`/`^Nxvんソ_イ/オ`_く/ふ6くw1なゆ15い54ほ3ネ82/はヌとiそ_cハ▒64ひ4xuひ4xvチ◆ゆ2オ32♪オ3♪`オ`く0オ^000p●x5るaCのはシマxdMx5り●x5むヌ.|^`☉7はシ▥0◝qょ^ay3◜け1y323☉0い2^つゆ27りロda█ケ2✽れ3も`Nニふ♪a:~831はx7⧗_Sハ▒65♥シ⌂4あ♪7y36ル😐7けy3^1ほy3^♪`e^◝u♥x7いc3♪_xv😐キ_zイ|たけ웃s01も^Eちセいb`✽6ゆ31タmコqのり⧗i^pュさ/は▒.😐2★|aaほfと♪x_?ニ3ヤい02034.❎8|aキ7♪|a5ト♪|aキa…cほ░♪xauy34え7y4c♪`ふ7ト░♪xavあくa|``イク⌂.y62🐱76}iナbなゆ4.ゆ4/y2^2テサさ2❎8y2ラ☉/|72★z_i^pq[レbャっJ◆ゆ42",s)
end
function gW()
return z0("$f⧗レむな}#こマヲ8ゆ1タ`^jュ^のタaFのハ▒66ひ`Oxemむせ6},,~ひ`Oxn4|た✽{w1~り8…`✽ッヤ~87ハ▒67ん⌂わケえ7{(ふ`み-~っio▒})😐`✽me^pbへネゅ▒█7リャチ◆ゆ7り⧗^F●0ハ▒7.む▒7/ひqroょqxbkュdv|_c✽|a^つz3.|aキcg●0")
end
function eM()
return z0("$`さx55チ▒り⧗レむx7ネ83タaJのヲ8ゆ3…4つイ2…6✽くハ▒70ふb✽`▥42█50█30へ2}dUせハ▒71…`✽o8ゆく❎⧗^Fゅ◆⌂ヒひiそ^A}-~}dS▒タdTのり⧗cfcqe[pqlov●4❎マxcfcqe[mレbp|つけ}dV▒ゆイり⧗dw●7タbuのゆフ")
end
function gX(p,x,y,w)
return z0("$`ヨu♪🐱ちu`|☉✽♪🐱ムbj`mv◆❎8😐cみ21…6/a3c32ちu`.ミlhb~ハ▒72てン2ネゅ▒█74∧の😐a✽😐2☉…4た10…4☉.らホ♥せチヌ|6♪cソbつ{mコqの|``♪|ca☉|``た",p,x,y,w)
end
function gY(ar)
return z0("$`ツ⌂}XY~てへ|たほ1|た✽{`j◆]あ4✽2😐6✽z2ャ2ん0}dUせハな2チ▒",ar)
end
function gZ(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.ao-1)*8,sy,b.w,b.h,ha+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
by=aL eR=ck
hb=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eT)
return z0("$`⧗__む▒73よuよtへ}-~きよvよe😐`く/~ぬ{2}^aa~❎ツ}`f▒",b,eT)
end
function eU(c)
return z0("$`さx51チ▒りツも^tネ●/は~▥/は◆▥1り●~ホセこ87はせユおuよtへ}-~きよ^n⌂/らへ}(…🐱7|つ✽にハ▒74♥せよvら|ほ☉^n█3も`Nん}&ふ6メチなは~●~⌂きゆ2ハ▒759|_5/`{cio▒⌂ケ4✽0おvよe…c/_6…bけ^nちセ|73✽2ゆ/|b7✽6|``★2}&い/b☉:~ゅ▒█74リ⌂テ|_2057|_10a4|_1/a3タmコqの",c)
end
function hc()
z3("$z0⌂11⌂ミコ◆ん⌂12😐4た.⌂ウ😐6✽q~ニ6ち|をけ10へ2ム^mヌ…`✽.")
z0("$ス[▥2.⌂30っO~]😐^★010█75っO~")
if ad==4 then cG()end
for h in all(bT)do cp(h)end
for b in all(aR)do z0("$ス[ツよn13}aP~",b)end
if ad==3 then cG()end
z3("$ッ⌂カミコq~")
if aj then z3("$4~21ひ^gxuひ^gxvひ^gxtひ^gxeチな")end
z3("$zト9.カミコq~")
for b in all(as)do z3("$4~15よ^l⌂まャ}(~よtよeよuよvチヌ",b)end
for b in all(aS)do
z3("$4~22よtよeよuよvチな",b)
if z3("$0お_?ャ}&~ニセ~",b)then z3("$4~23よuよvチ◆",b)end
end
palt()
for f in all(bb)do
if f.aA>0 then
if z3("$웃レむ▒☉ネゅ~♥x^tカ")then z0("$ス[ユおv⌂4.よ^>まャっJ◆",f)
else z0("$ス[▥7ん⌂0よ^>まん}-~っio▒ムナ~きよu⌂4まよv😐♪`{cf◆",f)end
else z3("$4~24よuよvチ◆",f)end
end
for p in all(cj)do z0("$ス[ユおuよv♥xe_よ^>}XY~ミpbq◆",p)end
for c in all(bx())do eU(c)end
if z3("$░そdaちネれ3も`Nニ}&~へセ~")then dG()end
end
function hd()
if (not bN) z0("$ス[さ~トちちuえ🐱9.カ}d^せ")bN=true
if bg!=true then z0("$ス[さ~イちu1♪.ちuテ🐱}d^◆")end
end
eP={af=150}
function cC(eV)
srand(eV or 31415)
z5(_ENV,"ag:splay|ad:3|cQ:0|aH:1|aF:0|gC:0|as:e|aS:e|bb:e|cj:e")
ab=z3("$z02ンき⌂24⌂4ま}aj~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
at={z4("bB:0|next:60"),z4("bB:0|next:90")}
for i=1,2 do at[i].ax=cE(i)end
aY=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hr:t;x:216|y:0|w:40|h:4|hr:t;x:4|y:0|w:20|h:4|hr:t")
au=aE("x:112|y:0|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bG:1|hr:t|q35:t;x:112|y:122|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bG:1|q35:t;x:80|y:168|w:32|h:4|aq:-1|aa:sy|lo:0|hi:168|bG:1|wait:60|hold:60|bu:0|q35:t")
bR=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aZ=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dU:t;x:140|y:168|w:112|h:20|dU:t")
bs()
eW=z4("x:168|y:164|w:48|h:4")
bT={eW,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$ス[ツむ~ョぬ3~]😐7✽{eaの",_ENV)
if not bg then z3("$ッち█5ムrpf`◆")end
if bg!=true then cD(3)end
bt(at[1].ax,0)
he=aY[3] z3("0|3;0|4;4|ei|2")bg=nil
end
function bt(c,bu)
return z0("$p●◆●~ン.きニ34}&~ˇユお^n●◆へヒセ~ゅ▒⌂れ1ち⌂まはせあ2ョ/◆あ2☉234ホあ4☉0おuユおilよefよilま♥せ}(~ケ7☉-~き",c,bu)
end
function cE(i)
return z0("$f⧗^aニネゅ◆てんヤこマヲツ}ds▒か😐♪7z/あ7つ/む▒77リむ~🐱ぬ{/",i)
end
function bs()
aR={}
for bh in all({aY,au,bR,aZ})do
for b in all(bh)do add(aR,b)end
end
end
function hf()
local cS,cT,eX,cU,cV=au[1].x,au[1].aq,ab.x,false,false
for m in all(au)do
m.ba=m.y
if z3("$0おt^fqリちちヤ~",m)then z0("$pユおt^fq|☉☉⌂まˇユお_rユお_rリち⌂きニ34}&~",m)
else
local aG,bX=m[m.aa],m.aq
local br=z3("$░そeeてネれ1む~33てチ~",m)
z0("$ス[ツよ_D9.カっd◆",m)
local bq,aT=m[m.aa]-aG,false
if br then
if (m.aa=="x") cV=true
ab[m.aa]+=bq
if z3("$웃^E⌂ネゅ◆◝vニセ~")then aT=true bX=1 end
for s in all(aR)do if z3("$クら}#こゅ◆♥x▤て}^I~",s,m)then aT=true break end end
if (aT) ab[m.aa]-=bq
elseif aL(ab,m)then aT=true end
if aT then
if (m.aa=="x") cU=true
m[m.aa]=aG m.aq=bX
elseif br then
ab.vy=0
end
if z3("$クカゅ◆ひ░^nホ}#こ",aT,m,bX)then z0("$pユおt^fqユおeliaリち",m)end
if not aT then z0("$pユお_rユお_rリち⌂きニ34}&~",m)end
end
end
if cU then
au[1].x=cS au[2].x=cS
au[1].aq=cT au[2].aq=cT
if (cV) ab.x=eX
end
end
function eY()
return z0("$f⧗s5ちヤ~れ4も^aへネゅ~もdkカマヲ▥/😐ルゆ1ヘ^Eヨも^Eまヘs5▥1.ˇロ^Jふえa`▥/6ぬ6▒は~⧗^Pリ}bjmqvのは◆▥/り●◆ら}$▒セこ●2は▒マ~◆ˇユおn78.エb☉p●◆●◆⌂きゆ7ヲ…2★")
end
function hg(aB,bz)
if (aI) eH()return
local eZ,bJ=ab.aM,ab.x
dn(aH)
local dt=1/4  local bA=z3("$クゅ▒ち,ろリち",bz)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░そsuち}#こ")then z0("$pロuロu◝suて}(~き",dt)
for b in all(aB)do
if by(ab,b)then
if z3("$ク◝tきひ░uセこ",ox,b)then z0("$pロuユおu◝tまˇロsuヨ",b)
elseif z3("$クひ░uひ░tきヤこ",ox,b)then z0("$pロuユおuよtきˇロsuヨ",b)end
if (not bz) ab.vx=0
end
end
end
z0("$ス[●x▤ち,14も^E}(~て}`i◆",dt)
z0("$pロsvヨャま◝svャムfa◆ˇロ^J▥/カ")local cW=false
if (bz) ab.hh=nil
for b in all(aB)do
if z3("$░そuよuよtきセ~ゅな9…3☉▤…🐱70おuヤ~",b)then
fa(ab,b,oy,bA)
if z3("$クゅ▒◝^Jゅ~らカ",bz,cW)then z0("$pロeeユおn13ゅ▒てリ9.",b)cW=true end
end
end
end
dq(bJ,eZ)
end
function hj()
return z0("$`⧗^O9.カ}ed~ヘdnヨ◝uャきン2ま⌂ヒムfa◆っio▒ヘ`^j[vふえ^vふわ642ふく/`⧗_Qっk▒")
end
function hk(be)
return z0("$f⧗レむな}#こマヲ8ゆ1ヘsわツタcmの❎▥わぬ6▒",be)
end
function fb(c)
return z0("$p●~▥/む~ろよuよtへ}-~きよvよeきン😐`けn11リよ^nぬ{2っq~りユおsュqf`コ[cfょさˇと░u8ソ7つ░░tま|63♪ˇと░v8|6aメ…2✽`●~む~.0ぬ3~ゆ♪りユお^^む~ワネ●.|63くソc♪+ソ7ョい0わ00😐4た+ソ`✽pと░n7⧗^Eちセ~❎⧗^pら}abiエb☉^jツ|a🐱_2|aル`⧗^Pら}^aa~",c)
end
function cX(c,fc)
if (aw==c) return
for s in all(at)do
if s.ax==c then
z5(s,"ax:n|bB:300")
if z3("$웃^aんネゅ◆もレむなネ")then z0("$ス^Cと_ax_lも^C█3きムナ~")
elseif fc then
for b in all(aS)do
if (b.am==c) z0("$ス[●x^Pて}abi~]😐7★/む~/6ぬ3😐7み^pて}^aa😐7け{bwの",b)
end
end
bW(c)
return
end
end
end
function bx()
local ae={}
for s in all(at)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function hl(an,bc)
if (not bc and run.eA) eD()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aR or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cY=bc and bx()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bB=(b.bB or 0)+1
for i=1,4  do
local ah,cZ=false,false
if not bi or not b.hm then
ck(b,g,dt)
if bi then ah=z9(b,aB,nil,true)end
end
if bi and(b.y+b.h>=lab.aD or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ah=true end
if bc and aw and aK(b,aw)then
bW(b)z8(17)del(an,b)break
end
if not ah and aK(ab,b)then
if bc then bI()ah=true
elseif aF<bd.bo then
aF=min(bd.bo,aF+b.ao)ah=true cZ=true z8(16)
end
end
if bc then
for c in all(cY)do
if(c!=b.am or b.bB>6)and aK(b,c)then cX(c,b.q9)del(cY,c)ah=true break end
end
end
if bY then
if (z9(b,aB)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.aA<=0) ah=true
elseif ad==1 and not ah then
ah=(b.y+b.h>=108  and not dl(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if ah then
if bi or ad==1 then
if not cZ then ci(b)end
elseif bc then bW(b)z8(17)end
del(an,b)break
end
end
end
end
function hn()
for i=1,#at do
local s=at[i] local c=s.ax
if c then
local aa=c.aa
if z3("$クむ~わネゅ◆ら█😐3✽",aa,i)then bt(c,au[3].bu)
else
z0("$pマお0マお0よ^nよ_Dリち,23}(~き",c,aa)
if z3("$1お0よilセ~",c,aa)then c[aa]=c.lo c.aq=1 end
if z3("$1お0よefヤ~",c,aa)then z0("$pマお0ユおefˇユお^nヨ⌂ま",c,aa)end
end
else
s.bB-=1
if s.bB<=0 then
z0("$pユお^u●~}`B▒ˇユおkbuq⧗`Nン.き",s,i)
if i==1 then bt(s.ax,au[3].bu)end
end
end
c=s.ax
if c then
for fd in all(aR)do
if aL(c,fd)then z0("$ス[ツ}`U▒]😐1✽zョぬ6▒",c)break end
end
if z3("$0お^uゅ◆も`Nよkbuqヤこ",s)then fb(c)z0("$pユおkbuq⧗`Nン.き",s)end
end
end
if z3("$웃^aんネゅ◆も`Nん🐱ネ")then
aw=z3("$4~25も`Nん.きぬ{0")
z0("$ス[▥3ン}bf~")
end
if aw then
fe()
for s in all(at)do
if z3("$0お^uゅ◆♥x^tよ^u}^H~",s)then cX(s.ax)end
end
end
for c in all(bx())do if z3("$ク♥x^t}#こゅ◆て♥x▤}^H~",c)then bI()end end
end
function ho(tx,ty)
return z0("$p●◆ツひ^txuまはせ▥/ホホ}(~ノnoq▒ム^u~はな▥/,0♥せムナ~はヌさシケ6✽/◆♥せ}-~♥なケえ7うひ^txvひ^txtひ^txeぬ{3はx5⧗^rん}XY~はシさシひ5xuひ5xv█5,0まひ5xtひ5xe⌂2,2きケ^つ7と^txuふ3けt…4☉:~ゅな|`4✽░^t…🐱7░5xuヤ~り●ヌも^Oぬ7~れ4♥x7カゅ◆♥ヌ♥シ}^I~●/ˇと^txn148.…a✽ヲ▥/|ほ☉g…6けuと4xuあキa…_けo●◆}▤p▒⌂,1セ~",tx,ty)
end
function fe()
return z0("$fと^tx^n⌂ネゅ▒へ◜リへ6█30}el~マˇあ^✽ヨ9ふ4✽{にゆ1り⧗`Nひ^txkbuqヤこ86は▒るokaのっo▒❎ツむ~めひ^txuひ^txtきニきひ^txvひ^txeへ}-~きぬ{1っq~|^キ6kbuq|7♪6z1.きゆ6")
end
function eQ(b)
return z0("$oロuャきよuまよtへ}-~ま}▤p▒へ4セ~ゅ▒0◝vふaたvふaけeふa01",b)
end
function ff()
return z0("$f⧗レむな}#こマヲ8ゆ1り⧗^g}bN▒ゅ▒◝^Jゅ◆も^Cちヤ~ゅx5も^aんネ∧の…c✽Eちセ~●2ヘd@とbMx^cもd@ケ_✽{うムナ~ヘ^Cヨ❎▥01ぬ6▒り8あ7☉bMx^cヤこ●|`^☉|7♪`●/タbiのゆテタbqのゆラゆメ")
end
function hp()
local ai=z3("0|9;6|78;4|fm|2")
if z3("$웃レむx7ネゅ▒て",ai)then if ad>=4 then cB(true)else cC()end return end
if z3("$zフむ~00っj~")then
if ad==3 then el()elseif ag=="play" then et()end
return
end
if ek(ai)then return end
if z3("$웃レむ▒☉ネれ19😐^★ラネ")then em(ai)return end
if (ag!="play") return
if cQ==30000 then
cQ=15000
for s in all(at)do s.next-=15000 end
if aw then z0("$pと^txkbuq|★★⌂3しま")end
end
z0("$ス`N⧗`N⌂きヘs5ヨもs5⌂まム^u~ˇロdaヨ◝da…6テ")
if z3("$z04む~01っj~")then eY()end
z0("$ス[るecの]|たけgの")
if ad==4 then er()end
z0("$ス[るekの]|た✽/x^p⌂カ}ei~…🐱`P9.😐bた")
if ai then ff()end
if (ag!="play") return
for b in all(bb)do z0("$pユお^>ヨよ^>⌂まム^u~",b)if z3("$0お^>ちセこゅ~よbQカ",b)then del(bb,b)end end
z0("$ス[●x`gち,✽っr~")
end
function hq()
return z0("$`さ~◜チ▒り⧗レむx7ネ83タaJのヲ8ゆ3…4つえ5…6✽6ヲ8ゆ6😐cつく2😐c✽テタdqふ6✽テ❎⧗dnも`^j[v}`^jュ^~タe`のは~⧗^qは◆▥/り●◆ら}$▒セこユ5は▒マ~◆はせユお^uり●せカゅ◆よ_?ん.ふ1☉0ハ~✽ても^q⌂}XY~ネゅ▒へ.リへヒチ~ゆ03り●せゅなよkbuqも`Nま⌂3ソ7☉3ハ~☉ひ{uひ{vチ◆ゆ03は◆●◆⌂きゆイい5キ6gゅヌも^a█い6え6れ0も^g}bN▒マ3はな⧗d@むせ6},,~ひbMx^c},,~はヌ8ケ5メ/x7ひ^gxvひ^gxeきんきいb🐱_zイきム^u~れ1ふ♪6z5ま❎●なひ^gxuひ^gxtへ}-~き♥な}$▒へ}(~ま♥ヌ█5ミoナqせいえ✽|_`くいラく2ハ~♪ソa✽/ヌい61★12ゆ13❎8オ▤☉.タaFのオb1☉")
end
function _update()eI()end
function _draw()eL()end
function dH(p)
local aO=dZ(v0)
local ca,sa=cos(aO),sin(aO)
for y=-11,11 do for x=-11,11 do
local sx=flr(x*ca+y*sa+8)
local sy=flr(-x*sa+y*ca+8)
if sx>=0 and sx<16 and sy>=0 and sy<16 then
local c=sget(sx,sy)
if c!=15 then pset(flr(p.x)+8+x,flr(p.y)+8+y,c)end
end
end end
end
function fa(p,b,oy,bA)
if p.vy>=0 and not b.hr and oy+p.h<=max(b.y,b.ba or b.y)+bA and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.aM=p.aM or aH==1
elseif p.vy<=0 and oy>=min(b.y,b.ba or b.y)+b.h-bA and p.y<=b.y+b.h then
p.y=b.y+b.h p.vy=0 p.aM=p.aM or aH==-1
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
