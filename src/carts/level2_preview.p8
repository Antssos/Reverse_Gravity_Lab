pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aV in all(z3("$クぬ5▒み~26⌂オネmifq◆",ac))do
local p=z3("$クみ~03⌂オネmifq◆",aV)local op=p[1]
if op=="j" then z0("$pり/~テひ}XY~}qlkrj▒⌂く",p)
elseif op=="p" then p[2]=z3("$クひ}XY~み~ハネmifq~",p)
elseif op=="s" then p[2]=z3("$クひ}XY~み~ハネmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pり/◆テを}XY~}qlkrj▒⌂く",p)end end
add(ak,p)
end
bZ[ac]=ak
end
local al={...}local i=1 local bB={}local n=0
while i<=#ak do
local p=ak[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],al)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bB[n]=z2(p[2],al)i+=1
elseif z3("$クみ~おナる19😐カ62ナ",op)then
local af=p[2] local ao=bB[n]
if op=="s" then ao=z2(p[3],al)end
if (op=="p") bB[n]=nil n-=1
if z3("$ク⌂}XY~⌂ナ",af)then al[af[2]]=ao
else
local am=z3("$クよひ}XY|ム★3や3フ…れ4",al,af,_ENV)
if not am then am=_ENV for aW in all(z3("$クひ}XY~み~27⌂オネmifq◆",af))do am=am[aW] end end
am[af[1]==3 and(z3("$クよを}XY~|ム✽3や3フ…れ4",al,af,_ENV))or af[3]]=ao
end
i+=1
elseif op=="r" then return z2(p[2],al)
else z2(p[2],al)i+=1 end
end
end
da={"$░た^Jゃ~◜eeオゃな◜uゆuゆtくソ~…3♪▥…🐱70かuモ~ゃ~/め^E⌂};;いc☉4~31とツ~て,/ウお7z/い`さ.⌂ほふ4セ2ふ4ヲ","$ね0c67c|れま0c176ワ😐4ま`cハcしハね6c5😐`☉5cハcろれ7ね2c_😐6☉2c☉c✽🐱7ね/ね😐6☉/c☉c★🐱7ねc7ハね2c17ねね3cハcちれ7`ね717ねつ77い2✽`.4^`🐱7^ね737bc`7ねね☉7.0^400^7🐱77ね757`cb7ねac☉6れ^`わ^6🐱76c772^77^ね7☉ね_c☉6🐱^cおお^6🐱74c675^677ね7ハね^c☉カ/^c00わ^カ☉3c57^^575c473^47ね7c☉4🐱^^お7^お^4🐱72c57_^575c375^37ね6c☉5…4さカ☉1c57`^475c277^37ね5c☉4🐱▥お7_お^4🐱71c47a^474c377^37ね4c☉4🐱^`お7`お^4🐱70…4さ^^2…4/_1^13/^む0…bこ3🐱^aお7aお^3…bヲ|6お^3🐱▥02さ…bさa|`bま3う/^☉4.う/^✽/う/^こふ`✽^ノ★ふ`☉う44✽☉/^174…^ま70^☉…^さ7^577c07む17/^☉★チ17/^ね3いわ11c673^777c07む★27★☉いわワ037^む71い4☉c757_c/い2☉07チ☉/c.ウ6ヲ2ね747_cむ17む07む1703ね5…`ル3ね727_c★チつ03ハむ27つ/い🐱_うおち4ね707`c★つむ★03ハむハ/cむね^う56ル5ね7☉ね/c034cチ0cむう`6ア7ca7ね1cチ6cむ★ね7エ/`ル_c77y2ア✽エ46セy226ち😐b/`1エcれ1ねね4cおム|ろ♪♪ね5y126ルねね4c🐱チ04.|ろつね6y1^れ11cムbcムね0cチわ.|ろまこチy1_お6y1c`ち1cア2cノ2cア5cノ5cむ.4ムわ|ろへれ.4むね7y24れ1ア/cへ16/cア6cへ164cチ04れ|ろちアチね^y2`🐱c7c.4.お6しカロ.お47c😐おb3cチ/|a🐱cわチね_y30^つ_c.お6お✽.ノcア|へ★ア1cチ.|a4つわムふ6✽y36^✽_cセノセ3cムア/cセノセ/cアム.う7わ7`y3b4☉ac204c.42c202c.4ねねね3y4おさつ00bc00ねねねay43お_|れ★3y46🐱_|れ★6y4^bさy4`2ちy4a6セyカれ02エ6れ3|ろ46♪/う1`ヲ|ろ46/y1アル|ろ46こチ/y13^ヲ|ろ46れ.4む/y17^ル|ろ46アチ/y1``チ|ろ46チ/y2.4ヲ|ろ46チy1✽61y2✽5_お/c🐱|c`56む04🐱エ626お3.4エ645`y2★✽y2✽5404れ.4チy37ノわ3y37ム`チy1ち62y6アねy6アねy6アねy6アねy6アねy6アねy6アねy6アねy1ち/`ねねねね7c4|ち☉ねねね6😐わ1☉2^☉😐4へ^cワし1😐4へ`cし1ウ🐱^ねねね_cし1😐^メふ4✽ふ^セ^い2ハ7😐^さ😐b★`c47ねねね2キ2さキ6★^c77ね3c131つc3ふ2チ7c_7ね0c63🐱ね2…2つ…6★6c27/^37ね/c33ハチサ4セサ^★5c173^17ねつ2337チね0キ`ハ5c174^07.4ね23ハ/^07チアbいわ1い4★4c075^17ね13ハ1^ハ13b|7わ1|74★いわ5ウ2/a174^17|76★13aいわ5い4★3|cb☉/c133|76/_|7`★3c271^27ね/c23172|7^ハ|7bち_7ね2c^…`/aい🐱`77ね6c43c|7れ_う`4ち57ね_c13ね.ウ003^c07ねねね/いれcエb2♪う0わ`y10bア|れノ3cむつチy13わ.03★😐4♪2c/^3c/^3い🐱cac/^4c★.い🐱cy64わ6😐6/6い^ちy3♪ヲy614/^いbまy5a6メy^52/6|``ちy57わ^.4.y5_れ_.4|c`ちy53わ4y4b^✽😐^アいbへy4^4/6😐6メサ6つy44れ5😐^/6う522^yabbアy3^6♪y^cわ2…2へ|b4おね7ya2わカ/う66へね7y`b4ル/う4bまね7エアわね7y`0bヲ|76こ|b.わ|れ♪6c","$ッ⌂オマケq~⌂39.😐6セクよフ♥そ♥な♥ヌフ♥x5ネpmoスいお6.","$クよフ♥そ♥そ♥なネmoヌマケqの","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/を🐱ミrpf`~","cinematic","$qrqlofケ8kxsセ8q","level5","level3","level4","aF:0|aH:1","$z5て◝ミrpf`◆","level2","ad:1|aH:1","$^p8bx`g8bx^Cあd@あs68cxm[_bclゅ8cxs♪8c","$u86{v86ztヤ{eヤ6","$`Nあkbuq[mloq●xdnあ`^j[vあs018c","!x:$1|y:$2","$ヨ8pmi^vxsお8kxafケld8kxs.あaN82{s02●ろxcL8bxcK8bxc^ab8.","$qrqlofケ8pトqolxsア●xsセ8c","$ッを🐱◝ミrpf`◆","$#u8%/xv8%░t8%1xe8%{su8%3xsvあ^l8%4","$クよ█+/とくフ})😐7★0😐7☉2|★☉3}ゅ`qcfiiな","gift_intro","v13","title","$ヨ8p^``fabkqxs.あ`g8b","$z+/⌂お.ミrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofケ8pabifsュvxsア●","v8","$z4とくニよ|へ☉ヲ😐aま3😐aさ/◆}ゅ`qcfiiなひ.…bま1…bこmpbq◆","$z4とくャよ|へ☉ヲ😐aさ/◆⌂/}iトbな","$zMゅpp!C8!Abifsュと█+チよく⌂/んNそ","[","/","]","$クよ█+6フくンんNそ","$ッ◝0⌂05|.4☉.}ゅ`qcfiiな9…4チク}ゅ`qなよニ/◝6とんNそ","\n","$クニ/よ◝んNそ","$zC8!Kbuq█74⌂わンんNそ","$クよフ█7}`fo`cfiiそ9😐a★2⌂.😐bま","$ク⌂3█+/とくよく😐b✽♪}iトbな","$クて█+/とくよくひ.て}ゅ`qcfiiなて⌂オマケq~⌂39.😐6こ","$zハ4と⌂0ニひネmoな","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cケi●{^mbuホ0","$クよ█+/とくフ|★☉2⌂}ゅ`qcfiiな","$クよ█+6フく♥そんhそ","emitter_fire","emitter_idle","${`^jュ^のて}`ip▒█T>II+B█30を3ャんNそとよ█32😐6ちzC8!Obpq^oqニ2◝5◝んNそ","$z0⌂11⌂マケ◆を⌂12😐4ち","$ッ⌂オマケq~⌂39.😐6こ","battery_","$ク█+2よく|つ✽1くんh◆","spark","${`^jュ^のマケのひ⌂11⌂マケ◆を⌂12😐4ち","f_before","intro","delivery","$z41█72◝0⌂ワ█3}ゅ`qcfiiな9…4ヲ4}ゅ`qなン2⌂.0◝/|さ☉.}iトbな█>ン4█74◝んNそャ3キb✽72|62/^…4チ|62ま64サ7☉71|62アAャ6|62ル41⌂.4…ロこ3う☉ハ…5こう★ルメャ5|さ☉|64まPM>@Bうへ✽♪6|6_へGrjm|b4★7😐aさ","$ッ⌂オマケq~⌂39.😐6メ6█34◝⌂/⌂こ⌂ろ😐3★{ppmoスい7✽.","$ッ⌂オマケq~て█74ひ2ひ6█75⌂ろ⌂0⌂2ネpmoスい^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$ろし2し4c.|.01b^🐱お🐱お🐱0お.04🐱3し3`🐱3しカ|✽さ4🐱カ🐱1し4しカい🐱^2しお🐱♪🐱34🐱1…6さ3し54🐱お🐱/`…6★|ろ✽04🐱お.|a2☉2キ6さ0ウ6✽し36😐🐱_b🐱お🐱/^🐱5c.お.04|64★|ろ✽ア|`お^|ろ✽54🐱1…6つ54🐱カ🐱2しカ🐱/😐2つ4😐`✽う/b✽.😐`★24い2さ…6さ|ab✽う2お7キ🐱_|ろ☉|^🐱_…6♪ウ2ま6🐱0お.0^🐱00|a`★う54ちお🐱26🐱5おム6😐2さうちつ2し40う54★|aロ♪🐱4|7れ1うc4✽3し1|^2さ4う`4つ44…🐱^う4`ちう/`✽1う36つ😐2ち/キ🐱cい`✽う4`ち|6`ちう_`メ😐2ち1い`さ|72☉う72さう7`☉4🐱5ウ🐱`エ_bさ|`6ち34エ`^★キ6☉う0`つ|`6✽う32ち1う32つ|6`ち|cロう72✽キロ|`6ちy16b☉|ろさ4😐2つy164ち😐2ちう2🐱`|72☉エ`れ1エ76ちエ2`✽y102✽う0`ち14エ32★|ろ✽24y1/`★y27お7うろ✽cろy1c6★2by2ちさう6bつうア✽16エ.4へ44キ4さ|cb✽6|`b★う3b✽4y2ノつノい🐱_し2ウ`ル34y12^★う4^✽2おろう1お64エ6^★い2ちy21^♪46🐱1エ2お`6エ1bつ|_🐱_3し0…🐱_1し/|^`♪うろつ…ロ1エ04さ|b`まし46エ0おc😐🐱c0😐🐱_5😐🐱_ふロ3…🐱_|62✽エセちy1bb✽おうし^うb4✽エ^b♪…🐱7いロ6y334さy4^`2.|.0`ノ.","$ッ}`ip▒て⌂オマケq~♥😐a☉|ろ✽02よミ^mヌ","$ッ9|ろ✽クひ2⌂6ミ^mヌ","$ッ⌂オマケq~","$zア⌂4とく⌂⌂よフ⌂♥そネpmoス","$クよをとくよン}iトbな","$zア⌂4ャニとよフ♥そネpmoス","$ッ⌂オマケq~て█74ひ2ひ6とよ😐お_い^ち/◆ネpmo▒.ふ6✽.","$z3とマケ~⌂1よ😐♪_4フ…♪`て😐🐱_0😐🐱c2♥そ😐🐱_1…🐱c7♥なキ🐱`.♥ヌ😐♪_5♥x5😐ロ","$ヨ8piたqrqlofケ8kx^a웃`Nあi▥[qfjbあ^E●xdk8cxs5あs78cxs♪8cxs68c","$^Aヤ03xifcq[qlm87░ifcq[_っqlj●おxn02す{n03●10","$u8カxvヤろxt83░e829u●zv●54xt82ze829uす{v●26xtホ…6✽74xvす2…カ`6xvあt83ze869u836xv870…2ち♪xv●お😐2ま14xvあt826xe86","$uあvあt86xeヤ039u●62😐2こカxvヤ✽xt83░e●5😐3★{tりeヤ/9u●/6😐3つxcifm8q","$u●{vヤろx^n●9u●56😐♪^+/","$u87{vホ3xt86xe●.","$u●zv86xtヤ{eヤ6","cQ:0|v18:n","$z+/⌂3🐱ミrpf`~","$ッ⌂3🐱◝ミrpf`◆","v9","$z/ひマケ~て⌂オマケq~ニ6⌂.ニ█3.⌂3◝ミ^mヌニ⌂🐱⌂01⌂ム█3}ゅ`qcfiiな…5チ.ン}iトbな⌂39.|64メ.を2◝6ひひネmoな…カ6.を/◝3█31█73ャ}ゅ`q|61☉26|6お73/て|^6へクんfiim▒い1ヲキ2✽cfiiな…c☉.","$z♪6⌂ろ⌂チ|.4★0}ゅ`qcfiiな⌂☉⌂む⌂メ|.4☉5}ゅ`qな█t⌂♪9キ7✽.マoトqそ","$ッ⌂オマケq~て█74ひ2ひ6⌂.0⌂ろ⌂0⌂2ネpmoスい_✽.","$z0と⌂03とよ}iトbな","capture","$u●🐱xv83░t●zeすx^n●","$ッ⌂オマケq~⌂39.😐6メ42█74⌂6⌂0█7.😐2✽14ひ2ネpmoス⌂セ|.4☉4█7⌂/6⌂♪😐2☉い♪7{mケqの","$zこ0⌂♪⌂✽ネmo◆","choice","normal_end","${`^jュ^のて}`ip▒█klojケ!bkaニ2█33◝マoトqそ█qeb!qorqe!ib^sbp!qeb!t^ゅelrpb◝ン7ンい6★","$suあsvあ^J8cxee8k","$#u85xv●44xt●░eすx^^8pvxilりef●44x^n8+/x_C8.,1xsュqf`ケ[cfゅ8q","$#u●ろxv87{t●░eすx^^8puxil874xefヤろx^n●x_C8.,23","$z2ニひ1⌂65█3}ゅ`qcfiiなひハ█30ひ3/…6/_2⌂27◝3…5/^メ.⌂46キ_☉…7メ","ag:sfourth_end|aP:0","table","$#alkb8%/x`W8%░dp8%1x`k8%{_lヤ3","$#u8%/xv8%░tすxeす","reward_f","v8:t|f_before:t","$z5とくをよ|へ☉0フ}`fo`cfiiそ█3いこ_7😐`ま2😐`さ/◆}ゅ`qcfiiなニ…aま3ふ7ま♪😐aハ/◆}iトbな9|`れム…7こmpbq◆","$zC⌂0とくひよ|へ☉5んNそ","GET OUT","RETURN","$ク█33ひ6とく◝.よ}ゅ`qな","$クよン/◝んNそ","$z6⌂.マケ~⌂2█7😐♪6","$z6ャマケ~⌂2⌂2😐お6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|eA:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","ad:5|ag:splay|cQ:0","$u●3zv87░tホ░e82","aT:e|as:e|cj:e|fN:e|fO:e","$u●4zv854xtヤ{e●4xbkュdvあn♪あci^pe8.","$♪3◆7み░61♥✽▒セ♥3z60","$u87/xvヤ5xn5웃tヤ6xeヤ{n4ヤ🐱xme^pb●xae8.","$s5あs018cxsお8k","4,7,9,19,22,26,44","$z5⌂お.◝ミrpf`◆","$Ao,Obax>d^ト= Tfqe!qe^q!grkh=スx749T>IIBxBSB,!F'j!eュb, F'ii!pqlm!efj,▒ッ","$BSBxVlr!`^jb!_^`h# Vlr!ゅケiv😐4★,▒░429T>IIBxTb!ib^sb!qldbqeュ, Kl!jlゅ!nrっ^p,▒ッ","was destroyed.","$zわをネcu~","$#u8%/xv8%░tすxe87xsuあsvあ^>ヤ2zn78c","$zハをネcu~","$#u8%/xv8%░au8%1xav8%{_>8.","$zおをネcu~","q10:12|flash:3","$#u8%/xv8%░tすxe87xsu8+/,4xsvあ^>ヤ2zn68q","$z00をネcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01をネcu~","$z0とく⌂/よ|つ☉01😐bへ3😐bま3}ゅ`qcfiiな9ふ`0c😐bへ4}iトbな█3…^ま0ふカb/ふ5/`|71こふ_1^4}ゅ`qなン…^ま1ふカb.😐aまう02へ7|7これ5…bま6…bま1て}`fo`cfiiそい002/い1✽…c005マpbq◆█+/|_^へ2…_まメふ6/_う46こふ`0a😐aへ5うc_ちふ6♪サカb|72/a.ふ6へエ6aへう_1へ+7😐aま7うc7チ|a`さふ`へ|_cへ😐b♪|73/6","$ク⌂1よくフ⌂3😐1さz♪}iトbな","$z+メとくンよ|へ☉1⌂.}`fo`cfiiそ","$z76ニ.ひ1て}`fo`cfiiそ9…れハ}`fo`😐`つアひい`/^ア⌂キa✽そャ5😐a☉☉|さ✽7}iトbないc✽07|★✽3/…♪a","$zbjfqqュ[faibと█+6よくフんhそ","x:18|y:20","gq:0|cam_y:0","${`^jュ^の⌂3}`ip▒","x:92|y:4","$ッ⌂オマケq~⌂39.😐6メ6.ニを4⌂4█74を0|む✽アネpmoス","x:111|y:56","$ッ⌂オマケq~⌂39.😐6メ.てを0|む✽42😐1つ{ppmoス😐1✽…cへ74…c/^ふ_こz42|つまい🐱_","$ッて⌂ノ⌂ノとよフフネpmoス","$zア⌂4ャニとよフ♥そネpmoスて⌂オマケq~⌂39.😐6こ","0|8;0|8;4|pal|2","$z74を0|む✽アとよフ♥そネpmoス","$z6⌂.マケ~","$ッてン2ン2とよフフネpmoスャャマケ~","$z6⌂.マケ~⌂2█7😐♪`.0█3.⌂6⌂0とよフ♥そネpmoスャャふc♪メ😐お6","$z74てを0|む✽+0とくひ3よ|つ★2ひ2ネpmoス","$クよ⌂4⌂4フ♥そ♥な♥な♥ヌ♥x5ネpmo▒.","$zAO,OBAひひ/ャマoトqそと█7/😐`✽5😐`さz0⌂3⌂03⌂6█3}ゅ`qな","$z1⌂4と⌂5よ}ゅ`qcfiiな","$クひ⌂セ⌂/マoトqそ█pm^`b8!cfゅ!!!p8!bufqい♪6わ◝い🐱^","shells ","$ッ}`ip▒█QORB!BKAニ6を0⌂/んNそて⌂オマケq~⌂39.😐6メ.を3█34ひひネmoな","${mケqの█Tb!ib^sb!qldbqeュ,を.ャ6◝んNそ█C8!Mi^v!ヨ^トを6⌂✽ンんNそ","$ッ⌂オマケq~⌂39.😐6セクよを0を0フ♥そ♥な♥なネpmoス","$#u8%/xv8%░^>●░bQ8%1","$クてよくフ|★☉2😐`ハzセ}iトbな","$z74█74ひ2⌂4とよ😐おa1ネpmox7","$z42と⌂6⌂0よフ😐おa2ネpmox7","$uヤ6xv86zt●░eすx^n●x^^8puxilヤ6xefヤろ","$u●4{vあt●░eすx^n●x^^8pvxilあef●3{n118+/","!x:$1|y:$2|aq:$3|temporary:t","vy:0|vx:0","y","aA:360|bA:0","!x:$1|y:$2|aq:1","${`^jュ^のマケの9😐1ルッ}`ip▒","fourth_end","$z#とひ.ャマoトqそ","$z#と█+4よく⌂.マoトqそ","$zc8!abifsュと◝よく◝マoトqそ","$ねねcつつ3c3ねねねね_🐱43カ4_🐱3cま🐱3ねね_cハa^ハ/c6🐱4_カ46🐱3🐱46cむ…2こ4🐱4cカ44ふ2ま1c53ハaれ7/c3🐱4c5ヲ.43…2ハ2🐱4c51カ42…2ル♪/^3れ^♪ハ/c1🐱4357むカ41…bわお.415cワカ40…b03ヲcれ4♪/い003♪.4ヲc.おチ🐱ヲ.4♪む🐱75カ7カい^☉1ワ3う12✽♪.4ム2.0`カ0`2🐱カ4♪む♪53お26♪53/い^/_1🐱`0カ`3🐱`0カ`1ふおaロ6ふ🐱^7c1れ2♪aい`☉2`3ろい2さ2🐱41ロ5b/61🐱41い^ハサ4/63🐱4♪`6♪.42エ0お^いbさヲ1.0`カ0`1う02☉4🐱4🐱`6し4エ36され2♪aう6^☉1う66☉カb64う6^★2a73うabこカ/61.041れ…`こエ16♪カ/6おアムア0い🐱aメこ12/^♪131ワ71エ^🐱cカ/6お2い4わy1/`ちい2ハワ2a^メ1c7🐱47カ47🐱36ロ1.041ロ5…bチ3🐱5アし47カ4🐱アム3🐱36ちいお_5…b/c7★66…bヲ♪.45カ4/…b☉^✽67🐱3ねね/c1ワ3♪a7♪いわa3いわ`お.43カ40いお_チ✽3い4さチ1ワ312カ13♪/い^ハy1^6★い2セ`🐱41カ4`…6へれ3♪チ♪333ワ31れca🐱4ヲ.4a…^わcつ🐱3cむ.46y1b6✽/c♪33♪7c33/…2さ|7^さ…れ/y37お6","$#u8%/xv8%░su8%1xsv8%{^>●♪x`8%3","$s018cxafケld8kxafケld[nrbrb8bxdO8k","vx:0|vy:0|aM:t","$c.|.0ねつつつれ3♪こメ.お3.おカ0010お5ルムワ0005♪む22ワセ21ろワ.031ろ🐱4/ふ2✽しふ4/aム0わ1メ.4ふ6ル7ふ6★♪むし♪2れろム🐱ヲセル0501ムワ.005ルメむ22ル.021ろセ31ろれ✽3ふ6/6おれお5セワ00ふ^✽ムセヲ♪ふ`セこ/6わ✽う0お^し3ふbち0お5101ふ^ち1ろワし2わ01.021むワ.0411♪6れ✽.|7b☉おむろころ.おワお50ふ`052♪6/ふ6☉1ワ♪🐱32🐱3🐱2♪3れし3♪1♪.4♪ワ♪れ♪.4ヲ|`bつ12む🐱23し322し2む🐱チ12む42む42む621こ2c.キ`★わむ♪むし31れ3し3おわ|✽ヲ0|✽ついロ|✽ま♪1/cつし.う0^☉ウb★し7む☉むおむおむ☉し7ウ2✽れ✽れ.😐6セ3ちい6✽03…🐱a7むお|✽さ🐱3♪/う^お7れ☉わ✽む2♪3☉し3し`おむおちお✽/ウ4✽6こ.😐2♪7おち4😐4ち`お0|✽ち3♪.う`^☉✽🐱1♪`✽わ✽☉むし3し3ハし3🐱ハむおれ/6😐ロ|_b✽😐2ま0い2✽セさう1お6/`😐4☉3.|ちこし7✽わcつれう5お6う64★.|6`さ🐱7し`むし33🐱7む☉♪こ/うc2✽7む☉♪.わ|b2✽7.お_.うcb✽😐4★♪6れ13ちむ✽れ☉む☉🐱1|66まこう32✽|ろ✽おちおむ4🐱`0サ^ち🐱`0サ6☉おさ/サ2まお✽こ.413ちこし`エ52✽ノ☉/6ち26ハ/`☉ち07ち07ち☉🐱11☉ち07✽☉✽☉ち07ノ☉ちハ_😐🐱70`ハノ3`/6☉ちハ16cつ🐱1ろ11ム21セヲ.お5セム1お50おカ2ム2🐱わ1む1🐱こ2y1c^★ルろ31.お500010おカお1ろワむ🐱03ムルむおこメc🐱4ワアワアム.4ワア11cムう1お7チy3b^★0^むおさむワア15c✽れ3お.…2さし^つチ♪/_y2セ✽cち🐱3🐱y2`お^c🐱cおむ★/_チ♪13…2チ.03🐱02チ♪ころれc☉.03し2…6ま3おむわチ♪1/c☉🐱3♪/…2へ.0y3aお^|76☉7🐱3♪0…6まむおふ`♪…おa3🐱3カ3🐱35c🐱y3ab★3こ🐱1♪3れc🐱♪ワ😐2さ1セれ3わし♪むセ🐱35/cム3🐱33c.0エ^6★2し2む12し/c🐱カ41カ1ヲ.4ムろこむれ15アル0カ2🐱わ1504ワ0カ21/cれ31れ3メ2🐱3y4``☉3y3ア✽2♪🐱/c🐱32🐱2しこ.キ4✽ろ0y4c4☉おろ🐱わむおわろれ♪ウロセ1カ2れヲ0お5cワ🐱3し2♪ろ1ウれaう`^✽ろおむれ🐱/ウわ3.おカ00カ2わム.お♪2cれ.03れむろし3/y244✽/c🐱2🐱1`✽/`ウbちし`/a✽ま✽ち/サお^2れ/`0a✽ちれし2わcしチy5a6✽わろサ6★|b🐱_3|b🐱^し`おろし`🐱16サ2☉aし2ころちし7ノエ5^☉`🐱わろちれ16れcしろれろわメれ22れろc🐱3.|b^★^ちサ2☉🐱2✽サ2★✽0y63^★`サ4さ♪6おれ🐱|7ロ0|6b☉🐱/_★さc🐱2れメわヲサ6✽|b6✽し♪2こさう4🐱73れまろしaサb/^ち.|6🐱7しa.|62★`こ😐b☉ロれさ★さ.4c🐱2れ22ヲわ/うし6エ02✽♪2れエ32✽36ち✽カメま🐱1♪`ろ☉おこメま🐱11ちろちろルセメ✽ろ😐2★1cろ13🐱チれ43ろれ22れ/ウ2☉サ4✽2サお_✽ろ1サ4へ1サ4チロ🐱ル/エへ★😐4☉1_ろ1♪27♪2こメわし3ころころcれ34サ🐱^`2ウbさ0`/cちろ☉ノこ😐お_れ6ハセろ🐱1`/cち🐱16ころ2♪2こ32れろ/う2ロ🐱3.😐お7サ🐱c22♪3ろカメれおルエ7ロ1/😐お^メ🐱1032|ち☉3ろ33し♪ワ6し3エ`ロろy2`2✽わろc.033ウ`★.ウ`ち1🐱ウ`つ1れ1ろワム10…わお53おカお🐱cチつム.お22こ2し3🐱1サれ02む1サ020_🐱1cムさろ4♪3🐱2y1^お7_2|a6☉🐱ヲ🐱2し302ヲう54✽1/😐2✽05お13…わ3む3し0う2`✽52し332cれ3_y2`6✽3わろむれカれむ🐱わ♪れむ🐱3♪3🐱わ70😐^☉お|^^✽う14✽カc/`つム.0cつムむ055c01お3♪チ🐱セむ♪チcしチ♪わチおころムチま✽/`y554✽🐱`カ🐱カ12🐱カ🐱3つむ.わ3ま.お3つ13まチつむ♪むま…2✽ウお6ムむ♪わむム0わ1ろム03🐱0ウお7ム_お🐱533ム♪れし5♪む.0おム3.|_6☉/キ4まお3y3bロキ^☉1y53^✽y6セ✽しお5`ム5♪さ16む00ノ20y^^^☉3こ|ち★c🐱5セむメこむキ2♪0キお^3.0`🐱お50お🐱5♪こ.4セしセお33ウ🐱_1♪3🐱こc🐱5セ|_お7キbここy7セ✽ムむ.0053🐱00ウ4ヲ7ウわ500ウ🐱^れy^ち★ウおc♪🐱3わム🐱ルれ🐱ルし1れろ1こ1ya/b☉_こま🐱0y4/b✽😐4★73サれ🐱ルろワチ♪れ🐱こcつ🐱こ.わ.お5こ1ウ2☉わワこ🐱5エ_`✽へ/c🐱500わろむ🐱yba^✽y77`✽カムセヲおむこ01ろ.お3ろむこワムワカヲセルれ🐱130エ22✽れ3♪ム🐱ヲ11151135メカ3カ24カ🐱1キ`✽ムむ♪03れ01ろ.わ.わワむれカヲセ01ムむ♪チう34✽y74b☉2し2🐱ヲ11ろ0511ろ25メカろ2カ3ム31ろワcムれ1.お3ム.おウ`★103わムワカム.おカ001ム.わ3し3ワろワ03♪ろれろ|`bチ3.0ウ4★ワれむセム🐱03こルろワれし♪3.う1お7ウbち0お5おム03おむし0ウ4♪2カお3う14さセ1.おカれ302エ`b☉う72まウお61115セろワ.4ワ040y`6お6|✽★^ワ.4★アさムカ.4つア★アつ3カ1ムcム🐱1こワ.おカわ3わろワろワれ♪|a^へセム11ろセムセむワ★つ★♪こさ★つ★🐱0|ち♪3つア★ム.4さカ.4ワ★ア★ワむ0_🐱こむさcム.01れセム♪1こ|c`☉エセ★6れ3🐱12🐱03🐱チ.お^つおれ/_/^♪こ/_★つ♪こ/_む🐱03メむカむ🐱13し3/_🐱わつさcムワ1♪ム♪れろこ/うa2ヲセム11ヲ0お5セ★むお0_★おれ0_★む♪れ0_チおこ7🐱うcお63され🐱こさつさ4カ23🐱カ14カ16ろ3し3🐱c333し3🐱23し3♪/|ろ/cむ☉/`☉c.41ろムy`c^☉れ1ろ2カ1ム5♪24♪2cチ♪24♪2れメ/|ろ/_むれメれキ`★42ル4カ13♪2れ62cチ/62れメ3|ろさ1/い^✽17c.|b4★3カ1ム53🐱4|b4☉43し3♪3|ろつむおむcむ2ワろさヲさヲつム.4つアつ.4ワさむ42む🐱0305チ30b♪✽52お3ム🐱ヲ2お🐱53む1ろムれろこ🐱セムc.ノ0お3✽ろさム.4さムワさ.4ワ★ワ.4つ.4♪1♪れ♪🐱3お00ウ4✽5おウ6さ🐱1お🐱53ワ1れ.ウbル/c13つ✽メむ02し2む🐱/y`02✽3🐱メころむれ♪む1✽3b/エし^む🐱33ヲしカわれお.45ルこ/ウbル✽10ノろれ🐱わむれ.ycア★3れ/ウbつ♪ヲ.|a`☉.わ5セヲ.お53おカれ5007れルウ`ル|.0ね|.お^c5c17132^.001b^1`😐^✽1さc☉36☉1c☉むハ1♪^5c041c14😐2✽わろいお6つム4c☉46🐱16☉つ171♪^つ453c.41カ40c1い2つア1c☉0c26こ36ワお13★5c04/c.4ム♪0カ4/cむお03い6☉.0cアつハ1c/6こ56.お42🐱3★1c24ヲつ.4ム♪ち🐱0カ4つむおサ`ち2cし3つムしカcむれ76.おカ41🐱3★/c1425アおちム🐱ヲアむおれしふ^さ1c☉✽むつ0カ6.05cノ.わカ4おむ★ち044カ3ムおち♪0カ4むおこ🐱ふ4★0c☉/6チノセ^c.00カ4♪む.お`ア5カ3ム3い`こカ1_ヲチふお^つ207c17/bワ03★ち.46いbさ4c★cム🐱_ム/_ルこcつれc☉/60c00`cちし7へ.4ムれむ★ちこカ|`お62🐱チ6つ★cムワふ2ま✽2c015c01つ17.4ムこ★/cル3お5アノろつしカわ12^/|6b✽500|`6✽/c☉✽1cワノワ3cワノワむお.お1チ★/c/^11セヲへつ/6ろ✽/c.お13キおb|7^ま1c213c21むお|7^✽2c☉/cアへこ✽☉/bハつへ1c☉1ふ^さワ.0ふ`へ|7bセアこ★3c☉/c2カb1cへヲ/c☉2|72まy_52✽/c☉/61う1🐱7む♪ム.4ムし♪^4c☉.4/b151b0カc☉3ふ6♪うc6さね/cむ🐱0カ♪🐱♪^1cム04b54c★エ44ち16ね16☉0c★5cヲ1c07★0c/…^ま1c☉367c36☉1c★5cヲ0cハ✽07/…`つ2c☉c616☉2…^☉07ア♪.…^つ4c☉0c`6☉4キ2ち1ア♪む…`こb/6へつ66☉7c★6cム1c☉ワ.4✽♪むム5いお_3cむへ.4ム.4つむ56☉つハ✽3c★6c3カa16まい4へ1cアむへ.4し4つむこ3い^ま7c2カa✽こ✽ま6い`さつムア/cむろへ/6ろむ/6こ🐱/6☉/ふお7^c251b7い^へ41c✽メセろ26れいわ.4^し^い2ち3c✽☉ろセつ☉36☉0い🐱_/^ム3いれこ70…`こねa…4さ`c☉16☉`😐^こac☉/6☉a😐^こねね★ね3c4カ😐6ル…`♪c^c^","$/6☉し^し1ろさし`😐🐱_a🐱…🐱abし`しcし1ろし♪7🐱こワろ.お♪`|へ☉1😐`★メれち✽むれワろれろ.お2ワ0|ちね|ちね|ち764れへしお♪b🐱エc6☉^し`し4y1メ☉ロおろc.|.お^4🐱♪ロおち☉ま🐱ハまし4☉さし6ハし2ハしお7ム♪☉ムしb✽むし`✽むし^✽ワ🐱/6ワ♪✽れウ4★おれし`1🐱_☉しa★ム🐱/^むし6★い2セcへ🐱♪🐱3😐2ちcつろ🐱0…^へcつむ😐4251🐱b.お4しb.お2しカお4しカお2し7.お4し^|✽さ2.い600ふれ6`い6さふ🐱`ふ6/6い6♪`|6れ5|`.ノ♪1|6🐱^0う.4✽_☉.4むさ☉.お🐱c✽.4むつ✽😐れ3いれ2…6♪い.お…🐱_ハ.4むハ.お🐱a✽.4むま✽😐れ2…`こ…2♪…`/`😐`☉|c^☉6れちさ1ロ☉.4さ1ロむ★さ😐bハ😐2★…6メキろ_エ^4まうb40`エ^43.😐ロ…ロエ^44.|`🐱aう^`☉カ7.4むム☉.お🐱_✽.4むさエ44☉😐🐱bいれ2…6♪い.お….0`|6ワcエ^b0わbろ.|.4ルムへ.4し`|✽さ2🐱/b.4いれ3♪c.4…🐱bい`♪ふ2わいれ5キ`メい6ま3つ.4し1…6★|b.おサわ4ウわ6い^/^い002…`メ|a2へ|へ✽れつ😐b☉|✽ち|bお63つろy24^7`✽む✽さ😐🐱a4さ/|_2✽3|aお_う5おcエ52☉カ😐🐱^|✽メう3🐱aう1`♪/エ_6へ^|✽さエ5`12エ/^まウ`ヲエ6🐱cワう^4メ✽☉ろさう1b✽😐🐱_う0^✽😐ロい.お…れ.ふ.お|6ムaうc^☉1うcわ0y176ノう6402y1_402y1c4/`y162わy172/61つy43お_1つろエろ✽エbワ4y2ノメ|b`メエa`♪エb2/^y33^おy25604y3400by42わ6y34`0`y3441^サ4☉うa424y1`2b^y3_b/_y`cわ.|.0ね|.0ね|.0341🐱`★つむち☉つれ☉しbれ.お🐱bれち✽ま🐱/6まし4✽まし2✽まし1✽さし4✽さし♪6さ😐6✽♪✽☉しお6☉|へ☉2|へ☉カ🐱♪6ム|へ✽/|ち✽3しお6む|へ☉4|へ★♪✽ワし2✽ワ♪|.4アむし6れお☉2🐱2へ✽むさへ✽むしc✽むムつ✽むう/6へ♪.02🐱2れ✽れ★れ.4れしお2y17^♪3🐱12🐱`✽★れワ☉★れ★☉ちこ/^れ✽★.4い6へa🐱12ロま✽し1ま.4🐱/`ろキbへ4ロ2ロま★し`ま★しcま★し2へ✽いおbおむ2.","gq:0|cam_y:64","ao:3|w:8|h:13","!run:$1|aF:$2|aH:$3","|","s","x","p_before","flip_before","p",":","hh:n|aM:f|q37:n","aM:f|q16:0","$ッ⌂オマケq~⌂39.😐6セクてを0|む✽2ャ2😐1さ{ppmoスいカ6.","$クよフひひ♥そ♥なネmox5マケqの","$クよをとくニよくフ}ゅ`qcfiiな","$z+/とくニよ|へ☉😐`へ3😐`ま3}ゅ`qcfiiなとン…1さクフ⌂0}iトb…6チz5マpbq◆","$z0⌂11⌂マケ◆を⌂12😐4まクよ}`^jュ^~","$ッ⌂オマケq~⌂おニ6ャ⌂.とよ😐♪^{ppmoスいカ6.","$zc8!rkil^aと⌂0よく⌂/マoトqそ","$zt8!ゅsュpb█+セとく█+6よ|つ☉5マoトqそ","$クよニフく♥そく⌂.マoトqそ","$ク█34よフ♥そ♥な😐🐱7{ppmoス","$z2と⌂01とャ}iトbな","!x:$1|y:$2|aF:$3|aH:$4","$クひ1ン.◝んNそ","deploy_s","!x:8|y:$1|w:176|h:8","$ッ█74ひ2ひ6とよフ♥そネpmoス","$zこ0⌂セとよフ♥そ😐🐱7{ppmoス","$z0とくニよ|へ☉6マpbq◆","$ッ⌂オマケq~⌂39.😐6チ74█+アとく█+6よ|つ☉2ひネmoないb✽.","$#uヤ6xv83░t●zeすx^n●xkbuq8%/","`",".","$z/とン3}-~ミト~","$クひ}-~んio▒","$ッ,🐱/とひ}-~ひ}Z~♥|へ☉😐6へ{えネnoq▒ミ^u~","$░たv◜eくゆvほ}▥p▒","$░たvゆvほゆeほ}▥p▒","$░た^Jゃ~◜eeオゃな◜uゆuゆtくソ~…3♪▥…🐱70かuモ~ゃ~/め^E⌂};;いc☉4~31とツ~て,/ウお7z/い`さ.⌂ほふ4セ2ふ4ヲ"}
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
for aV in all(z3("$クみ~ハ⌂オネmifq◆",aX))do
local cc=z3("$クみ~03⌂オネmifq◆",aV)local v=cc[2] local cd=sub(v,1,1)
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
bC=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
dd="00~00110022008058040500409a060f0070d060a70903003110f0cff0~150ba1~1c0e012215117818~5~16220e521~411d912~1314719f9~323~1f~2183192b0b~c11961a~1a4af14~5ad0243a3f6~c~5fa225~3282a3582e1~426429aaff253566a~51c546274757f7~9394de292c347284f44476c2ca1e38464f689798a3a5d1d~~85558a6b1d3f~23272f6c6faaade~f5333e47597396a83957666e8595bfc3daf9fa2e49888f99d4f31b3643484c63647778f6fd2d375e7a869ca4a7acb2b6bac6cfd23c697b838c9db3c8e2eaf7fc~7~c454d5c5d6d7987899bb7c5d5d9dcdfe3f865677c7e8a9ea9b5dde4e6e8fe~62b3b4e7d8db9beced6d8fb~9~a8b8ebcc4ccd7e5edef~f4b5babaeb4b8bdc7c9ecee~d"
bk={}for i=1,#bC do bk[ord(bC,i)]=i end
function z6(ac)
local ae,i="",3
while i<=#ac do
local b=bk[ord(ac,i)]-1 i+=1
if z3("$クよ}$▒⌂ほナ",b,bC)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dd,z3("$クひ}(~⌂く",b),z3("$クひ}(~ひく",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|//.x1|0.^웃z]p9░93]`^_8z|1y/)~0.▒x]g}え;~//._🐱.8490x2▥x.`.c█.♥▒x3+~}wccx.ˇ●█0|2.b}に.a94.3∧zき8xzせか♥~]f8{❎や./.20/█1}clq❎▒obkっ/4}ょ|4y0イ▒5.|3/▒^i;け|5p⧗x6/0}:▤り/3ぬ1●▒fk}コ█2x4}p06/7▤す♥◆ˇ⧗81}m}j.5/2}<80あ.^dる/]o/1웃た🐱6.1/5█4z.█6boシ[∧た█5"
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
local bD=split(ac,"~",false)ac=bD[1]
for i=2,#bD do
local p=bD[i] local de=#ac-tonum("0x"..sub(p,1,3))+1
local aC=tonum("0x"..sub(p,4,5))local bE=sub(ac,de)
while aC>0 do ac..=sub(bE,1,min(aC,#bE))aC-=#bE end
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
function fg(ap,bF,bl)
local aa=ap.aa local az=z3("$1か0ゆ^nフ}(~く",ap,aa,bF)
if z3("$ク∧░efモ~る3フゃ◆9…♪aコ",az,ap,bl)then az=ap.hi z0("$pヤか^nユ⌂ほ",ap)end
if z3("$ク∧░ilソ~る3フゃ◆9…♪aコ",az,ap,bl)then az=ap.lo ap.aq=1 end
ap[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aV in all(split(ac,";",false))do add(ae,ce and ce(aV)or split(aV,"|"))end
return ae
end
fh=aJ("$61◆░0{6⌂こ~{6⌂ハ~{6せ{こ/~{6ニ5▒ノス█33▒ノスン1▒ノス◝クノス925や1░10957や1░10◝7◆░1091░57◆░10⌂05か/と05か/∧セ5か/91▒05か/925◆░/6▒0み3◆░/6▒0み{57~3~3てそ5そ5")
function fi(id,x,y,bm,aD)
return z0("$f⧗jっfcp[ゅ^avオ82ヒ~てubしャハ0}d^◆ˇい^こ8.い`✽も2はヌホxce▒はそ●そる1♥ヌを}XY~▤ユu3c32てub.マlhb~ヒい🐱7/}XY~♥ヌひ|つ★2♥ヌニ😐1★0フ♥なサ1ま…♪7{w1スサ^つサカ7",id,x,y,bm,aD)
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
return z0("$p●なホxcg▒はヌ●な⌂🐱ソ~ゃ▒ひラ⌂ヒそ♥なよフ♥ヌ♥そツヌ",di,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
be=z4("af:50|bo:25|jump:0")
z0("$p웃_bxn01あアひ}(~ˇ웃_bxgrjmあ0て,14}(~9い3✽て,む})い7✽ネnoq▒")
fl=aE("mass:1|ao:1|w:6|h:9;mass:2|ao:2|w:7|h:11;mass:4|ao:3|w:8|h:13")
function fm(aW,cf)
local bG=false
if aW==9 then
while stat(30)do
local ch=stat(31)bG=bG or ch=="f" or ch=="F"
end
end
local cg=stat(28,aW)
local ai=z3("$クラよゃ~91◆そオ",cg,bG,_ENV,cf)
_ENV[cf]=cg return ai
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bH()
return z0("$f⧗ヨみな}#けゃ◆9😐6☉4😐6★z1◜daてモ~ホリ8も1ヘ^C⧗^C⌂.ほら😐2★.ソ~●4😐4✽a⌂ナ86タcmのもチ…2ち3…2✽こタdD…3ル0…3☉2ヒx5}de▒もチ😐お7eh▒も/6ˇレdaあ1.▤あわぬ6▒")
end
function fn(an)
for h in all(an)do
if z3("$/x▥と}ah▒}^I~",h)then
bH()
z0("$pレvヤかv⌂6.モ~る5め^aをナゃ◆と♥xbT😐4★z59ふ4✽ふ2★/◆め^E😐5ル/xv◜eほる3😐7☉/xeラャくˇレsvレvゆvソキ6☉ッ∧_bxgrjmキ7さ/😐4★",h)z3("$/x▥み~04ぬ3~")
return true
end
end
end
fo={"was destroyed.","was chopped up.","was shredded to bits."}
dj=aE("x:16|y:26|aq:1;x:176|y:36|aq:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dk(h)
return z0("$oすスゆu⌂くゆvラ⌂ルゆtひほゆe…お76ぬ{3",h)
end
function dl(b)
return z0("$p●◆⧗_kはそあ/ら●そフ}$▒ソけ87は~ホ◆そらヤかu∧░uモけゃx59😐7✽/xtく∧░u∧0😐お7{:け85リ●~も5はそ●そ⌂くも0",b)
end
function fp()
return z0("$f⧗ヨみx7ナホリ8も1ヘsお⧗clを}oka▒んio▒⌂く}XY~ヘヨすx7ˇレ^Jあ/オヘafケld8.いお6F8.ら⧗^aニ}#け●/ヒ▒.ツ▒もこ")
end
function _init()
return z0("$シork8.▤ユu3c0a⌂マlhb~タcnのらあ4ネq^q▒み▒/ナ87▤●のみ▒0ぬ3~ヘsこ8.オヘd@あ♪.タctのも03ウれ11ウロセタdA…`/^2ナる29😐c♪3ふ_✽わタ`@|aわ3…カ^.ヘbkす▒4ぬ{/▤ユu1♪.9|☉まセ🐱}ゅil^a◆ヒ▒5ツ▒タ`?のも0|`わ76サ`☉3タd`のふ6つgヤ3")
end
function fq()
return z0("$f⧗_J82▤ユててu1し}ゅil^a◆ˇ…7✽.も2ら⧗ヨみx7}#け85ヘork8.も5▤●のみ▒7ぬ3~ヘcfcqe[rf[ヨb8.ヘ▥あ6.█70}aj~ふ♪7おふ♪bsメあい^✽ゅ`v`iュす~/ぬ{/い_★0い_✽`りasい4☉dOす~1◜uひ4く◜v⌂6ほぬ{1キ2★2|6c♪|`4☉s08.…6★3…6♪/あ/オうへ✽[_bclゅあノ█7ネq^q~▤あ/}`A▒ら웃ork,`kxトqolヤ4ヘqrqlofケ8.も04…^ちabifsュvホ|^お7こ8.|61つsセ😐2さgホ.タcRのタcWのヒ~4ツ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fr(n)
return z0("$oテて,3ソ~ゃ▒⌂る59…ロ6…🐱c0ラを",n)
end
function dm(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fs:0|gd:0",x,y)
end
function dn(dp)
local aq=0
if z3("$zノニネq^q~")then aq-=1 end
if z3("$zノ◝ネq^q~")then aq+=1 end
z0("$pレsu|✽✽てて,6ほとを,0}(~9…6✽{に…^☉jfa◆く",aq)
if z3("$z22み▒40んj~ゃ▒◜^J")then
z0("$pレsvユとほ∧_bxgrjm}(~",dp)z3("$/x▥み~05ぬ3~")z8(17)
end
z0("$pレcpユ◜cp⌂ほミ^u~")
end
function dq(bI,dr)
z0("$pレqゅ^a|ささ◜uくとほン}&~",bI)
if not ab.aM then z0("$pレnア|☉☉⌂く")end
if z3("$░た^Jゃ~とオ",dr)then ab.fs=5 end
end
function ft(bJ,p)
return z0("$p●◆ホxci▒はそあ0て,76}(~∧1xj^pp}-~ネnoq▒はなす~5∧░u∧1xtひ…^☉に∧░v∧1xe😐`ル1xt∧1xe∧░^n♥そサ6さ^lぬ{5▤⧗^p♥な}^aa~ら웃░qbjmlo^ovオ85タbwのも5リ●な",bJ,p)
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
return z0("$`す~6ゆuゆvゆtゆeよツヌ",b,c)
end
function fw()
return z0("$f⧗ヨみな}#けホリ8も1ˇホxork,alkbx^a8.オら웃ork,`kxdfcqp😐7✽●/ヘヨす~7ヘdfcq[ヨbユ😐1✽>あ/▤あ2ぬ6▒リ8きふ1つ1いロsルあ1.")
end
function fx()
return z0("$f웃ork,`kx^``fabkq82ヘヨす◆/リ8も2▤●のみ◆0ぬ3~ˇレsuユヒ◆1ツ▒")
end
function fy()
return z0("$シ`N⧗`N⌂くらレn1585▤⧗▥て,14⌂}`h◆タasの▤⧗_kんk▒リ8も5は▒웃ゅ`v`iュxu9|まさtひ}-~く∧▥😐カcには~レuˇレuレuて9.…_✽と◜uほひミfa◆くふ♪6sふお7/ウ7さ░たqゅ^a|ささ◜suくン}&い🐱^vレv◜svう0^★|acへ|6🐱bv|✽✽…c✽う5`まv◜eサ2☉♪6モけ●6サ^★z♪6…`★にう_♪^4◆2ぬ3~も/6う_🐱^f|c`★/ほ}▥p▒⌂ソ~❎xう2b☉^Jヤ0タcuのも00")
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
return z0("$シdnユ◜u◜tひ}-~くン2ほ⌂70⌂ノほミfa◆ヘ`^j[v⧗ヨみ◆3ナゃな9ウ`☉v◝.ふ1さk~ラて")
end
function fz()
return z0("$sレ^J]sレu]m●~]mテ▤あ/}ak▒は◆ユ,14はそあ/ニ}-~はなあ/はヌあ2ら●な♥ヌソけ827はx5レv◜eく▤⧗▥フ♥そ}`h◆らレuャソ~●3…b★4◆4ぬ3~もチい🐱^░たtく⌂62モ~●7ˇレuあ/62…_★に😐`✽suユもハキ2✽v⌂4ソ~ヤ1…^✽vあアい6☉vユ◜svミ^u~きい♪_^Jあ/オキb★う♪ち⌂✽モけゃ◆キ2☉ッモけホ2はスうつ✽{aiキ1★n15ウ4✽ゃ~♥ス😐おa1♥x5ウ`☉:けホ.|a7ま✽|76★+う^6ち4◆2う5^★11ら●スホ|bカ7n15●スも11も12|7カ_822エ5カ6n15エ6おb♪]m●xう^4さ░7うa♪6u9|ま✽7うaa☉う_cちミfaエ16ちク.}#け82|7a☉うac☉21も22ら⧗_kんk▒825も27も25はな●な⌂くも7▤●~と}an~タasの")
end
function dw()
return z0("$f⧗^aをモけ82タemのリ8も2ら⧗ヨみヌナる19😐6☉15😐7/66ナ86タdiキ6✽6は▒あノ⌂7ネq^q~サ♪`3キ6★クとゃ~めm[_bclゅオヤ0ヘqrqlofケ8.ヘd@웃_bx^c▤●のみ◆7ぬ3~ˇレu웃ゅ`v`iュxu9|まさtひ}-~く∧▥😐カc+ふ^★vあ♪6◜eほ▤⧗▥みそ.サ_★1xork,alkbx^a8.|``✽タcuのタasx|`^✽|c3✽…_さo8き|c`★…♪7クらうつへ05タcHう64✽05う4bち7う`4/6/う`4✽1/|`6✽い🐱cクめcnラめd`んG|^1✽1|7ロdOホ2タcAのも1エ44ま1.ウc✽24ヘ`N⧗`N⌂くタcwうハ☉sル|✽✽⌂}+エ2`へ|^b✽82/リ8も2|7ロsルてソけ822ヘヨすそ/も22リ8も24キお`2う/6☉3.タcvう37✽3.|aおaエ`6✽832タcD…7☉|c_ま3}#け835リ8も35う.わ_pレdaユ◜da|ca★ミ^uう0^ちうへメ41リ8も41らウ1★14}&~█|b3☉45タokaのんo▒91xagxkbuq[mloqんqxエ6^✽😐カ78エ2b✽…7ちにも45エ3♪6p⌂エa2✽}eiう_c★C∧_bx_lモエ5♪60めs/い3☉853エち☉/y12_ま/のみそ0y1cお`zcy12_☉~6█y261さpレsu8.う^7✽53▤⧗`gて,✽んr~らあ7みそ1んj~857タc?のも57|7カ72ユめsメう^^セ")
end
function fA()
return z0("$oレ^Jゃ◆め▥めゅ`v`iュ}^H~")
end
function fB()
return z0("$f⧗qrqlofケる0めsセオる1めヨみな}#ける0ん>の…aメCてソけホリ8も1ヘd@웃_bx^cめd@い1✽{えミト~ヘ^Cユヘsメあ1.▤あアぬ6▒ら8ふ6☉_bx^cモけ●.タctのも♪")
end
function fC()
return z0("$`⧗ゅ`v`iュ⌂オ}aS~は▒⧗sメてモ~ヒそ2せいa☉xu|まちvとゃ▒◝ラ⌂/ツそらテすヒそ3ふ7/_|ままz6くめ`Nを}&~くキb✽gすら⧗qrqlofケ|a7☉3か/ん>のゃ◆めヨみなナ●1ら⧗sセ…3ちCうワ★●.ヒそ4|_aハtひ}-|7c☉z10ほ|a6へ{w1◆も♪は~すそ5めd@},,~みそ6|ち✽░_bx^c😐_さ7},,~ヒな.♥ウ2へ|77/c/~}$▒ひ}(x|^6/^2もル")
end
function fD()
return z0("$pテ⧗s01ゃ◆て⌂.ほる1◜t😐6✽えは~あセ◜uとく⌂70⌂0ほミfa◆ら⧗ヨみ◆3ナゃ◆めs.⌂3.モ😐^ル0カソ~83は~⧗dnン2くも3は◆レv⌂3ほめ`Nひ3}-~ネト▒を}(~く|^6こ#け87は◆あ04フ⌂ワ|a`☉g87ˇ웃dOxu웃dOxuよ∧dOxuほて,アウ`まp웃dOxv웃dOxvフ∧dOxvい2ち0い2ち")
end
function dz()z0("$ョ⧗`Nニ}&~ひソ~ゃ▒⌂5ラ⌂6∧dOxuめdnほんio▒█7ほ∧dOxvめ`^j[v…7こ4😐お^f◆")end
function dA(bK)
if (not dB) z0("$ョす~♪てu`しひろ6}d^◆")dB=true
z0("$ョユu3c32てu`.マlhb~")z3("$4~ノとてナ❎x😐♪63や3とン2…れワ0❎の😐a★w1~",bK)z0("$ョユu3c32てマlhb~")
end
function cm(dC,bL,c,bK)
return z0("$`すな/フとツ◆ら●そ82▤●そ}a>▒も2はなあ67はx5●~みな0⌂オネmifq◆はスあ/ら●ス♥x5}$▒ソけ●1はヌホx5スヒな1♥ヌ♥な|6c✽p●な●な◝くはス●ス⌂くも5",dC,bL,c,bK)
end
function fE(ar)
return z0("$`テ⌂}XY~とひ|つへ1|つへ2|つ✽{`jそヒな2ツ▒",ar)
end
function fF(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fG()
z0("$シs.⧗s.⌂くヘ`N⧗`N😐^★")
local t=v0
if (t==270) z0("$シs/あ40めdnくヘs0あ♪.め`^j[vく")
if (t==450) z0("$シs1レuャくめdnほヘs2レvめ`^j[vほひ3…_へ3キお6ふ6メ4ふ6ヲ")
if t==180 then z3("$z5⌂お.◝ミrpf`◆")end
if (t==90) dD(18)
z0("$ョ●xcKてんr~]😐6さLて,セんr~")
if t<270 then
z0("$pレuレuてひほ∧ゅ`v`iュxu|まちtひ}-~く∧▥😐カc+😐カ6uほひミfa◆く")
elseif t<450 then
z0("$ョ●x▥てて,れ6ほ⌂}`h◆")
z0("$pレ^Jあ/オˇレnア|☉☉⌂く")
end
if z3("$クひカモけゃ◆とニ3.ソ~",t)then
for b in all(as)do
z0("$ョテてて,れ0ほ⌂}`h◆",b)
if z3("$0かvて⌂4ほソ~",b)then del(as,b)end
end
end
dv()
z0("$シc^abユとニおほン}-~んio▒█3ミfa◆",t)
if (t>=555) z5(_ENV,"as:e|cj:e|fO:e|fN:e|dialog:n|aF:0") run.cn.accident=true ag="title"
end
function dE(x,y,r)
z3("$4な3とよフフひ}-~ツな",x,y,r)
end
function fH()
return z0("$pテ⧗s.らテ█7.ソ~す😐1☉4}&~をソ~83ヒな4めaNめs02ツ◆も3もチヒな5…4ヲp●~⧗aNは◆8…7こえ⌂ほら●~フソけ●1ヒな6よツ~は~●~を0くも7タmケqの▤あヲ9|c1さにひ.んJ◆")
end
function dF()
return z0("$fレcpてモ~ホリすな7も1らレ^Jすリレsu}▥p▒て,/モ~ゃ▒みヌ.ラみヌ/も4ふ2✽nアをソけ87リすヌ0も7…1✽svてて,3ほソ~●0リすヌ1もセ…cへ,3モ~●3リすヌ2き|ち☉3")
end
function dG()
if z3("$░z^a⌂モ~ゃ◆◜daて😐6さ3め`Nニ}&~ひモけ")then return end
local co=dF()
if z3("$░たsu}▥p▒て,/モ~")then z0("$シs01レsuてソ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqゅ^aんio▒")%3*2
if z3("$░zヨみ◆3ナゃ◆めs.ひカモけ")then
dH(ab)
return
end
z3("$ッ⌂オマケq~⌂39.😐6こ")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~07と◜uんio|つ✽v|つ☉/~め^a⌂モ~ゃ◆め^Eてソ~ツヌ",id,flip)
end
function cp(h)
return z0("$`すヌ5ゆuゆvラ⌂ルゆt😐6ヲe😐お76く⌂ほツなは~ヤかuは◆8ウ7★tい3♪ら●~フソけ85▤ヤかtひ2ナゃ▒て|6🐱72め`N⌂6}-~ゆu█74}-~ウbま&~ニ}(~んio▒…おaえよ|c_ルzセ6う1♪_|`6✽/~|ca☉jト~ゆeんfうさ☉/~⌂ノくも1",h)
end
function fI()
return z0("$`ユ⌂22んP~は~⧗_kは◆あ/ら●◆よ}$▒ソけ86は▒ホ~◆▤テ}`m▒は◆●◆⌂くも1▤あ/めc^abてモ~ゃ▒てラ⌂マケ~タc@のはそあ/はなあ0ら●そ♥な|74✽/6はヌホxagそはx5⧗`N⌂ほを4}&~ヒヌ6♥そをめkbuq[mloqほナゃ◆♥x5ンソ|_^☉4ヌ7ラみxカ∧4xu♥そ⌂いcち/⌂1|b4☉0ほ∧4xv♥そ9.ウc★{w1なはそ8ふ`★えもセ")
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
function fJ(dK,dL)
if z3("$z7みそ1んj~ゃそと⌂オ}#け",dL)then dK()end
end
function dM()
return z0("$`すx5/めsおン2|ま☉{$▒ひ}(~ほツ◆")
end
function dN()
return z0("$f⧗^aをモけ82タenのリ8も2ら⧗ヨみヌナる19😐6☉15😐7/66ナ86タdjキ6✽6ヒx50ツ▒ウ4ち7い2✽ルタaJい3✽ル…6ち1/…7☉6タ`^jュ^の▤あ333んV▒リ8も/6い`ま3|_お^/◆めs.ニ3.うさ✽01キ4♪░zs.キカa01は▒キ_017キ^✽😐7♪こ3ソ~ゃなめ`Nを}&~⌂ほラて|`aチヤ5タcTのも05▤⧗dnんio▒とくめ`^j[v😐`☉|b`☉0タcFのヒx51う^4✽p●◆⧗^pはそあ/ら●そフ}$▒ソけ820は~ホ◆そはな⧗cgみx52∧░^l},,~}XY~]s웃░t]s웃░e]m●x5]m●ヌ▤●な⌂4う/^☉6}(~9😐7さ-~|a2☉…♪`4♥x5∧░u…🐱7░░う.お^░░t∧░eネpmoスはそ●そ9.う1a✽も10タmケqのはx7⧗`gは▒.う/^☉♪♥x7う/_へ3.はスホx7▒.ヒx53みx54て⌂0∧6x^>ほを|a_こ1ミfa◆う21✽░6xu∧6xvぬう54✽♪テ.|`🐱a23エ21ア31タcEのき|へ✽aDエさ✽5エさ✽`りawのタaFエ7おbふb☉40ら⧗qrqlofケす/タcIのも4/も4y17_へ.y22aヲ2y1c🐱743タcCのいcセサ`★6タcUのも46")
end
function fK()
return z0("$fあ7みx56んj~●1ヘsア|✽✽⌂くは▒⧗qrqlofケみx57ナゃ▒ンラをらふカ7クモ~●0らふ4♪6.ナ85|61☉08.オも5ˇホxork,`kい^☉…お_pキ1ま8.ふカ66あノ█7ネq^q~ウお7.😐`✽22😐a★g●0もル")
end
function fL()
return z0("$pテ⧗sアめqrqlofケみス.ナゃ▒ンラてく▤ホxcM▒んB▒らテニナ83ヒス/ツ▒も/…4★3…4✽6ヒス0…4チ6…4✽こヒス1…カ`")
end
function dD(y,dO)
z5(_ENV,"fN:e|fO:e")
for i=1,12 do
z0("$ョ●xcKみス2めaNめs02}oka▒くとャ😐4つッ,3😐2☉ッ,03ほてて,/い2ちにャ◝ふ^つ{w{4}^aa~",y)
end
z0("$ョテる5め^aをモけゃ▒█36ラン.をネcu~",dO)
for i=1,32 do
z0("$ョ●xcLみ~こめaNめs02}oka▒くと█3😐4☉z0,3ほひ😐6☉/~を}&~てナゃ▒⌂.❎のふb☉w{4}^aa~",y,i)
end
end
function fM(y,t,dP)
for p in all(fN)do
z0("$ョヤかuゆvゆo⌂4.ゆ^>ほて,ワ3}(~く…♪6z4.モ~ゃ▒█3ラ⌂}`fo`cfiiそ",p)
end
if t<40 then
local r=z3("$z/ニ0とて,6}(~ほミ^u~",t)
for x=dQ+8,dQ+v24-8,dP do
dE(x,y,r)
end
end
for p in all(fO)do
z3("$4~1.ゆuゆvゆ`ツそ",p)
end
end
fP=aJ("$Ao,ObaxEbv,スx749Ao,ObaxT>II+B#スx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!ト qe^q!peゅaaュ=スx749Ao,ObaxRpbスx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qqュfbp,スx749Ao,ObaxJlsb*!jlsb#スx749Ao,ObaxDっ!qebj!ケi*!ere=スx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odトd!pq^qflk,スx749Ao,ObaxMゅpp!C!ql!abifsュ ^q!qeb!pq^qflk,スx74")
function fQ(bL,x,y,c)
if (not dR) z0("$ョすス3てu34🐱てu6🐱}d^◆")dR=true
print("\014"..bL.."\015",x,y,c)
end
function fR(x,y)z0("$ョあハと⌂0ほよ█|へ✽{cf◆",x,y)end
function fS(ar,aD)
return z0("$`すス4とひ2}(~よャ}-~}`bfi▒ツ◆ら⧗`^j[vてソ~87は◆ユニ10ほはそユ⌂22ほら●◆♥そソけ86ヒス5フツ~は◆●◆い_☉えも2も7タmケqの",ar,aD)
end
function dS(b,dT)
if (b.dU) return
z3("$ッ⌂オマケq~")
if b.w==4 then
for x=0,3 do z3("$4ス7と∧░u∧░cifmゃ◆をとほラとく∧░v∧░eツな",x,b)end
z3("$4x7.ゆuゆvツ◆",b)
else
z3("$4x7/ゆuゆvゆtゆeツな",b)
end
palt()
if dT then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~1/と∧░v∧░v█7くめ`Nひ}&~くツそ",x,b)
end
end
end
function dV(p,dW)
z3("$4x70ゆuゆvよツそ",p,dW)
end
fT={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fU()
dX=aJ("$ッ♥の∧.91の⌂}/ひ}0をフ∧191◆ニ∧2█391なン}4み▒95の96の97の♥ッみ~み◆みそ95◆96◆97◆みなみヌみx595ヌ96ヌ97ヌ♥z4♥░.♥4▒♥░/♥4~♥░0♥4◆♥░1♥4そ♥░2♥4な♥1な♥3な♥{4♥6の♥7のせッせ/のせ░.♥6▒♥6~♥6◆♥7◆せz1せ/◆♥6そ♥6な♥6ヌ♥7ヌせz4せ/ヌせ░4せ{.せ3のせ4▒せ5のせ{/せ6▒せ{0せ6~せ{1せ3◆せ4そせ5◆せ{2せ4なせ{3せ5なせ{4せ6ヌ91/の91░.911の91{.91z/91z091/◆91░1911◆91{291{391z491/ヌ91░4911ヌ914▒915の916の917の92ッ914~914◆914そ915◆916◆917◆914な914ヌ914x5915ヌ916ヌ917ヌ92z4921の921▒921~921◆921な921ヌ")
end
function fV(cx,cy,aY,aO,c,dY)
local ca,sa=cos(aO),sin(aO)
for p in all(dX)do
if (p[1]<43 or dY) local dx,dy=(p[1]-20)*aY,(p[2]-3)*aY local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aY-1),y+max(0,aY-1),c)
end
end
function fW()
return z0("$pテ⧗c^abらテてソけ82リ8も2ヒx71とひモけ❎xいロ3や/⌂…1003とを…1002ウ700…1/_2と█3…1/^7…1004ツス")
end
function dZ(t)
return z0("$p●~ユとひカほミ^u~ら●~ン.ソ~82リユ,39😐7さ-~}(~も2い2☉セい3✽5い3✽き|ち★9|.4✽/9い🐱`+キ5♪jトキc✽く",t)
end
function fX()
return z0("$pテ⧗s.らテひカソ~86は~テ█7.}-~んio▒⌂く▤●~んC▒ら●~をナ85▤あ40⌂🐱て,5てャ9.オんSヌも5もメは◆|72まにはそあ/フを|74★jト~はな⧗s/る1◜uャく⌂♥そほ}(~…3セ/そ}(~くはヌ⧗s0キ7ちvひ3}+キ^/`…4まキ_メ5●◆⌂.ソ~ゃ▒ャる5フひ😐c♪7ラ⌂.▤●なめdnウ`☉4め`^j[v|^4☉.,5て,1|6`♪と}aW▒♥x5う^れ/")
end
function ea(t)
local dt=z3("$ッとニ3.ほミ^u~",t)
local eb=z3("$z/とひ.}-~ミト~",dt)
local bp=z3("$z/てとひ.ほニ3}-~ミ^u~ミト~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*eb,bp
end
function fY(t)
if (t>=515) z0("$ョユu4しと█323モけゃ▒てu^しラてu6してuお🐱ミbj`mv◆",t) return
cls(0)
local dt=z3("$ッとニ3.ほミ^u~",t)
local aO=z3("$z/み~3.とツ~く",dt)
local aY=z3("$z/み~3.とツ~⌂,43}(~く",dt)
local cq=z3("$z/とン3}-~ミト~",dt)
local cy=z3("$░zs2ラニ3⌂とほ}(~ひ4と}(~く",cq)
local cx=z3("$░zs1ラン2⌂とほ}(~ン2と}(~く",cq)
if dt<65 then
z0("$ョテよフ♥そ⌂.⌂オんSヌ",cx,cy,aY,aO)
local rx,ry=ea(t)
z3("$ッ⌂オマケq~⌂39.😐6メ.とよひひネmoな…3✽.",rx,ry)
else
z0("$ョユu4しと█323モけゃ▒てu^しラてu6してuお🐱ミbj`mv◆",t)
end
end
function fZ()
return z0("$`⧗cQ⌂}XY~てu6してuお🐱}d^◆▤ユu^😐_✽…2♪jbj`mv◆]キ3さ0キ3ちい^☉お🐱9.オ}d^そ")
end
function ga(ac,cr,av,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,av)end
for i=1,#ac,2 do
if z3("$クゃなよン2}&~⌂ナ",gb,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$ク⌂4}-~んio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$クみ~3/よツ~く",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$クひ}&~ニ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gc()
if (bM) z3("$ッててu1し}ゅil^a◆")bM=nil
z0("$ョりdbの]|つ✽クみx72ぬ3~",_ENV)p_before=z3("$zノ⌂7ネq^q~")
z5(_ENV,"aF:0|gC:0|as:e|cj:e|next_port:1|v20:n")
ab=dm(80,lab.aZ[1].y-16)ab.gd=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$ョあ0}`A▒]😐1✽クみ~セぬ3~😐7☉{dcの",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zノ█7ネq^q~")
if v18 then cv()end
end
function ge()
return z0("$シmi^qcloj[d^mあノ▤⧗i▥みx73ぬ3~ˇ웃iた^Wすx74}^B▒😐カ7_^すx75😐5♪agすx76😐5♪bbすx77ぬ2ふ3ちdす▒🐱ぬ{/")
end
function gf()
return z0("$シdnユ◜uャくン2ほ⌂70⌂ノほミfa◆ヘ`^j[vふ4★vふ4ま50ほ∧iた^Aふ7メ")
end
function cw()
if z3("$░z^a█3ナゃ▒と",bN)then return bN end
local ae={}
for b in all(lab.ba)do add(ae,b)end
for b in all(lab.aZ)do add(ae,b)end
z0("$ョテ∧iた`r}^aa~",ae)
return ae
end
function gg()
for m in all({lab.aZ[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pヤかuあ42よン2ほ⌂め`Nを4.}-~ネト▒く}(~ひ😐b☉cio😐b✽",m,aN)
if br then z0("$pレuレuゆuよほく",m,aG)end
end
local l=lab.cu local bb=l.y z0("$pヤか__●~ˇヤかv웃iたn029|★✽3|★☉2ほ⌂め`Nを4.}-~ネト▒く}(~ひ😐b☉え",l,bb)
if z3("$░た^Jゃス♥x▥みスゆuよゆtゆeぬ{3}^H~",l,bb)then
z0("$pレvレvゆvよほくˇレsvユ",l,bb)
end
end
function gh(bf)
return z0("$シヨす◆5ヘs00テ|へ☉.⧗clを}oka▒んio▒⌂く}XY~▤あわぬ6▒",bf)
end
function gi()
return z0("$`り`tの⌂オ}ed~らレsu}▥p▒て,/モ~82ヘs01…6☉ッソ~も2タdcの▤웃iた_kんk▒")
end
function gj()
return z0("$f⧗^Eてモける0◜^Jオる2め▥∧iた_d}^H~…3✽ホリ8も1ら⧗^Cてナすリ8も4ヘd@웃iた^cめd@め^Cくミト~ヘ^Cユ▤あ01ぬ6▒ら8い7☉iた^cモけ●0タdhのもセ")
end
ec="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gk()
return z0("$pりork,alkb~8.オヘヨす◆6|へ✽M웃ork,`kx_ofadbゃ▒ニ3.ラて▤●のみ▒れぬ3~ヘd@웃iた^cキ2✽Cユヒ▒.0ツ▒らウ7♪●/タea…a☉1…a✽g●/")
end
function gl()
return z0("$pテあノ⌂7ネq^q~ら⧗ヨみヌナゃ▒とゃ~めm[_bclゅオ85タdhの▤あ01ぬ6▒ˇ8い🐱`8.いお6リ8も5…れれ▒ら⧗s/6●0タdlのリ8も/|^1ま15ナ●4▤⧗d`んGウロ13い🐱a6いロ13ヘ`N⧗`N⌂くヘ^Mあ23.め^M…🐱^ミトう0a★😐_✽コヤいc✽d_⧗ea}`l`ゅ^qb▒も0い7✽d_ヤ7|_カ6_}`lゅprjb▒}^ppュqうへ☉d_}`lpq^qrp▒みx7サ1☉6サ1★.ヒ▒ワツ▒もノも07|^bち23.モけホ0ˇ웃ork,`kx_ofadう^3ちgホ0▤⧗`@う★★ふ♪^んG~う4b☉pレdaユ◜da⌂ほミ^uう42☉i▥[qfjb|ままう6^こう^2/^s5ユめs5ウ4ル`りddのらあ04み▒ろんj~821タbVのき|へ✽dfのy1.4♪#け825リ8も25う7お6kう04✽ゃ◆め▥∧iたbb}^H~83y1ろ✽dkう37さ`あおy103✽g83うb7✽`N⌂6}&~エ3^ち34タokaのんo▒91xi▥,agxkbuq[mloqんqxう_2✽😐カ^ふ7★ゃ▒⌂7ラひ0をネcう7a★いa☉あ19ふcへ{にも3y156✽^p⌂うセ☉{ei|64☉`gてんr~らあ7みそ1う67✽4/タdgのも4/")
end
function gm()
z0("$ョり`^jュ^の]😐1★mケの")
if ag=="lab_dead" then
dM()return
elseif ag=="lab_clear" then
ed()
return
end
z3("$4~10めdnんio▒め`^j[v😐お7{w1◆")z0("$ョあ/∧iた^AんP~")
for h in all(lab.bn)do cp(h)end
z0("$ョあお◝3⌂5んf◆]😐b★64█76んO~😐7さア.⌂.😐^♪░iた_^を}XY~█3んs~")
for i,b in ipairs(lab.aZ)do z3("$クよをナ}aP~",b,i)end
for i=4,5 do dS(lab.ba[i])end
z0("$ョ웃iた`r9.オ}aP~")
if (not gn) local d=lab.ee z3("$4~11ゆuゆvツ◆",d)
local bg=lab.bg
dV(bg,true)
if aK(ab,bg)then z3("$4~12ゆuゆvツ◆",bg)end
if z3("$/x▥∧iたbb}^H~")then z3("$4~13ゆuゆvツ◆",lab.ee)end
z3("$4~14めd@みそ6},,~∧iた^c😐🐱^/xuゆvゆeツな",bg)
for cz=1,2 do local ef=lab.dj[cz]
z3("$4▒カゆuよ⌂ナゃ▒⌂1ラひほゆvよひいロ{w1そ",ef,cz)
end
z3("$ッ⌂オマケq~⌂39.😐6こ")
for b in all(as)do
z3("$4~15ゆ^l⌂ほャ}(~ゆtゆeゆuゆvツヌ",b)
end
palt()
for p in all(cj)do z0("$ョヤかuゆvゆ`マpbq◆",p)end
z0("$ョりaDの]|つ★`^jュ^😐1まaFの")
if v18 then eg()end
end
function ed()
local bO=z3("$░z^M█7.}-~んio▒")
cls(0)
if bO>=2 then
z3("$4▒むめ`Nン}&~をソ~ゃ▒てu3^3^ラてu^3^3ツ~")
if z3("$░z`N█7.}&~⌂3ソ~")then z3("$zX!!OB@Y█72█32◝マoトqそ⌂れ█34⌂ャ}`fo`cfiiそ")end
end
z3("$ッ⌂✽⌂05|.4☉.}ゅ`qcfiiなひひ⌂03|.4☉0}ゅ`qな█OBA!MOLQL@LI!-!@>J+ムンャャマoトqそとン⌂😐_つ",z3("$クみ~ハ⌂オネmifq◆",ec)[bO+1])
if (bO>=4) local x=z3("$ッ⌂6ほめ^Mを4.ほ⌂,3}-~…^ちz20ミfa◆") z3("$ッ⌂オマケq~⌂39.😐6メ42█74⌂6⌂0とン0😐1さ{ppmoスいれ3zこ.とほい`♪サ4ちppmox7サc✽.",x)
z3("$4~16め`N█3.}&~|さ✽えツ~")
if (aP>=450) z3("$z17⌂セニ5⌂お◝}ゅ`qな█cニ0⌂メ◝マoトqそ█@lkqトrb█3…2へcNそ")
end
bP=aJ("$T>IIBxDo^sfqv!pbkplo!ュolo# Teュb!^j!F=▒ッの9BSBxVlro!pbkplo!fp!cトb, Qeb!_i^pq!p`o^j_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ッの9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cトa,,,▒░z429BSBxEb!fp!`ljトd#!Ifpqbk lk!o^afl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXO^afl!pq^qf`Yヌそヌ29Ao,ObaxQeb!i▥!fp!^!jbpp# Cトa!qeb!do^sfqv pbkplo,!T!ゅsュpbp do^sfqv!lk`b!clrka,スか749Ao,ObaxQebk!ゅpqlゅ!mltュ, @liib`q!_^qqュfbp* ゅqrok!eュb!rmpfab altk!^ka!mゅpp!C,ス~x749PFDK>IxXO^afl!pq^qf`Yヌそヌ2")
function cv()
v17=0
if bP[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function go()
v17+=1
local ai,eh=z3("0|9;6|43;4|fm|2"),bP[v18][4]==3
if z3("$クゃ◆めsヲニ3モける2とオゃ▒よ",eh,ai)then
v18+=1
if v18>#bP then
run.cn.lab=true
v18=nil v10=z3("$zノニ2ネq^q~")v9=z3("$zノひ4ネq^q~")
else cv()end
end
end
function eg()
return z0("$pテホx_Mxs/6▤テ⌂}XY~とひ|つへ1|つへ2|つ✽z1}#けゃ◆と█3…ロ{`jそら8い6こ/ナ83ヒ▒.4ツ▒もヲいわ20いお66ヒ▒ムい0お1いお6ヲは~あ/は◆あ3ら●~フソけ●4はそあ52めsヲ◝}(~よ⌂1}(~くニ2}&😐♪6ヒ▒✽♥そ♥|__☉&~て};う0c✽/█3ラてツ◆は~●う0カ7えも/|b6/b#けヤ.ヒな2う/^★お")
end
gp=aJ("$Ao,ObaxA^jk!fq*!T>IIB# Vlr!tゅ`hba!jv!i▥#スx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#スx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsュpb!do^sfqv!ql ゅqrok!cfゅ, Aolkb!altk8 )3!bkュdv,▒░4{/9BSBxT>IIB#!?^qqュfbp ト`ljトd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ゅelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeュ# Eュ!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltュ!qeb!ibcq!_^v,▒ッの9Ao,ObaxVlr!a^ゅ!`ljb!_^`h= Tfqelrq!eュ!ql!d^qeュ p`^qqュba!_^qqュfbp* vlr!pq^ka!kl!`e^k`b#スx74▒9Ao,ObaxVlr!a^jk!qeトd, Qov!qefp#スx74▒")
function ei(bj,ej)
return z0("$p●~●~ラとらホxork,`k▒87らテよソ~83▤テ⌂くよ}bf~も5ヘafケld8.ヘsハ●~い4★リ8も7…bへ░zdmい1ま/…おa[i^pq|_🐱cシc[_bclゅあノ█7ネq^q~",bj,ej)
end
function ek(ai)
return z0("$f⧗afケld●.らテ86ˇホxork,`kxsハ8.オヘsハ|✽✽⌂くら😐2☉キ3★[i^pqモ~85ˇウcち.も5も6リウ♪_g●.",ai)
end
function el()
return z0("$f⧗^aを}#ける1めヨみな}#けホリ8も1ˇりork,alkb◆8.オヘヨす▒☉|つ✽t⧗^tる0み▒♪ぬ2いお7do웃^txuめdnソ~る59😐^☉^txtく…カ6zセ6くモ~ゃヌていカ6z37ほ…b☉jfa◆ラめdn▤あ♪}bf▒")
end
function em(ai)
if ag=="capture" then
z0("$シdn⧗dnニほめdo9😐6まえミfa◆")
if (gq!=gr) return
if aw then
if (v19!=8) ei(7)return
bc={aw}
z0("$p웃^txu웃^txu∧^txtひ}-~くˇ웃^txv웃^txv∧^txe…5/6^>あア.ヘaNキb✽z02ほヘs02あ26")
z3("0|-1;4|music|1")
z0("$ョ웃^txv⌂く}aA▒")aw=nil
z0("$ョ●x^W♥xeb}abi~")aj=nil bs()
else
local f=bc[1]
f.aA-=1 z3("1|fN;0|0;4|fu|2")z0("$ョ●xcLて,セんr~")
if (f.aA==0) z3("$ッu1♪.9|☉まセ🐱}ゅil^a◆")z3("$z5⌂3🐱◝ミrpf`◆") bc={z4("x:236|y:56|aA:0|eT:t")} ag="choice" cA=false choice=nil
end
elseif ag=="choice" then
local a,d=z3("$zノニネq^q~"),z3("$zノ◝ネq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$シ`elf`bテゃ▒⌂ラひ",a)end
if ai and choice then
if choice==1 then run.gs[3]=true ag="normal_end"
else
en=z3("$4~17◜u◜vめ^Cめ^Eぬ{3")
cB()
end
end
end
end
function gt()
return z0("$f⧗afケld●.は▒ホxafケldxsハ▤テんB▒ら⧗^aをナゃなと█3}XY~⌂ナすヒ▒こツ▒も7ら8いこセい♪67ヒ▒セい♪`g●4サc✽dみ▒/|6♪6●1▤⧗`elf`b}bs▒いわ12いお7|72✽3ウ1★ア")
end
function cB(gu)
local aQ=en z5(aQ,"x:228|y:32")
aP=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zノ⌂7ネq^q~")
aF=aQ.aF aH=aQ.aH ab.x=aQ.x ab.y=aQ.y
z0("$ョ●x▥み▒アぬ3~")
ba[5]=nil ba[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$ョ●x^W♥xeb}abi~")
local eo=ba[3] z5(eo,"y:184|h:8|w:256")z0("$ョ●x_^♥x_^ニ}XY~}abi~")
at={z4("bA:0|next:60"),z4("bA:0|next:90"),z4("bA:0|next:150"),z4("bA:0|next:120")}
for i=1,4 do at[i].ax=cE(i)end
bt(at[1].ax,au[3].bu)
ep={bQ[3],bQ[2]}
bc={z4("x:236|y:56|aA:0|eT:t")}
eq=false cF={}bs()z0("$ョりュの]|つ★d?|つさz6█7}bf~")
z0("$シdnユ◜u█34ほ⌂ノミfa◆んio▒ヘ`^j[vい6★vい6へ42い5♪")
end
function gv(i)
return z0("$fテをナゃ◆◜uひ2ソ😐6へv⌂44ソ~ホリ8も1]ふ_♪すリす▒ヲぬ{/き😐1☉6ぬ{/",i)
end
function er()
if z3("$░zbnオゃ◆◜u⌂30ソけ😐^ちv⌂46モけ")then
eq=true
for es in all(ep)do z0("$ョテ9.オ}_T~]😐a★_Nと}abi~",es)end
bs()
end
local cx,cy=z3("$░たuャくャ}-~んio▒"),z3("$░たvャくャ}-~んio▒")
for y=z3("$ッとをほミ^u~",cy),z3("$z01とをくミト~",cy)do
for x=z3("$ッとをほミ^u~",cx),z3("$z1/とをくミト~",cx)do
if z3("$クよほ}▥p▒フ♥そ😐4つ{えニソけ",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f⧗^aをナ82ヒ▒ハツ▒リ8も2は▒⧗`^j[vャ}-~んio▒は~あ019…カ`セ5くい1セミト~らテよソけヤ/は◆⧗dnウbヲ2あ1/9…2☉ウ_ノ1♥そウ_✽ハら●◆をソ~る1フひ5モ;😐4さ/ひ/😐4ち5フ⌂.ふ♪7/…_☉/6…_★/スめ`Cとを0}(~フく}XY~オ●5はなテャ}(|`カ7z1キaち|_2✽|66✽●3いa☉3⌂3.ミ^u~もチ▤●◆キ4★♥な9😐おbzう31✽|6🐱a😐6さz3}ゅ`qcfiiなき|_2✽1●◆⌂くも7は▒テ😐6ま4")
end
function et()
return z0("$f⧗ヨみな}#けホリ8も1ˇりork,alkbそ8.オ▤●のみ▒おぬ3~ヘ^F8.")
end
function cD(n)
return z0("$f⧗ork}qvmb▒み▒わ}#けホˇ…お6す▒00}bjmqvの|★わw{3も1ら웃orkxmbkaトdゃな9😐2へク⌂ほサb✽5ˇホxork,dpxork,mbkaトd8.オˇキ`へ8.も5サお7alkbキ_こXY~ゃヌ∧orkx`W…2ア{ょ▒…`まdp…`/a●.|71こい🐱aき…1✽zi▥|✽✽ラう1c★ˇ웃_bx_l웃orkx_lˇ웃i▥😐2つ/~テ█3.}(~らサ1さコ●5キロ^c●~もわ…カ70…カ6おウ2☉…6ちp웃bM😐1✽シ^F8|`4✽^O웃orkx`liib`qゃそみ▒01◜u◜vぬ{1ラ9ふロdwあ/うa♪azゅt^oa[cあノ█7ネq^q~",n)
end
function eu()
return z0("$f⧗dwオすら웃orkxmbkaトd😐^✽る3め^a⌂ナゃ▒めqrqlofケ…_♪0…_セs/6ラめafケld😐♪_cfcqe[pqlovる5めヨみな}#ふa✽1😐6★4😐6★|^6/`{c>のラ/|^1チ.キ4✽a█3いbち1め▥∧iた_d}^H~ラ.い4★1ふbヲ2ふbち0め^g}bN▒83ヘゅt^oa[cあノ█7ネq^q~リあ/う7♪6も3も4は▒あ7み▒02んj~]うa_こルら●ふ♪^●/キわこ/ヘdw8.😐6さ1い`こ4リ…おaアは~エ1bへˇホxork,`W~い🐱_p…カb8.サカ_|7♪_f●~う`3さヤ3い_☉_lあ3.ˇ웃_b|つまi▥😐🐱7|_`☉0うbカ_ヤ6ふ6☉b>|b^メ0う`カ_ホ|_♪^abmilvいわ.😐b✽`liib`q|b7つz^Oす▒01◜u◜vぬ{1▤●のみ▒03ぬ3~ˇりz7ふ7さう4bさ")
end
function dJ(x,y)
return z0("$pテテャほは~●~ニ😐2さ1웃orkxmbkaトdゃx5めcfcqe[rf[ヨbラめ`Nを.}&~⌂3ソ~ゃ▒⌂/ランヒ▒04とよフツそらサ^へ85ヒ▒05…a☉{w1◆も5",x,y)
end
function ev(bR)
z3("${`^jュ^のマケの⌂4ひ6⌂こ█77⌂}ゅ`qcfiiな…4ハ0}ゅ`qな⌂5ひ7⌂♪█76…1セ7を/⌂✽█74…1こ00を3を4|★✽セ}iトb…お_5|7ロ15◝…♪`73█7/⌂.|さ★ふ2ま♪/ャ7…2☉67ふ4♪61ニ0|★✽6|▥☉…お^5█36⌂ろャ2◝}lsケう1^☉63ニ3⌂.4ン1…4チ5ニ7ふ`☉37て…4♪7.█30█71█3う/a☉う^`ま76…4✽♪/…5/^63ン2ャ6◝5ンサわれろ…4✽♪5…カ6|_cへ")
if ag=="choice" then
z3("$zVLRO!@ELF@B=ひ0ニ0◝んNそ")
z0("$ョテみ▒ノみ▒07}dt◆",bR)
z3("$z>-A8!PBIB@Qひ1◝3◝んNそ")
else
z3("$z00ニ/ひ6ニ5█7}ゅ`qcfiiな9…3ア5}ゅ`qなひ3…♪73…♪66}iトbふお_1ふお71…こ.DFCQ!OB@BFSBAを.ニ0◝んNそ")
local ew={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z3("$4~2.と∧orkxmbkaトd}XY~ツ~",ew)
end
z3("$z01ャ1◝5█70◝}ゅ`qな█C8!@LKCFOJを.ャ4◝んNそ")
end
function ex()ev()end
function gw(bR,bp,aN)
return z0("$p●そあ/はなあ0ら●そ♥なソけ●.はヌあわ♥そ⌂ほを.}(~くはx5テ♥そナゃ▒⌂0ラ◝ヒ▒1.♥ヌ♥x5ツ◆はス8ウ4★ふ♪_/xふロ/◆ヒ▒1/♥ス♥ヌ⌂2く♥ス}$▒ひ|7c☉にウ3ち2ウ3さえも0",bR,bp,aN)
end
function cH(ey,b)
if be.bo<=aF or not aK(ey,b)then return false end
aF=min(be.bo,aF+b.ao)del(as,b)sfx(ad==3 and 59 or 16,3)return true
end
function ez()
if (not run.eA) return
local bS=0
for b in all(as)do bS+=b.ao end
while bS>25 do local b=as[1] bS-=b.ao del(as,b)end
end
function eB()
if z3("$░z^Oオる1め^C∧_bx_lモけ")then return end
local af,cI=nil,32767
for b in all(as)do
local dx,dy=b.x+b.w/2-aR.x-3,b.y+b.h/2-aR.y-3
local cJ=z3("$クひ}-~ひ}Z~♥|へ☉😐6へ{えネnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aR.x-3,af.y+af.h/2-aR.y-3
local d=z3("$4~30とよツ◆ひ}(~",dx,dy)local bF=min(1.6,d)
z0("$p웃^Oxu웃^Oxuとよ}-~フ}(~くˇ웃^Oxv웃^Oxv♥そ…b/^",dx,d,bF,dy)cH(aR,af)
end
function eC()
return z0("$f⧗^Oオホリ8も1は▒⧗dOヘdOす~1∧^Oxuをく∧^Oxv😐♪_{w{1ヒ▒10ツ▒タawのヒ▒11😐6✽キb☉ク")
end
function bv()
if (ad==5) return bN
if (ad>=3) return aS
if ad==2 then return cw()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eD()
ez()
local aB=bv()local g=0.012*(ad==1 and 1 or aH)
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
for eG in all(aT or{})do if aL(b,eG)then bU=true break end end
if (bU) ci(b)del(as,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ai=z3("$z00み~2/んj~")
if aI then
local cP=false
for s in all(bv())do if s==aI then cP=true end end
if z3("$クオラよる5めヨみな}#けゃ◆😐6★4}#け",cP,ai)then aI=nil return end
z0("$pレu웃^Fxuめduくˇレv웃^Fxvめdvく")
z0("$ョ●x▥み~ルぬ3~")
elseif z3("$クゃ▒∧orkxabmilv😐1☉た^J",ai)then
for s in all(bv())do
if z3("$░たuゆuゆtくソ~ゃな9…3☉▥…🐱70かuモ~ゃ▒5◜v◜e…カ_vほ}▥p▒て,ウ♪^z6い^★…a★0かeい7/^",s)then
z0("$シ^Fテヘduレuゆuほ😐`✽vレvゆvほ",s)break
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
if z3("$░z^a⌂モ~ゃx5めヨみなナる1😐6★4😐6★/~♥xafケldオゃ~めs/6😐4✽")then
cO()
for s in all(bv())do s.eE=s.x s.eF=s.y end
end
dw()
if z3("$░zヨみなナる19😐6☉4ナ")then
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
return z0("$シdfcq[ヨb|まま⌂くは▒あ7みx56んj~ら⧗d>⌂ナる19😐6☉3ナ86…b✽キa★23モけ85ヘd>キおbえ😐^✽|^♪6ッも5もチらテゃx5サ1★2}#|6_つサ3★1.サ3✽チサ40b|bbさ|a4☉メヒ▒12ツ▒もメ|7a✽い🐱74いロわˇ웃ork,`kxdfcqp8.イx😐_☉xmbkaトdあ/ヘヨす◆.ヘsルあ1.もわ")
end
function eO()
local ar=gA
if z3("$ク⌂ナる1と█3ナ",ar)then
z0("$ョす▒13み▒14⌂0}`j◆")
for i=1,5 do local y=z3("$z52めdfcq[ヨb◝}(~と⌂1}(~くニ2}&😐♪6",i)z3("$4▒✽とよひ}&~てナゃ▒█3ラてツ◆",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[ar-1],12)
z3("$z5█3マケ~ン😐🐱cセ😐♪`")dA(64)z3("$ッマケ▒█C8!Kbuq█74⌂わンんNそ")
if ar==3 then z0("$ョあこ2⌂✽}aG~")end
if ar==4 then z0("$ョあこ2⌂✽⌂.0⌂めdfcq[ヨbを.}-~ミト~}(~ほ}aG~")end
if z3("$クニナゃなめdfcq[ヨbン}&~をソ~",ar)then z3("$4な4めaNめs02ツ◆")end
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
for c in all(bw())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.aq<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aR then pal(8,10)pal(14,9)sspr(64,96,18,12,aR.x/2-3,24+aR.y/2-1.5,9,6)pal(0)end
dI()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gC.."/"..eP.af,aj.x/2,y,7)
if eQ(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gD(aQ)
return z0("$pテテラ}bjmqvのヘorkヤかorkラめorkら😐6☉{ょ▒すˇりork,alkbそ8.😐_✽▤ふa✽み▒15ぬ3~も4ˇ웃orkxalkb|ささ|7れ3orkx`W|☉☉…2/^k|☉☉…2ハd|☉★…2こf웃orkxmbkaトdゃ◆9😐2へz2}#け●2ˇホxork,dpxork,mbkaトdう.お_ウb✽😐^☉もメウ^☉alkbニ}XY~ゃそ9|b7☉😐^さ{ょ▒…おadp…わ1●5サ4セそき😐7✽zcfcqe[bkqovす▒16ゆ^Cラてゆ^E😐♪7/ゆu😐🐱76.ゆvぬ{3タdBの",aQ)
end
function gE()
return z0("$`ユててu1し}ゅil^a◆▤ユu1♪.9|☉まセ…6へシ_J8.▤●のみ▒17ぬ3~ヘ^E웃cfcqe[bkqovx^Eヘi▥りbjmqvのˇ웃_bx_l웃orkx_lラひ3ˇ웃iた_l…カ6サa✽K8.タdbの…カ7`rす▒2.ぬ{/いc★kりdJのいb★{`t😐🐱^k…7☉|aお^2/|aお^ク웃iた^W⌂}XY|b`★_|b`つu9😐🐱bvる1ゆv⌂4ほ}ajふカ^C|b3✽いcつ^Cミト…^☉d@8.|_a☉qroゅqす▒20|c7ちz_lpp[olrqbす▒21}^G😐b☉`Oす▒22い2ち`Oxem웃`Oxn4う_🐱7pュ8ウb✽^F|さ★O웃orkx`liib`qゃそみ▒01◜u◜vぬ{1うa^✽|`4✽wあ/イ|74☉ゅt^oa[cあノ█7ネq^q|c`☉s♪😐`✽22😐a★う_カ^3う_カ`1す▒24ネmifq▒はそあ/ら●そフ}$▒ソけホ5は~ホ◆そˇホや0あノよ|7🐱`/そ●そ⌂くも1|^7✽cfcqe[rf[ヨbう^cさabmilv[p|`3✽0キおa░zkbuq[mloq8.うヲ☉prmmiv[`il`hふaさ_lj_😐3こ^qq^`h😐カ_`りdc|☉✽Rのヒ▒25ツ▒ら웃ork,`kxcfcqe[トqolう7^✽827ヒx57}dC▒も27")
end
function gF(bJ)
return z0("$シcfcqe[pqlovテ]😐4ちmヨb8.😐3ルpテみx57ナゃ▒み▒26ラみ▒27}^G▒",bJ)
end
function gG(bf)
return z0("$f⧗ヨみな}#けホリ8も1ヘヨすx7ヘsおテラみ▒3.…カ6F8|さ✽dwあ/オヒ▒3/ツ▒",bf)
end
function gH()
return z0("$pテす▒30∧`Oxu⌂/く∧`Oxv∧`Oxeくぬ{1▤⧗^Qと}^aa~ヒ▒31ツ▒")
end
function gI()
local aB=bN local g=0.012*aH
for b in all(aT)do
b.aA-=1 local ah=false
for cL=1,4 do
eR(b,g,0.25)
if(b.q8 or b.q9)and bx(b,cR)then
z0("$ョ●x^Qと}abi~]😐7★/}`f▒",b)z0("$p웃`Oxemユ∧`Oxemひほミ^u~ˇ웃`Oxaeあ2")z3("$zわをネcu~")
if z3("$░`Oxemてナ")then eS()return end
ah=true break
elseif not b.q8 and bx(ab,b)then z0("$ョり_Eの]|つ✽ク}`f▒😐1さ^Qと}abi~",b)ah=true break
else
if cL==4 then for s in all(aB)do
if bx(b,s)then z0("$ョテ}`f▒]😐1★^Qと}abi~",b)ah=true break end
end
end
end
if (ah) break
end
if z3("$クオゃ▒/∧░^>てソける1∧░v😐カ6😐4つ░iた^Aモ~",ah,b)then del(aT,b)end
end
end
function gJ()
return z0("$pテ⧗_lpp[olrqb∧`Oxn5}XY~]sテ⌂}XY~∧`Oxuほ⌂2}+…7さ0…7まv…7★0ほ]m●◆]m●~はそ●~フ}dK~ら●そて,23ソけ●/ˇ웃`Oxu|7こ.|62さp웃`Oxv|6_♪サbさp웃`Oxn5|✽✽ニ}&~⌂くもルサ♪^░`Oxuよ♥そ}-~|^🐱^(~})サcち░`Oxvフいセ3aeユ∧`Oxae⌂ほミ^u…6★me^pb웃`Oxem∧`Oxn4ひ}-~ソけ❎x|ね✽3や/⌂ヘ_lj_[`il`h|つつ|c_さシ^qq^`h…`さ😐♪`…bま/な|7bさひ};|66ち4.|67☉7.らサ_♪/なモけヤサc✽|^7さッタdEのも00ら⧗i^pュオゃ◆9|^7ルわ.キb✽13|aaメッ]sうb1✽zメく😐2✽vエ1a✽え]m●x5]m●ヌ]sレuャく♥ヌy1ま☉░たv😐aま5y1れヲ6あ/9y1むへうc_まzi^pュす▒32♥ヌ♥x5よ♥ス}-~フ|へさ{w{3も13う0cち830ˇ웃i^pュx_>|ささうa2さf😐カb23ナ82.ヒ▒33ツ▒も2.う★メふ♪6uう♪/^…1✽vうアさ♪]m●x7は▒/●x7…6☉au}(~と.😐4★vy13♪a|__メ<エ6`✽1と/█エセ✽😐4へ1おy12おa.9サcまウ7✽サcへ|73✽y1_ロ▥p▒█7ソ~826タ_Eのも26|^わ1エ4🐱^エ^7✽3y1_ロi^pュ8.も3/も3エc`✽▥め`O}^I~833ウカ`33")
end
function gK()
return z0("$f웃qroゅqxbkュdvてソける19…♪7n♪てモ~ホリ8も1ˇふ1♪キ1ル/ほ▤⧗qroゅqみ▒34ぬ3😐^☉^Qみ▒35サ3★u⌂4ほ😐4★vひくぬ{1}^aa~ヒ▒36ツ▒")
end
function eS()
return z0("$f⧗ヨみな}#けホリ8も1ヘヨす▒37|つ✽F8.ヘi^pュ|へ☉^Qりbjmqvのˇ웃`Oxemあ…♪6_i^pq[`^j[uユ∧`Oxu⌂2くン2ほ⌂70⌂ノほミfax|74✽ふa★vふa★v⌂0ふa★.ほ∧iた^Aキれ2")
end
function gL()
return z0("$シヨす▒4.ヘ_i^pq[ヨbあ😐2✽aN웃`Oxu⌂0ほヘs02あ26ヒ▒4/ツ▒▤웃`Oxvいお6えン.}aA~")
end
function eJ()
return z0("$fりbrのホリ8も1ヘcfcqe[rf[ヨb😐こ/⌂くは▒⧗^Fゃ◆ニ2み▒40んj~]sあ7█7😐♪`04ひ4😐1ちハ⌂…4☉m●そ]m●◆]m●~ら⧗ヨみx7ナ●5ら●~●3タdBのもチリ8もヲい4ちア1い6✽0い6✽03▤ユててu1し}ゅil^axうセ✽jっfcp[ゅ^av8.ヘmloqo^fq😐6♪ork8.タcnのも03リ8も0|6c✽cfcqe[pqlov83.ら●~826う5cまmう5aへmう5_へふ6ちmヨb9|つへp}$▒モ~82サ6ルみ▒42う♪✽12ˇ웃ork,`kxcfcqe[ゅp`rb8.オも13…5セトqol…4さウ^/c22ら웃orkxmbkaトd█😐b★.ˇりork,dpそキカ_pい3へ8.き…bちalkbない🐱czヨす▒41ヒ▒25ツ▒も22う4bまpqloう`お^s♪あノニ2ネq^q~も25も26リ8も3.エ3bま3エ74☉3う`^✽dn⧗dnニほめ_i^pq[`^j[u9…♪aえミfエ5^★`^j[v|★★ふ7ハv9…2♪ふ`ちf|66✽サb♪{コゃ◆ふお_キ`♪|a7✽4タdIのも34リ8も36y144へ.…c✽4う✽✽_i^pqy22b☉|へ☉エa🐱_`⧗cKてんr😐2★Lて,セ😐カ6fふ3セ4.モけす4うc^へ2▤8エ6ロdC▒も44リ8も46ら●そ850タbPのリ8も50う5a✽N⧗`Ny2c3つ3웃iた^Wを}XY~ˇ웃3xbB웃3xuˇ웃i▥,`rxbC|ち★vタddのˇ웃qroゅqxu…♪^u⌂.ウb☉…1☉vふ2さ⌂4ほタ`Lxエ_`☉5ユめs5⌂ほミ^u~ˇレdaユ◜da…6ルf●◆863タbVのき|へ✽dfxエc_ま3}#け867リ8も67ら●~870タdLのも7|a🐱aci^peユ9😐1へ|_2ヲqroゅqxn♪い2へn♪|_bチy47カ_/と875タdHのも7y4/_ま|`お7♪.リ8も♪.タdG|b`ヲ♪2…^✽2タdF…^ハ6…^✽y1こ✽prmmiv[`il`h😐こ/y3b5こ😐aつ02エbb✽こ3キこ2ッはヌりokaのんo▒91xi▥,agxkbuq[mloqんq~ˇ웃4xsvユ,エね✽…4☉あ19😐おaほもこ3▤⧗^p⌂y36♪6}ei~タb?の▤⧗`gy1bお_")
end
function gM()return{z3("$4~20∧iた^Aャほぬ{0"),z4("x:8|y:0|w:176|h:8")}end
function gN(dx,dy)
return z0("$oテニ}-~ひ}Z~よ😐6チ{えネnoqい_☉(~",dx,dy)
end
function gO()
return z0("$f⧗^Eてモける0◜^Jオる2め▥∧iた_d}^H~…3ま1め^Cてソけホリユも1は▒8…2☉3.∧qroゅqxbkュdvほミト~らテふaち5ふa☉5ˇ8いaつ😐れ.とくヘ^Cサ`✽クほヒ▒43ツ▒リテ")
end
gP=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gQ(x,y)
local a=z3("$░z`N⌂🐱}-~とよく█7😐7✽{え",x,y)
x=cR.x+14+x+sin(a)*0.5 y=cR.y+12+y+cos(a)*0.5
if z3("$クめdnほて⌂.ほソ~る39…`ルル6モ~る5よめ`^j[vキおa4キこ3…bメル2モ~",x,y)then return end
gR=z4("!x:$1|y:$2",x,y)dz()
end
function gS()
return z0("$s웃qroゅqxu]|まさv]m●~]mテヒ▒44とよツ◆は◆ユはそあ0ら●◆♥そソけ●いc✽5と█3くフ█3}(~😐2☉0と◝…4/_{w1そは◆●◆⌂くも5ら|`カ^ci^peてモ~●2ヒ▒46|``♪g●2")
end
function gT()
return z0("$`あ/∧iた^AんP~は~웃iた_kは◆あ/ら●◆よ}$▒ソけ86は▒ホ~◆▤テ}`m▒は◆●◆⌂くも1ヒ▒47ツ▒▤あ64█76んO~▤あア.⌂.😐2★░iた_^を}XY~█3んs~はな웃iた^Wはヌ|_^☉4♥な|_^へわはそホなヌら●そうつ✽Wウ2ち{#け●7▤●そ⌂オ}aP~もハはヌ●ヌ|c🐱aメはx5あ2はスあ3ら●x5♥ス|6c☉5▤ホxi▥,_^x5}aP▒はx5●x5キ3ま01う♪★d9.|6cちS~はx7あ/は▒.あ0ら●x7と.サ1✽13は▒/ホxi▥,agx7ヒ▒カ∧こxu♥x7⌂ナゃ▒⌂1ラひほ∧こxv♥x7ひい♪6{w1そはx78ふa★えも1.")
end
function gU()
return z0("$`りmケのヘjっfcp[ゅ^av8😐3✽mloqo^fq😐6★`ユ}a>▒▤ユu31🐱てu♪🐱をおミbj`mv◆]s웃`Oxu|☉✽v]s⧗dn]s⧗`^j[v]m●そ]m●◆]m●~]mテ▤⧗`Oみ▒5/ぬ3~▤●のみ▒50😐1★4▒51ツ▒はなあ/はヌあ4.ら●な♥ヌソけヤ2はx5●なて,4/6}(~はス●なン.}-~ネnoq▒ひ4}(~▤●x5}`lp▒♥ス}(~♥x5ネト😐4ま{dN~はな●な⌂くも/6]s웃qroゅqxu|まちv]mテ.]m●x7▤⧗qroゅqみ▒52う✽★{dPのう7b✽c32てu4.マlhbう0`☉3う0`✽…^へ…カ^シdOす▒54ぬ{/タawウこ0`ウこヲウセちりmケqのˇ|c6さ●x7😐♪`vテサロ2エ4c✽4.エ56ちエ5お_pテ/ユは▒0あ1らテ/と0うcb✽3.▤テ/ひ}&~⌂0う`お^😐_☉-~んio▒…1ま{`^jュ^う57✽Qう/6☉6しふお6.uお🐱い1☉え|`おb0|`わ4ク/エおま22ˇ웃`Oxuテ|ま✽v●う^b★n●◆ˇy13_★●そ")
end
function gV(s)
return z0("$シ_Sテラ⌂ヘe^テゃx5⌂ノ⌂70と}(~ほひ}-~ふ1☉.らテ83タ`^jュ^のも4▤⧗dnんio▒め`^j[v😐お7いお70ヒス6ツ▒は~ユは◆あ1ら●~フソけ●2▤ユu3c32てu6.よてuお|_^☉えマlhb~ヒ▒56めe^♥|a4☉&~⌂ノ}(~め_Sふ3ま…a★-~|`3☉い3ハzセ6ふ6♪w1そは~●~⌂くも7|`cつ|_3★p●そ웃iた^Wを}XY~ヒx7/|`b✽░{u|_^メ░{v😐7へ░{t😐1セe|_こ13はな웃iた`rヒ▒57サカ^3サ5/63サ5セ3サ5セ3サ5ヲ`ユu♪🐱てu31🐱をおミbj`mv◆▤⧗^p9.█34}dW😐カ^Q⌂セ⌂セ😐`★4▒6.エ4b✽ウカc`|☉✽♪.ウ^つ😐cま21…6ハ4x51キbへエ^2☉`うa6さ`す▒6う_cさqroゅqxu⌂y153✽う36チqroゅqう3a♪z1エ62セ4う3_チf⧗ヨみ▒4.}#けゃ◆9😐^さ2😐^ハ1}#けホ2ら웃`Oxaeてモ~ホ|ac✽0う☉✽g😐2★1|c1★`Oxu⌂6|bc/``Oxvひ.…3メz42y145チg|7`✽z^Oホ5ヒ▒62サa★^Oxuンサ`/`^Oxvをサ_ア/y1bおcz/ふ6こw1なも15う54へ2ナ82/はヌ웃iた_dヒ▒63∧4xu∧4xvツ◆も2エ32♪エ3♪`エ`こ0エ^000p●x5りaCのはスホxdMx5ら●x5みヌ.|^`☉7はスあ0◜qゅ^ay3へさ1y32a☉0う2^ちも27らレda█キ2✽る3め`Nニふ♪a:~831はx7⧗_Sヒ▒64♥ス⌂4い♪7y366✽😐7さy3▥へy3^7ちe^◜u♥x7うc3♪_xv😐カ_zア|つさ░zs01め^Eてソうb`✽6も31タmケqのら⧗i^pュす/は▒.😐2★|aaへf웃♪x_>ニ3モう02034.▤8|aカ7♪|a5チ♪|aカa…cへ░♪xauy34お7y4c7ちふ7チ░♪xavいこa|``アク⌂.y626☉6}iトbなも4.も4/y2^2セコす2▤8y2ル☉/|72★z_i^pq[ヨbャんJ◆も42",s)
end
function gW()
return z0("$f⧗ヨみな}#けホリ8も1タ`^jュ^のタaFのヒ▒65∧`Oxemみそ6},,~∧`Oxn4|つ✽{w1~ら8…`✽ッモ~87ヒ▒66を⌂わキお7{(ふ`ま-~んio▒})😐`✽me^pbひナゃ▒█7ラャツ◆も7ら⧗^F●0ヒ▒67み▒7.∧qroゅqxbkュdv|_c✽|a^ちz3.|aカcg●0")
end
function eM()
return z0("$`すx55ツ▒ら⧗ヨみx7ナ83タaJのリ8も3…4ちア1…6✽こヒ▒7/ふb✽`あ42◝0█30ひ2}dUそヒ▒70…`✽o8もこ▤⧗^Fゃ◆⌂ノ∧iた^A}-~}dS▒タdTのら⧗cfcqe[pqlov●4▤ホxcfcqe[mヨbp|ちさ}dV▒もアら⧗dw●7タbuのもハ")
end
function gX(p,x,y,w)
return z0("$`ユu♪🐱てu`|☉✽♪🐱ミbj`mv◆▤8😐cま21…6/a3c32てu`.マlhb~ヒ▒71とン2ナゃ▒█74❎の😐a✽😐2☉…4つ10…4☉.よフ♥そツヌ|6♪cサbち{mケqの|``♪|ca☉|``つ",p,x,y,w)
end
function gY(ar)
return z0("$`テ⌂}XY~とひ|つへ1|つ✽{`j◆]い4✽2😐6✽z2ャ2を0}dUそヒな2ツ▒",ar)
end
function gZ(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.ao-1)*8,sy,b.w,b.h,ha+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
bx=aL eR=ck
hb=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eT)
return z0("$`⧗_`み▒72ゆuゆtひ}-~くゆvゆe😐`こ/~ぬ{2}^aa~▤テ}`f▒",b,eT)
end
function eU(c)
return z0("$`すx51ツ▒らテめ^tナ●/は~あ/は◆あ1ら●~フソけ87はそヤかuゆtひ}-~くゆ^n⌂/よひ}(…🐱7|ち✽にヒ▒73♥そゆvよ|へ☉^n█3め`Nを}&ふ6メツなは~●~⌂くも2ヒ▒749|_5/`{cio▒⌂キ4✽0かvゆe…c/_6…bさ^nてソ|73✽2も/|b7✽5|``★2}&う/b☉:~ゃ▒█74ラ⌂セ|_2057|_10a4|_1/a3タmケqの",c)
end
function hc()
z3("$z0⌂11⌂マケ◆を⌂12😐4つ.⌂イ😐6✽q~ニ6て|ろさ10ひ2ミ^mヌ…`✽.")
z0("$ョあ2.⌂30んO~]😐^★010█75んO~")
if ad==4 then cG()end
for h in all(bT)do cp(h)end
for b in all(aS)do z0("$ョテゆn13}aP~",b)end
if ad==3 then cG()end
z3("$ッ⌂オマケq~")
if aj then z3("$4~21∧^gxu∧^gxv∧^gxt∧^gxeツな")end
z3("$zチ9.オマケq~")
for b in all(as)do z3("$4~15ゆ^l⌂ほャ}(~ゆtゆeゆuゆvツヌ",b)end
for b in all(aT)do
z3("$4~22ゆtゆeゆuゆvツな",b)
if z3("$0か_>ャ}&~ニソ~",b)then z3("$4~23ゆuゆvツ◆",b)end
end
palt()
for f in all(bc)do
if f.aA>0 then
if z3("$░zヨみ▒☉ナゃ~♥x^tオ")then z0("$ョヤかv⌂4.ゆ^>ほャんJ◆",f)
else z0("$ョあ7を⌂0ゆ^>ほを}-~んio▒ミト~くゆu⌂4ほゆv😐♪`{cf◆",f)end
else z3("$4~24ゆuゆvツ◆",f)end
end
for p in all(cj)do z0("$ョヤかuゆv♥xe_ゆ^>}XY~マpbq◆",p)end
for c in all(bw())do eU(c)end
if z3("$░たdaてナる3め`Nニ}&~ひソ~")then dG()end
end
function hd()
if (not bM) z0("$ョす~メててuお🐱9.オ}d^そ")bM=true
if aP!=true then z0("$ョす~チてu1♪.てuセ🐱}d^◆")end
end
eP={af=150}
function cC(eV)
srand(eV or 31415)
z5(_ENV,"ag:splay|ad:3|cQ:0|aH:1|aF:0|gC:0|as:e|aT:e|bc:e|cj:e")
ab=z3("$z02ンく⌂24⌂4ほ}aj~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
at={z4("bA:0|next:60"),z4("bA:0|next:90")}
for i=1,2 do at[i].ax=cE(i)end
aZ=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hr:t;x:216|y:0|w:40|h:4|hr:t;x:4|y:0|w:20|h:4|hr:t")
au=aE("x:112|y:0|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bF:1|hr:t|q35:t;x:112|y:122|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bF:1|q35:t;x:80|y:168|w:32|h:4|aq:-1|aa:sy|lo:0|hi:168|bF:1|wait:60|hold:60|bu:0|q35:t")
bQ=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
ba=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dU:t;x:140|y:168|w:112|h:20|dU:t")
bs()
eW=z4("x:168|y:164|w:48|h:4")
bT={eW,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$ョテみ~アぬ3~]😐7✽{eaの",_ENV)
if not aP then z3("$ッて◝ミrpf`◆")end
if aP!=true then cD(3)end
bt(at[1].ax,0)
he=aZ[3] z3("0|3;0|4;4|ei|2")aP=nil
end
function bt(c,bu)
return z0("$p●◆●~ン.くニ34}&~ˇヤか^n●◆ひノソ~ゃ▒⌂る1て⌂ほはそい2ヲ/◆い2☉234フい4☉0かuヤかilゆefゆilほ♥そ}(~キ7☉-~く",c,bu)
end
function cE(i)
return z0("$f⧗^aニナゃ◆とをモけホリテ}ds▒き😐♪7z/い7ち/み▒76ラみ▒77ぬ{/",i)
end
function bs()
aS={}
for bh in all({aZ,au,bQ,ba})do
for b in all(bh)do add(aS,b)end
end
end
function hf()
local cS,cT,eX,cU,cV=au[1].x,au[1].aq,ab.x,false,false
for m in all(au)do
m.bb=m.y
if z3("$0かt^fqラててモ~",m)then z0("$pヤかt^fq|☉☉⌂ほˇヤか_rヤか_rラて⌂くニ34}&~",m)
else
local aG,bX=m[m.aa],m.aq
local br=z3("$░たeeとナる1み~33とツ~",m)
z0("$ョテゆ_C9.オんd◆",m)
local bq,aU=m[m.aa]-aG,false
if br then
if (m.aa=="x") cV=true
ab[m.aa]+=bq
if z3("$░z^E⌂ナゃ◆◜vニソ~")then aU=true bX=1 end
for s in all(aS)do if z3("$クよ}#けゃ◆♥x▥と}^I~",s,m)then aU=true break end end
if (aU) ab[m.aa]-=bq
elseif aL(ab,m)then aU=true end
if aU then
if (m.aa=="x") cU=true
m[m.aa]=aG m.aq=bX
elseif br then
ab.vy=0
end
if z3("$クオゃ◆∧░^nフ}#け",aU,m,bX)then z0("$pヤかt^fqヤかeliaラて",m)end
if not aU then z0("$pヤか_rヤか_rラて⌂くニ34}&~",m)end
end
end
if cU then
au[1].x=cS au[2].x=cS
au[1].aq=cT au[2].aq=cT
if (cV) ab.x=eX
end
end
function eY()
return z0("$f⧗s5てモ~る4め^aひナゃ~めdkオホリあ/😐ロも1ヘ^Eユめ^Eほヘs5あ1.ˇレ^Jふおa`あ/6ぬ6▒は~⧗^Qラ}bjmqvのは◆あ/ら●◆よ}$▒ソけ●2は▒ホ~◆ˇヤかn78.ウb☉p●◆●◆⌂くも7リ…2★")
end
function hg(aB,by)
if (aI) eH()return
local eZ,bI=ab.aM,ab.x
dn(aH)
local dt=1/4  local bz=z3("$クゃ▒て,れラて",by)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuて}#け")then z0("$pレuレu◜suと}(~く",dt)
for b in all(aB)do
if bx(ab,b)then
if z3("$ク◜tく∧░uソけ",ox,b)then z0("$pレuヤかu◜tほˇレsuユ",b)
elseif z3("$ク∧░u∧░tくモけ",ox,b)then z0("$pレuヤかuゆtくˇレsuユ",b)end
if (not by) ab.vx=0
end
end
end
z0("$ョ●x▥て,14め^E}(~と}`i◆",dt)
z0("$pレsvユャほ◜svャミfa◆ˇレ^Jあ/オ")local cW=false
if (by) ab.hh=nil
for b in all(aB)do
if z3("$░たuゆuゆtくソ~ゃな9…3☉▥…🐱70かuモ~",b)then
fa(ab,b,oy,bz)
if z3("$クゃ▒◜^Jゃ~よオ",by,cW)then z0("$pレeeヤかn13ゃ▒とラ9.",b)cW=true end
end
end
end
dq(bI,eZ)
end
function hj()
return z0("$`⧗^P9.オ}ed~ヘdnユ◜uャくン2ほ⌂ノミfa◆んio▒ヘ`^j[vふお^vふわ642ふこ/`⧗_Qんk▒")
end
function hk(bf)
return z0("$f⧗ヨみな}#けホリ8も1ヘsわテタcmの▤あわぬ6▒",bf)
end
function fb(c)
return z0("$p●~あ/み~🐱ゆuゆtひ}-~くゆvゆeくン😐`さn11ラゆ^nぬ{2んq~らヤかsュqf`ケ[cfゅすˇ웃░u8サ7ち░░tほ|63♪ˇ웃░v8|6aメ…2✽`●~み~れぬ3~も♪らヤか^^み~.0ナ●.|63こサc♪+サ7ヲう0わ00😐4つ+サ`✽p웃░n7⧗^Eてソ~▤⧗^pよ}abiウb☉^jテ|a🐱_1|aロ`⧗^Qよ}^aa~",c)
end
function cX(c,fc)
if (aw==c) return
for s in all(at)do
if s.ax==c then
z5(s,"ax:n|bA:300")
if z3("$░z^aをナゃ◆めヨみなナ")then z0("$シ^C웃_bx_lめ^C█3くミト~")
elseif fc then
for b in all(aT)do
if (b.am==c) z0("$ョ●x^Qと}abi~]😐7★/み~ヲぬ3😐7ま^pと}^aa😐7さ{bwの",b)
end
end
bW(c)
return
end
end
end
function bw()
local ae={}
for s in all(at)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function hl(an,bd)
if (not bd and run.eA) eD()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aS or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cY=bd and bw()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bA=(b.bA or 0)+1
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
if bd then bH()ah=true
elseif aF<be.bo then
aF=min(be.bo,aF+b.ao)ah=true cZ=true z8(16)
end
end
if bd then
for c in all(cY)do
if(c!=b.am or b.bA>6)and aK(b,c)then cX(c,b.q9)del(cY,c)ah=true break end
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
if z3("$クみ~わナゃ◆よ█😐3✽",aa,i)then bt(c,au[3].bu)
else
z0("$pホか0ホか0ゆ^nゆ_Cラて,23}(~く",c,aa)
if z3("$1か0ゆilソ~",c,aa)then c[aa]=c.lo c.aq=1 end
if z3("$1か0ゆefモ~",c,aa)then z0("$pホか0ヤかefˇヤか^nユ⌂ほ",c,aa)end
end
else
s.bA-=1
if s.bA<=0 then
z0("$pヤか^u●~}`B▒ˇヤかkbuq⧗`Nン.く",s,i)
if i==1 then bt(s.ax,au[3].bu)end
end
end
c=s.ax
if c then
for fd in all(aS)do
if aL(c,fd)then z0("$ョテ}`U▒]😐1✽zヲぬ6▒",c)break end
end
if z3("$0か^uゃ◆め`Nゆkbuqモけ",s)then fb(c)z0("$pヤかkbuq⧗`Nン.く",s)end
end
end
if z3("$░z^aをナゃ◆め`Nを🐱ナ")then
aw=z3("$4~25め`Nを.くぬ{0")
z0("$ョあ3ン}bf~")
end
if aw then
fe()
for s in all(at)do
if z3("$0か^uゃ◆♥x^tゆ^u}^H~",s)then cX(s.ax)end
end
end
for c in all(bw())do if z3("$ク♥x^t}#けゃ◆と♥x▥}^H~",c)then bH()end end
end
function ho(tx,ty)
return z0("$p●◆テ∧^txuほはそあ/フフ}(~ネnoq▒ミ^u~はなあ/,0♥そミト~はヌすスキ6✽/◆♥そ}-~♥なキお7え∧^txv∧^txt∧^txeぬ{3はx5⧗^rを}XY~はスすス∧5xu∧5xv◝,0ほ∧5xt∧5xe⌂2,2くキ^ち7웃^txuふ3さt…4☉:~ゃな|`4✽░^t…🐱7░5xuモ~ら●ヌめ^Pぬ7~る4♥x7オゃ◆♥ヌ♥ス}^I~●/ˇ웃^txn148.…a✽リあ/|へ☉g…6さu웃4xuいカa…_さo●◆}▥p▒⌂,1ソ~",tx,ty)
end
function fe()
return z0("$f웃^tx^n⌂ナゃ▒ひ.4ラひ6█30}el~ホˇい^✽ユ9ふ4✽{にも1ら⧗`N∧^txkbuqモけ86は▒りokaのんo▒▤テみ~ろ∧^txu∧^txtくニく∧^txv∧^txeひ}-~くぬ{1んq~|^カ6kbuq|7♪6z1.くも6")
end
function eQ(b)
return z0("$oレuャくゆuほゆtひ}-~ほ}▥p▒ひ4ソ~ゃ▒0◜vふaつvふaさeふa01",b)
end
function ff()
return z0("$f⧗ヨみな}#けホリ8も1ら⧗^g}bN▒ゃ▒◜^Jゃ◆め^Cてモ~ゃx5め^aをナ❎の…c✽Eてソ~●2ヘd@웃bMx^cめd@キ_✽{えミト~ヘ^Cユ▤あ01ぬ6▒ら8い7☉bMx^cモけ●|`^☉|7♪`●/タbiのもセタbqのもルもメ")
end
function hp()
if ag=="fourth_end" then
aP+=1
if aP>=30 then z0("$ョす~/6♥xorkめ^Cめ^Eぬ{2}dA▒")end
return
end
local ai=z3("0|9;6|78;4|fm|2")
if z3("$░zヨみx7ナゃ▒と",ai)then if ad>=4 then cB(true)else cC()end return end
if z3("$zハみ~00んj~")then
if ad==3 then el()elseif ag=="play" then et()end
return
end
if ek(ai)then return end
if z3("$░zヨみ▒☉ナる19😐^★ルナ")then em(ai)return end
if (ag!="play") return
if cQ==30000 then
cQ=15000
for s in all(at)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|★★⌂3しほ")end
end
z0("$シ`N⧗`N⌂くヘs5ユめs5⌂ほミ^u~ˇレdaユ◜da…6セ")
if z3("$z04み~01んj~")then eY()end
z0("$ョりecの]|つさgの")
if ad==4 then er()end
z0("$ョりekの]|つ✽/x^p⌂オ}ei~…🐱`Q9.😐bつ")
if ai then ff()end
if (ag!="play") return
for b in all(bc)do z0("$pヤか^>ユゆ^>⌂ほミ^u~",b)if z3("$0か^>てソけゃ~ゆbQオ",b)then del(bc,b)end end
z0("$ョ●x`gて,✽んr~")
end
function hq()
return z0("$`す~むツ▒ら⧗ヨみx7ナ83タaJのリ8も3…4ちお4…6✽6リ8も6😐cちこ2😐c✽セタdqふ6✽セ▤⧗dnめ`^j[v}`^jュ^~タe`のは~⧗^qは◆あ/ら●◆よ}$▒ソけヤ5は▒ホ~◆はそヤか^uら●そオゃ◆ゆ_>を.ふ1☉0ヒ~ムとめ^q⌂}XY~ナゃ▒ひ.ラひノツ~も03ら●そゃなゆkbuqめ`Nほ⌂3サ7☉3ヒ~✽∧{u∧{vツ◆も03は◆●◆⌂くもアう5カ6gゃヌめ^a█う6お6る0め^g}bN▒ホ3はな⧗d@みそ6},,~∧bMx^c},,~はヌ8キ5メ/x7∧^gxv∧^gxeくをくうb🐱_zアくミ^u~る1ふ♪6z5ほ▤●な∧^gxu∧^gxtひ}-~く♥な}$▒ひ}(~ほ♥ヌ◝マoトqそうお✽|_`こうルこ2ヒ~☉サa✽/ヌう61★12も13▤8エ▥☉.タaFのエb1☉")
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
function fa(p,b,oy,bz)
if p.vy>=0 and not b.hr and oy+p.h<=max(b.y,b.bb or b.y)+bz and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.aM=p.aM or aH==1
elseif p.vy<=0 and oy>=min(b.y,b.bb or b.y)+b.h-bz and p.y<=b.y+b.h then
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
