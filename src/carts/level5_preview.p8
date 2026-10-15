pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aV in all(z3("$コに5▒ま~30⌂キハmifq◆",ac))do
local p=z3("$コま~07⌂キハmifq◆",aV)local op=p[1]
if op=="j" then z0("$pれ/~ツへ}XY~}qlkrj▒⌂け",p)
elseif op=="p" then p[2]=z3("$コへ}XY~ま~01ハmifq~",p)
elseif op=="s" then p[2]=z3("$コへ}XY~ま~01ハmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pれ/◆ツを}XY~}qlkrj▒⌂け",p)end end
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
elseif z3("$コま~02ヌる19😐5✽6ヌ",op)then
local af=p[2] local ao=bC[n]
if op=="s" then ao=z2(p[3],al)end
if (op=="p") bC[n]=nil n-=1
if z3("$コ⌂}XY~⌂ヌ",af)then al[af[2]]=ao
else
local am=z3("$コりへ}XY|ん★3ゆ3フ…む4",al,af,_ENV)
if not am then am=_ENV for aW in all(z3("$コへ}XY~ま~31⌂キハmifq◆",af))do am=am[aW] end end
am[af[1]==3 and(z3("$コりを}XY~|ん✽3ゆ3フ…む4",al,af,_ENV))or af[3]]=ao
end
i+=1
elseif op=="r" then return z2(p[2],al)
else z2(p[2],al)i+=1 end
end
end
da={"$░た^Jゃ~∧たeeキゃな∧たuよuよtけタ~…3♪▥…🐱70きuヤ~ゃ~/め^E⌂};;えc☉4~35とテ~つ,/エお7z/え`せ.⌂みふ4ム6ふ4ヨ","$の0c67c|むは0c176オ😐4は`cマc🐱む7の6c5😐`☉5cマcやむ7の2c_😐6☉2c☉c✽🐱7の/の😐6☉/c☉c★🐱7のc7マの2c17のの3cマcすむ7`の717のち77え2✽`ょ^`🐱7^の737bc`7のの☉7.0^400^7🐱77の757`cb7のac☉6む^`わ^6🐱76c772^77^の7☉の_c☉6🐱^cおお^6🐱74c675^677の7マの^c☉5む^c00わ^5🐱73c57^^575c473^47の7c☉4🐱^^お7^お^4🐱72c57_^575c375^37の6c☉5…4せ5🐱71c57`^475c277^37の5c☉4🐱▥お7_お^4🐱71c47a^474c377^37の4c☉4🐱^`お7`お^4🐱70…4せ^^2…4/_1^13/^て0…bこ3🐱^aお7aお^3…bヨ|6お^3🐱▥02せ…bせa|`bは3い/^☉4.い/^✽/い/^こふ`✽^ネ★ふ`☉い44✽☉/^174…^は70^☉…^せ7^577c07て17/^☉★ニ17/^の3えわ11c673^777c07て★27★☉えわオ037^て71え4☉c757_c/え2☉07ニ☉/c.エ6ヨ2の747_cて17て07て1703の5…`ヲ3の727_c★ニち03マて27ち/え🐱_いソ`4の707`c★ちて★03マてマ/cての^い56ヲ5の7☉の/c034cニ0cてい`6イ7ca7の1cニ6cて★の7カ/`ヲ_c77y2イ✽カ46ムy226す😐b/`1カcむ1のの4cソ5|や♪♪の5ュ26ヲのの4c🐱ニ04.|やちの6ュ^む11cんbcんの0cニわ.|やはこニュ_お6ュc`す1cイ2cネ2cイ5cネ5cてょんわ|やねむょての7y24む1イ/cね16/cイ6cね164cニ04む|やすイニの^y2`🐱c7cょ.お6🐱ん🐱✽.お47c😐おb3cニ/|a🐱cわニの_y30^ち_c.お6ソ6.ネcイ|ね★イ1cニ.|a4ちわんふ6✽y36^✽_cムネム3cんイ/cムネム/cイん.い7わ7`y3b4☉ac204cょ2c202cょののの3y4ソ_ち00bc00のののay43お_|む★3y46🐱_|む★6y4^bせy4`2すy4a6ムy5🐱ム2カ6む3|や46♪/い1`ヨ|や46/ュイヲ|や46こニ/ュ3^ヨ|や46むょて/ュ7^ヲ|や46イニ/ュ``ニ|や46ニ/y2ょヨ|や46ニュ✽61y2✽5_お/c🐱|c`56て04🐱カ626お3ょカ645`y2★✽y2✽5404むょニy37ネわ3y37ん`ニュす62y6イのy6イのy6イのy6イのy6イのy6イのy6イのy6イのュす/`のののの7c4|す☉ののの6😐わ1☉2^☉😐4ね^cオ🐱オ😐4ね`c🐱オエ🐱^ののの_c🐱オ😐^モふ4✽ふ^ム^え2マ7😐^せ😐b★`c47ののの2ケ2せケ6★^c77の3c131ちc3ふ2ニ7c_7の0c63🐱の2…2ち…6★6c27/^37の/c33マニク4ムク^★5c173^17のち2337ニの0ケ`マ5c174^07ょの23マ/^07ニイbえわ1え4★4c075^17の13マ1^マ13b|7わ1|74★えわ5エ2/a174^17|76★13aえわ5え4★3|cb☉/c133|76/_|7`★3c271^27の/c23172|7^マ|7bす_7の2c^…`/aえ🐱`77の6c43c|7む_い`4す57の_c13の.エ003^c07ののの/えむcカb2♪い0わ`ュ0bイ|むネ3cてちニュ3わ.03★😐4♪2c/^3c/^3え🐱cac/^4c★.え🐱cy64わ6😐6/6え^すy3♪ヨy614/^えbはy5a6モy^52/6|``すy57わ^ょ.y5_む_ょ|c`すy53わ4y4b^✽😐^イえbねy4^4/6😐6モク6ちy44む5😐^/6い522^yabbイy3^6♪y^cわ2…2ね|b4おの7ya2わ5むい66ねの7y`b4ヲ/い4bはの7カイわの7y`0bヨ|76こ|b.わ|む♪6c","$ャ⌂キミシq~⌂39.😐6ムコりフ♥さ♥な♥ノフ♥x5ハpmoセえお6.","$コりフ♥さ♥さ♥なハmoノミシqひ","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/を🐱メrpf`~","cinematic","$qrqlofシ8kxsム8q","level5","level3","level4","aF:0|aH:1","$z5つッメrpf`◆","level2","ad:1|aH:1","$^p8bx`g8bx^Cあd@あs68cxm[_bclゅ8cxs♪8c","$u86{v86ztユ{eユ6","$`Nあkbuq[mloq●xdmあ`^j[vあs018c","!x:$1|y:$2","$ル8pmi^vxsお8kxafシld8kxs.あaN82{s02●やxcK8bxcJ8bxc^ab8.","$qrqlofシ8pトqolxsイ●xsム8c","$ャを🐱ッメrpf`◆","$#u8%/xv8%░t8%1xe8%{su8%3xsvあ^l8%4","$コり█+/とけフ})😐7★0😐7☉2|★☉3}ゅ`qcfiiな","gift_intro","v13","title","$ル8p^``fabkqxs.あ`g8b","$z+/⌂ソメrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofシ8pabifs◜vxsイ●","v8","$z4とけナり|ね☉ヨ😐aは3😐aせ/◆}ゅ`qcfiiなへ.…bは1…bこmpbq◆","$z4とけョり|ね☉ヨ😐aせ/◆⌂/}iトbな","$zMゅpp!C8!Abifs◜と█+ニりけ⌂/ろMさ","[","/","]","$コり█+6フけンろMさ","$ャッ0⌂05|ょ☉.}ゅ`qcfiiな9…4ニコ}ゅ`qなりナ/ッ6とろMさ","\n","$コナ/りッろMさ","$zC8!Kbuq█74⌂わンろMさ","$コりフ█7}`fo`cfiiさ9😐a★2⌂.😐bは","$コ⌂3█+/とけりけ😐b✽♪}iトbな","$コつ█+/とけりけへ.つ}ゅ`qcfiiなつ⌂キミシq~⌂39.😐6こ","$zマ4と⌂0ナへハmoな","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cシi●{^mbuホ0","$コり█+/とけフ|★☉2⌂}ゅ`qcfiiな","$コり█+6フけ♥さろgさ","emitter_fire","emitter_idle","${`^j◜^ひつ}`ip▒█T>II+B█30を3ョろMさとり█32😐6すzC8!Obpq^oqナ2ッ5ッろMさ","$z0⌂11⌂ミシ◆を⌂12😐4す","$ャ⌂キミシq~⌂39.😐6こ","battery_","$コ█+2りけ|ち✽1けろg◆","spark","${`^j◜^ひミシひへ⌂11⌂ミシ◆を⌂12😐4す","f_before","intro","delivery","$z41█72ッ0⌂オ█3}ゅ`qcfiiな9…4ヨ4}ゅ`qなン2⌂.0ッ/|せ☉.}iトbな█>ン4█74ッろMさョ3ケb✽72|62/^…4ニ|62は64ク7☉71|62イAョ6|62ヲ41⌂ょ…🐱6こ3い☉マ…5こい★ヲモョ5|せ☉|64はPM>@Bいね✽♪6|6_ねGrjm|b4★7😐aせ","$ャ⌂キミシq~⌂39.😐6モ6█34ッ⌂/⌂こ⌂や😐3★{ppmoセえ7✽.","$ャ⌂キミシq~つ█74へ2へ6█75⌂や⌂0⌂2ハpmoセえ^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$や🐱や🐱ょc.|.01b^🐱ソ.ソ.0ソ04🐱3🐱て`🐱3🐱ん.|✽せ4🐱5🐱オ🐱ょ🐱ん.え🐱^2🐱.ソむ🐱て4🐱1…6せ3🐱ん4🐱ソむ`…6★|や✽04🐱ソ|a2☉2ケ6せ0エ6✽🐱て6😐🐱_b🐱ソむ^🐱5c.ソ04|64★|や✽イ|`お^|や✽54🐱1…6ち54🐱5🐱や🐱ん🐱む😐2ち4😐`✽い/b✽.😐`★24え2せ…6せ|ab✽い2お7ケ🐱_|や☉|^🐱_…6♪エ2は6🐱0ソ0^🐱00|a`★い54すソや6🐱5ソ56😐2せいすち2🐱ょ0い54★|a🐱6リょ|7む1いc4✽3🐱オ|^2せ4い`4ち44…🐱^い4`すい/`✽1い36ち😐2す/ケ🐱cえ`✽い4`す|6`すい_`モ😐2す1え`せ|72☉い72せい7`☉4🐱5エ🐱`カ_bせ|`6す34カ`^★ケ6☉い0`ち|`6✽い32す1い32ち|6`す|c🐱6い72✽ケ🐱6|`6すュ6b☉|やせ4😐2ちュ64す😐2すい2🐱`|72☉カ`む1カ76すカ2`✽ュ02✽い0`す14カ32★|や✽24ュ/`★y27お7いや✽cやュc6★2by2すせい6bちいイ✽16カょね44ケ4せ|cb✽6|`b★い3b✽4y2ネちネえ🐱_🐱やエ`ヲ34ュ2^★い4^✽2ソ2い1お64カ6^★え2すy21^♪46🐱1カ2お`6カ1bち|_🐱_3🐱.0…🐱_1🐱む|^`♪いやち…🐱61カ04せ|b`は🐱ょ6カ0おc😐🐱c0😐🐱_5😐🐱_ふ🐱63…🐱_|62✽カムすュbb✽おい🐱★いb4✽カ^b♪…🐱7え🐱66y334せy4^`2.|.0`ネ.","$ャ}`ip▒つ⌂キミシq~♥😐a☉|や✽02りメ^mノ","$ャ9|や✽コへ2⌂6メ^mノ","$ャ⌂キミシq~","$zイ⌂4とけ⌂⌂りフ⌂♥さハpmoセ","$コりをとけりン}iトbな","$zイ⌂4ョナとりフ♥さハpmoセ","$ャ⌂キミシq~つ█74へ2へ6とり😐お_え^す/◆ハpmo▒.ふ6✽.","$z3とミシ~⌂1り😐♪_4フ…♪`つ😐🐱_0😐🐱c2♥さ😐🐱_1…🐱c7♥なケ🐱`.♥ノ😐♪_5♥x5😐🐱6","$ル8piたqrqlofシ8kx^a웃`Nあi▥[qfjbあ^E●xdj8cxs5あs78cxs♪8cxs68c","$^Aユ03xifcq[qlm87░ifcq[_っqlj●おxn02し{n03●10","$u85zvユやxt83░e829u●zv●54xt82ze829uし{v●26xtホ…6✽74xvし2…5す6xvあt83ze869u836xv870…2す♪xv●お😐2は14xvあt826xe86","$uあvあt86xeユ039u●62😐2こ5zvユ✽xt83░e●5😐3★{tれeユ/9u●/6😐3ちxcifm8q","$u●{vユやx^n●9u●56😐♪^+/","$u87{vホ3xt86xe●.","$u●zv86xtユ{eユ6","cQ:0|v18:n","$z+/⌂3🐱メrpf`~","$ャ⌂3🐱ッメrpf`◆","v9","$z/へミシ~つ⌂キミシq~ナ6⌂.ナ█3.⌂3ッメ^mノナ⌂🐱⌂01⌂ん█3}ゅ`qcfiiな…5ニ.ン}iトbな⌂39.|64モ.を2ッ6へへハmoな…5✽.を/ッ3█31█73ョ}ゅ`q|61☉26|6お73/つ|^6ねコろfiim▒え1ヨケ2✽cfiiな…c☉.","$z♪6⌂や⌂ニ|ょ★0}ゅ`qcfiiな⌂☉⌂て⌂モ|ょ☉5}ゅ`qな█t⌂♪9ケ7✽.ミoトqさ","$ャ⌂キミシq~つ█74へ2へ6⌂.0⌂や⌂0⌂2ハpmoセえ_✽.","$z0と⌂03とり}iトbな","capture","$u●🐱xv83░t●zeしx^n●","$ャ⌂キミシq~⌂39.😐6モ42█74⌂6⌂0█7.😐2✽14へ2ハpmoセ⌂ム|ょ☉4█7⌂/6⌂♪😐2☉え♪7{mシqひ","$zこ0⌂♪⌂✽ハmo◆","choice","normal_end","${`^j◜^ひつ}`ip▒█klojシ!bkaナ2█33ッミoトqさ█qeb!qorqe!ib^sbp!qeb!t^ゅelrpbッン7ンえ6★","$suあsvあ^J8cxee8k","$#u85xv●44xt●░eしx^^8pvxilれef●44x^n8+/x_D8.,1xs◜qf`シ[cfゅ8q","$#u●やxv87{t●░eしx^^8puxil874xefユやx^n●x_D8.,23","$z2ナへ1⌂65█3}ゅ`qcfiiなへマ█30へ3/…6/_2⌂27ッ3…5/^モ.⌂46ケ_☉…7モ","ag:sfourth_end|aP:0","table","$#alkb8%/x`W8%░do8%1x`k8%{_lユ3","$#u8%/xv8%░tしxeし","reward_f","v8:t|f_before:t","$z5とけをり|ね☉0フ}`fo`cfiiさ█3えこ_7😐`は2😐`せ/◆}ゅ`qcfiiなナ…aは3ふ7は♪😐aマ/◆}iトbな9|`むん…7こmpbq◆","$zC⌂0とけへり|ね☉5ろMさ","GET OUT","RETURN","EVE: TIMED MESSAGE","I suggest you\naccept this gift.","$コ█33へ6とけッ.り}ゅ`qな","$コりン/ッろMさ","$z6⌂.ミシ~⌂2█7😐♪6","$z6ョミシ~⌂2⌂2😐お6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|ez:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","ad:5|ag:splay|cQ:0","$u●3zv87░tホ░e82","aT:e|as:e|cj:e|fM:e|fN:e","$u●4zv854xtユ{e●4xbk◜dvあn♪あci^pe8.","$♪3◆7ま░61♥✽▒ム♥3z60","$u87/xvユ5xn5웃tユ6xeユ{n4ユ🐱xme^pb●xae8.","$s5あs018cxsお8k","4,7,9,19,22,26,44","$z5⌂ソッメrpf`◆","$Ao,Obax>d^ト= Tfqe!qe^q!grkh=セx749T>IIBxBSB,!F'j!e◜b, F'ii!pqlm!efj,▒ャ","$BSBxVlr!`^jb!_^`h# Vlr!ゅシiv😐4★,▒░429T>IIBxTb!ib^sb!qldbqe◜, Kl!jlゅ!nrっ^p,▒ャ","was destroyed.","$zわをハcu~","$#u8%/xv8%░tしxe87xsuあsvあ^>ユ2zn78c","$zマをハcu~","$#u8%/xv8%░au8%1xav8%{_?8.","$zおをハcu~","q10:12|flash:3","$#u8%/xv8%░tしxe87xsu8+/,4xsvあ^>ユ2zn68q","$z00をハcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01をハcu~","$z0とけ⌂/り|ち☉01😐bね3😐bは3}ゅ`qcfiiな9ふ`0c😐bね4}iトbな█3…^は0ふ5ね/ふ5/`|71こふ_1^4}ゅ`qなン…^は1ふ5ね.😐aはい02ね7|7こむ5…bは6…bは1つ}`fo`cfiiさえ002/え1✽…c005ミpbq◆█+/|_^ね2…_はモふ6/_い46こふ`0a😐aね5いc_すふ6♪ク5ね|72/a.ふ6ねカ6aねい_1ね+7😐aは7いc7ニ|a`せふ`ね|_cね😐b♪|73/6","$コ⌂1りけフ⌂3😐1せz♪}iトbな","$z+モとけンり|ね☉1⌂.}`fo`cfiiさ","$z76ナ.へ1つ}`fo`cfiiさ9…むマ}`fo`😐`ちイへえ`/^イ⌂ケa✽さョ5😐a☉☉|せ✽7}iトbなえc✽07|★✽3/…♪a","$zbjfqq◜[faibと█+6りけフろgさ","x:18|y:20","gp:0|cam_y:0","${`^j◜^ひ⌂3}`ip▒","x:92|y:4","$ャ⌂キミシq~⌂39.😐6モ6.ナを4⌂4█74を0|て✽イハpmoセ","x:111|y:56","$ャ⌂キミシq~⌂39.😐6モ.つを0|て✽42😐1ち{ppmoセ😐1✽…cね74…c/^ふ_こz42|ちはえ🐱_","$ャつ⌂ネ⌂ネとりフフハpmoセ","$zイ⌂4ョナとりフ♥さハpmoセつ⌂キミシq~⌂39.😐6こ","0|8;0|8;4|pal|2","$z74を0|て✽イとりフ♥さハpmoセ","$z6⌂.ミシ~","$ャつン2ン2とりフフハpmoセョョミシ~","$z6⌂.ミシ~⌂2█7😐♪`.0█3.⌂6⌂0とりフ♥さハpmoセョョふc♪モ😐お6","$z74つを0|て✽+0とけへ3り|ち★2へ2ハpmoセ","$コり⌂4⌂4フ♥さ♥な♥な♥ノ♥x5ハpmo▒.","$zAO,OBAへへ/ョミoトqさと█7/😐`✽5😐`せz0⌂3⌂03⌂6█3}ゅ`qな","$z1⌂4と⌂5り}ゅ`qcfiiな","$コへ⌂ム⌂/ミoトqさ█pm^`b8!cfゅ!!!p8!bufqえ♪6わッえ🐱^","shells ","$ャ}`ip▒█QORB!BKAナ6を0⌂/ろMさつ⌂キミシq~⌂39.😐6モ.を3█34へへハmoな","${mシqひ█Tb!ib^sb!qldbqe◜,を.ョ6ッろMさ█C8!Mi^v!ル^トを6⌂✽ンろMさ","$ャ⌂キミシq~⌂39.😐6ムコりを0を0フ♥さ♥な♥なハpmoセ","$#u8%/xv8%░^>●░bP8%1","$コつりけフ|★☉2😐`マzム}iトbな","$z74█74へ2⌂4とり😐おa1ハpmox7","$z42と⌂6⌂0りフ😐おa2ハpmox7","$uユ6xv86zt●░eしx^n●x^^8puxilユ6xefユや","$u●4{vあt●░eしx^n●x^^8pvxilあef●3{n118+/","!x:$1|y:$2|aq:$3|temporary:t","vy:0|vx:0","y","aA:360|bB:0","!x:$1|y:$2|aq:1","${`^j◜^ひミシひ9😐1ヲャ}`ip▒","fourth_end","$z#とへ.ョミoトqさ","$z#と█+4りけ⌂.ミoトqさ","$zc8!abifs◜とッりけッミoトqさ","$ののcちち3c3のののの_🐱435ょ_🐱3cは🐱3のの_cマa^マ/c6🐱4_5ょ6🐱3🐱46cて…2こ4🐱4c5ょ4ふ2は1c53マaむ7/c3🐱4c5ヨょ3…2マ2🐱4c515ょ2…2ヲ♪/^3む^♪マ/c1🐱4357て5ょ1…bわソ415cオ5ょ0…b03ヨcむ4♪/え003リ4ヨc.おニ🐱ヨょリ3🐱755☉5.え^☉1オ3い12✽リ4ん2.0`5.0`2🐱5ょリ3♪53お26♪53/え^/_1🐱`05す3🐱`05す1ふおa🐱66ふ🐱^7c1む2♪aえ`☉2`3やえ2せ2🐱41🐱65b/61🐱41え^マク4/63🐱4♪`6リ42カ0お^えbせヨ1.0`5.0`1い02☉4🐱4🐱`6🐱ょカ36せむ2♪aい6^☉1い66☉5ね64い6^★2a73いabこ5む61.041む…`こカ16♪5む6おイんイ0え🐱aモこ12/^♪131オ71カ^🐱c5む6お2え4わュ/`すえ2マオ2a^モ1c7🐱475ょ7🐱36🐱61.041🐱65…bニ3🐱5イ🐱ょ75ょ🐱イん3🐱36すえお_5…b/c7★66…bヨリ455ょ/…b☉^✽67🐱3のの/c1オ3♪a7♪えわa3えわ`ソ435ょ0えお_ニ✽3え4せニ1オ3125オ3♪/え^マュ^6★え2ム`🐱415ょ`…6ねむ3♪ニ♪333オ31むca🐱4ヨょa…^わcち🐱3cてょ6ュb6✽/c♪33♪7c33/…2せ|7^せ…む/y37お6","$#u8%/xv8%░su8%1xsv8%{^>●♪x`8%3","$s018cxafシld8kxafシld[nrbrb8bxdO8k","ACCEPT","REJECT","vx:0|vy:0|aM:t","$c.|.0のちちちむ3♪こモ.お3.お5.0010お5ヲんオ0005リ322オム21やオ.031や🐱4/ふ2✽🐱.ふ4/aん0わ1モょふ6ヲ7ふ6★リ3🐱むやむやん🐱ヨムヲ0501んオ.005ヲモて22ヲ.021やム31やむ✽3ふ6/6ソムんムオ00ふ^✽んムヨ♪ふ`ムこ/6わ✽い0お^🐱てふbす0お5101ふ^す1やオ🐱やわ01.021てオ.0411♪6む✽.|7b☉ソ3やこや.ソ1お50ふ`052♪6/ふ6☉1オリて2🐱3🐱2♪3む🐱て♪1リ4リ1リこ🐱4ヨ|`bち12て🐱23🐱て22🐱やて🐱ニ12て42て42て621こ2c.ケ`★わてリ3🐱て1む3🐱ておわ|✽ヨ0|✽ちえ🐱6|✽は♪1/cち🐱🐱い0^☉エb★🐱☉て☉てソ3ソ3☉🐱☉エ2✽む✽む.😐6ム3すえ6✽03…🐱a7てお|✽せ🐱3♪/い^お7む☉わ✽て2♪3☉🐱て🐱すソ3ソ`ソ6/エ4✽6こ.😐2♪7ソ`4😐4す`お0|✽す3リい`^☉✽🐱1♪`✽わ✽☉て🐱て🐱てマ🐱て🐱マてソこ6😐🐱6|_b✽😐2は0え2✽ムせい1お6/`😐4☉3.|すこ🐱☉✽わcちむい5お6い64★.|6`せ🐱7🐱すて🐱て3🐱7て☉♪こ/いc2✽7て☉リわ|b2✽7.お_.いcb✽😐4★♪6む13すて✽む☉て☉🐱1|66はこい32✽|や✽ソ`ソ34🐱`0ク^す🐱`0ク6☉ソ_/ク2はソ6こょ13すこ🐱すカ52✽ネ☉/6す26マ/`☉す07す07す☉🐱11☉す07✽☉✽☉す07ネ☉すマ_😐🐱70`マネ3`/6☉すマ16cち🐱1や11ん21ムヨ.お5ムん1お50お5やん2🐱わ1て1🐱こ2ュc^★ヲや31.お500010お5.お1やオて🐱03んヲておこモc🐱4オイオイんょオイ11cんい1お7ニy3b^★0^てソ_てオイ15c✽む3ソ…2せ🐱★ちニ♪/_y2ム✽cす🐱3🐱y2`お^c🐱cソ3★/_ニ♪13…2ニ.03🐱02ニ♪こやむc☉.03🐱や…6は3ソ3わニ♪1/c☉🐱3♪/…2ね.0y3aお^|76☉7🐱3♪0…6はておふ`♪…おa3🐱35て🐱35c🐱y3ab★3こ🐱1♪3むc🐱リ1😐2せ1ムむ3わ🐱む🐱3ム🐱35/cん3🐱33c.0カ^6★2🐱やて12🐱むc🐱5ょ15オヨょんやこてむ15イヲ05や🐱わ1504オ05や1/cむ31む3モ2🐱3y4``☉3y3イ✽2リむc🐱32🐱2🐱む♪ケ4✽や0y4c4☉ソ2🐱わておわやむ♪エ🐱6ム15やむヨ0お5cオ🐱3🐱やリ21エむaい`^✽やソ3む🐱/エわ3.お5.005やわん.お♪2cむ.03むてや🐱て/y244✽/c🐱2🐱1`✽/`エbす🐱す/a✽は✽す/クお^2む/`0a✽すむ🐱やわc🐱む3y5a6✽わやク6★|b🐱_3|b🐱^🐱すソ2🐱す🐱16ク2☉a🐱やこやす🐱☉ネカ5^☉`🐱わやすむ16むc🐱🐱2むやわモむ22むやc🐱3.|b^★^すク2☉🐱2✽ク2★✽0y63^★`ク4せ♪6ソリ|7🐱60|6b☉🐱/_★せc🐱2むモわヨク6✽|b6✽🐱むやこせい4🐱73むはや🐱はクb/^す.|6🐱7🐱は.|62★`こ😐b☉🐱6むせ★せょc🐱2む22ヨわ/い🐱✽カ02✽♪2むカ32✽36す✽5む2は🐱1♪`や☉おこモは🐱11すやすやヲムモ✽や😐2★1cや13🐱ニむ43やむ22む/エ2☉ク4✽2クお_✽や1ク4ね1ク4ニ🐱6🐱ヲ/カね★😐4☉1_や1♪27♪2こモわ🐱てこやこやcむ34ク🐱^`2エbせ0`/cすや☉ネこ😐お_む6マムや🐱1`/cす🐱16こや2♪2こ32むや/い2🐱6🐱3.😐お7ク🐱c22♪3や5む2むおヲカ7🐱61/😐お^モ🐱1032|す☉3や33🐱む🐱16🐱てカ`🐱6やy2`2✽わやc.033エ`★.エ`す1🐱エ`ち1む1やオん10…わお53お5.ソちニちん.お22こ2🐱て🐱1クむ02て1ク020_🐱1cんせや4♪3🐱2ュ^お7_2|a6☉🐱ヨ🐱2🐱て02ヨい54✽1/😐2✽05お13…わ3て3🐱.0い2`✽52🐱て32cむ3_y2`6✽3わやてむ5🐱♪3🐱わリ♪3🐱3♪3🐱わ70😐^☉お|^^✽い14✽5ち/`ちん.0cちんて055c01お3♪ニ🐱ムて♪ニc🐱む3♪わニおこやんニは✽/`y554✽🐱`5🐱んオ2🐱5🐱てちて.わ3は.お3ち13はニちてリ3は…2✽エお6んて♪わてん0わ1やん03🐱0エお7ん_ソん33んリリんリ3.0ソ53.|_6☉/ケ4はお3y3b🐱6ケ^☉1y53^✽y6ム✽🐱.お5`ん5リ_16て00ネ20y^^^☉3こ|す★c🐱5ムてモこてケ2♪0ケお^3.0`🐱お50ソん♪こょム🐱む0お33エ🐱_1♪3🐱こc🐱5ム|_お7ケbここy7ム✽んて.0053🐱00エ4ヨ7エわ500エ🐱^むy^す★エおcリてわん🐱ヲむ🐱ヲ🐱オむや1こ1ya/b☉_こは🐱0y4/b✽😐4★73クむ🐱ヲやオニリリこcち🐱こ.わ.お5こ1エ2☉わオこ🐱5カ_`✽ね/c🐱500わやて🐱yba^✽y77`✽5🐱5ムヨソ3こ01や.お3やてこオんオ5む5ムヲむ🐱130カ22✽む3リ5🐱ヨ11151135モ5て5や45🐱オケ`✽んて♪03む01や.わ.わオてむ5む5ム01んて♪ニい34✽y74b☉2🐱や🐱ヨ11や0511や25モ5🐱225てん31やオcんむ1.お3ん.おエ`★103わんオ5🐱5.お5.001ん.わ3🐱てオやオ03リ2むや|`bニ3.0エ4★オむてムん🐱03こヲやオむ🐱むて.い1お7エbす0お5ソ503ソ3🐱.0エ4♪25.お3い14せム1.お5🐱ニ02カ`b☉い72はエお61115ムやオょオ040y`6お6|✽★^オょ★イせん5🐱4ちイ★イち35オんcん🐱1こオ.お5.わ3わやオやオむ♪|a^ねムん11やムんムてオ★ち★♪こせ★ち★🐱0|す♪3ちイ★んょせ5🐱4オ★イ★オて0_🐱こてせcん.01むムん♪1こ|c`☉カム★6む3🐱12🐱03🐱ニ.お^ちソこ_/^♪こ/_★ち♪こ/_て🐱03モて5🐱3🐱13🐱て/_🐱わちせcんオ1リ5リ♪2こ/いa2ヨムん11ヨ0お5ム★てお0_★ソム_★てリム_ニおこ7🐱いcお63せむ🐱こせちせ45や3🐱5オ45オ6や3🐱て🐱c333🐱て🐱23🐱て♪/|や/cて☉/`☉cょ1やんy`c^☉む1や25オん5♪24♪2cニ♪24♪2むモ/|や/_てむモむケ`★42ヲ45オ3♪2む62cニ/62むモ3|やせ1/え^✽17c.|b4★35オん53🐱4|b4☉43🐱て♪3|やちてソ3cて2オやせヨせヨちんょちイちょオせて42て🐱0305ニ30bリ652お3ん🐱ヨ2ソん3て1やんむやこ🐱ムんc.ネ0お3✽やせんょせんオせょオ★オょちょ♪1リこ🐱てお00エ4✽5おエ6せ🐱1ソん3オ1む.エbヲ/c13ち✽モて02🐱やて🐱/y`02✽3🐱モこやてむリ31✽3b/カ🐱★て🐱33ヨ🐱ん.わむソ45ヲこ/エbヲ✽10ネやむ🐱わてむ.ycイ★3む/エbち♪ヨ.|a`☉.わ5ムヨ.お53お5🐱ヨ007むヲエ`ヲ|.0の|.お^c5c17132^.001b^1`😐^✽1せc☉36☉1c☉てマ1♪^5c041c14😐2✽わやえお6ちん4c☉46🐱16☉ち171♪^ち453cょ15ょ0c1え2ちイ1c☉0c26こ36オお13★5c04/cょん♪05ょ/cてお03え6☉.0cイちマ1c/6こ56.お42🐱3★1c24ヨちょんリ`🐱05ょちておク`す2c🐱てちん🐱んちてむ76.お5ょ1🐱3★/c1425イソ`ん🐱ヨイてソリ.ふ^せ1c☉✽てち05✽.05cネ.わ5ょソ3★す0445てんソ`♪05ょておこ🐱ふ4★0c☉/6ニネム^c.005ょリ3.お`イ55てん3え`こ5オ_ヨニふお^ち207c17/bオ03★すょ6えbせ4c★cん🐱_ん/_ヲこcちむc☉/60c00`cす🐱☉ねょんむて★すこ5.|`お62🐱ニ6ち★cんオふ2は✽2c015c01ち17ょんこ★/cヲ3お5イネやち🐱ん.わ12^/|6b✽500|`6✽/c☉✽1cオネオ3cオネオてソお1ニ★/c/^11ムヨねち/6や✽/c.お13ケおb|7^は1c213c21てお|7^✽2c☉/cイねこ✽☉/bマちね1c☉1ふ^せオ.0ふ`ね|7bムイこ★3c☉/c25ね1cねヨ/c☉2|72はy_52✽/c☉/61い1🐱7てリ5ょん🐱む★4c☉ょ/b151b05ち☉3ふ6♪いc6せの/cて🐱05む🐱む★1cん04b54c★カ44す16の16☉0c★5cヨ1c07★0c/…^は1c☉367c36☉1c★5cヨ0cマ✽07/…`ち2c☉c616☉2…^☉07イリ…^ち4c☉0c`6☉4ケ2す1イリ3…`こb/6ねち66☉7c★6cん1c☉オょ✽リ3ん5えお_3cてねょんょちて56☉ちマ✽3c★6c35は16はえ4ね1cイてねょ🐱ょちてこ3え^は7c25は✽こ✽は6え`せちんイ/cてやね/6やて/6こ🐱/6☉/ふお7^c251b7え^ね41c✽モムや26むえわょ^🐱★え2す3c✽☉やムち☉36☉0え🐱_/^ん3えむこ70…`このa…4せ`c☉16☉`😐^こac☉/6☉a😐^このの★の3c45.😐6ヲ…`♪c^c^","$/6☉🐱★🐱オやせ🐱す😐🐱_a🐱…🐱ab🐱す🐱ち🐱オや🐱む☉🐱こオや.お♪`|ね☉1😐`★モむす✽てむオやむや.お2オ0|すの|すの|す764むね🐱.お♪b🐱カc6☉^🐱す🐱ょュモ☉🐱6ソ2c.|.お^4🐱リ✽ソ`☉は🐱マは🐱ょ☉せ🐱✽マ🐱やマ🐱.お7んリ7ん🐱ね✽て🐱す✽て🐱★✽オ🐱/6オリ6むエ4★ソリす1🐱_☉🐱は★ん🐱/^て🐱✽★え2ムcね🐱リて😐2すcちや🐱0…^ねcちて😐4251🐱b.お4🐱ね.お2🐱ん.お4🐱ん.お2🐱☉.お4🐱★|✽せ2.え600ふむ6`え6せふ🐱`ふ6/6え6♪`|6む5|`.ネ♪1|6🐱^0いょ✽_☉ょてせ☉.ソち✽ょてち✽😐む3えむ2…6♪え.お…🐱_マょてマ.ソは✽ょては✽😐む2…`こ…2♪…`/`😐`☉|c^☉6むすせ1🐱6☉ょせ1🐱6て★せ😐bマ😐2★…6モケや_カ^4はいb40`カ^43.😐🐱6…🐱6カ^44.|`🐱aい^`☉5☉ょてん☉.ソせ✽ょてせカ44☉😐🐱bえむ2…6♪え.お….0`|6オcカ^b0わbや.|ょヲんねょ🐱す|✽せ2🐱/bょえむ3♪cょ…🐱bえ`♪ふ2わえむ5ケ`モえ6は3ちょ🐱オ…6★|b.おクわ4エわ6え^/^え002…`モ|a2ね|ね✽むち😐b☉|✽す|bお63ちやy24^7`✽て✽せ😐🐱a4せ/|_2✽3|aお_い5おcカ52☉5.😐🐱^|✽モい3🐱aい1`♪/カ_6ね^|✽せカ5`12カ/^はエ`ヨカ6🐱cオい^4モ✽☉やせい1b✽😐🐱_い0^✽😐🐱6え.お…む.ふ.お|6んaいc^☉1いcわ0ュ76ネい6402ュ_402ュc4/`ュ62わュ72/61ちy43お_1ちやカや✽カbオ4y2ネモ|b`モカa`♪カb2/^y33^おy25604y3400by42わ6y34`0`y3441^ク4☉いa424ュ`2b^y3_b/_y`cわ.|.0の|.0の|.0341🐱`★ちてす☉ちむ☉🐱ねむ.ソねむす✽は🐱/6は🐱ょ✽は🐱や✽は🐱オ✽せ🐱ょ✽せ🐱む✽せ😐6✽リ6☉🐱.お6☉|ね☉2|ね☉5🐱む✽ん|ね✽/|す✽3🐱.お6て|ね☉4|ね★リ6オ🐱や✽オ♪|ょイて🐱✽むソ72🐱2ね✽てせね✽て🐱ち✽てんち✽てい/6ねリ02🐱2む✽む★むょむ🐱.お2ュ7^♪3🐱12🐱`✽★むオ☉★む★☉すこ/^む✽★ょえ6ねa🐱12🐱6は✽🐱オはょ🐱/`やケbね4🐱62🐱6は★🐱すは★🐱ちは★🐱やね✽えおbソ32.","gp:0|cam_y:64","ao:3|w:8|h:13","!run:$1|aF:$2|aH:$3","|","s","x","p_before","flip_before","p",":","hh:n|aM:f|q37:n","aM:f|q16:0","$ャ⌂キミシq~⌂39.😐6ムコつを0|て✽2ョ2😐1せ{ppmoセえ5✽.","$コりフへへ♥さ♥なハmox5ミシqひ","$コりをとけナりけフ}ゅ`qcfiiな","$z+/とけナり|ね☉😐`ね3😐`は3}ゅ`qcfiiなとン…1せコフ⌂0}iトb…6ニz5ミpbq◆","$z0⌂11⌂ミシ◆を⌂12😐4はコり}`^j◜^~","$ャ⌂キミシq~⌂おナ6ョ⌂.とり😐♪^{ppmoセえ5✽.","$zc8!rkil^aと⌂0りけ⌂/ミoトqさ","$zt8!ゅs◜pb█+ムとけ█+6り|ち☉5ミoトqさ","$コりナフけ♥さけ⌂.ミoトqさ","$コ█34りフ♥さ♥な😐🐱7{ppmoセ","$z2と⌂01とョ}iトbな","!x:$1|y:$2|aF:$3|aH:$4","$コへ1ナ7ッろMさ","deploy_s","!x:8|y:$1|w:176|h:8","$ャ█74へ2へ6とりフ♥さハpmoセ","$zこ0⌂ムとりフ♥さ😐🐱7{ppmoセ","$z0とけナり|ね☉6ミpbq◆","$ャ⌂キミシq~⌂39.😐6ニ74█+イとけ█+6り|ち☉2へハmoなえb✽.","$#uユ6xv83░t●zeしx^n●xkbuq8%/","`",".","$z/とン3}-~メト~","$コへ}-~ろio▒","$ャ,🐱/とへ}-~へ}Z~♥|ね☉😐6ね{うハnoq▒メ^u~","$░たv∧たeけよvみ}▥p▒","$░たvよvみよeみ}▥p▒","$░た^Jゃ~∧たeeキゃな∧たuよuよtけタ~…3♪▥…🐱70きuヤ~ゃ~/め^E⌂};;えc☉4~35とテ~つ,/エお7z/え`せ.⌂みふ4ム6ふ4ヨ"}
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
if not am then am=_ENV for aW in all(split(a,".",false))do am=am[aW] end end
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
function z4(aX,...)
return z5({},aX,...)
end
function z5(ae,aX,...)
local dc={...}
if sub(aX,1,1)=="!" then aX=sub(aX,2)end
for aV in all(z3("$コま~01⌂キハmifq◆",aX))do
local cc=z3("$コま~07⌂キハmifq◆",aV)local v=cc[2] local cd=sub(v,1,1)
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
if z3("$コり}$▒⌂みヌ",b,bD)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dd,z3("$コへ}(~⌂け",b),z3("$コへ}(~へけ",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|//.x1|0.^웃z]p9░93]`^_8zy/)~|10.]g▒x;~}う//x284.`._90▥x.c█..3♥▒x3}w+~.bcc.ax.|2█0ˇ●94}ぬ./∧zか8.2xzそき]f♥~❎ゆ8{}c0/█1.5lq❎▒ob.4kっ/4}ア|4.1y0ウ▒|5|3/▒;く^ip⧗x60🐱}:▤れ●▒に1fk█2/3}サ06x4}p▤し♥◆ˇ⧗81/7}m/0}j/2}<80/5あ./🐱^dる/]o웃た/1█4█5z.y1█6boス["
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
function ff(ap,bG,bl)
local aa=ap.aa local az=z3("$1き0よ^nフ}(~け",ap,aa,bG)
if z3("$コ∧░efヤ~る3フゃ◆9…♪aサ",az,ap,bl)then az=ap.hi z0("$pユき^nラ⌂み",ap)end
if z3("$コ∧░ilタ~る3フゃ◆9…♪aサ",az,ap,bl)then az=ap.lo ap.aq=1 end
ap[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aV in all(split(ac,";",false))do add(ae,ce and ce(aV)or split(aV,"|"))end
return ae
end
fg=aJ("$61◆░0{6⌂こ~{6⌂マ~{6そ{こ/~{6ナ5▒ネセ█33▒ネセン1▒ネセッコネセ925ゆ1░10957ゆ1░10ッ7◆░1091░57◆░10⌂05き/と05き/∧ム5き/91▒05き/925◆░/6▒0ま3◆░/6▒0ま{57~3~3つさ5さ5")
function fh(id,x,y,bm,aD)
return z0("$f⧗jっfcp[ゅ^avキ82ヒ~つub🐱.ョマ0ろW◆ˇえ^こ8.え`✽も2ほノホxcd▒ほさ●さる1♥ノを}XY~▤ラu3c32つub.ミlhb~ヒえ🐱7/}XY~♥ノへ|ち★2♥ノナ😐1★0フ♥なク1は…♪7{w1セク^ちク5☉",id,x,y,bm,aD)
end
fi={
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
function fj(di,x,y,flip)
return z0("$p●なホxcf▒ほノ●な⌂🐱タ~ゃ▒へレ⌂ヒさ♥なりフ♥ノ♥さテノ",di,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
be=z4("af:50|bo:25|jump:0")
z0("$p웃_bxn01あイへ}(~ˇ웃_bxgrjmあ0つ,14}(~9え3✽つ,て})え7✽ハnoq▒")
fk=aE("mass:1|ao:1|w:6|h:9;mass:2|ao:2|w:7|h:11;mass:4|ao:3|w:8|h:13")
function fl(aW,cf)
local bH=false
if aW==9 then
while stat(30)do
local ch=stat(31)bH=bH or ch=="f" or ch=="F"
end
end
local cg=stat(28,aW)
local ai=z3("$コレりゃ~91◆さキ",cg,bH,_ENV,cf)
_ENV[cf]=cg return ai
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bI()
return z0("$f⧗ルまな}#くゃ◆9😐6☉4😐6★z1∧たd`つヤ~ホロ8も1ヘ^C⧗^C⌂.みら😐2★.タ~●4😐4✽a⌂ヌ86チclひもニ…2す3…2✽こチdD…3ヲ0…3☉2ヒx5}dd▒もニ😐お7eh▒も/6ˇワd`あ1.▤あわに6▒")
end
function fm(an)
for h in all(an)do
if z3("$/x▥と}ah▒}^I~",h)then
bI()
z0("$pワvユきv⌂6.ヤ~る5め^aをヌゃ◆と♥xbS😐4★z59ふ4✽ふ2★/◆め^E😐5ヲ/xv∧たeみる3😐7☉/xeレョけˇワsvワvよvタケ6☉ャ∧_bxgrjmケ7せ/😐4★",h)z3("$/x▥ま~1.に3~")
return true
end
end
end
fn={"was destroyed.","was chopped up.","was shredded to bits."}
dj=aE("x:16|y:26|aq:1;x:176|y:36|aq:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dk(h)
return z0("$oしセよu⌂けよvレ⌂ヲよtへみよe…お76に{3",h)
end
function dl(b)
return z0("$p●◆⧗_kほさあ/ら●さフ}$▒タく87ほ~ホ◆さらユきu∧░uヤくゃx59😐7✽/xtけ∧░u∧0😐お7{:く85ロ●~も5ほさ●さ⌂けも0",b)
end
function fo()
return z0("$f⧗ルまx7ヌホロ8も1ヘsお⧗ckを}oka▒ろio▒⌂け}XY~ヘルしx7ˇワ^Jあ/キヘafシld8.えお6F8.ら⧗^aナ}#く●/ヒ▒.テ▒もこ")
end
function _init()
return z0("$スork8.▤ラu3c0a⌂ミlhb~チcmひらあ4ハq^q▒ま▒/ヌ87▤●ひま▒0に3~ヘsこ8.キヘd@あリチcsひも03エむ11エ🐱6ムチdA…`/^2ヌる29😐c♪3ふ_✽わチ`@|aわ3…5★.ヘbkし▒4に{/▤ラu1リ9|☉はム🐱}ゅil^a◆ヒ▒5テ▒チ`?ひも0|`わ76ク`☉3チd_ひふ6ちgユ3")
end
function fp()
return z0("$f⧗_K82▤ラつつu1🐱.}ゅil^a◆ˇ…7✽.も2ら⧗ルまx7}#く85ヘork8.も5▤●ひま▒7に3~ヘcfcqe[rf[ルb8.ヘ▥あ6.█70}aj~ふ♪7おふ♪bsモあえ^✽ゅ`v`i◜し~/に{/え_★0え_✽`れasえ4☉dOし~1∧たuへ4け∧たv⌂6みに{1ケ2★2|6c♪|`4☉s08.…6★3…6♪/あ/キいね✽[_bclゅあネ█7ハq^q~▤あ/}`A▒ら웃ork,`kxトqolユ4ヘqrqlofシ8.も04…^すabifs◜vホ|^お7こ8.|61ちsム😐2せgホ.チcQひチcVひヒ~4テ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fq(n)
return z0("$oツつ,3タ~ゃ▒⌂る59…🐱66…🐱c0レを",n)
end
function dm(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fr:0|gc:0",x,y)
end
function dn(dp)
local aq=0
if z3("$zネナハq^q~")then aq-=1 end
if z3("$zネッハq^q~")then aq+=1 end
z0("$pワsu|✽✽つつ,6みとを,0}(~9…6✽{ぬ…^☉jfa◆け",aq)
if z3("$z22ま▒42ろi~ゃ▒∧た^J")then
z0("$pワsvラとみ∧_bxgrjm}(~",dp)z3("$/x▥ま~1/に3~")z8(17)
end
z0("$pワcoラ∧たco⌂みメ^u~")
end
function dq(bJ,dr)
z0("$pワqゅ^a|せせ∧たuけとみン}&~",bJ)
if not ab.aM then z0("$pワnイ|☉☉⌂け")end
if z3("$░た^Jゃ~とキ",dr)then ab.fr=5 end
end
function fs(bK,p)
return z0("$p●◆ホxch▒ほさあ0つ,76}(~∧1xj^pp}-~ハnoq▒ほなし~5∧░u∧1xtへ…^☉ぬ∧░v∧1xe😐`ヲ1xt∧1xe∧░^n♥さク6せ^lに{5▤⧗^p♥な}^aa~ら웃░qbjmlo^ovキ85チbvひも5ロ●な",bK,p)
end
function ci(b)
b.ds=b.x+b.w/2 b.du=b.y+b.h/2
for i=1,6 do
add(cj,{x=b.ds,y=b.du,
vx=rnd(2)-1,vy=-rnd(2),aA=12,c=10})
end
end
function ft(an,g)
for p in all(an)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.aA-=1
if p.aA<=0 then del(an,p)end
end
end
function fu(b,c)
return z0("$`し~6よuよvよtよeりテノ",b,c)
end
function fv()
return z0("$f⧗ルまな}#くホロ8も1ˇホxork,alkbx^a8.キら웃ork,`kxdfcqp😐7✽●/ヘルし~7ヘdfcq[ルbラ😐1✽>あ/▤あ2に6▒ロ8かふ1ち1え🐱6sヲあ1.")
end
function fw()
return z0("$f웃ork,`kx^``fabkq82ヘルし◆/ロ8も2▤●ひま◆0に3~ˇワsuラヒ◆1テ▒")
end
function fx()
return z0("$ス`N⧗`N⌂けらワn1585▤⧗▥つ,14⌂}`h◆チasひ▤⧗_kろj▒ロ8も5ほ▒웃ゅ`v`i◜xu9|はせtへ}-~け∧▥😐5ちぬほ~ワuˇワuワuつ9.…_✽と∧たuみへメfa◆けふ♪6sふお7/エ7せ░たqゅ^a|せせ∧たsuけン}&え🐱^vワv∧たsvい0^★|acね|6🐱bv|✽✽…c✽い5`はv∧たeク2☉♪6ヤく●6ク^★z♪6…`★ぬい_♪^4◆2に3~も/6い_🐱^f|c`★/み}▥p▒⌂タ~❎xい2b☉^Jユ0チctひも00")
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
return z0("$スdmラ∧たu∧たtへ}-~けン2み⌂70⌂ネみメfa◆ヘ`^j[v⧗ルま◆3ヌゃな9エ`☉vッ.ふ1せk~レつ")
end
function fy()
return z0("$sワ^J]sワu]m●~]mツ▤あ/}ak▒ほ◆ラ,14ほさあ/ナ}-~ほなあ/ほノあ2ら●な♥ノタく827ほx5ワv∧たeけ▤⧗▥フ♥さ}`h◆らワuョタ~●3…b★4◆4に3~もニえ🐱^░たtけ⌂62ヤ~●7ˇワuあ/62…_★ぬ😐`✽suラもマケ2✽v⌂4タ~ユ1…^✽vあイえ6☉vラ∧たsvメ^u~かえ♪_^Jあ/キケb★いリ`⌂✽ヤくゃ◆ケ2☉ャヤくホ2ほセいち✽{aiケ1★n15エ4✽ゃ~♥セ😐おa1♥x5エ`☉:くホ.|a7は✽|76★+い^6す4◆2い5^★11ら●セホ|b5☉n15●セも11も12|75せ822カ55✽n15カ6おb♪]m●xい^4せ░7いa♪6u9|は✽7いaa☉い_cすメfaカ16すコ.}#く82|7a☉いac☉21も22ら⧗_kろj▒825も27も25ほな●な⌂けも7▤●~と}an~チasひ")
end
function dw()
return z0("$f⧗^aをヤく82チemひロ8も2ら⧗ルまノヌる19😐6☉15😐7/66ヌ86チdhケ6✽6ほ▒あネ⌂7ハq^q~ク♪`3ケ6★コとゃ~めm[_bclゅキユ0ヘqrqlofシ8.ヘd@웃_bx^c▤●ひま◆7に3~ˇワu웃ゅ`v`i◜xu9|はせtへ}-~け∧▥😐5ち+ふ^★vあ♪6∧たeみ▤⧗▥まさ.ク_★1xork,alkbx^a8.|``✽チctひチasx|`^✽|c3✽…_せo8か|c`★…♪7コらいちね05チcGい64✽05い4bす7い`4/6/い`4✽1/|`6✽え🐱cコめcmレめd_ろF|^1✽1|7🐱6dOホ2チc@ひも1カ44は1.エc✽24ヘ`N⧗`N⌂けチcvいマ☉sヲ|✽✽⌂}+カ2`ね|^b✽82/ロ8も2|7🐱6sヲつタく822ヘルしさ/も22ロ8も24ケお`2い/6☉3.チcuい37✽3.|aおaカ`6✽832チcC…7☉|c_は3}#く835ロ8も35い.わ_pワd`ラ∧たd`|ca★メ^uい0^すいねモ41ロ8も41らエ1★14}&~█|b3☉45チokaひろn▒91xagxkbuq[mloqろpxカ6^✽😐5☉8カ2b✽…7すぬも45カ3♪6p⌂カa2✽}eiい_c★C∧_bx_lヤカ5♪60めs/え3☉853カす☉/ュ2_は/ひまさ0ュcお`zcュ2_☉~6█y261せpワsu8.い^7✽53▤⧗`gつ,✽ろq~らあ7まさ1ろi~857チc>ひも57|75☉2ラめsモい^^ム")
end
function fz()
return z0("$oワ^Jゃ◆め▥めゅ`v`i◜}^H~")
end
function fA()
return z0("$f⧗qrqlofシる0めsムキる1めルまな}#くる0ろwひ…aモCつタくホロ8も1ヘd@웃_bx^cめd@え1✽{うメト~ヘ^Cラヘsモあ1.▤あイに6▒ら8ふ6☉_bx^cヤく●.チcsひも♪")
end
function fB()
return z0("$`⧗ゅ`v`i◜⌂キ}aS~ほ▒⧗sモつヤ~ヒさ2そえa☉xu|はすvとゃ▒ッレ⌂/テさらツしヒさ3ふ7/_|ははz6けめ`Nを}&~けケb✽gしら⧗qrqlofシ|a7☉3き/ろwひゃ◆めルまなヌ●1ら⧗sム…3すCいオ★●.ヒさ4|_aマtへ}-|7c☉z10み|a6ね{w1◆も♪ほ~しさ5めd@},,~まさ6|す✽░_bx^c😐_せ7},,~ヒな.♥エ2ね|77/c/~}$▒へ}(x|^6/^2もヲ")
end
function fC()
return z0("$pツ⧗s01ゃ◆つ⌂.みる1∧たt😐6✽うほ~あム∧たuとけ⌂70⌂0みメfa◆ら⧗ルま◆3ヌゃ◆めs.⌂3.ヤ😐^ヲ05.タ~83ほ~⧗dmン2けも3ほ◆ワv⌂3みめ`Nへ3}-~ハト▒を}(~け|^6こ#く87ほ◆あ04フ⌂オ|a`☉g87ˇ웃dOxu웃dOxuり∧dOxuみつ,イエ`はp웃dOxv웃dOxvフ∧dOxvえ2す0え2す")
end
function dz()z0("$◝⧗`Nナ}&~へタ~ゃ▒⌂5レ⌂6∧dOxuめdmみろio▒█7み∧dOxvめ`^j[v…7こ4😐お^e◆")end
function dA(bL)
if (not dB) z0("$◝し~ムつu`🐱.へや6ろW◆")dB=true
z0("$◝ラu3c32つu`.ミlhb~")z3("$4~10とつヌ❎x😐♪63ゆ3とン2…むオ0❎ひ😐a★w1~",bL)z0("$◝ラu3c32つミlhb~")
end
function cm(dC,bM,c,bL)
return z0("$`しな/フとテ◆ら●さ82▤●さ}a>▒も2ほなあ67ほx5●~まな0⌂キハmifq◆ほセあ/ら●セ♥x5}$▒タく●1ほノホx5セヒな1♥ノ♥な|6c✽p●な●なッけほセ●セ⌂けも5",dC,bM,c,bL)
end
function fD(ar)
return z0("$`ツ⌂}XY~とへ|ちね1|ちね2|ち✽{`jさヒな2テ▒",ar)
end
function fE(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fF()
z0("$スs.⧗s.⌂けヘ`N⧗`N😐^★")
local t=v0
if (t==270) z0("$スs/あ40めdmけヘs0あリめ`^j[vけ")
if (t==450) z0("$スs1ワuョけめdmみヘs2ワvめ`^j[vみへ3…_ね3ケお6ふ6モ4ふ6ヨ")
if t==180 then z3("$z5⌂ソッメrpf`◆")end
if (t==90) dD(18)
z0("$◝●xcJつろq~]😐6せKつ,ムろq~")
if t<270 then
z0("$pワuワuつへみ∧ゅ`v`i◜xu|はすtへ}-~け∧▥😐5ち+😐5✽uみへメfa◆け")
elseif t<450 then
z0("$◝●x▥つつ,む6み⌂}`h◆")
z0("$pワ^Jあ/キˇワnイ|☉☉⌂け")
end
if z3("$コへ5.ヤくゃ◆とナ3.タ~",t)then
for b in all(as)do
z0("$◝ツつつ,む0み⌂}`h◆",b)
if z3("$0きvつ⌂4みタ~",b)then del(as,b)end
end
end
dv()
z0("$スc^abラとナおみン}-~ろio▒█3メfa◆",t)
if (t>=555) z5(_ENV,"as:e|cj:e|fN:e|fM:e|dialog:n|aF:0") run.cn.accident=true ag="title"
end
function dE(x,y,r)
z3("$4な3とりフフへ}-~テな",x,y,r)
end
function fG()
return z0("$pツ⧗s.らツ█7.タ~し😐1☉4}&~をタ~83ヒな4めaNめs02テ◆も3もニヒな5…4ヨp●~⧗aNほ◆8…7こう⌂みら●~フタく●1ヒな6りテ~ほ~●~を0けも7チmシqひ▤あヨ9|c1せぬへ.ろI◆")
end
function dF()
return z0("$fワcoつヤ~ホロしな7も1らワ^Jしロワsu}▥p▒つ,/ヤ~ゃ▒まノ.レまノ/も4ふ2✽nイをタく87ロしノ0も7…1✽svつつ,3みタ~●0ロしノ1もム…cね,3ヤ~●3ロしノ2か|す☉3")
end
function dG()
if z3("$░z^a⌂ヤ~ゃ◆∧たd`つ😐6せ3め`Nナ}&~へヤく")then return end
local co=dF()
if z3("$░たsu}▥p▒つ,/ヤ~")then z0("$スs01ワsuつタ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqゅ^aろio▒")%3*2
if z3("$░zルま◆3ヌゃ◆めs.へ5.ヤく")then
dH(ab)
return
end
z3("$ャ⌂キミシq~⌂39.😐6こ")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~11と∧たuろio|ち✽v|ち☉/~め^a⌂ヤ~ゃ◆め^Eつタ~テノ",id,flip)
end
function cp(h)
return z0("$`しノ5よuよvレ⌂ヲよt😐6ヨe😐お76け⌂みテなほ~ユきuほ◆8エ7★tえ3♪ら●~フタく85▤ユきtへ2ヌゃ▒つ|6🐱72め`N⌂6}-~よu█74}-~エbは&~ナ}(~ろio▒…おaうり|c_ヲzム6い1♪_|`6✽/~|ca☉jト~よeろeいせ☉/~⌂ネけも1",h)
end
function fH()
return z0("$`ラ⌂22ろO~ほ~⧗_kほ◆あ/ら●◆り}$▒タく86ほ▒ホ~◆▤ツ}`m▒ほ◆●◆⌂けも1▤あ/めc^abつヤ~ゃ▒つレ⌂ミシ~チc?ひほさあ/ほなあ0ら●さ♥な|74✽/6ほノホxagさほx5⧗`N⌂みを4}&~ヒノ6♥さをめkbuq[mloqみヌゃ◆♥x5ンタ|_^☉4ノ7レまx5.∧4xu♥さ⌂えcす/⌂1|b4☉0み∧4xv♥さ9.エc★{w1なほさ8ふ`★うもム")
end
function dI()
if (ag!="play" and ag!="lab") return
dJ(114,6)
local aC=be.bo/5 local aN=4+aC*9
rect(3,2,aN,10,7)rectfill(aN+1,4,aN+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fI(dK,dL)
if z3("$z7まさ1ろi~ゃさと⌂キ}#く",dL)then dK()end
end
function dM()
return z0("$`しx5/めsおン2|は☉{$▒へ}(~みテ◆")
end
function dN()
return z0("$f⧗^aをヤく82チenひロ8も2ら⧗ルまノヌる19😐6☉15😐7/66ヌ86チdiケ6✽6ヒx50テ▒エ4す7え2✽ヲチaJえ3✽ヲ…6す1/…7☉6チ`^j◜^ひ▤あ333ろU▒ロ8も/6え`は3|_お^/◆めs.ナ3.いせ✽01ケ4♪░zs.ケ5は01ほ▒ケ_017ケ^✽😐7♪こ3タ~ゃなめ`Nを}&~⌂みレつ|`aニユ5チcSひも05▤⧗dmろio▒とけめ`^j[v😐`☉|b`☉0チcEひヒx51い^4✽p●◆⧗^pほさあ/ら●さフ}$▒タく820ほ~ホ◆さほな⧗cfまx52∧░^l},,~}XY~]s웃░t]s웃░e]m●x5]m●ノ▤●な⌂4い/^☉6}(~9😐7せ-~|a2☉…♪`4♥x5∧░u…🐱7░░い.お^░░t∧░eハpmoセほさ●さ9.い1a✽も10チmシqひほx7⧗`gほ▒.い/^☉♪♥x7い/_ね3.ほセホx7▒.ヒx53まx54つ⌂0∧6x^>みを|a_こ1メfa◆い21✽░6xu∧6xvにい54✽♪ツ.|`🐱a23カ21イ31チcDひか|ね✽aDカせ✽5カせ✽`れawひチaFカ7おbふb☉40ら⧗qrqlofシし/チcHひも4/も4ュ7_ね.y22aヨ2ュc🐱743チcBひえcムク`★6チcTひも46")
end
function fJ()
return z0("$fあ7まx56ろi~●1ヘsイ|✽✽⌂けほ▒⧗qrqlofシまx57ヌゃ▒ンレをらふ5☉コヤ~●0らふ4♪6.ヌ85|61☉08.キも5ˇホxork,`kえ^☉…お_pケ1は8.ふ5✽6あネ█7ハq^q~エお7.😐`✽22😐a★g●0もヲ")
end
function fK()
return z0("$pツ⧗sイめqrqlofシまセ.ヌゃ▒ンレつけ▤ホxcL▒ろA▒らツナヌ83ヒセ/テ▒も/…4★3…4✽6ヒセ0…4ニ6…4✽こヒセ1…5す")
end
function dD(y,dO)
z5(_ENV,"fM:e|fN:e")
for i=1,12 do
z0("$◝●xcJまセ2めaNめs02}oka▒けとョ😐4ちャ,3😐2☉ャ,03みつつ,/え2すぬョッふ^ち{w{4}^aa~",y)
end
z0("$◝ツる5め^aをヤくゃ▒█36レン.をハcu~",dO)
for i=1,32 do
z0("$◝●xcKま~ヲめaNめs02}oka▒けと█3😐4☉z0,3みへ😐6☉/~を}&~つヌゃ▒⌂.❎ひふb☉w{4}^aa~",y,i)
end
end
function fL(y,t,dP)
for p in all(fM)do
z0("$◝ユきuよvよo⌂4.よ^>みつ,オ3}(~け…♪6z4.ヤ~ゃ▒█3レ⌂}`fo`cfiiさ",p)
end
if t<40 then
local r=z3("$z/ナ0とつ,6}(~みメ^u~",t)
for x=dQ+8,dQ+v24-8,dP do
dE(x,y,r)
end
end
for p in all(fN)do
z3("$4~12よuよvよ`テさ",p)
end
end
fO=aJ("$Ao,ObaxEbv,セx749Ao,ObaxT>II+B#セx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!ト qe^q!peゅaa◜=セx749Ao,ObaxRpbセx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qq◜fbp,セx749Ao,ObaxJlsb*!jlsb#セx749Ao,ObaxDっ!qebj!シi*!ere=セx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odトd!pq^qflk,セx749Ao,ObaxMゅpp!C!ql!abifs◜ ^q!qeb!pq^qflk,セx74")
function fP(bM,x,y,c)
if (not dR) z0("$◝しセ3つu34🐱つu6🐱ろW◆")dR=true
print("\014"..bM.."\015",x,y,c)
end
function fQ(x,y)z0("$◝あマと⌂0みり█|ね✽{ce◆",x,y)end
function fR(ar,aD)
return z0("$`しセ4とへ2}(~りョ}-~}`bfi▒テ◆ら⧗`^j[vつタ~87ほ◆ラナ10みほさラ⌂22みら●◆♥さタく86ヒセ5フテ~ほ◆●◆え_☉うも2も7チmシqひ",ar,aD)
end
function dS(b,dT)
if (b.dU) return
z3("$ャ⌂キミシq~")
if b.w==4 then
for x=0,3 do z3("$4セ7と∧░u∧░cifmゃ◆をとみレとけ∧░v∧░eテな",x,b)end
z3("$4x7.よuよvテ◆",b)
else
z3("$4x7/よuよvよtよeテな",b)
end
palt()
if dT then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~13と∧░v∧░v█7けめ`Nへ}&~けテさ",x,b)
end
end
end
function dV(p,dW)
z3("$4x70よuよvりテさ",p,dW)
end
fS={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fT()
dX=aJ("$ャ♥ひ∧.91ひ⌂}/へ}0をフ∧191◆ナ∧2█391なン}4ま▒95ひ96ひ97ひ♥ャま~ま◆まさ95◆96◆97◆まなまノまx595ノ96ノ97ノ♥z4♥░.♥4▒♥░/♥4~♥░0♥4◆♥░1♥4さ♥░2♥4な♥1な♥3な♥{4♥6ひ♥7ひそャそ/ひそ░.♥6▒♥6~♥6◆♥7◆そz1そ/◆♥6さ♥6な♥6ノ♥7ノそz4そ/ノそ░4そ{.そ3ひそ4▒そ5ひそ{/そ6▒そ{0そ6~そ{1そ3◆そ4さそ5◆そ{2そ4なそ{3そ5なそ{4そ6ノ91/ひ91░.911ひ91{.91z/91z091/◆91░1911◆91{291{391z491/ノ91░4911ノ914▒915ひ916ひ917ひ92ャ914~914◆914さ915◆916◆917◆914な914ノ914x5915ノ916ノ917ノ92z4921ひ921▒921~921◆921な921ノ")
end
function fU(cx,cy,aY,aO,c,dY)
local ca,sa=cos(aO),sin(aO)
for p in all(dX)do
if (p[1]<43 or dY) local dx,dy=(p[1]-20)*aY,(p[2]-3)*aY local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aY-1),y+max(0,aY-1),c)
end
end
function fV()
return z0("$pツ⧗c^abらツつタく82ロ8も2ヒx71とへヤく❎xえ🐱63ゆ/⌂…1003とを…1002エ700…1/_2と█3…1/^7…1004テセ")
end
function dZ(t)
return z0("$p●~ラとへ5.みメ^u~ら●~ン.タ~82ロラ,39😐7せ-~}(~も2え2☉ムえ3✽5え3✽か|す★9|ょ✽/9え🐱`+ケ5♪jトケc✽け",t)
end
function fW()
return z0("$pツ⧗s.らツへ5.タ~86ほ~ツ█7.}-~ろio▒⌂け▤●~ろB▒ら●~をヌ85▤あ40⌂🐱つ,5つョ9.キろRノも5もモほ◆|72はぬほさあ/フを|74★jト~ほな⧗s/る1∧たuョけ⌂♥さみ}(~…3ム/さ}(~けほノ⧗s0ケ7すvへ3}+ケ^/`…4はケ_モ5●◆⌂.タ~ゃ▒ョる5フへ😐c♪7レ⌂.▤●なめdmエ`☉4め`^j[v|^4☉.,5つ,1|6`♪と}aW▒♥x5い^む/")
end
function ea(t)
local dt=z3("$ャとナ3.みメ^u~",t)
local eb=z3("$z/とへ.}-~メト~",dt)
local bp=z3("$z/つとへ.みナ3}-~メ^u~メト~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*eb,bp
end
function fX(t)
if (t>=515) z0("$◝ラu4🐱.と█323ヤくゃ▒つu^🐱.レつu6🐱.つuソ.メbj`mv◆",t) return
cls(0)
local dt=z3("$ャとナ3.みメ^u~",t)
local aO=z3("$z/ま~32とテ~け",dt)
local aY=z3("$z/ま~32とテ~⌂,43}(~け",dt)
local cq=z3("$z/とン3}-~メト~",dt)
local cy=z3("$░zs2レナ3⌂とみ}(~へ4と}(~け",cq)
local cx=z3("$░zs1レン2⌂とみ}(~ン2と}(~け",cq)
if dt<65 then
z0("$◝ツりフ♥さ⌂.⌂キろRノ",cx,cy,aY,aO)
local rx,ry=ea(t)
z3("$ャ⌂キミシq~⌂39.😐6モ.とりへへハmoな…3✽.",rx,ry)
else
z0("$◝ラu4🐱.と█323ヤくゃ▒つu^🐱.レつu6🐱.つuソ.メbj`mv◆",t)
end
end
function fY()
return z0("$`⧗cP⌂}XY~つu6🐱.つuソ.ろW◆▤ラu^😐_✽…2♪jbj`mv◆]ケ3せ0ケ3すえ^☉ソ.9.キろWさ")
end
function fZ(ac,cr,av,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,av)end
for i=1,#ac,2 do
if z3("$コゃなりン2}&~⌂ヌ",ga,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$コ⌂4}-~ろio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$コま~33りテ~け",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$コへ}&~ナ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gb()
if (bN) z3("$ャつつu1🐱.}ゅil^a◆")bN=nil
z0("$◝れdaひ]|ち✽コまx72に3~",_ENV)p_before=z3("$zネ⌂7ハq^q~")
z5(_ENV,"aF:0|gC:0|as:e|cj:e|next_port:1|v20:n")
ab=dm(80,lab.aZ[1].y-16)ab.gc=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$◝あ0}`A▒]😐1✽コま~モに3~😐7☉{dbひ",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zネ█7ハq^q~")
if v18 then cv()end
end
function gd()
return z0("$スmi^qcloj[d^mあネ▤⧗i▥まx73に3~ˇ웃iた^Wしx74}^B▒😐5☉_^しx75😐5♪agしx76😐5♪bbしx77に2ふ3すdし▒🐱に{/")
end
function ge()
return z0("$スdmラ∧たuョけン2み⌂70⌂ネみメfa◆ヘ`^j[vふ4★vふ4は50み∧iた^Aふ7モ")
end
function cw()
if z3("$░z^a█3ヌゃ▒と",bO)then return bO end
local ae={}
for b in all(lab.ba)do add(ae,b)end
for b in all(lab.aZ)do add(ae,b)end
z0("$◝ツ∧iた`r}^aa~",ae)
return ae
end
function gf()
for m in all({lab.aZ[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pユきuあ42りン2み⌂め`Nを4.}-~ハト▒け}(~へ😐b☉cio😐b✽",m,aN)
if br then z0("$pワuワuよuりみけ",m,aG)end
end
local l=lab.cu local bb=l.y z0("$pユき__●~ˇユきv웃iたn029|★✽3|★☉2み⌂め`Nを4.}-~ハト▒け}(~へ😐b☉う",l,bb)
if z3("$░た^Jゃセ♥x▥まセよuりよtよeに{3}^H~",l,bb)then
z0("$pワvワvよvりみけˇワsvラ",l,bb)
end
end
function gg(bf)
return z0("$スルし◆5ヘs00ツ|ね☉.⧗ckを}oka▒ろio▒⌂け}XY~▤あわに6▒",bf)
end
function gh()
return z0("$`れ`tひ⌂キ}ed~らワsu}▥p▒つ,/ヤ~82ヘs01…6☉ャタ~も2チdbひ▤웃iた_kろj▒")
end
function gi()
return z0("$f⧗^Eつヤくる0∧た^Jキる2め▥∧iた_d}^H~…3✽ホロ8も1ら⧗^Cつヌしロ8も4ヘd@웃iた^cめd@め^Cけメト~ヘ^Cラ▤あ01に6▒ら8え7☉iた^cヤく●0チdgひもム")
end
ec="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gj()
return z0("$pれork,alkb~8.キヘルし◆6|ね✽M웃ork,`kx_ofadbゃ▒ナ3.レつ▤●ひま▒むに3~ヘd@웃iた^cケ2✽Cラヒ▒.0テ▒らエ7♪●/チea…a☉1…a✽g●/")
end
function gk()
return z0("$pツあネ⌂7ハq^q~ら⧗ルまノヌゃ▒とゃ~めm[_bclゅキ85チdgひ▤あ01に6▒ˇ8え🐱`8.えお6ロ8も5…むむ▒ら⧗s/6●0チdkひロ8も/|^1は15ヌ●4▤⧗d_ろFエ🐱613え🐱a6え🐱613ヘ`N⧗`N⌂けヘ^Mあ23.め^M…🐱^メトい0a★😐_✽サユえc✽d^⧗ea}`l`ゅ^qb▒も0え7✽d^ユ7|_5✽^}`lゅprjb▒}^pp◜qいね☉d^}`lpq^qrp▒まx7ク1☉6ク1★.ヒ▒オテ▒もネも07|^bす23.ヤくホ0ˇ웃ork,`kx_ofadい^3すgホ0▤⧗`@い★★ふ♪^ろF~い4b☉pワd`ラ∧たd`⌂みメ^uい42☉i▥[qfjb|ははい6^こい^2/^s5ラめs5エ4ヲ`れdcひらあ04ま▒やろi~821チbUひか|ね✽deひュょ♪#く825ロ8も25い7お6jい04✽ゃ◆め▥∧iたbb}^H~83ュや✽djい37せ`あおュ03✽g83いb7✽`N⌂6}&~カ3^す34チokaひろn▒91xi▥,agxkbuq[mloqろpxい_2✽😐5★ふ7★ゃ▒⌂7レへ0をハcい7a★えa☉あ19ふcね{ぬも3ュ56✽^p⌂いム☉{ei|64☉`gつろq~らあ7まさ1い67✽4/チdfひも4/")
end
function gl()
z0("$◝れ`^j◜^ひ]😐1★mシひ")
if ag=="lab_dead" then
dM()return
elseif ag=="lab_clear" then
ed()
return
end
z3("$4~14めdmろio▒め`^j[v😐お7{w1◆")z0("$◝あ/∧iた^AろO~")
for h in all(lab.bn)do cp(h)end
z0("$◝あおッ3⌂5ろe◆]😐b★64█76ろN~😐7せイ.⌂.😐^♪░iた_^を}XY~█3ろr~")
for i,b in ipairs(lab.aZ)do z3("$コりをヌ}aP~",b,i)end
for i=4,5 do dS(lab.ba[i])end
z0("$◝웃iた`r9.キ}aP~")
if (not gm) local d=lab.ee z3("$4~15よuよvテ◆",d)
local bg=lab.bg
dV(bg,true)
if aK(ab,bg)then z3("$4~16よuよvテ◆",bg)end
if z3("$/x▥∧iたbb}^H~")then z3("$4~17よuよvテ◆",lab.ee)end
z3("$4~2.めd@まさ6},,~∧iた^c😐🐱^/xuよvよeテな",bg)
for cz=1,2 do local ef=lab.dj[cz]
z3("$4▒50よuり⌂ヌゃ▒⌂1レへみよvりへえ🐱6{w1さ",ef,cz)
end
z3("$ャ⌂キミシq~⌂39.😐6こ")
for b in all(as)do
z3("$4~2/よ^l⌂みョ}(~よtよeよuよvテノ",b)
end
palt()
for p in all(cj)do z0("$◝ユきuよvよ`ミpbq◆",p)end
z0("$◝れaDひ]|ち★`^j◜^😐1はaFひ")
if v18 then eg()end
end
function ed()
local bP=z3("$░z^M█7.}-~ろio▒")
cls(0)
if bP>=2 then
z3("$4▒てめ`Nン}&~をタ~ゃ▒つu3^3^レつu^3^3テ~")
if z3("$░z`N█7.}&~⌂3タ~")then z3("$zX!!OB@Y█72█32ッミoトqさ⌂む█34⌂ョ}`fo`cfiiさ")end
end
z3("$ャ⌂✽⌂05|ょ☉.}ゅ`qcfiiなへへ⌂03|ょ☉0}ゅ`qな█OBA!MOLQL@LI!-!@>J+んンョョミoトqさとン⌂😐_ち",z3("$コま~01⌂キハmifq◆",ec)[bP+1])
if (bP>=4) local x=z3("$ャ⌂6みめ^Mを4.み⌂,3}-~…^すz20メfa◆") z3("$ャ⌂キミシq~⌂39.😐6モ42█74⌂6⌂0とン0😐1せ{ppmoセえむ3zこ.とみえ`♪ク4すppmox7クc✽.",x)
z3("$4~20め`N█3.}&~|せ✽うテ~")
if (aP>=450) z3("$z17⌂ムナ5⌂おッ}ゅ`qな█cナ0⌂モッミoトqさ█@lkqトrb█3…2ねcMさ")
end
bQ=aJ("$T>IIBxDo^sfqv!pbkplo!◜olo# Te◜b!^j!F=▒ャひ9BSBxVlro!pbkplo!fp!cトb, Qeb!_i^pq!p`o^j_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ャひ9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cトa,,,▒░z429BSBxEb!fp!`ljトd#!Ifpqbk lk!o^afl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXO^afl!pq^qf`Yノさノ29Ao,ObaxQeb!i▥!fp!^!jbpp# Cトa!qeb!do^sfqv pbkplo,!T!ゅs◜pbp do^sfqv!lk`b!clrka,セき749Ao,ObaxQebk!ゅpqlゅ!mlt◜, @liib`q!_^qq◜fbp* ゅqrok!e◜b!rmpfab altk!^ka!mゅpp!C,セ~x749PFDK>IxXO^afl!pq^qf`Yノさノ2")
function cv()
v17=0
if bQ[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gn()
v17+=1
local ai,eh=z3("0|9;6|43;4|fl|2"),bQ[v18][4]==3
if z3("$コゃ◆めsヨナ3ヤくる2とキゃ▒り",eh,ai)then
v18+=1
if v18>#bQ then
run.cn.lab=true
v18=nil v10=z3("$zネナ2ハq^q~")v9=z3("$zネへ4ハq^q~")
else cv()end
end
end
function eg()
return z0("$pツホx_Nxs/6▤ツ⌂}XY~とへ|ちね1|ちね2|ち✽z1}#くゃ◆と█3…🐱6{`jさら8え6こ/ヌ83ヒ▒ょテ▒もヨえわ20えお66ヒ▒んえ0お1えお6ヨほ~あ/ほ◆あ3ら●~フタく●4ほさあ52めsヨッ}(~り⌂1}(~けナ2}&😐♪6ヒ▒✽♥さ♥|__☉&~つ};い0c✽/█3レつテ◆ほ~●い05☉うも/|b6/b#くユ.ヒな2い/^★お")
end
go=aJ("$Ao,ObaxA^jk!fq*!T>IIB# Vlr!tゅ`hba!jv!i▥#セx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#セx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObs◜pb!do^sfqv!ql ゅqrok!cfゅ, Aolkb!altk8 )3!bk◜dv,▒░4{/9BSBxT>IIB#!?^qq◜fbp ト`ljトd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ゅelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqe◜# E◜!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mlt◜!qeb!ibcq!_^v,▒ャひ9Ao,ObaxVlr!a^ゅ!`ljb!_^`h= Tfqelrq!e◜!ql!d^qe◜ p`^qq◜ba!_^qq◜fbp* vlr!pq^ka!kl!`e^k`b#セx74▒9Ao,ObaxVlr!a^jk!qeトd, Qov!qefp#セx74▒")
function ei(bj,ej)
return z0("$p●~●~レとらホxork,`k▒87らツりタ~83▤ツ⌂けり}bf~も5ヘafシld8.ヘsマ●~え4★ロ8も7…bね░zdlえ1は/…おa[i^pq|_🐱cスc[_bclゅあネ█7ハq^q~",bj,ej)
end
function ek(ai)
return z0("$f⧗afシld●.らツ86ˇホxork,`kxsマ8.キヘsマ|✽✽⌂けら😐2☉ケ3★[i^pqヤ~85ˇエcす.も5も6ロエ♪_g●.",ai)
end
function el()
return z0("$f⧗^aを}#くる1めルまな}#くホロ8も1ˇれork,alkb◆8.キヘルし▒☉|ち✽t⧗^tる0ま▒♪に2えお7dn웃^txuめdmタ~る59😐^☉^txtけ…5✽zム6けヤ~ゃノつえ5✽z37み…b☉jfa◆レめdm▤あ♪}bf▒")
end
function em(ai)
if ag=="capture" then
z0("$スdm⧗dmナみめdn9😐6はうメfa◆")
if (gp!=gq) return
if aw then
if (v19!=8) ei(7)return
bc={aw}
z0("$p웃^txu웃^txu∧^txtへ}-~けˇ웃^txv웃^txv∧^txe…5/6^>あイ.ヘaNケb✽z02みヘs02あ26")
z3("0|-1;4|music|1")
z0("$◝웃^txv⌂け}aA▒")aw=nil
z0("$◝●x^W♥xeb}abi~")aj=nil bs()
else
local f=bc[1]
f.aA-=1 z3("1|fM;0|0;4|ft|2")z0("$◝●xcKつ,ムろq~")
if (f.aA==0) z3("$ャu1リ9|☉はム🐱}ゅil^a◆")z3("$z5⌂3🐱ッメrpf`◆") bc={z4("x:236|y:56|aA:0|eS:t")} ag="choice" cA=false choice=nil
end
elseif ag=="choice" then
local a,d=z3("$zネナハq^q~"),z3("$zネッハq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$ス`elf`bツゃ▒⌂レへ",a)end
if ai and choice then
if choice==1 then run.gr[3]=true ag="normal_end"
else
en=z3("$4~21∧たu∧たvめ^Cめ^Eに{3")
cB()
end
end
end
end
function gs()
return z0("$f⧗afシld●.ほ▒ホxafシldxsマ▤ツろA▒ら⧗^aをヌゃなと█3}XY~⌂ヌしヒ▒こテ▒も7ら8えこムえ♪67ヒ▒ムえ♪`g●4クc✽dま▒/|6♪6●1▤⧗`elf`b}ds▒えわ12えお7|72✽3エ1★イ")
end
function cB(gt)
local aQ=en z5(aQ,"x:228|y:32")
aP=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zネ⌂7ハq^q~")
aF=aQ.aF aH=aQ.aH ab.x=aQ.x ab.y=aQ.y
z0("$◝●x▥ま▒イに3~")
ba[5]=nil ba[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$◝●x^W♥xeb}abi~")
local eo=ba[3] z5(eo,"y:184|h:8|w:256")z0("$◝●x_^♥x_^ナ}XY~}abi~")
at={z4("bB:0|next:60"),z4("bB:0|next:90"),z4("bB:0|next:150"),z4("bB:0|next:120")}
for i=1,4 do at[i].ax=cE(i)end
bt(at[1].ax,au[3].bu)
ep={bR[3],bR[2]}
bc={z4("x:236|y:56|aA:0|eS:t")}
eq=false cF={}bs()z0("$◝れ◜ひ]|ち★d?|ちせz6█7}bf~")
z0("$スdmラ∧たu█34み⌂ネメfa◆ろio▒ヘ`^j[vえ6★vえ6ね42え5♪")
end
function gu(i)
return z0("$fツをヌゃ◆∧たuへ2タ😐6ねv⌂44タ~ホロ8も1]ふ_♪しロし▒ヨに{/か😐1☉6に{/",i)
end
function er()
if z3("$░zbnキゃ◆∧たu⌂30タく😐^すv⌂46ヤく")then
eq=true
for es in all(ep)do z0("$◝ツ9.キ}_T~]😐a★_Oと}abi~",es)end
bs()
end
local cx,cy=z3("$░たuョけョ}-~ろio▒"),z3("$░たvョけョ}-~ろio▒")
for y=z3("$ャとをみメ^u~",cy),z3("$z01とをけメト~",cy)do
for x=z3("$ャとをみメ^u~",cx),z3("$z1/とをけメト~",cx)do
if z3("$コりみ}▥p▒フ♥さ😐4ち{うナタく",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f⧗^aをヌ82ヒ▒マテ▒ロ8も2ほ▒⧗`^j[vョ}-~ろio▒ほ~あ019…5すム5けえ1ムメト~らツりタくユ/ほ◆⧗dmエbヨ2あ1/9…2☉エ_ネ1♥さエ_✽マら●◆をタ~る1フへ5ヤ;😐4せ/へ/😐4す5フ⌂.ふ♪7/…_☉/6…_★/セめ`Cとを0}(~フけ}XY~キ●5ほなツョ}(|`5☉z1ケaす|_2✽|66✽●3えa☉3⌂3.メ^u~もニ▤●◆ケ4★♥な9😐おbzい31✽|6🐱a😐6せz3}ゅ`qcfiiなか|_2✽1●◆⌂けも7ほ▒ツ😐6は4")
end
function et()
return z0("$f⧗ルまな}#くホロ8も1ˇれork,alkbさ8.キ▤●ひま▒おに3~ヘ^F8.")
end
function cD(n)
return z0("$f⧗ork}qvmb▒ま▒わ}#くホˇ…お6し▒00}bjmqvひ|★わw{3も1ら웃orkxmbkaトdゃな9😐2ねコ⌂みクb✽5ˇホxork,doxork,mbkaトd8.キˇケ`ね8.も5クお7alkbケ_こXY~ゃノ∧orkx`W…2イ{ア▒…`はdo…`/a●.|71こえ🐱aか…1✽zi▥|✽✽レい1c★ˇ웃_bx_l웃orkx_lˇ웃i▥😐2ち/~ツ█3.}(~らク1せサ●5ケ🐱6^c●~もわ…5☉0…5✽おエ2☉…6すp웃bL😐1✽ス^F8|`4✽^O웃orkx`liib`qゃさま▒01∧たu∧たvに{1レ9ふ🐱6dwあ/いa♪azゅt^oa[cあネ█7ハq^q~",n)
end
function eu()
return z0("$f⧗dwキしら웃orkxmbkaトd😐^✽る3め^a⌂ヌゃ▒めqrqlofシ…_♪0…_ムs/6レめafシld😐♪_cfcqe[pqlovる5めルまな}#ふa✽1😐6★4😐6★|^6/`{cwひレ/|^1ニ.ケ4✽a█3えbす1め▥∧iた_d}^H~レ.え4★1ふbヨ2ふbす0め^g}bM▒83ヘゅt^oa[cあネ█7ハq^q~ロあ/い7♪6も3も4ほ▒あ7ま▒02ろi~]いa_こイら●ふ♪^●/ケわこ/ヘdw8.😐6☉|77は`elf`b8.😐4ねゅ^avふaは😐cはt^okトdエbち4/ら…4モ02らツユ0ふ500|7a13gユ0ロ|b1せgユ2]sい52✽2い52★😐2☉5😐2★m●◆]m●~ら●~ュ03せ/~フい43☉1|^おcゅ^avク7は1いょちゅ^avゃ◆9ふb★#くホ2|bcニ/カac☉z/レへも12いc2ねる09ふ1こ|^c★5いヨち15ほさy2イね|_おb`elf`bュb^♪1♥さュねせ82い`b/6エc☉ク_ね20ˇク5ねいa7☉dwい`cは|6b/b825ˇホxork,doさエ3は4/😐`☉`W😐`はf●さy22お_831|7🐱7_lあ3.ˇ웃_b|ちはi▥😐🐱7gしふ6★|6c☉34ふ6☉bュ45す…bはい14☉37…b☉abmilカ1aね4/😐b☉`liib`qュ_6こ^Oし▒01∧たu∧たvに{1▤●ひま▒03に3~ˇれz7い76イ")
end
function dJ(x,y)
return z0("$pツツョみほ~●~ナ😐2せ1웃orkxmbkaトdゃx5めcfcqe[rf[ルbレめ`Nを.}&~⌂3タ~ゃ▒⌂/レンヒ▒04とりフテさらク^ね85ヒ▒05…a☉{w1◆も5",x,y)
end
function gv(bv)
z3("${`^j◜^ひミシひ⌂4へ6⌂こ█77⌂}ゅ`qcfiiな…4マ0}ゅ`qな⌂5へ7⌂♪█76…1ム7を/⌂✽█74…1こ00を3を4|★✽ム}iトb…お_5|7🐱615ッ…♪`73█7/⌂.|せ★ふ2は♪/ョ7…2☉67ふ4♪61ナ0|★✽6|▥☉…お^5█36⌂やョ2ッ}lsシい1^☉63ナ3⌂ょン1…4ニ5ナ7ふ`☉37つ…4♪7.█30█71█3い/a☉い^`は76…4✽♪/…5/^63ン2ョ6ッ5ンクわむや…4✽♪5…5✽|_cね")
if ag=="choice" then
z3("$zVLRO!@ELF@B=へ0ナ0ッろMさ")
z0("$◝ツま▒ネま▒07}dt◆",bv)
z3("$z>-A8!PBIB@Qへ1ッ3ッろMさ")
else
z3("$z00ナ/へ6ナ5█7}ゅ`qcfiiな9…3イ5}ゅ`qなへ3…♪73…♪66}iトbふお_1ふお71…こ.DFCQ!OB@BFSBAを.ナ0ッろMさ")
local ev={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z3("$4~22と∧orkxmbkaトd}XY~テ~",ev)
z0("$◝ツま~ニま~イ}dt◆",bv)
z3("$z>-A8!PBIB@Qへ1ッ3ッろMさ")
end
z3("$z01ョ1ッ5█70ッ}ゅ`qな█C8!@LKCFOJを.ョ4ッろMさ")
end
function ew()
return z0("$`⧗ゅt^oa[`elf`b}ds▒ら😐_すt^okトd83ヒ▒1.ま▒1/⌂0ン2}`jさヒな2テ▒も3")
end
function gw(bv,bp,aN)
return z0("$p●さあ/ほなあ0ら●さ♥なタく●.ほノあわ♥さ⌂みを.}(~けほx5ツ♥さヌゃ▒⌂0レッヒ▒10♥ノ♥x5テ◆ほセ8エ4★ふ♪_/xふ🐱6/◆ヒ▒11♥セ♥ノ⌂2け♥セ}$▒へ|7c☉ぬエ3す2エ3せうも0",bv,bp,aN)
end
function cH(ex,b)
if be.bo<=aF or not aK(ex,b)then return false end
aF=min(be.bo,aF+b.ao)del(as,b)sfx(ad==3 and 59 or 16,3)return true
end
function ey()
if (not run.ez) return
local bS=0
for b in all(as)do bS+=b.ao end
while bS>25 do local b=as[1] bS-=b.ao del(as,b)end
end
function eA()
if z3("$░z^Oキる1め^C∧_bx_lヤく")then return end
local af,cI=nil,32767
for b in all(as)do
local dx,dy=b.x+b.w/2-aR.x-3,b.y+b.h/2-aR.y-3
local cJ=z3("$コへ}-~へ}Z~♥|ね☉😐6ね{うハnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aR.x-3,af.y+af.h/2-aR.y-3
local d=z3("$4~34とりテ◆へ}(~",dx,dy)local bG=min(1.6,d)
z0("$p웃^Oxu웃^Oxuとり}-~フ}(~けˇ웃^Oxv웃^Oxv♥さ…b/^",dx,d,bG,dy)cH(aR,af)
end
function eB()
return z0("$f⧗^Oキホロ8も1ほ▒⧗dOヘdOし~1∧^Oxuをけ∧^Oxv😐♪_{w{1ヒ▒12テ▒チawひヒ▒13😐6✽ケb☉コ")
end
function bw()
if (ad==5) return bO
if (ad>=3) return aS
if ad==2 then return cw()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eC()
ey()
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
local cN=aa=="x" and s.eD or s.eE
b[cM]=2*(cN and s[aa]-cN or 0)-b[cM] break
end
end
end
if (b.x<4 or b.x+b.w>bm-4) b.x=mid(4,b.x,bm-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aD) b.y=mid(0,b.y,aD-b.h)b.vy=-b.vy
local bU=false
for h in all(cK)do if aL(b,h)then bU=true break end end
for eF in all(aT or{})do if aL(b,eF)then bU=true break end end
if (bU) ci(b)del(as,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ai=z3("$z00ま~23ろi~")
if aI then
local cP=false
for s in all(bw())do if s==aI then cP=true end end
if z3("$コキレりる5めルまな}#くゃ◆😐6★4}#く",cP,ai)then aI=nil return end
z0("$pワu웃^Fxuめduけˇワv웃^Fxvめdvけ")
z0("$◝●x▥ま~ヨに3~")
elseif z3("$コゃ▒∧orkxabmilv😐1☉た^J",ai)then
for s in all(bw())do
if z3("$░たuよuよtけタ~ゃな9…3☉▥…🐱70きuヤ~ゃ▒5∧たv∧たe…5せvみ}▥p▒つ,エ♪^z6え^★…a★0きeえ7/^",s)then
z0("$ス^Fツヘduワuよuみ😐`✽vワvよvみ",s)break
end
end
end
end
function eG()
v10=stat(28,44)
ab.x=aI.x+gx ab.y=aI.y+gy ab.vx=0 ab.vy=0 ab.aM=true
end
function eH()
if (ad==5) eI()return
if eu()then return end
if (ag=="gift_intro") eJ()return
if z3("$░z^a⌂ヤ~ゃx5めルまなヌる1😐6★4😐6★/~♥xafシldキゃ~めs/6😐4✽")then
cO()
for s in all(bw())do s.eD=s.x s.eE=s.y end
end
dw()
if z3("$░zルまなヌる19😐6☉4ヌ")then
eA()
if aI then cO()end
end
end
function eK()
if (ad==5) eL()return
if aI and ad==4 then eM()else dN()end
if ag=="play" or ag=="lab" then
if not aI then eB()end
end
if ag=="gift_intro" then eN()end
if gz then ew()end
end
function eJ()
return z0("$スdfcq[ルb|はは⌂けほ▒あ7まx56ろi~ら⧗d>⌂ヌる19😐6☉3ヌ86…b✽ケa★23ヤく85ヘd>ケおbう😐^✽|^♪6ャも5もニらツゃx5ク1★2}#|6_ちク3★1.ク3✽ニク40b|bbせ|a4☉モヒ▒14テ▒もモ|7a✽え🐱74え🐱6わˇ웃ork,`kxdfcqp8.ウx😐_☉xmbkaトdあ/ヘルし◆.ヘsヲあ1.もわ")
end
function eN()
local ar=gA
if z3("$コ⌂ヌる1と█3ヌ",ar)then
z0("$◝し▒15ま▒16⌂0}`j◆")
for i=1,5 do local y=z3("$z52めdfcq[ルbッ}(~と⌂1}(~けナ2}&😐♪6",i)z3("$4▒✽とりへ}&~つヌゃ▒█3レつテ◆",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[ar-1],12)
z3("$z5█3ミシ~ン😐🐱cム😐♪`")dA(64)z3("$ャミシ▒█C8!Kbuq█74⌂わンろMさ")
if ar==3 then z0("$◝あこ2⌂✽}aG~")end
if ar==4 then z0("$◝あこ2⌂✽⌂.0⌂めdfcq[ルbを.}-~メト~}(~み}aG~")end
if z3("$コナヌゃなめdfcq[ルbン}&~をタ~",ar)then z3("$4な4めaNめs02テ◆")end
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
function eM()
camera()pal(2,133,1)pal(3,134,1)memcpy(0x6000,0x8000,0x2000)palt(0,false)
for y=0,23 do for x=0,31 do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not cF[y*32+x] then rectfill(x*4,24+y*4,x*4+3,27+y*4,5)end
end end
for s in all(aS)do
if not s.dU then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bT)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,cQ%4<2 and 7 or 6)end
end
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bh in all({as,aT})do for b in all(bh)do
sspr(bh==aT and 112 or(b.ao-1)*8,bh==aT and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bx())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.aq<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aR then pal(8,10)pal(14,9)sspr(64,96,18,12,aR.x/2-3,24+aR.y/2-1.5,9,6)pal(0)end
dI()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gC.."/"..eO.af,aj.x/2,y,7)
if eP(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gD(aQ)
return z0("$pツツレ}bjmqvひヘorkユきorkレめorkら😐6☉{ア▒しˇれork,alkbさ8.😐_✽▤ふa✽ま▒17に3~も4ˇ웃orkxalkb|せせ|7む3orkx`W|☉☉…2/^k|☉☉…2マdo|☉☉…2こf웃orkxmbkaトdゃ◆9😐2ねz2}#く●2ˇホxork,doxork,mbkaトdい.お_ク5✽😐^☉もモエ^☉alkbナ}XY~ゃさ9|b7☉😐^せ{ア▒…おado…わ1●5ク4ムさか😐7✽zcfcqe[bkqovし▒2.よ^Cレつよ^E😐♪7/よu😐🐱76.よvに{3チdBひ",aQ)
end
function gE()
return z0("$`ラつつu1🐱.}ゅil^a◆▤ラu1リ9|☉はム…6ねス_K8.▤●ひま▒2/に3~ヘ^E웃cfcqe[bkqovx^Eヘi▥れbjmqvひˇ웃_bx_l웃orkx_lレへ3ˇ웃iた_l…5✽クa✽L8.チdaひ…5☉`rし▒20に{/えc★kれdJひえb★{`t😐🐱^k…7☉|aお_1|aお^コ웃iた^W⌂}XY|b`★_|b`ちu9😐🐱bvる1よv⌂4み}ajふ5★C|b3✽えcち^Cメト…^☉d@8.|_a☉qroゅqし▒22|c7すz_lpp[olrqbし▒23}^G😐b☉`Oし▒24え2す`Oxem웃`Oxn4い_🐱7p◜8エb✽^F|せ★O웃orkx`liib`qゃさま▒01∧たu∧たvに{1いa^✽|`4✽wあ/ウ|74☉ゅt^oa[cあネ█7ハq^q|c`☉s♪😐`✽22😐a★い_5★5い_5す1し▒26ハmifq▒ほさあ/ら●さフ}$▒タくホ5ほ~ホ◆さˇホゆ0あネり|7🐱`/さ●さ⌂けも1|^7✽cfcqe[rf[ルbい^cせabmilv[p|`3✽0ケおa░zkbuq[mloq8.いヨ☉prmmiv[`il`hふaせ_lj_😐3こ^qq^`h😐5せ`れdb|☉✽Rひヒ▒27テ▒ら웃ork,`kxcfcqe[トqolい7^✽827ヒx57}dC▒も27")
end
function gF(bK)
return z0("$スcfcqe[pqlovツ]😐4すmルb8.😐3ヲpツまx57ヌゃ▒ま▒3.レま▒3/}^G▒",bK)
end
function gG(bf)
return z0("$f⧗ルまな}#くホロ8も1ヘルしx7ヘsおツレま▒30…5✽F8.ヘdwあ/キヒ▒31テ▒",bf)
end
function gH()
return z0("$pツし▒32∧`Oxu⌂/け∧`Oxv∧`Oxeけに{1▤⧗^Qと}^aa~ヒ▒33テ▒")
end
function gI()
local aB=bO local g=0.012*aH
for b in all(aT)do
b.aA-=1 local ah=false
for cL=1,4 do
eQ(b,g,0.25)
if(b.q8 or b.q9)and by(b,cR)then
z0("$◝●x^Qと}abi~]😐7★/}`f▒",b)z0("$p웃`Oxemラ∧`Oxemへみメ^u~ˇ웃`Oxaeあ2")z3("$zわをハcu~")
if z3("$░`Oxemつヌ")then eR()return end
ah=true break
elseif not b.q8 and by(ab,b)then z0("$◝れ_Fひ]|ち✽コ}`f▒😐1せ^Qと}abi~",b)ah=true break
else
if cL==4 then for s in all(aB)do
if by(b,s)then z0("$◝ツ}`f▒]😐1★^Qと}abi~",b)ah=true break end
end
end
end
if (ah) break
end
if z3("$コキゃ▒/∧░^>つタくる1∧░v😐5✽😐4ち░iた^Aヤ~",ah,b)then del(aT,b)end
end
end
function gJ()
return z0("$pツ⧗_lpp[olrqb∧`Oxn5}XY~]sツ⌂}XY~∧`Oxuみ⌂2}+…7せ0…7はv…7★0み]m●◆]m●~ほさ●~フ}dK~ら●さつ,23タく●/ˇ웃`Oxu|7こ.|62せp웃`Oxv|6_♪クbせp웃`Oxn5|✽✽ナ}&~⌂けもヲク♪^░`Oxuり♥さ}-~|^🐱^(~})クcす░`Oxvフえム3aeラ∧`Oxae⌂みメ^u…6★me^pb웃`Oxem∧`Oxn4へ}-~タく❎x|の✽3ゆ/⌂ヘ_lj_[`il`h|ちち|c_せス^qq^`h…`せ😐♪`…bは/な|7bせへ};|66す4.|67☉7.らク_♪/なヤくユクc✽|^7せャチdEひも00ら⧗i^p◜キゃ◆9|^7ヲわ.ケb✽13|aaモャ]sいb1✽zモけ😐2✽vカ1a✽う]m●x5]m●ノ]sワuョけ♥ノュは☉░たv😐aは5ュむヨ6あ/9ュてねいc_はzi^p◜し▒34♥ノ♥x5り♥セ}-~フ|ねせ{w{3も13い0cす830ˇ웃i^p◜x_?|せせいa2せf😐5ね23ヌ82.ヒ▒35テ▒も2.い★モふ♪6uい♪/^…1✽vいイせ♪]m●x7ほ▒/●x7…6☉au}(~と.😐4★vュ3♪a|__モ<カ6`✽1と/█カム✽😐4ね1おュ2おa.9クcはエ7✽クcね|73✽ュ_🐱6▥p▒█7タ~826チ_Fひも26|^わ1カ4🐱^カ^7✽3ュ_🐱6i^p◜8.も3/も3カc`✽▥め`O}^I~833エ5す33")
end
function gK()
return z0("$f웃qroゅqxbk◜dvつタくる19…♪7n♪つヤ~ホロ8も1ˇふ1♪ケ1ヲ/み▤⧗qroゅqま▒36に3😐^☉^Qま▒37ク3★u⌂4み😐4★vへけに{1}^aa~ヒ▒4.テ▒")
end
function eR()
return z0("$f⧗ルまな}#くホロ8も1ヘルし▒4/|ち✽F8.ヘi^p◜|ね☉^Qれbjmqvひˇ웃`Oxemあ…♪6_i^pq[`^j[uラ∧`Oxu⌂2けン2み⌂70⌂ネみメfax|74✽ふa★vふa★v⌂0ふa★.み∧iた^Aケむ2")
end
function gL()
return z0("$スルし▒40ヘ_i^pq[ルbラヘaN웃`Oxu⌂0}+x…c✽s02あ26ヒ▒41テ▒▤웃`Oxvえお6うン.}aA~")
end
function eI()
return z0("$fれbrひホロ8も1ヘcfcqe[rf[ルb😐こ/⌂けほ▒⧗^Fゃ◆ナ2ま▒42ろi~]sあ7█7😐♪`04へ4😐1すマ⌂…4☉m●さ]m●◆]m●~ら⧗ルまx7ヌ●5ら●~●3チdBひもニロ8もヨえ4すイ3え6✽0え6✽03▤ラつつu1🐱.}ゅil^axいム✽jっfcp[ゅ^av8.ヘmloqo^fq😐6♪ork8.チcmひも03ロ8も0|6c✽cfcqe[pqlov83.ら●~826い5cはmい5aねmい5_ねふ6すmルb9|ちねp}$▒ヤ~82ク6ヲま▒44いリ612ˇ웃ork,`kxcfcqe[ゅp`rb8.キも13…5ムトqol…4せエ^/c22ら웃orkxmbkaトdナ😐b☉.ˇれork,doさケ5せpえ3ね8.か…bすalkbなえ🐱czルし▒43ヒ▒27テ▒も22い4bはpqloい`お^s♪あネナ2ハq^q~も25も26ロ8も3.カ3bね/|`4✽3い`^✽dm⧗dmナみめ_i^pq[`^j[u9…♪aうメfカ5^★`^j[v|★★ふ7マv9…2♪ふ`すf|66✽クb♪{サゃ◆ふお_ケ`♪|a7✽4チdIひも34ロ8も36い✽ね0…c✽4い✽✽_i^pqy22b☉|ね☉カa🐱_`⧗cJつろq😐2★Kつ,ム😐5✽fふ3ム4.ヤくし4いc^ね4▤8カ6🐱6dC▒も44ロ8も46ら●さ850チbOひロ8も50い5a✽N⧗`Ny2c3ち3웃iた^Wを}XY~ˇ웃3xbA웃3xuˇ웃i▥,`rxbB|す★vチdcひˇ웃qroゅqxu…♪^u⌂.エb☉…1☉vふ2せ⌂4みチ`Lxカ_`☉5ラめs5⌂みメ^u~ˇワd`ラ∧たd`…6ヲf●◆863チbUひか|ね✽dexカc_は3}#く867ロ8も67ら●~870チdLひも7|a🐱aci^peラ9😐1ね|_2ヨqroゅqxn♪え2ねn♪|_bニy475せ/と875チdHひも7y4/_は|`お7リロ8もリチdG|b`ヨ♪2…^✽2チdF…^マ6…^✽ュこ✽prmmiv[`il`h😐こ/y3b5こ😐aち02カbb✽こ3ケこ2ャほノれokaひろn▒91xi▥,agxkbuq[mloqろp~ˇ웃4xsvラ,カの✽…4☉あ19😐おaみもこ3▤⧗^p⌂y36♪6}ei~チb>ひ▤⧗`gュbお_")
end
function gM()return{z3("$4~24∧iた^Aョみに{0"),z4("x:8|y:0|w:176|h:8")}end
function gN(dx,dy)
return z0("$oツナ}-~へ}Z~り😐6ニ{うハnoqえ_☉(~",dx,dy)
end
function gO()
return z0("$f⧗^Eつヤくる0∧た^Jキる2め▥∧iた_d}^H~…3は1め^Cつタくホロラも1ほ▒8…2☉3.∧qroゅqxbk◜dvみメト~らツふaす5ふa☉5ˇ8えaち😐む.とけヘ^Cク`✽コみヒ▒45テ▒ロツ")
end
gP=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gQ(x,y)
local a=z3("$░z`N⌂🐱}-~とりけ█7😐7✽{う",x,y)
x=cR.x+14+x+sin(a)*0.5 y=cR.y+12+y+cos(a)*0.5
if z3("$コめdmみつ⌂.みタ~る39…`ヲヲ6ヤ~る5りめ`^j[vケおa4ケこ3…bモヲ2ヤ~",x,y)then return end
gR=z4("!x:$1|y:$2",x,y)dz()
end
function gS()
return z0("$s웃qroゅqxu]|はせv]m●~]mツヒ▒46とりテ◆ほ◆ラほさあ0ら●◆♥さタく●えc✽7と█3けフ█3}(~😐2☉0とッ…4/_{w1さほ◆●◆⌂けも5ら|`5★ci^peつヤ~●2ヒ▒5.|``♪g●2")
end
function gT()
return z0("$`あ/∧iた^AろO~ほ~웃iた_kほ◆あ/ら●◆り}$▒タく86ほ▒ホ~◆▤ツ}`m▒ほ◆●◆⌂けも1ヒ▒5/テ▒▤あ64█76ろN~▤あイ.⌂.😐2★░iた_^を}XY~█3ろr~ほな웃iた^Wほノ|_^☉4♥な|_^ねわほさホなノら●さいち✽Wエ2す{#く●7▤●さ⌂キ}aP~もマほノ●ノ|c🐱aモほx5あ2ほセあ3ら●x5♥セ|6c☉5▤ホxi▥,_^x5}aP▒ほx5●x5ケ3は01いリル9.|6cすS~ほx7あ/ほ▒.あ0ら●x7と.ク1✽13ほ▒/ホxi▥,agx7ヒ▒50∧こxu♥x7⌂ヌゃ▒⌂1レへみ∧こxv♥x7へえ♪6{w1さほx78ふa★うも1.")
end
function gU()
return z0("$`れmシひヘjっfcp[ゅ^av8😐3✽mloqo^fq😐6★`ラ}a>▒▤ラu31🐱つuリ.をおメbj`mv◆]s웃`Oxu|☉✽v]s⧗dm]s⧗`^j[v]m●さ]m●◆]m●~]mツ▤⧗`Oま▒51に3~▤●ひま▒52😐1★4▒53テ▒ほなあ/ほノあ4.ら●な♥ノタくユ2ほx5●なつ,4/6}(~ほセ●なン.}-~ハnoq▒へ4}(~▤●x5}`lp▒♥セ}(~♥x5ハト😐4は{dN~ほな●な⌂けも/6]s웃qroゅqxu|はすv]mツ.]m●x7▤⧗qroゅqま▒54い✽★{dPひい7b✽c32つu4.ミlhbい0`☉5い0`✽…^ね…5★スdOし▒56に{/チawエこ0`エこマエムすれmシqひˇ|c6せ●x7😐♪`vツク🐱62カ4c✽4.カ56すカ5お_pツ/ラほ▒0あ1らツ/と0いcb✽3.▤ツ/へ}&~⌂0い`お^😐_☉-~ろio▒…1は{`^j◜^い57✽Qい/6☉6🐱.ふお6.uソ.え1☉う|`おb0|`わ4コ/カソa22ˇ웃`Oxuツ|は✽v●い^b★m●◆ˇュ3_★●さ")
end
function gV(s)
return z0("$ス_Sツレ⌂ヘe^ツゃx5⌂ネ⌂70と}(~みへ}-~ふ1☉.らツ83チ`^j◜^ひも4▤⧗dmろio▒め`^j[v😐お7えお70ヒセ6テ▒ほ~ラほ◆あ1ら●~フタく●2▤ラu3c32つu6.りつuお|_^☉うミlhb~ヒ▒6.めe^♥|a4☉&~⌂ネ}(~め_Sふ3は…a★-~|`3☉え3マzム6ふ6♪w1さほ~●~⌂けも7|`cち|_3★p●さ웃iた^Wを}XY~ヒx7/|`b✽░{u|_^モ░{v😐7ね░{t😐1ムe|_こ13ほな웃iた`rヒ▒6ク5せ3ク5/63ク5ム3ク5ム3ク5ヨ`ラuリ.つu31🐱をおメbj`mv◆▤⧗^p9.█34}dW😐5★Q⌂ム⌂ム😐`★4▒60カ4b✽エ5ち`|☉✽リエ^ち😐cは21…6マ4x51ケbねカ^2☉`いa6せ`し▒61い26★qroゅqxu⌂ュ53✽い36ニqroゅqい3aリ◆カ62ム4い3_ニf⧗ルま▒40}#くゃ◆9😐^せ4😐^マ3}#くホ2ら웃`Oxaeつヤ~ホ|ac✽2い☉✽g😐2★3|c1★`Oxu⌂6|bc/``Oxvへ.…3モz42ュ45ニg|7`✽z^Oホ5ヒ▒64クa★^Oxuンク`/`^Oxvをク_イ/ュbおcz/ふ6こw1なも15い54ね4ヌ82/ほノ웃iた_dヒ▒65∧4xu∧4xvテ◆も2カ32♪カ3♪`カ`こ0カ^000p●x5れaCひほセホxdMx5ら●x5まノ.|^`☉7ほセあ0∧たqゅ^ay3ねせ1y32a☉0い2^すも27らワd`█ケ2✽る3め`Nナふ♪a:~831ほx7⧗_Sヒ▒66♥セ⌂4え♪7y366✽😐7せy3▥ねy3^7すe^∧たu♥x7いc3♪_xv😐5せzイ|ちせ░zs01め^Eつタいb`✽6も31チmシqひら⧗i^p◜し/ほ▒.😐2★|aaねf웃♪x_?ナ3ヤい02034.▤8|a5☉♪|a5ニ♪|a5は…cね░♪xauy34お7y4c7すふ7ニ░♪xavえこa|``イコ⌂.y626☉6}iトbなも4.も4/y2^2ムサし2▤8y2ヲ☉/|72★z_i^pq[ルbョろI◆も42",s)
end
function gW()
return z0("$f⧗ルまな}#くホロ8も1チ`^j◜^ひチaFひヒ▒67∧`Oxemまさ6},,~∧`Oxn4|ち✽{w1~ら8…`✽ャヤ~87ヒ▒7.を⌂わケお7{(ふ`は-~ろio▒})😐`✽me^pbへヌゃ▒█7レョテ◆も7ら⧗^F●0ヒ▒7/ま▒70∧qroゅqxbk◜dv|_c✽|a^すz3.|a5ちg●0")
end
function eL()
return z0("$`しx55テ▒ら⧗ルまx7ヌ83チaJひロ8も3…4すイ3…6✽こヒ▒71ふb✽`あ42ッ0█30へ2}dUさヒ▒72…`✽o8もこ▤⧗^Fゃ◆⌂ネ∧iた^A}-~}dS▒チdTひら⧗cfcqe[pqlov●4▤ホxcfcqe[mルbp|すせ}dV▒もイら⧗dw●7チbtひもマ")
end
function gX(p,x,y,w)
return z0("$`ラuリ.つu`|☉✽リ.メbj`mv◆▤8😐cは21…6/a3c32つu`.ミlhb~ヒ▒73とン2ヌゃ▒█74❎ひ😐a✽😐2☉…4ち10…4☉.りフ♥さテノ|6♪cクbす{mシqひ|``♪|ca☉|``ち",p,x,y,w)
end
function gY(ar)
return z0("$`ツ⌂}XY~とへ|ちね1|ち✽{`j◆]え4✽2😐6✽z2ョ2を0}dUさヒな2テ▒",ar)
end
function gZ(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.ao-1)*8,sy,b.w,b.h,ha+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
by=aL eQ=ck
hb=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eS)
return z0("$`⧗_`ま▒74よuよtへ}-~けよvよe😐`こ/~に{2}^aa~▤ツ}`f▒",b,eS)
end
function eT(c)
return z0("$`しx51テ▒らツめ^tヌ●/ほ~あ/ほ◆あ1ら●~フタく87ほさユきuよtへ}-~けよ^n⌂/りへ}(…🐱7|す✽ぬヒ▒75♥さよvり|ね☉^n█3め`Nを}&ふ6モテなほ~●~⌂けも2ヒ▒769|_5/`{cio▒⌂ケ4✽0きvよe…c/_6…bせ^nつタ|73✽2も/|b7✽7|``★2}&い/b☉:~ゃ▒█74レ⌂ム|_2057|_10a4|_1/a3チmシqひ",c)
end
function hc()
z3("$z0⌂11⌂ミシ◆を⌂12😐4ち.⌂ウ😐6✽q~ナ6つ|やせ10へ2メ^mノ…`✽.")
z0("$◝あ2.⌂30ろN~]😐^★010█75ろN~")
if ad==4 then cG()end
for h in all(bT)do cp(h)end
for b in all(aS)do z0("$◝ツよn13}aP~",b)end
if ad==3 then cG()end
z3("$ャ⌂キミシq~")
if aj then z3("$4~25∧^gxu∧^gxv∧^gxt∧^gxeテな")end
z3("$zニ9.キミシq~")
for b in all(as)do z3("$4~2/よ^l⌂みョ}(~よtよeよuよvテノ",b)end
for b in all(aT)do
z3("$4~26よtよeよuよvテな",b)
if z3("$0き_?ョ}&~ナタ~",b)then z3("$4~27よuよvテ◆",b)end
end
palt()
for f in all(bc)do
if f.aA>0 then
if z3("$░zルま▒☉ヌゃ~♥x^tキ")then z0("$◝ユきv⌂4.よ^>みョろI◆",f)
else z0("$◝あ7を⌂0よ^>みを}-~ろio▒メト~けよu⌂4みよv😐♪`{ce◆",f)end
else z3("$4~3.よuよvテ◆",f)end
end
for p in all(cj)do z0("$◝ユきuよv♥xe_よ^>}XY~ミpbq◆",p)end
for c in all(bx())do eT(c)end
if z3("$░たd`つヌる3め`Nナ}&~へタ~")then dG()end
end
function hd()
if (not bN) z0("$◝し~/6つつuソ.9.キろWさ")bN=true
if aP!=true then z0("$◝し~マつu1リつuム🐱ろW◆")end
end
eO={af=150}
function cC(eU)
srand(eU or 31415)
z5(_ENV,"ag:splay|ad:3|cQ:0|aH:1|aF:0|gC:0|as:e|aT:e|bc:e|cj:e")
ab=z3("$z02ンけ⌂24⌂4み}aj~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
at={z4("bB:0|next:60"),z4("bB:0|next:90")}
for i=1,2 do at[i].ax=cE(i)end
aZ=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hr:t;x:216|y:0|w:40|h:4|hr:t;x:4|y:0|w:20|h:4|hr:t")
au=aE("x:112|y:0|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bG:1|hr:t|q35:t;x:112|y:122|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bG:1|q35:t;x:80|y:168|w:32|h:4|aq:-1|aa:sy|lo:0|hi:168|bG:1|wait:60|hold:60|bu:0|q35:t")
bR=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
ba=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dU:t;x:140|y:168|w:112|h:20|dU:t")
bs()
eV=z4("x:168|y:164|w:48|h:4")
bT={eV,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$◝ツま~おに3~]😐7✽{eaひ",_ENV)
if not aP then z3("$ャつッメrpf`◆")end
if aP!=true then cD(3)end
bt(at[1].ax,0)
he=aZ[3] z3("0|3;0|4;4|ei|2")aP=nil
end
function bt(c,bu)
return z0("$p●◆●~ン.けナ34}&~ˇユき^n●◆へネタ~ゃ▒⌂る1つ⌂みほさえ2ヨ/◆え2☉234フえ4☉0きuユきilよefよilみ♥さ}(~ケ7☉-~け",c,bu)
end
function cE(i)
return z0("$f⧗^aナヌゃ◆とをヤくホロツ}dr▒か😐♪7z/え7す/ま~🐱レま~むに{/",i)
end
function bs()
aS={}
for bh in all({aZ,au,bR,ba})do
for b in all(bh)do add(aS,b)end
end
end
function hf()
local cS,cT,eW,cU,cV=au[1].x,au[1].aq,ab.x,false,false
for m in all(au)do
m.bb=m.y
if z3("$0きt^fqレつつヤ~",m)then z0("$pユきt^fq|☉☉⌂みˇユき_rユき_rレつ⌂けナ34}&~",m)
else
local aG,bX=m[m.aa],m.aq
local br=z3("$░たeeとヌる1ま~37とテ~",m)
z0("$◝ツよ_D9.キろc◆",m)
local bq,aU=m[m.aa]-aG,false
if br then
if (m.aa=="x") cV=true
ab[m.aa]+=bq
if z3("$░z^E⌂ヌゃ◆∧たvナタ~")then aU=true bX=1 end
for s in all(aS)do if z3("$コり}#くゃ◆♥x▥と}^I~",s,m)then aU=true break end end
if (aU) ab[m.aa]-=bq
elseif aL(ab,m)then aU=true end
if aU then
if (m.aa=="x") cU=true
m[m.aa]=aG m.aq=bX
elseif br then
ab.vy=0
end
if z3("$コキゃ◆∧░^nフ}#く",aU,m,bX)then z0("$pユきt^fqユきeliaレつ",m)end
if not aU then z0("$pユき_rユき_rレつ⌂けナ34}&~",m)end
end
end
if cU then
au[1].x=cS au[2].x=cS
au[1].aq=cT au[2].aq=cT
if (cV) ab.x=eW
end
end
function eX()
return z0("$f⧗s5つヤ~る4め^aへヌゃ~めdjキホロあ/😐🐱6も1ヘ^Eラめ^Eみヘs5あ1.ˇワ^Jふおa`あ/6に6▒ほ~⧗^Qレ}bjmqvひほ◆あ/ら●◆り}$▒タく●2ほ▒ホ~◆ˇユきn78.エb☉p●◆●◆⌂けも7ロ…2★")
end
function hg(aB,bz)
if (aI) eG()return
local eY,bJ=ab.aM,ab.x
dn(aH)
local dt=1/4  local bA=z3("$コゃ▒つ,むレつ",bz)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuつ}#く")then z0("$pワuワu∧たsuと}(~け",dt)
for b in all(aB)do
if by(ab,b)then
if z3("$コ∧たtけ∧░uタく",ox,b)then z0("$pワuユきu∧たtみˇワsuラ",b)
elseif z3("$コ∧░u∧░tけヤく",ox,b)then z0("$pワuユきuよtけˇワsuラ",b)end
if (not bz) ab.vx=0
end
end
end
z0("$◝●x▥つ,14め^E}(~と}`i◆",dt)
z0("$pワsvラョみ∧たsvョメfa◆ˇワ^Jあ/キ")local cW=false
if (bz) ab.hh=nil
for b in all(aB)do
if z3("$░たuよuよtけタ~ゃな9…3☉▥…🐱70きuヤ~",b)then
eZ(ab,b,oy,bA)
if z3("$コゃ▒∧た^Jゃ~りキ",bz,cW)then z0("$pワeeユきn13ゃ▒とレ9.",b)cW=true end
end
end
end
dq(bJ,eY)
end
function hj()
return z0("$`⧗^P9.キ}ed~ヘdmラ∧たuョけン2み⌂ネメfa◆ろio▒ヘ`^j[vふお^vふわ642ふこ/`⧗_Qろj▒")
end
function hk(bf)
return z0("$f⧗ルまな}#くホロ8も1ヘsわツチclひ▤あわに6▒",bf)
end
function fa(c)
return z0("$p●~あ/ま~.0よuよtへ}-~けよvよeけン😐`せn11レよ^nに{2ろp~らユきs◜qf`シ[cfゅしˇ웃░u8ク7す░░tみ|63♪ˇ웃░v8|6aモ…2✽`●~ま~オに3~も♪らユき^^ま~やヌ●.|63こクc♪+ク7ヨい0わ00😐4ち+ク`✽p웃░n7⧗^Eつタ~▤⧗^pり}abiエb☉^jツ|a🐱_3|a🐱6`⧗^Qり}^aa~",c)
end
function cX(c,fb)
if (aw==c) return
for s in all(at)do
if s.ax==c then
z5(s,"ax:n|bB:300")
if z3("$░z^aをヌゃ◆めルまなヌ")then z0("$ス^C웃_bx_lめ^C█3けメト~")
elseif fb then
for b in all(aT)do
if (b.am==c) z0("$◝●x^Qと}abi~]😐7★/ま~わに3😐7は^pと}^aa😐7せ{bvひ",b)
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
function hl(an,bd)
if (not bd and run.ez) eC()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aS or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cY=bd and bx()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bB=(b.bB or 0)+1
for i=1,4  do
local ah,cZ=false,false
if not bi or not b.hm then
ck(b,g,dt)
if bi then ah=z9(b,aB,nil,true)end
end
if bi and(b.y+b.h>=lab.aD or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ah=true end
if bd and aw and aK(b,aw)then
bW(b)z8(17)del(an,b)break
end
if not ah and aK(ab,b)then
if bd then bI()ah=true
elseif aF<be.bo then
aF=min(be.bo,aF+b.ao)ah=true cZ=true z8(16)
end
end
if bd then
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
elseif bd then bW(b)z8(17)end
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
if z3("$コま~03ヌゃ◆り⌂ヌ",aa,i)then bt(c,au[3].bu)
else
z0("$pホき0ホき0よ^nよ_Dレつ,23}(~け",c,aa)
if z3("$1き0よilタ~",c,aa)then c[aa]=c.lo c.aq=1 end
if z3("$1き0よefヤ~",c,aa)then z0("$pホき0ユきefˇユき^nラ⌂み",c,aa)end
end
else
s.bB-=1
if s.bB<=0 then
z0("$pユき^u●~}`B▒ˇユきkbuq⧗`Nン.け",s,i)
if i==1 then bt(s.ax,au[3].bu)end
end
end
c=s.ax
if c then
for fc in all(aS)do
if aL(c,fc)then z0("$◝ツ}`U▒]😐1✽zヨに6▒",c)break end
end
if z3("$0き^uゃ◆め`Nよkbuqヤく",s)then fa(c)z0("$pユきkbuq⧗`Nン.け",s)end
end
end
if z3("$░z^aをヌゃ◆め`Nを🐱ヌ")then
aw=z3("$4~3/め`Nを.けに{0")
z0("$◝あ3ン}bf~")
end
if aw then
fd()
for s in all(at)do
if z3("$0き^uゃ◆♥x^tよ^u}^H~",s)then cX(s.ax)end
end
end
for c in all(bx())do if z3("$コ♥x^t}#くゃ◆と♥x▥}^H~",c)then bI()end end
end
function ho(tx,ty)
return z0("$p●◆ツ∧^txuみほさあ/フフ}(~ハnoq▒メ^u~ほなあ/,0♥さメト~ほノしセケ6✽/◆♥さ}-~♥なケお7う∧^txv∧^txt∧^txeに{3ほx5⧗^rを}XY~ほセしセ∧5xu∧5xvッ,0み∧5xt∧5xe⌂2,2けケ^す7웃^txuふ3せt…4☉:~ゃな|`4✽░^t…🐱7░5xuヤ~ら●ノめ^Pに7~る4♥x7キゃ◆♥ノ♥セ}^I~●/ˇ웃^txn148.…a✽ロあ/|ね☉g…6せu웃4xuえ5は…_せo●◆}▥p▒⌂,1タ~",tx,ty)
end
function fd()
return z0("$f웃^tx^n⌂ヌゃ▒へょレへ6█30}el~ホˇえ^✽ラ9ふ4✽{ぬも1ら⧗`N∧^txkbuqヤく86ほ▒れokaひろn▒▤ツま~ょ∧^txu∧^txtけナけ∧^txv∧^txeへ}-~けに{1ろp~|^5✽kbuq|7♪6z1.けも6")
end
function eP(b)
return z0("$oワuョけよuみよtへ}-~み}▥p▒へ4タ~ゃ▒0∧たvふaちvふaせeふa01",b)
end
function fe()
return z0("$f⧗ルまな}#くホロ8も1ら⧗^g}bM▒ゃ▒∧た^Jゃ◆め^Cつヤ~ゃx5め^aをヌ❎ひ…c✽Eつタ~●2ヘd@웃bLx^cめd@ケ_✽{うメト~ヘ^Cラ▤あ01に6▒ら8え7☉bLx^cヤく●|`^☉|7♪`●/チbiひもムチbqひもヲもモ")
end
function hp()
if ag=="fourth_end" then
aP+=1
if aP>=30 then z0("$◝し~00♥xorkめ^Cめ^Eに{2}dA▒")end
return
end
local ai=z3("0|9;6|78;4|fl|2")
if z3("$░zルまx7ヌゃ▒と",ai)then if ad>=4 then cB(true)else cC()end return end
if z3("$zマま~04ろi~")then
if ad==3 then el()elseif ag=="play" then et()end
return
end
if ek(ai)then return end
if z3("$░zルま▒☉ヌる19😐^★ヲヌ")then em(ai)return end
if (ag!="play") return
if cQ==30000 then
cQ=15000
for s in all(at)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|★★⌂3🐱.み")end
end
z0("$ス`N⧗`N⌂けヘs5ラめs5⌂みメ^u~ˇワd`ラ∧たd`…6ム")
if z3("$z04ま~05ろi~")then eX()end
z0("$◝れecひ]|ちせgひ")
if ad==4 then er()end
z0("$◝れekひ]|ち✽/x^p⌂キ}ei~…🐱`Q9.😐bち")
if ai then fe()end
if (ag!="play") return
for b in all(bc)do z0("$pユき^>ラよ^>⌂みメ^u~",b)if z3("$0き^>つタくゃ~よbPキ",b)then del(bc,b)end end
z0("$◝●x`gつ,✽ろq~")
end
function hq()
return z0("$`し~んテ▒ら⧗ルまx7ヌ83チaJひロ8も3…4すお6…6✽6ロ8も6😐cすこ2😐c✽ムチdpふ6✽ム▤⧗dmめ`^j[v}`^j◜^~チe`ひほ~⧗^qほ◆あ/ら●◆り}$▒タくユ5ほ▒ホ~◆ほさユき^uら●さキゃ◆よ_?を.ふ1☉0ヒ~☉とめ^q⌂}XY~ヌゃ▒へ.レへネテ~も03ら●さゃなよkbuqめ`Nみ⌂3ク7☉3ヒ~♪∧{u∧{vテ◆も03ほ◆●◆⌂けもイい55✽gゃノめ^a█い6お6る0め^g}bM▒ホ3ほな⧗d@まさ6},,~∧bLx^c},,~ほノ8ケ5モ/x7∧^gxv∧^gxeけをけいb🐱_zイけメ^u~る1ふ♪6z5み▤●な∧^gxu∧^gxtへ}-~け♥な}$▒へ}(~み♥ノッミoトqさいソ6|_`こいヲこ2ヒ~こクa✽/ノい61★12も13▤8カ▥☉.チaFひカb1☉")
end
function _update()eH()end
function _draw()eK()end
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
function eZ(p,b,oy,bA)
if p.vy>=0 and not b.hr and oy+p.h<=max(b.y,b.bb or b.y)+bA and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.aM=p.aM or aH==1
elseif p.vy<=0 and oy>=min(b.y,b.bb or b.y)+b.h-bA and p.y<=b.y+b.h then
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
