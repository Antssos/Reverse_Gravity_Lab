pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aU in all(z3("$サぬ5▒む~25⌂クヒmifq◆",ac))do
local p=z3("$サむ~02⌂クヒmifq◆",aU)local op=p[1]
if op=="j" then z0("$pれ/~トふ}XY~}qlkrj▒⌂き",p)
elseif op=="p" then p[2]=z3("$サふ}XY~む~/6ヒmifq~",p)
elseif op=="s" then p[2]=z3("$サふ}XY~む~/6ヒmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pれ/◆トを}XY~}qlkrj▒⌂き",p)end end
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
elseif z3("$サむ~モナろ1つむ~01ナ",op)then
local af=p[2] local ao=bB[n]
if op=="s" then ao=z2(p[3],al)end
if (op=="p") bB[n]=nil n-=1
if z3("$サ⌂}XY~⌂ナ",af)then al[af[2]]=ao
else
local am=z3("$サりふ}XY|ん★3よ3ホ…め4",al,af,_ENV)
if not am then am=_ENV for aV in all(z3("$サふ}XY~む~26⌂クヒmifq◆",af))do am=am[aV] end end
am[af[1]==3 and(z3("$サりを}XY~|ん✽3よ3ホ…め4",al,af,_ENV))or af[3]]=ao
end
i+=1
elseif op=="r" then return z2(p[2],al)
else z2(p[2],al)i+=1 end
end
end
da={"$░た^Jゅ~ひたeeクゅなひたuらuらtきタ~…3♪▤…🐱70おuユ~ゅ~/も^E⌂};;あc☉4~30つテ~ち,/カて7z/あ`え.⌂みへ4コ1へ4ル","$の0c67c|めほ0c176キ😐4ほ`cモc🐱め7の6c5😐`☉5cモcやめ7の2c_😐6☉2c☉c✽🐱7の/の😐6☉/c☉c★🐱7のc7モの2c17のの3cモcこめ7`の717のせ77あ2✽`ょ^`🐱7^の737bc`7のの☉7ラ^400^7🐱77の757`cb7のac☉6め^`わ^6🐱76c772^77^の7☉の_c☉6🐱^cてて^6🐱74c675^677の7モの^c☉5め^c00わ^5🐱73c57^^575c473^47の7c☉4🐱^^て7^て^4🐱72c57_^575c375^37の6c☉5…4え5🐱71c57`^475c277^37の5c☉4🐱▤て7_て^4🐱71c47a^474c377^37の4c☉4🐱^`て7`て^4🐱70…4え^^2…4/_1^13/^し0…bく3🐱^aて7aて^3…bル|6て^3🐱▤02え…bえa|`bほ3い/^☉4.い/^✽/い/^くへ`✽^フ★へ`☉い44✽☉/^174…^ほ70^☉…^え7^577c07し17/^☉★ノ17/^の3あわ11c673^777c07し★27★☉あわキ037^し71あ4☉c757_c/あ2☉07ノ☉/c.カ6ル2の747_cし17し07し1703の5…`ロ3の727_c★ノせ03モし27せ/あ🐱_いハ`4の707`c★せし★03モしモ/cしの^い56ロ5の7☉の/c034cノ0cしい`6エ7ca7の1cノ6cし★の7ウ/`ロ_c77y2エ✽ウ46コy226こ😐b/`1ウcめ1のの4cハ5|や♪♪の5y126ロのの4c🐱ノ04.|やせの6y1^め11cんbcんの0cノわ.|やほくノy1_て6y1c`こ1cエ2cフ2cエ5cフ5cしょんわ|やまめょしの7y24め1エ/cま16/cエ6cま164cノ04め|やこエノの^y2`🐱c7cょラ✽🐱ん🐱✽ラょ7c😐てb3cノ/|a🐱cわノの_y30^せ_cラ✽ハ6ラ6cエ|ま★エ1cノ.|a4せわんへ6✽y36^✽_cコフコ3cんエ/cコフコ/cエん.い7わ7`y3b4☉ac204cょ2c202cょののの3y4ハ_せ00bc00のののay43て_|め★3y46🐱_|め★6y4^bえy4`2こy4a6コy5🐱コ2ウ6め3|や46♪/い1`ル|や46/y1エロ|や46くノ/y13^ル|や46めょし/y17^ロ|や46エノ/y1``ノ|や46ノ/y2ょル|や46ノy1✽61y2✽5_て/c🐱|c`56し04🐱ウ626て3ょウ645`y2★✽y2✽5404めょノy37フわ3y37ん`ノy1こ62y6エのy6エのy6エのy6エのy6エのy6エのy6エのy6エのy1こ/`のののの7c4|こ☉ののの6😐わ1☉2^☉😐4ま^cキ🐱キ😐4ま`c🐱キカ🐱^ののの_c🐱キ😐^ヤへ4✽へ^コ^あ2モ7😐^え😐b★`c47ののの2ケ2えケ6★^c77の3c131せc3へ2ノ7c_7の0c63🐱の2…2せ…6★6c27/^37の/c33モノチ4コチ^★5c173^17のせ2337ノの0ケ`モ5c174^07ょの23モ/^07ノエbあわ1あ4★4c075^17の13モ1^モ13b|7わ1|74★あわ5カ2/a174^17|76★13aあわ5あ4★3|cb☉/c133|76/_|7`★3c271^27の/c23172|7^モ|7bこ_7の2c^…`/aあ🐱`77の6c43c|7め_い`4こ57の_c13の.カ003^c07ののの/あめcウb2♪い0わ`y10bエ|めフ3cしせノy13わラ3★😐4♪2c/^3c/^3あ🐱cac/^4c★.あ🐱cy64わ6😐6/6あ^こy3♪ルy614/^あbほy5a6ヤy^52/6|``こy57わ^ょ.y5_め_ょ|c`こy53わ4y4b^✽😐^エあbまy4^4/6😐6ヤチ6せy44め5😐^/6い522^yabbエy3^6♪y^cわ2…2ま|b4ての7ya2わ5めい66まの7y`b4ロ/い4bほの7ウエわの7y`0bル|76く|bラ/|め♪6c","$ュ⌂クムスq~⌂39.😐6コサりホ♥そ♥な♥ネホ♥x5ヒpmoセあて6.","$サりホ♥そ♥そ♥なヒmoネムスqね","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/を🐱メrpf`~","cinematic","$qrqlofス8kxsコ8q","level5","level3","level4","aF:0|aH:1","$z5ち◝メrpf`◆","level2","ad:1|aH:1","$^p8bx`g8bx^C▥d@▥s68cxm[_bclア8cxs♪8c","$u86{v86ztヨ{eヨ6","$`N▥kbuq[mloq●xdn▥`^j[v▥s018c","!x:$1|y:$2","$ン8pmi^vxsて8kxafスld8kxs.▥aN82{s02●やxcL8bxcK8bxc^ab8.","$qrqlofス8pニqolxsエ●xsコ8c","$ュを🐱◝メrpf`◆","$#u8%/xv8%░t8%1xe8%{su8%3xsv▥^l8%4","$サり█+/つきホ})😐7★0😐7☉2|★☉3}ア`qcfiiな","gift_intro","v13","title","$ン8p^``fabkqxs.▥`g8b","$z+/⌂ハメrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofス8pabifs◜vxsエ●","v8","$z4つきヌり|ま☉ル😐aほ3😐aえ/◆}ア`qcfiiなふ.…bほ1…bくmpbq◆","$z4つきョり|ま☉ル😐aえ/◆⌂/}iニbな","$zMアpp!C8!Abifs◜つ█+ノりき⌂/っNそ","[","/","]","$サり█+6ホきャっNそ","$ュ◝0⌂05|ょ☉.}ア`qcfiiな9…4ノサ}ア`qなりヌ/◝6つっNそ","\n","$サヌ/り◝っNそ","$zC8!Kbuq█74⌂わャっNそ","$サりホ█7}`fo`cfiiそ9😐a★2⌂.😐bほ","$サ⌂3█+/つきりき😐b✽♪}iニbな","$サち█+/つきりきふ.ち}ア`qcfiiなち⌂クムスq~⌂39.😐6く","$zモ4つ⌂0ヌふヒmoな","land","run","idle","launch","rise","fall","apex","$faib▥i^ka86xi^rk`e●zofpb●░cスi●{^mbuミ0","$サり█+/つきホ|★☉2⌂}ア`qcfiiな","$サり█+6ホき♥そっhそ","emitter_fire","emitter_idle","${`^j◜^ねち}`ip▒█T>II+B█30を3ョっNそつり█32😐6こzC8!Obpq^oqヌ2◝5◝っNそ","$z0⌂11⌂ムス◆を⌂12😐4こ","$ュ⌂クムスq~⌂39.😐6く","battery_","$サ█+2りき|せ✽1きっh◆","spark","${`^j◜^ねムスねふ⌂11⌂ムス◆を⌂12😐4こ","f_before","intro","delivery","$z41█72◝0⌂キ█3}ア`qcfiiな9…4ル4}ア`qなャ2⌂ラ◝/|え☉.}iニbな█>ャ4█74◝っNそョ3ケb✽72|62/^…4ノ|62ほ64チ7☉71|62エAョ6|62ロ41⌂ょ…🐱6く3い☉モ…5くい★ロヤョ5|え☉|64ほPM>@Bいま✽♪6|6_まGrjm|b4★7😐aえ","$ュ⌂クムスq~⌂39.😐6ヤ6█34◝⌂/⌂く⌂や😐3★{ppmoセあ7✽.","$ュ⌂クムスq~ち█74ふ2ふ6█75⌂や⌂0⌂2ヒpmoセあ^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$や🐱や🐱ょc.|ラ1b^🐱ハラ🐱ラハ04🐱3🐱し`🐱3🐱ん.|✽え4🐱5🐱キ🐱ょ🐱ん.あ🐱^2🐱ラ🐱め🐱し4🐱1…6え3🐱ん4🐱ハめ`…6★|や✽04🐱ハ|a2☉2ケ6え0カ6✽🐱し6😐🐱_b🐱ハめ^🐱5cラ🐱04|64★|や✽エ|`て^|や✽54🐱1…6せ54🐱5🐱や🐱ん🐱め😐2せ4😐`✽い/b✽.😐`★24あ2え…6え|ab✽い2て7ケ🐱_|や☉|^🐱_…6♪カ2ほ6🐱0ハ0^🐱00|a`★い54こハや6🐱5ハ56😐2えいこせ2🐱ょ0い54★|a🐱6リょ|7め1いc4✽3🐱キ|^2え4い`4せ44…🐱^い4`こい/`✽1い36せ😐2こ/ケ🐱cあ`✽い4`こ|6`こい_`ヤ😐2こ1あ`え|72☉い72えい7`☉4🐱5カ🐱`ウ_bえ|`6こ34ウ`^★ケ6☉い0`せ|`6✽い32こ1い32せ|6`こ|c🐱6い72✽ケ🐱6|`6こy16b☉|やえ4😐2せy164こ😐2こい2🐱`|72☉ウ`め1ウ76こウ2`✽y102✽い0`こ14ウ32★|や✽24y1/`★y27て7いや✽cやy1c6★2by2こえい6bせいエ✽16ウょま44ケ4え|cb✽6|`b★い3b✽4y2フせフあ🐱_🐱やカ`ロ34y12^★い4^✽2ハ2い1て64ウ6^★あ2こy21^♪46🐱1ウ2て`6ウ1bせ|_🐱_3🐱ラ…🐱_1🐱め|^`♪いやせ…🐱61ウ04え|b`ほ🐱ょ6ウ0てc😐🐱c0😐🐱_5😐🐱_へ🐱63…🐱_|62✽ウコこy1bb✽てい🐱★いb4✽ウ^b♪…🐱7あ🐱66y334えy4^`2.|ラ`フ.","$ュ}`ip▒ち⌂クムスq~♥😐a☉|や✽02りメ^mネ","$ュ9|や✽サふ2⌂6メ^mネ","$ュ⌂クムスq~","$zエ⌂4つき⌂⌂りホ⌂♥そヒpmoセ","$サりをつきりャ}iニbな","$zエ⌂4ョヌつりホ♥そヒpmoセ","$ュ⌂クムスq~ち█74ふ2ふ6つり😐て_あ^こ/◆ヒpmo▒.へ6✽.","$z3つムス~⌂1り😐♪_4ホ…♪`ち😐🐱_0😐🐱c2♥そ😐🐱_1…🐱c7♥なケ🐱`.♥ネ😐♪_5♥x5😐🐱6","$ン8piたqrqlofス8kx^aと`N▥i▤[qfjb▥^E●xdk8cxs5▥s78cxs♪8cxs68c","$^Aヨ03xifcq[qlm87░ifcq[_ゃqlj●てxn02さ{n03●10","$u85zvヨやxt83░e829u●zv●54xt82ze829uさ{v●26xtミ…6✽74xvさ2…5こ6xv▥t83ze869u836xv870…2こ♪xv●て😐2ほ14xv▥t826xe86","$u▥v▥t86xeヨ039u●62😐2く5zvヨ✽xt83░e●5😐3★{tれeヨ/9u●/6😐3せxcifm8q","$u●{vヨやx^n●9u●56😐♪^+/","$u87{vミ3xt86xe●.","$u●zv86xtヨ{eヨ6","cQ:0|v18:n","$z+/⌂3🐱メrpf`~","$ュ⌂3🐱◝メrpf`◆","v9","$z/ふムス~ち⌂クムスq~ヌ6⌂.ヌ█3.⌂3◝メ^mネヌ⌂🐱⌂01⌂ん█3}ア`qcfiiな…5ノ.ャ}iニbな⌂39.|64ヤ.を2◝6ふふヒmoな…5✽.を/◝3█31█73ョ}ア`q|61☉26|6て73/ち|^6まサっfiim▒あ1ルケ2✽cfiiな…c☉.","$z♪6⌂や⌂ノ|ょ★0}ア`qcfiiな⌂☉⌂し⌂ヤ|ょ☉5}ア`qな█t⌂♪9ケ7✽.ムoニqそ","$ュ⌂クムスq~ち█74ふ2ふ6⌂ラ⌂や⌂0⌂2ヒpmoセあ_✽.","$z0つ⌂03つり}iニbな","capture","$u●🐱xv83░t●zeさx^n●","$ュ⌂クムスq~⌂39.😐6ヤ42█74⌂6⌂0█7.😐2✽14ふ2ヒpmoセ⌂コ|ょ☉4█7⌂/6⌂♪😐2☉あ♪7{mスqね","$zく0⌂♪⌂✽ヒmo◆","choice","normal_end","${`^j◜^ねち}`ip▒█klojス!bkaヌ2█33◝ムoニqそ█qeb!qorqe!ib^sbp!qeb!t^アelrpb◝ャ7ャあ6★","$su▥sv▥^J8cxee8k","$#u85xv●44xt●░eさx^^8pvxilれef●44x^n8+/x_C8.,1xs◜qf`ス[cfア8q","$#u●やxv87{t●░eさx^^8puxil874xefヨやx^n●x_C8.,23","$z2ヌふ1⌂65█3}ア`qcfiiなふモ█30ふ3/…6/_2⌂27◝3…5/^ヤ.⌂46ケ_☉…7ヤ","!run:$1|aF:$2|aH:$3","table","$#alkb8%/x`W8%░dp8%1x`k8%{_lヨ3","$#u8%/xv8%░tさxeさ","reward_f","v8:t|f_before:t","$z5つきをり|ま☉0ホ}`fo`cfiiそ█3あく_7😐`ほ2😐`え/◆}ア`qcfiiなヌ…aほ3へ7ほ♪😐aモ/◆}iニbな9|`めん…7くmpbq◆","$zC⌂0つきふり|ま☉5っNそ","GET OUT","RETURN","$サ█33ふ6つき◝.り}ア`qな","$サりャ/◝っNそ","$z6⌂.ムス~⌂2█7😐♪6","$z6ョムス~⌂2⌂2😐て6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|eA:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","ad:5|ag:splay|cQ:0","$u●3zv87░tミ░e82","aS:e|as:e|cj:e|fN:e|fO:e","$u●4zv854xtヨ{e●4xbk◜dv▥n♪▥ci^pe8.","$♪3◆7む░61♥✽▒コ♥3z60","$u87/xvヨ5xn5とtヨ6xeヨ{n4ヨ🐱xme^pb●xae8.","$s5▥s018cxsて8k","4,7,9,19,22,26,44","$z5⌂ハ◝メrpf`◆","$Ao,Obax>d^ニ= Tfqe!qe^q!grkh=セx749T>IIBxBSB,!F'j!e◜b, F'ii!pqlm!efj,▒ュ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfア, C8!dfcq,▒/ね","$BSBxVlr!`^jb!_^`h# Vlr!アスiv😐4★,▒░429T>IIBxTb!ib^sb!qldbqe◜, Kl!jlア!nrゃ^p,▒ュ","was destroyed.","$zわをヒcu~","$#u8%/xv8%░tさxe87xsu▥sv▥^>ヨ2zn78c","$zモをヒcu~","$#u8%/xv8%░au8%1xav8%{_>8.","$zてをヒcu~","q10:12|flash:3","$#u8%/xv8%░tさxe87xsu8+/,4xsv▥^>ヨ2zn68q","$z00をヒcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01をヒcu~","$z0つき⌂/り|せ☉01😐bま3😐bほ3}ア`qcfiiな9へ`0c😐bま4}iニbな█3…^ほ0へ5ま/へ5/`|71くへ_1^4}ア`qなャ…^ほ1へ5ま.😐aほい02ま7|7くめ5…bほ6…bほ1ち}`fo`cfiiそあ002/あ1✽…c005ムpbq◆█+/|_^ま2…_ほヤへ6/_い46くへ`0a😐aま5いc_こへ6♪チ5ま|72/a.へ6まウ6aまい_1ま+7😐aほ7いc7ノ|a`えへ`ま|_cま😐b♪|73/6","$サ⌂1りきホ⌂3😐1えz♪}iニbな","$z+ヤつきャり|ま☉1⌂.}`fo`cfiiそ","$z76ヌ.ふ1ち}`fo`cfiiそ9…めモ}`fo`😐`せエふあ`/^エ⌂ケa✽そョ5😐a☉☉|え✽7}iニbなあc✽07|★✽3/…♪a","$zbjfqq◜[faibつ█+6りきホっhそ","x:18|y:20","gq:0|cam_y:0","${`^j◜^ね⌂3}`ip▒","x:92|y:4","$ュ⌂クムスq~⌂39.😐6ヤ6.ヌを4⌂4█74を0|し✽エヒpmoセ","x:111|y:56","$ュ⌂クムスq~⌂39.😐6ヤ.ちを0|し✽42😐1せ{ppmoセ😐1✽…cま74…c/^へ_くz42|せほあ🐱_","$ュち⌂フ⌂フつりホホヒpmoセ","$zエ⌂4ョヌつりホ♥そヒpmoセち⌂クムスq~⌂39.😐6く","0|8;0|8;4|pal|2","$z74を0|し✽エつりホ♥そヒpmoセ","$z6⌂.ムス~","$ュちャ2ャ2つりホホヒpmoセョョムス~","$z6⌂.ムス~⌂2█7😐♪`ラ█3.⌂6⌂0つりホ♥そヒpmoセョョへc♪ヤ😐て6","$z74ちを0|し✽+0つきふ3り|せ★2ふ2ヒpmoセ","$サり⌂4⌂4ホ♥そ♥な♥な♥ネ♥x5ヒpmo▒.","$zAO,OBAふふ/ョムoニqそつ█7/😐`✽5😐`えz0⌂3⌂03⌂6█3}ア`qな","$z1⌂4つ⌂5り}ア`qcfiiな","$サふ⌂コ⌂/ムoニqそ█pm^`b8!cfア!!!p8!bufqあ♪6わ◝あ🐱^","shells ","$ュ}`ip▒█QORB!BKAヌ6を0⌂/っNそち⌂クムスq~⌂39.😐6ヤ.を3█34ふふヒmoな","${mスqね█Tb!ib^sb!qldbqe◜,を.ョ6◝っNそ█C8!Mi^v!ン^ニを6⌂✽ャっNそ","$ュ⌂クムスq~⌂39.😐6コサりを0を0ホ♥そ♥な♥なヒpmoセ","$#u8%/xv8%░^>●░bQ8%1","$サちりきホ|★☉2😐`モzコ}iニbな","$z74█74ふ2⌂4つり😐てa1ヒpmox7","$z42つ⌂6⌂0りホ😐てa2ヒpmox7","$uヨ6xv86zt●░eさx^n●x^^8puxilヨ6xefヨや","$u●4{v▥t●░eさx^n●x^^8pvxil▥ef●3{n118+/","!x:$1|y:$2|aq:$3|temporary:t","vy:0|vx:0","y","aA:360|bA:0","!x:$1|y:$2|aq:1","${`^j◜^ねムスね9😐1ロュ}`ip▒","fourth_end","$z#つふ.ョムoニqそ","$z#つ█+4りき⌂.ムoニqそ","$zc8!abifs◜つ◝りき◝ムoニqそ","$ののcせせ3c3のののの_🐱435ょ_🐱3cほ🐱3のの_cモa^モ/c6🐱4_5ょ6🐱3🐱46cし…2く4🐱4c5ょ4へ2ほ1c53モaめ7/c3🐱4c5ルょ3…2モ2🐱4c515ょ2…2ロ♪/^3め^♪モ/c1🐱4357し5ょ1…bわハ415cキ5ょ0…b03ルcめ4♪/あ003リ4ルcラめ3🐱ルょリ3🐱755☉5.あ^☉1キ3い12✽リ4ん2ラ`5ラ`2🐱5ょリ3♪53て26♪53/あ^/_1🐱`05こ3🐱`05こ1へてa🐱66へ🐱^7c1め2♪aあ`☉2`3やあ2え2🐱41🐱65b/61🐱41あ^モチ4/63🐱4♪`6リ42ウ0て^あbえル1ラ`5ラ`1い02☉4🐱4🐱`6🐱ょウ36えめ2♪aい6^☉1い66☉5ま64い6^★2a73いabく5め61ラ41め…`くウ16♪5め6てエんエ0あ🐱aヤく12/^♪131キ71ウ^🐱c5め6て2あ4わy1/`こあ2モキ2a^ヤ1c7🐱475ょ7🐱36🐱61ラ41🐱65…bノ3🐱5エ🐱ょ75ょ🐱エん3🐱36こあて_5…b/c7★66…bルリ455ょ/…b☉^✽67🐱3のの/c1キ3♪a7♪あわa3あわ`ハ435ょ0あて_ノ✽3あ4えノ1キ3125キ3♪/あ^モy1^6★あ2コ`🐱415ょ`…6まめ3♪ノ♪333キ31めca🐱4ルょa…^わcせ🐱3cしょ6y1b6✽/c♪33♪7c33/…2え|7^え…め/y37て6","$#u8%/xv8%░su8%1xsv8%{^>●♪x`8%3","$s018cxafスld8kxafスld[nrbrb8bxdO8k","vx:0|vy:0|aM:t","$c.|ラのせせせめ3♪くヤラしラんラ010て5ロんキ0005リ322キコ21やキラ31や🐱4/へ2✽🐱.へ4/aん0わ1ヤょへ6ロ7へ6★リ3🐱めやめやん🐱ルコロ0501んキラ05ロヤし22ロラ21やコ31やめ✽3へ6/6ハコんコキ00へ^✽んコル♪へ`コく/6わ✽い0て^🐱しへbこ0て5101へ^こ1やキ🐱やわ01ラ21しキラ411♪6め✽.|7b☉ハ3やくやラ🐱1て50へ`052♪6/へ6☉1キリし2🐱3🐱2♪3め🐱し♪1リ4リ1リく🐱4ル|`bせ12し🐱23🐱し22🐱やし🐱ノ12し42し42し621く2c.ケ`★わしリ3🐱し1め3🐱してわ|✽ル0|✽せあ🐱6|✽ほ♪1/cせ🐱🐱い0^☉カb★🐱☉し☉しハ3ハ3☉🐱☉カ2✽め✽め.😐6コ3こあ6✽03…🐱a7して|✽え🐱3♪/い^て7め☉わ✽し2♪3☉🐱し🐱こハ3ハ`ハ6/カ4✽6く.😐2♪7ハ`4😐4こ`て0|✽こ3リい`^☉✽🐱1♪`✽わ✽☉し🐱し🐱しモ🐱し🐱モしハく6😐🐱6|_b✽😐2ほ0あ2✽コえい1て6/`😐4☉3.|こく🐱☉✽わcせめい5て6い64★.|6`え🐱7🐱こし🐱し3🐱7し☉♪く/いc2✽7し☉リわ|b2✽7ラえ.いcb✽😐4★♪6め13こし✽め☉し☉🐱1|66ほくい32✽|や✽ハ`ハ34🐱`0チ^こ🐱`0チ6☉ハ_/チ2ほハ6くょ13こく🐱こウ52✽フ☉/6こ26モ/`☉こ07こ07こ☉🐱11☉こ07✽☉✽☉こ07フ☉こモ_😐🐱70`モフ3`/6☉こモ16cせ🐱1や11ん21コルラんコん1て50て5やん2🐱わ1し1🐱く2y1c^★ロや31ラん00010て5ラキやキし🐱03んロしてくヤc🐱4キエキエんょキエ11cんい1て7ノy3b^★0^しハ_しキエ15c✽め3ハ…2え🐱★せノ♪/_y2コ✽cこ🐱3🐱y2`て^c🐱cハ3★/_ノ♪13…2ノラ3🐱02ノ♪くやめc☉ラ3🐱や…6ほ3ハ3わノ♪1/c☉🐱3♪/…2まラy3aて^|76☉7🐱3♪0…6ほしてへ`♪…てa3🐱35し🐱35c🐱y3ab★3く🐱1♪3めc🐱リ1😐2え1コめ3わ🐱め🐱3コ🐱35/cん3🐱33cラウ^6★2🐱やし12🐱めc🐱5ょ15キルょんやくしめ15エロ05や🐱わ1504キ05や1/cめ31め3ヤ2🐱3y4``☉3y3エ✽2リめc🐱32🐱2🐱め♪ケ4✽や0y4c4☉ハ2🐱わしてわやめ♪カ🐱6コ15やめル0て5cキ🐱3🐱やリ21カめaい`^✽やハ3め🐱/カわ3ラんラ05やわんラめやcめラ3めしや🐱し/y244✽/c🐱2🐱1`✽/`カbこ🐱こ/a✽ほ✽こ/チて^2め/`0a✽こめ🐱やわc🐱め3y5a6✽わやチ6★|b🐱_3|b🐱^🐱こハ2🐱こ🐱16チ2☉a🐱やくやこ🐱☉フウ5^☉`🐱わやこめ16めc🐱🐱2めやわヤめ22めやc🐱3.|b^★^こチ2☉🐱2✽チ2★✽0y63^★`チ4え♪6ハリ|7🐱60|6b☉🐱/_★えc🐱2めヤわルチ6✽|b6✽🐱めやくえい4🐱73めほや🐱ほチb/^こ.|6🐱7🐱ほ.|62★`く😐b☉🐱6めえ★えょc🐱2め22ルわ/い🐱✽ウ02✽♪2めウ32✽36こ✽5め2ほ🐱1♪`や☉てくヤほ🐱11こやこやロコヤ✽や😐2★1cや13🐱ノめ43やめ22め/カ2☉チ4✽2チて_✽や1チ4ま1チ4ノ🐱6🐱ロ/ウま★😐4☉1_や1♪27♪2くヤわ🐱しくやくやcめ34チ🐱^`2カbえ0`/cこや☉フく😐て_め6モコや🐱1`/cこ🐱16くや2♪2く32めや/い2🐱6🐱3.😐て7チ🐱c22♪3や5め2めてロウ7🐱61/😐て^ヤ🐱1032|こ☉3や33🐱め🐱16🐱しウ`🐱6やy2`2✽わやcラ33カ`★.カ`こ1🐱カ`せ1め1やキん10…わて53て5ラ🐱せノせんラや2く2🐱し🐱1チめ02し1チ020_🐱1cんえや4♪3🐱2y1^て7_2|a6☉🐱ル🐱2🐱し02ルい54✽1/😐2✽05て13…わ3し3🐱ラい2`✽52🐱し32cめ3_y2`6✽3わやしめ5🐱♪3🐱わリ♪3🐱3♪3🐱わ70😐^☉て|^^✽い14✽5せ/`せんラcせんし055c01て3♪ノ🐱コし♪ノc🐱め3♪わノてくやんノほ✽/`y554✽🐱`5🐱んキ2🐱5🐱しせしラノほラしせ13ほノせしリ3ほ…2✽カて6んし♪わしん0わ1やん03🐱0カて7ん_ハん33んリリんリ3ラハ53.|_6☉/ケ4ほて3y3b🐱6ケ^☉1y53^✽y6コ✽🐱ラん`ん5リ_16し00フ20y^^^☉3く|こ★c🐱5コしヤくしケ2♪0ケて^3ラ`🐱て50ハん♪くょコ🐱め0て33カ🐱_1♪3🐱くc🐱5コ|_て7ケbくくy7コ✽んしラ053🐱00カ4ル7カわ500カ🐱^めy^こ★カてcリしわん🐱ロめ🐱ロ🐱キめや1く1ya/b☉_くほ🐱0y4/b✽😐4★73チめ🐱ロやキノリリくcせ🐱くラ♪て5く1カ2☉わキく🐱5ウ_`✽ま/c🐱500わやし🐱yba^✽y77`✽5🐱5コルハ3く01やラしやしくキんキ5め5コロめ🐱130ウ22✽め3リ5🐱ル11151135ヤ5し5や45🐱キケ`✽んし♪03め01やラ♪わキしめ5め5コ01んし♪ノい34✽y74b☉2🐱や🐱ル11や0511や25ヤ5🐱225しん31やキcんめ1ラしんラ.カ`★103わんキ5🐱5ラんラ01んラノ🐱しキやキ03リ2めや|`bノ3ラカ4★キめしコん🐱03くロやキめ🐱めし.い1て7カbこ0て5ハ503ハ3🐱ラカ4♪25ラしい14えコ1ラん🐱ノ02ウ`b☉い72ほカて61115コやキょキ040y`6て6|✽★^キょ★エえん5🐱4せエ★エせ35キんcん🐱1くキラんラノわやキやキめ♪|a^まコん11やコんコしキ★せ★♪くえ★せ★🐱0|こ♪3せエ★んょえ5🐱4キ★エ★キし0_🐱くしえcんラ1めコん♪1く|c`☉ウコ★6め3🐱12🐱03🐱ノラ★せハく_/^♪く/_★せ♪く/_し🐱03ヤし5🐱3🐱13🐱し/_🐱わせえcんキ1リ5リ♪2く/いa2ルコん11ル0て5コ★して0_★ハコ_★しリコ_ノてく7🐱いcて63えめ🐱くえせえ45や3🐱5キ45キ6や3🐱し🐱c333🐱し🐱23🐱し♪/|や/cし☉/`☉cょ1やんy`c^☉め1や25キん5♪24♪2cノ♪24♪2めヤ/|や/_しめヤめケ`★42ロ45キ3♪2め62cノ/62めヤ3|やえ1/あ^✽17c.|b4★35キん53🐱4|b4☉43🐱し♪3|やせしハ3cし2キやえルえルせんょせエせょキえし42し🐱0305ノ30bリ652て3ん🐱ル2ハん3し1やんめやく🐱コんcラ60て3✽やえんょえんキえょキ★キょせょ♪1リく🐱して00カ4✽5てカ6え🐱1ハん3キ1め.カbロ/c13せ✽ヤし02🐱やし🐱/y`02✽3🐱ヤくやしめリ31✽3b/ウ🐱★し🐱33ル🐱んラ♪コ🐱45ロく/カbロ✽10フやめ🐱わしめ.ycエ★3め/カbせ♪ル.|a`☉ラルコルラん3て5🐱ル007めロカ`ロ|ラの|ラ★c5c17132^ラ01b^1`😐^✽1えc☉36☉1c☉しモ1♪^5c041c14😐2✽わやあて6せん4c☉46🐱16☉せ171♪^せ453cょ15ょ0c1あ2せエ1c☉0c26く36キて13★5c04/cょん♪05ょ/cして03あ6☉ラcエせモ1c/6く56ラょ2🐱3★1c24ルせょんリ`🐱05ょせしてチ`こ2c🐱しせん🐱んせしめ76ラんょ1🐱3★/c1425エハ`ん🐱ルエしハリ.へ^え1c☉✽しせ05✽ラ5cフラルょハ3★こ0445しんハ`♪05ょしてく🐱へ4★0c☉/6ノフコ^cラ05ょリ3ラこエ55しん3あ`く5キ_ルノへて^せ207c17/bキ03★こょ6あbえ4c★cん🐱_ん/_ロくcせめc☉/60c00`cこ🐱☉まょんめし★こく5.|`て62🐱ノ6せ★cんキへ2ほ✽2c015c01せ17ょんく★/cロ3て5エフやせ🐱んラロ2^/|6b✽500|`6✽/c☉✽1cキフキ3cキフキしハて1ノ★/c/^11コルませ/6や✽/cラキ3ケてb|7^ほ1c213c21して|7^✽2c☉/cエまく✽☉/bモせま1c☉1へ^えキラへ`ま|7bコエく★3c☉/c25ま1cまル/c☉2|72ほy_52✽/c☉/61い1🐱7しリ5ょん🐱め★4c☉ょ/b151b05せ☉3へ6♪いc6えの/cし🐱05め🐱め★1cん04b54c★ウ44こ16の16☉0c★5cル1c07★0c/…^ほ1c☉367c36☉1c★5cル0cモ✽07/…`せ2c☉c616☉2…^☉07エリ…^せ4c☉0c`6☉4ケ2こ1エリ3…`くb/6ませ66☉7c★6cん1c☉キょ✽リ3ん5あて_3cしまょんょせし56☉せモ✽3c★6c35ほ16ほあ4ま1cエしまょ🐱ょせしく3あ^ほ7c25ほ✽く✽ほ6あ`えせんエ/cしやま/6やし/6く🐱/6☉/へて7^c251b7あ^ま41c✽ヤコや26めあわょ^🐱★あ2こ3c✽☉やコせ☉36☉0あ🐱_/^ん3あめく70…`くのa…4え`c☉16☉`😐^くac☉/6☉a😐^くのの★の3c45.😐6ロ…`♪c^c^","$/6☉🐱★🐱キやえ🐱こ😐🐱_a🐱…🐱ab🐱こ🐱せ🐱キや🐱め☉🐱くキやラめこ|ま☉1😐`★ヤめこ✽しめキやめやラやキ0|この|この|こ764めま🐱ラめま🐱ウc6☉^🐱こ🐱ょy1ヤ☉🐱6ハ2c.|ラ★4🐱リ✽ハ`☉ほ🐱モほ🐱ょ☉え🐱✽モ🐱やモ🐱ラ☉んリ7ん🐱ま✽し🐱こ✽し🐱★✽キ🐱/6キリ6めカ4★ハリこ1🐱_☉🐱ほ★ん🐱/^し🐱✽★あ2コcま🐱リし😐2こcせや🐱0…^まcせし😐4251🐱bラょ🐱まラや🐱んラょ🐱んラや🐱☉ラょ🐱★|✽え2.あ600へめ6`あ6えへ🐱`へ6/6あ6♪`|6め5|`ラ6♪1|6🐱^0いょ✽_☉ょしえ☉ラ🐱せ✽ょしせ✽😐め3あめ2…6♪あラ.…🐱_モょしモラ🐱ほ✽ょしほ✽😐め2…`く…2♪…`/`😐`☉|c^☉6めこえ1🐱6☉ょえ1🐱6し★え😐bモ😐2★…6ヤケや_ウ^4ほいb40`ウ^43.😐🐱6…🐱6ウ^44.|`🐱aい^`☉5☉ょしん☉ラ🐱え✽ょしえウ44☉😐🐱bあめ2…6♪あラ.…ラ`|6キcウ^b0わbや.|ょロんまょ🐱こ|✽え2🐱/bょあめ3♪cょ…🐱bあ`♪へ2わあめ5ケ`ヤあ6ほ3せょ🐱キ…6★|bラ.チわ4カわ6あ^/^あ002…`ヤ|a2ま|ま✽めせ😐b☉|✽こ|bて63せやy24^7`✽し✽え😐🐱a4え/|_2✽3|aて_い5てcウ52☉5.😐🐱^|✽ヤい3🐱aい1`♪/ウ_6ま^|✽えウ5`12ウ/^ほカ`ルウ6🐱cキい^4ヤ✽☉やえい1b✽😐🐱_い0^✽😐🐱6あラ.…め.へラ.|6んaいc^☉1いcわ0y176フい6402y1_402y1c4/`y162わy172/61せy43て_1せやウや✽ウbキ4y2フヤ|b`ヤウa`♪ウb2/^y33^てy25604y3400by42わ6y34`0`y3441^チ4☉いa424y1`2b^y3_b/_y`cわ.|ラの|ラの|ラ341🐱`★せしこ☉せめ☉🐱まめラ🐱まめこ✽ほ🐱/6ほ🐱ょ✽ほ🐱や✽ほ🐱キ✽え🐱ょ✽え🐱め✽え😐6✽リ6☉🐱ラ✽☉|ま☉2|ま☉5🐱め✽ん|ま✽/|こ✽3🐱ラ✽し|ま☉4|ま★リ6キ🐱や✽キ♪|ょエし🐱✽めハ72🐱2ま✽しえま✽し🐱せ✽しんせ✽しい/6まリ02🐱2め✽め★めょめ🐱ラやy17^♪3🐱12🐱`✽★めキ☉★め★☉こく/^め✽★ょあ6まa🐱12🐱6ほ✽🐱キほょ🐱/`やケbま4🐱62🐱6ほ★🐱こほ★🐱せほ★🐱やま✽あてbハ32.","gq:0|cam_y:64","ao:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hh:n|aM:f|q37:n","aM:f|q16:0","$ュ⌂クムスq~⌂39.😐6コサちを0|し✽2ョ2😐1え{ppmoセあ5✽.","$サりホふふ♥そ♥なヒmox5ムスqね","$サりをつきヌりきホ}ア`qcfiiな","$z+/つきヌり|ま☉😐`ま3😐`ほ3}ア`qcfiiなつャ…1えサホ⌂0}iニb…6ノz5ムpbq◆","$z0⌂11⌂ムス◆を⌂12😐4ほサり}`^j◜^~","$ュ⌂クムスq~⌂てヌ6ョ⌂.つり😐♪^{ppmoセあ5✽.","$zc8!rkil^aつ⌂0りき⌂/ムoニqそ","$zt8!アs◜pb█+コつき█+6り|せ☉5ムoニqそ","$サりヌホき♥そき⌂.ムoニqそ","$サ█34りホ♥そ♥な😐🐱7{ppmoセ","$z2つ⌂01つョ}iニbな","!x:$1|y:$2|aF:$3|aH:$4","$サふ1ャ.◝っNそ","deploy_s","!x:8|y:$1|w:176|h:8","$ュ█74ふ2ふ6つりホ♥そヒpmoセ","$zく0⌂コつりホ♥そ😐🐱7{ppmoセ","$z0つきヌり|ま☉6ムpbq◆","$ュ⌂クムスq~⌂39.😐6ノ74█+エつき█+6り|せ☉2ふヒmoなあb✽.","$#uヨ6xv83░t●zeさx^n●xkbuq8%/","`",".","$z/つャ3}-~メニ~","$サふ}-~っio▒","$ュ,🐱/つふ}-~ふ}Z~♥|ま☉😐6ま{うヒnoq▒メ^u~","$░たvひたeきらvみ}▤p▒","$░たvらvみらeみ}▤p▒","$░た^Jゅ~ひたeeクゅなひたuらuらtきタ~…3♪▤…🐱70おuユ~ゅ~/も^E⌂};;あc☉4~30つテ~ち,/カて7z/あ`え.⌂みへ4コ1へ4ル"}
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
for aU in all(z3("$サむ~/6⌂クヒmifq◆",aW))do
local cc=z3("$サむ~02⌂クヒmifq◆",aU)local v=cc[2] local cd=sub(v,1,1)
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
if z3("$サり}$▒⌂みナ",b,bC)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dd,z3("$サふ}(~⌂き",b),z3("$サふ}(~ふき",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.7░z█/|//.x1|0.^8웃]p93]`^_8z|1y/)~._▒x]g}う//;~.`84.390.cx2▤x█.♥▒0.8░x3+~}wx.ccˇ●9░█0|2.a.b}に94./9웃.2か8xzすお♥~]f8{∧よ0/█1.5}clq∧▒.4obkゃy0/4}イ|4.1オ▒|3/0/▒;け^ix6p⧗}:|5❎れぬ1●▒}シfk█2x4/30🐱}p06❎さ♥◆ˇ⧗81}m}j/7/2}<80.0/🐱/5▥./1ろ/とた^d]o█4z.█6bo█5"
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
local aa=ap.aa local az=z3("$1お0ら^nホ}(~き",ap,aa,bF)
if z3("$サひ░efユ~ろ3ホゅ◆9…♪aシ",az,ap,bl)then az=ap.hi z0("$pヨお^nレ⌂み",ap)end
if z3("$サひ░ilタ~ろ3ホゅ◆9…♪aシ",az,ap,bl)then az=ap.lo ap.aq=1 end
ap[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aU in all(split(ac,";",false))do add(ae,ce and ce(aU)or split(aU,"|"))end
return ae
end
fh=aJ("$61◆░0{6⌂く~{6⌂モ~{6す{く/~{6ヌ5▒フセ█33▒フセャ1▒フセ◝サフセ925よ1░10957よ1░10◝7◆░1091░57◆░10⌂05お/つ05お/ひコ5お/91▒05お/925◆░/6▒0む3◆░/6▒0む{57~3~3ちそ5そ5")
function fi(id,x,y,bm,aD)
return z0("$f⧗jゃfcp[ア^avク82ヘ~ちub🐱.ョモ0}d^◆ˇあ^く8.あ`✽ゆ2はネミxce▒はそ●そろ1♥ネを}XY~❎レu3c32ちub.ムlhb~ヘあ🐱7/}XY~♥ネふ|せ★2♥ネヌ😐1★0ホ♥なチ1ほ…♪7{w1セチ^せチ5☉",id,x,y,bm,aD)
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
return z0("$p●なミxcg▒はネ●な⌂🐱タ~ゅ▒ふワ⌂ヘそ♥なりホ♥ネ♥そテネ",di,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
bd=z4("af:50|bo:25|jump:0")
z0("$pと_axn01▥エふ}(~ˇと_axgrjm▥0ち,14}(~9あ3✽ち,し})あ7✽ヒnoq▒")
fl=aE("mass:1|ao:1|w:6|h:9;mass:2|ao:2|w:7|h:11;mass:4|ao:3|w:8|h:13")
function fm(aV,cf)
local bG=false
if aV==9 then
while stat(30)do
local ch=stat(31)bG=bG or ch=="f" or ch=="F"
end
end
local cg=stat(28,aV)
local ai=z3("$サワりゅ~91◆そク",cg,bG,_ENV,cf)
_ENV[cf]=cg return ai
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bH()
return z0("$f⧗ンむな}#けゅ◆9😐6☉4😐6★z1ひたdaちユ~ミッ8ゆ1マ^C⧗^C⌂.みる😐2★.タ~●4😐4✽a⌂ナ86ツcmねゆノ…2こ3…2✽くツdD…3ロ0…3☉2ヘx5}de▒ゆノ😐て7eh▒ゆ/6ˇヲda▥1.❎▥わぬ6▒")
end
function fn(an)
for h in all(an)do
if z3("$/x▤つ}ah▒}^I~",h)then
bH()
z0("$pヲvヨおv⌂6.ユ~ろ5も^aをナゅ◆つ♥xbT😐4★z59へ4✽へ2★/◆も^E😐5ロ/xvひたeみろ3😐7☉/xeワョきˇヲsvヲvらvタケ6☉ュひ_axgrjmケ7え/😐4★",h)z3("$/x▤む~03ぬ3~")
return true
end
end
end
fo={"was destroyed.","was chopped up.","was shredded to bits."}
dj=aE("x:16|y:26|aq:1;x:176|y:36|aq:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dk(h)
return z0("$oさセらu⌂きらvワ⌂ロらtふみらe…て76ぬ{3",h)
end
function dl(b)
return z0("$p●◆⧗_kはそ▥/る●そホ}$▒タけ87は~ミ◆そるヨおuひ░uユけゅx59😐7✽/xtきひ░uひ0😐て7{:け85ッ●~ゆ5はそ●そ⌂きゆ0",b)
end
function fp()
return z0("$f⧗ンむx7ナミッ8ゆ1マsて⧗clを}oka▒っio▒⌂き}XY~マンさx7ˇヲ^J▥/クマafスld8.あて6F8.る⧗^aヌ}#け●/ヘ▒.テ▒ゆく")
end
function _init()
return z0("$ソork8.❎レu3c0a⌂ムlhb~ツcnねる▥4ヒq^q▒む▒/ナ87❎●ねむ▒0ぬ3~マsく8.クマd@▥リツctねゆ03カめ11カ🐱6コツdA…`/^2ナろ29😐c♪3へ_✽わツ`@|aわ3…5★.マbkさ▒4ぬ{/❎レu1リ9|☉ほコ🐱}アil^a◆ヘ▒5テ▒ツ`?ねゆ0|`わ76チ`☉3ツd`ねへ6せgヨ3")
end
function fq()
return z0("$f⧗_J82❎レちちu1🐱.}アil^a◆ˇ…7✽.ゆ2る⧗ンむx7}#け85マork8.ゆ5❎●ねむ▒7ぬ3~マcfcqe[rf[ンb8.マ▤▥6.█70}aj~へ♪7てへ♪bsヤ▥あ^✽ア`v`i◜さ~/ぬ{/あ_★0あ_✽`れasあ4☉dOさ~1ひたuふ4きひたv⌂6みぬ{1ケ2★2|6c♪|`4☉s08.…6★3…6♪/▥/クいま✽[_bclア▥フ█7ヒq^q~❎▥/}`A▒るとork,`kxニqolヨ4マqrqlofス8.ゆ04…^こabifs◜vミ|^て7く8.|61せsコ😐2えgミ.ツcRねツcWねヘ~4テ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fr(n)
return z0("$oトち,3タ~ゅ▒⌂ろ59…🐱66…🐱c0ワを",n)
end
function dm(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fs:0|gd:0",x,y)
end
function dn(dp)
local aq=0
if z3("$zフヌヒq^q~")then aq-=1 end
if z3("$zフ◝ヒq^q~")then aq+=1 end
z0("$pヲsu|✽✽ちち,6みつを,0}(~9…6✽{に…^☉jfa◆き",aq)
if z3("$z22む▒40っj~ゅ▒ひた^J")then
z0("$pヲsvレつみひ_axgrjm}(~",dp)z3("$/x▤む~04ぬ3~")z8(17)
end
z0("$pヲcpレひたcp⌂みメ^u~")
end
function dq(bI,dr)
z0("$pヲqア^a|ええひたuきつみャ}&~",bI)
if not ab.aM then z0("$pヲnエ|☉☉⌂き")end
if z3("$░た^Jゅ~つク",dr)then ab.fs=5 end
end
function ft(bJ,p)
return z0("$p●◆ミxci▒はそ▥0ち,76}(~ひ1xj^pp}-~ヒnoq▒はなさ~5ひ░uひ1xtふ…^☉にひ░vひ1xe😐`ロ1xtひ1xeひ░^n♥そチ6え^lぬ{5❎⧗^p♥な}^aa~ると░qbjmlo^ovク85ツbwねゆ5ッ●な",bJ,p)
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
return z0("$`さ~6らuらvらtらeりテネ",b,c)
end
function fw()
return z0("$f⧗ンむな}#けミッ8ゆ1ˇミxork,alkbx^a8.クるとork,`kxdfcqp😐7✽●/マンさ~7マdfcq[ンbレ😐1✽>▥/❎▥2ぬ6▒ッ8かへ1せ1あ🐱6sロ▥1.")
end
function fx()
return z0("$fとork,`kx^``fabkq82マンさ◆/ッ8ゆ2❎●ねむ◆0ぬ3~ˇヲsuレヘ◆1テ▒")
end
function fy()
return z0("$ソ`N⧗`N⌂きるヲn1585❎⧗▤ち,14⌂}`h◆ツasね❎⧗_kっk▒ッ8ゆ5は▒とア`v`i◜xu9|ほえtふ}-~きひ▤😐5せには~ヲuˇヲuヲuち9.…_✽つひたuみふメfa◆きへ♪6sへて7/カ7え░たqア^a|ええひたsuきャ}&あ🐱^vヲvひたsvい0^★|acま|6🐱bv|✽✽…c✽い5`ほvひたeチ2☉♪6ユけ●6チ^★z♪6…`★にい_♪^4◆2ぬ3~ゆ/6い_🐱^f|c`★/み}▤p▒⌂タ~∧xい2b☉^Jヨ0ツcuねゆ00")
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
return z0("$ソdnレひたuひたtふ}-~きャ2み⌂70⌂フみメfa◆マ`^j[v⧗ンむ◆3ナゅな9カ`☉v◝.へ1えk~ワち")
end
function fz()
return z0("$sヲ^J]sヲu]m●~]mト❎▥/}ak▒は◆レ,14はそ▥/ヌ}-~はな▥/はネ▥2る●な♥ネタけ827はx5ヲvひたeき❎⧗▤ホ♥そ}`h◆るヲuョタ~●3…b★4◆4ぬ3~ゆノあ🐱^░たtき⌂62ユ~●7ˇヲu▥/62…_★に😐`✽suレゆモケ2✽v⌂4タ~ヨ1…^✽v▥エあ6☉vレひたsvメ^u~かあ♪_^J▥/クケb★いリ`⌂✽ユけゅ◆ケ2☉ュユけミ2はセいせ✽{aiケ1★n15カ4✽ゅ~♥セ😐てa1♥x5カ`☉:けミ.|a7ほ✽|76★+い^6こ4◆2い5^★11る●セミ|b5☉n15●セゆ11ゆ12|75え822ウ55✽n15ウ6てb♪]m●xい^4え░7いa♪6u9|ほ✽7いaa☉い_cこメfaウ16こサ.}#け82|7a☉いac☉21ゆ22る⧗_kっk▒825ゆ27ゆ25はな●な⌂きゆ7❎●~つ}an~ツasね")
end
function dw()
return z0("$f⧗^aをユけ82ツemねッ8ゆ2る⧗ンむネナろ19😐6☉15😐7/66ナ86ツdiケ6✽6は▒▥フ⌂7ヒq^q~チ♪`3ケ6★サつゅ~もm[_bclアクヨ0マqrqlofス8.マd@と_ax^c❎●ねむ◆7ぬ3~ˇヲuとア`v`i◜xu9|ほえtふ}-~きひ▤😐5せ+へ^★v▥♪6ひたeみ❎⧗▤むそ.チ_★1xork,alkbx^a8.|``✽ツcuねツasx|`^✽|c3✽…_えo8か|c`★…♪7サるいせま05ツcHい64✽05い4bこ7い`4/6/い`4✽1/|`6✽あ🐱cサもcnワもd`っG|^1✽1|7🐱6dOミ2ツcAねゆ1ウ44ほ1.カc✽24マ`N⧗`N⌂きツcwいモ☉sロ|✽✽⌂}+ウ2`ま|^b✽82/ッ8ゆ2|7🐱6sロちタけ822マンさそ/ゆ22ッ8ゆ24ケて`2い/6☉3.ツcvい37✽3.|aてaウ`6✽832ツcD…7☉|c_ほ3}#け835ッ8ゆ35いラ/_pヲdaレひたda|ca★メ^uい0^こいまヤ41ッ8ゆ41るカ1★14}&~█|b3☉45ツokaねっo▒91xagxkbuq[mloqっqxウ6^✽😐5☉8ウ2b✽…7こにゆ45ウ3♪6p⌂ウa2✽}eiい_c★Cひ_ax_lユウ5♪60もs/あ3☉853ウこ☉/y12_ほ/ねむそ0y1cて`zcy12_☉~6█y261えpヲsu8.い^7✽53❎⧗`gち,✽っr~る▥7むそ1っj~857ツc?ねゆ57|75☉2レもsヤい^^コ")
end
function fA()
return z0("$oヲ^Jゅ◆も▤もア`v`i◜}^H~")
end
function fB()
return z0("$f⧗qrqlofスろ0もsコクろ1もンむな}#けろ0っ>ね…aヤCちタけミッ8ゆ1マd@と_ax^cもd@あ1✽{うメニ~マ^Cレマsヤ▥1.❎▥エぬ6▒る8へ6☉_ax^cユけ●.ツctねゆ♪")
end
function fC()
return z0("$`⧗ア`v`i◜⌂ク}aS~は▒⧗sヤちユ~ヘそ2すあa☉xu|ほこvつゅ▒◝ワ⌂/テそるトさヘそ3へ7/_|ほほz6きも`Nを}&~きケb✽gさる⧗qrqlofス|a7☉3お/っ>ねゅ◆もンむなナ●1る⧗sコ…3こCいキ★●.ヘそ4|_aモtふ}-|7c☉z10み|a6ま{w1◆ゆ♪は~さそ5もd@},,~むそ6|こ✽░_ax^c😐_え7},,~ヘな.♥カ2ま|77/c/~}$▒ふ}(x|^6/^2ゆロ")
end
function fD()
return z0("$pト⧗s01ゅ◆ち⌂.みろ1ひたt😐6✽うは~▥コひたuつき⌂70⌂0みメfa◆る⧗ンむ◆3ナゅ◆もs.⌂3.ユ😐^ロ05.タ~83は~⧗dnャ2きゆ3は◆ヲv⌂3みも`Nふ3}-~ヒニ▒を}(~き|^6く#け87は◆▥04ホ⌂キ|a`☉g87ˇとdOxuとdOxuりひdOxuみち,エカ`ほpとdOxvとdOxvホひdOxvあ2こ0あ2こ")
end
function dz()z0("$ソ[⧗`Nヌ}&~ふタ~ゅ▒⌂5ワ⌂6ひdOxuもdnみっio▒█7みひdOxvも`^j[v…7く4😐て^f◆")end
function dA(bK)
if (not dB) z0("$ソ[さ~♪ちu`🐱.ふや6}d^◆")dB=true
z0("$ソ[レu3c32ちu`.ムlhb~")z3("$4~05つちナ∧x😐♪63よ3つャ2…めキ0∧ね😐a★w1~",bK)z0("$ソ[レu3c32ちムlhb~")
end
function cm(dC,bL,c,bK)
return z0("$`さな/ホつテ◆る●そ82❎●そ}a>▒ゆ2はな▥67はx5●~むな0⌂クヒmifq◆はセ▥/る●セ♥x5}$▒タけ●1はネミx5セヘな1♥ネ♥な|6c✽p●な●な◝きはセ●セ⌂きゆ5",dC,bL,c,bK)
end
function fE(ar)
return z0("$`ト⌂}XY~つふ|せま1|せま2|せ✽{`jそヘな2テ▒",ar)
end
function fF(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fG()
z0("$ソs.⧗s.⌂きマ`N⧗`N😐^★")
local t=v0
if (t==270) z0("$ソs/▥40もdnきマs0▥リも`^j[vき")
if (t==450) z0("$ソs1ヲuョきもdnみマs2ヲvも`^j[vみふ3…_ま3ケて6へ6ヤ4へ6ル")
if t==180 then z3("$z5⌂ハ◝メrpf`◆")end
if (t==90) dD(18)
z0("$ソ[●xcKちっr~]😐6えLち,コっr~")
if t<270 then
z0("$pヲuヲuちふみひア`v`i◜xu|ほこtふ}-~きひ▤😐5せ+😐5✽uみふメfa◆き")
elseif t<450 then
z0("$ソ[●x▤ちち,め6み⌂}`h◆")
z0("$pヲ^J▥/クˇヲnエ|☉☉⌂き")
end
if z3("$サふ5.ユけゅ◆つヌ3.タ~",t)then
for b in all(as)do
z0("$ソ[トちち,め0み⌂}`h◆",b)
if z3("$0おvち⌂4みタ~",b)then del(as,b)end
end
end
dv()
z0("$ソc^abレつヌてみャ}-~っio▒█3メfa◆",t)
if (t>=555) z5(_ENV,"as:e|cj:e|fO:e|fN:e|dialog:n|aF:0") run.cn.accident=true ag="title"
end
function dE(x,y,r)
z3("$4な3つりホホふ}-~テな",x,y,r)
end
function fH()
return z0("$pト⧗s.るト█7.タ~さ😐1☉4}&~をタ~83ヘな4もaNもs02テ◆ゆ3ゆノヘな5…4ルp●~⧗aNは◆8…7くう⌂みる●~ホタけ●1ヘな6りテ~は~●~を0きゆ7ツmスqね❎▥ル9|c1えにふ.っJ◆")
end
function dF()
return z0("$fヲcpちユ~ミッさな7ゆ1るヲ^Jさッヲsu}▤p▒ち,/ユ~ゅ▒むネ.ワむネ/ゆ4へ2✽nエをタけ87ッさネ0ゆ7…1✽svちち,3みタ~●0ッさネ1ゆコ…cま,3ユ~●3ッさネ2か|こ☉3")
end
function dG()
if z3("$웃^a⌂ユ~ゅ◆ひたdaち😐6え3も`Nヌ}&~ふユけ")then return end
local co=dF()
if z3("$░たsu}▤p▒ち,/ユ~")then z0("$ソs01ヲsuちタ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqア^aっio▒")%3*2
if z3("$웃ンむ◆3ナゅ◆もs.ふ5.ユけ")then
dH(ab)
return
end
z3("$ュ⌂クムスq~⌂39.😐6く")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~フつひたuっio|せ✽v|せ☉/~も^a⌂ユ~ゅ◆も^Eちタ~テネ",id,flip)
end
function cp(h)
return z0("$`さネ5らuらvワ⌂ロらt😐6ルe😐て76き⌂みテなは~ヨおuは◆8カ7★tあ3♪る●~ホタけ85❎ヨおtふ2ナゅ▒ち|6🐱72も`N⌂6}-~らu█74}-~カbほ&~ヌ}(~っio▒…てaうり|c_ロzコ6い1♪_|`6✽/~|ca☉jニ~らeっfいえ☉/~⌂フきゆ1",h)
end
function fI()
return z0("$`レ⌂22っP~は~⧗_kは◆▥/る●◆り}$▒タけ86は▒ミ~◆❎ト}`m▒は◆●◆⌂きゆ1❎▥/もc^abちユ~ゅ▒ちワ⌂ムス~ツc@ねはそ▥/はな▥0る●そ♥な|74✽/6はネミxagそはx5⧗`N⌂みを4}&~ヘネ6♥そをもkbuq[mloqみナゅ◆♥x5ャタ|_^☉4ネ7ワむx5.ひ4xu♥そ⌂あcこ/⌂1|b4☉0みひ4xv♥そ9.カc★{w1なはそ8へ`★うゆコ")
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
if z3("$z7むそ1っj~ゅそつ⌂ク}#け",dL)then dK()end
end
function dM()
return z0("$`さx5/もsてャ2|ほ☉{$▒ふ}(~みテ◆")
end
function dN()
return z0("$f⧗^aをユけ82ツenねッ8ゆ2る⧗ンむネナろ19😐6☉15😐7/66ナ86ツdjケ6✽6ヘx50テ▒カ4こ7あ2✽ロツaJあ3✽ロ…6こ1/…7☉6ツ`^j◜^ね❎▥333っV▒ッ8ゆ/6あ`ほ3|_て^/◆もs.ヌ3.いえ✽01ケ4♪웃s.ケ5ほ01は▒ケ_017ケ^✽😐7♪く3タ~ゅなも`Nを}&~⌂みワち|`aノヨ5ツcTねゆ05❎⧗dnっio▒つきも`^j[v😐`☉|b`☉0ツcFねヘx51い^4✽p●◆⧗^pはそ▥/る●そホ}$▒タけ820は~ミ◆そはな⧗cgむx52ひ░^l},,~}XY~]sと░t]sと░e]m●x5]m●ネ❎●な⌂4い/^☉6}(~9😐7え-~|a2☉…♪`4♥x5ひ░u…🐱7░░いラ★░░tひ░eヒpmoセはそ●そ9.い1a✽ゆ10ツmスqねはx7⧗`gは▒.い/^☉♪♥x7い/_ま3.はセミx7▒.ヘx53むx54ち⌂0ひ6x^>みを|a_く1メfa◆い21✽░6xuひ6xvぬい54✽♪ト.|`🐱a23ウ21エ31ツcEねか|ま✽aDウえ✽5ウえ✽`れawねツaFウ7てbへb☉40る⧗qrqlofスさ/ツcIねゆ4/ゆ4y17_ま.y22aル2y1c🐱743ツcCねあcコチ`★6ツcUねゆ46")
end
function fK()
return z0("$f▥7むx56っj~●1マsエ|✽✽⌂きは▒⧗qrqlofスむx57ナゅ▒ャワをるへ5☉サユ~●0るへ4♪6.ナ85|61☉08.クゆ5ˇミxork,`kあ^☉…て_pケ1ほ8.へ5✽6▥フ█7ヒq^q~カて7.😐`✽22😐a★g●0ゆロ")
end
function fL()
return z0("$pト⧗sエもqrqlofスむセ.ナゅ▒ャワちき❎ミxcM▒っB▒るトヌナ83ヘセ/テ▒ゆ/…4★3…4✽6ヘセ0…4ノ6…4✽くヘセ1…5こ")
end
function dD(y,dO)
z5(_ENV,"fN:e|fO:e")
for i=1,12 do
z0("$ソ[●xcKむセ2もaNもs02}oka▒きつョ😐4せュ,3😐2☉ュ,03みちち,/あ2こにョ◝へ^せ{w{4}^aa~",y)
end
z0("$ソ[トろ5も^aをユけゅ▒█36ワャ.をヒcu~",dO)
for i=1,32 do
z0("$ソ[●xcLむ~くもaNもs02}oka▒きつ█3😐4☉z0,3みふ😐6☉/~を}&~ちナゅ▒⌂.∧ねへb☉w{4}^aa~",y,i)
end
end
function fM(y,t,dP)
for p in all(fN)do
z0("$ソ[ヨおuらvらo⌂4.ら^>みち,キ3}(~き…♪6z4.ユ~ゅ▒█3ワ⌂}`fo`cfiiそ",p)
end
if t<40 then
local r=z3("$z/ヌ0つち,6}(~みメ^u~",t)
for x=dQ+8,dQ+v24-8,dP do
dE(x,y,r)
end
end
for p in all(fO)do
z3("$4~07らuらvら`テそ",p)
end
end
fP=aJ("$Ao,ObaxEbv,セx749Ao,ObaxT>II+B#セx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!ニ qe^q!peアaa◜=セx749Ao,ObaxRpbセx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qq◜fbp,セx749Ao,ObaxJlsb*!jlsb#セx749Ao,ObaxDゃ!qebj!スi*!ere=セx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odニd!pq^qflk,セx749Ao,ObaxMアpp!C!ql!abifs◜ ^q!qeb!pq^qflk,セx74")
function fQ(bL,x,y,c)
if (not dR) z0("$ソ[さセ3ちu34🐱ちu6🐱}d^◆")dR=true
print("\014"..bL.."\015",x,y,c)
end
function fR(x,y)z0("$ソ[▥モつ⌂0みり█|ま✽{cf◆",x,y)end
function fS(ar,aD)
return z0("$`さセ4つふ2}(~りョ}-~}`bfi▒テ◆る⧗`^j[vちタ~87は◆レヌ10みはそレ⌂22みる●◆♥そタけ86ヘセ5ホテ~は◆●◆あ_☉うゆ2ゆ7ツmスqね",ar,aD)
end
function dS(b,dT)
if (b.dU) return
z3("$ュ⌂クムスq~")
if b.w==4 then
for x=0,3 do z3("$4セ7つひ░uひ░cifmゅ◆をつみワつきひ░vひ░eテな",x,b)end
z3("$4x7.らuらvテ◆",b)
else
z3("$4x7/らuらvらtらeテな",b)
end
palt()
if dT then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~1.つひ░vひ░v█7きも`Nふ}&~きテそ",x,b)
end
end
end
function dV(p,dW)
z3("$4x70らuらvりテそ",p,dW)
end
fT={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fU()
dX=aJ("$ュ♥ねひ.91ね⌂}/ふ}0をホひ191◆ヌひ2█391なャ}4む▒95ね96ね97ね♥ュむ~む◆むそ95◆96◆97◆むなむネむx595ネ96ネ97ネ♥z4♥░.♥4▒♥░/♥4~♥░0♥4◆♥░1♥4そ♥░2♥4な♥1な♥3な♥{4♥6ね♥7ねすュす/ねす░.♥6▒♥6~♥6◆♥7◆すz1す/◆♥6そ♥6な♥6ネ♥7ネすz4す/ネす░4す{.す3ねす4▒す5ねす{/す6▒す{0す6~す{1す3◆す4そす5◆す{2す4なす{3す5なす{4す6ネ91/ね91░.911ね91{.91z/91z091/◆91░1911◆91{291{391z491/ネ91░4911ネ914▒915ね916ね917ね92ュ914~914◆914そ915◆916◆917◆914な914ネ914x5915ネ916ネ917ネ92z4921ね921▒921~921◆921な921ネ")
end
function fV(cx,cy,aX,aO,c,dY)
local ca,sa=cos(aO),sin(aO)
for p in all(dX)do
if (p[1]<43 or dY) local dx,dy=(p[1]-20)*aX,(p[2]-3)*aX local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aX-1),y+max(0,aX-1),c)
end
end
function fW()
return z0("$pト⧗c^abるトちタけ82ッ8ゆ2ヘx71つふユけ∧xあ🐱63よ/⌂…1003つを…1002カ700…1/_2つ█3…1/^7…1004テセ")
end
function dZ(t)
return z0("$p●~レつふ5.みメ^u~る●~ャ.タ~82ッレ,39😐7え-~}(~ゆ2あ2☉コあ3✽5あ3✽か|こ★9|ょ✽/9あ🐱`+ケ5♪jニケc✽き",t)
end
function fX()
return z0("$pト⧗s.るトふ5.タ~86は~ト█7.}-~っio▒⌂き❎●~っC▒る●~をナ85❎▥40⌂🐱ち,5ちョ9.クっSネゆ5ゆヤは◆|72ほにはそ▥/ホを|74★jニ~はな⧗s/ろ1ひたuョき⌂♥そみ}(~…3コ/そ}(~きはネ⧗s0ケ7こvふ3}+ケ^/`…4ほケ_ヤ5●◆⌂.タ~ゅ▒ョろ5ホふ😐c♪7ワ⌂.❎●なもdnカ`☉4も`^j[v|^4☉.,5ち,1|6`♪つ}aW▒♥x5い^め/")
end
function ea(t)
local dt=z3("$ュつヌ3.みメ^u~",t)
local eb=z3("$z/つふ.}-~メニ~",dt)
local bp=z3("$z/ちつふ.みヌ3}-~メ^u~メニ~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*eb,bp
end
function fY(t)
if (t>=515) z0("$ソ[レu4🐱.つ█323ユけゅ▒ちu^🐱.ワちu6🐱.ちuハ.メbj`mv◆",t) return
cls(0)
local dt=z3("$ュつヌ3.みメ^u~",t)
local aO=z3("$z/む~27つテ~き",dt)
local aX=z3("$z/む~27つテ~⌂,43}(~き",dt)
local cq=z3("$z/つャ3}-~メニ~",dt)
local cy=z3("$웃s2ワヌ3⌂つみ}(~ふ4つ}(~き",cq)
local cx=z3("$웃s1ワャ2⌂つみ}(~ャ2つ}(~き",cq)
if dt<65 then
z0("$ソ[トりホ♥そ⌂.⌂クっSネ",cx,cy,aX,aO)
local rx,ry=ea(t)
z3("$ュ⌂クムスq~⌂39.😐6ヤ.つりふふヒmoな…3✽.",rx,ry)
else
z0("$ソ[レu4🐱.つ█323ユけゅ▒ちu^🐱.ワちu6🐱.ちuハ.メbj`mv◆",t)
end
end
function fZ()
return z0("$`⧗cQ⌂}XY~ちu6🐱.ちuハ.}d^◆❎レu^😐_✽…2♪jbj`mv◆]ケ3え0ケ3こあ^☉ハ.9.ク}d^そ")
end
function ga(ac,cr,av,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,av)end
for i=1,#ac,2 do
if z3("$サゅなりャ2}&~⌂ナ",gb,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$サ⌂4}-~っio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$サむ~3.りテ~き",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$サふ}&~ヌ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gc()
if (bM) z3("$ュちちu1🐱.}アil^a◆")bM=nil
z0("$ソ[れdbね]|せ✽サむx72ぬ3~",_ENV)p_before=z3("$zフ⌂7ヒq^q~")
z5(_ENV,"aF:0|gC:0|as:e|cj:e|next_port:1|v20:n")
ab=dm(80,lab.aY[1].y-16)ab.gd=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$ソ[▥0}`A▒]😐1✽サむ~コぬ3~😐7☉{dcね",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zフ█7ヒq^q~")
if v18 then cv()end
end
function ge()
return z0("$ソmi^qcloj[d^m▥フ❎⧗i▤むx73ぬ3~ˇとiた^Vさx74}^B▒😐5★Wさx75😐5♪agさx76😐5♪bbさx77ぬ2😐5え_cさ▒🐱ぬ{/")
end
function gf()
return z0("$ソdnレひたuョきャ2み⌂70⌂フみメfa◆マ`^j[vへ4★vへ4ほ50みひiた^Aへ7ヤ")
end
function cw()
if z3("$웃^a█3ナゅ▒つ",bN)then return bN end
local ae={}
for b in all(lab.aZ)do add(ae,b)end
for b in all(lab.aY)do add(ae,b)end
z0("$ソ[トひiた`r}^aa~",ae)
return ae
end
function gg()
for m in all({lab.aY[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pヨおu▥42りャ2み⌂も`Nを4.}-~ヒニ▒き}(~ふ😐b☉cio😐b✽",m,aN)
if br then z0("$pヲuヲuらuりみき",m,aG)end
end
local l=lab.cu local ba=l.y z0("$pヨお_^●~ˇヨおvとiたn029|★✽3|★☉2み⌂も`Nを4.}-~ヒニ▒き}(~ふ😐b☉う",l,ba)
if z3("$░た^Jゅセ♥x▤むセらuりらtらeぬ{3}^H~",l,ba)then
z0("$pヲvヲvらvりみきˇヲsvレ",l,ba)
end
end
function gh(be)
return z0("$ソンさ◆5マs00ト|ま☉.⧗clを}oka▒っio▒⌂き}XY~❎▥わぬ6▒",be)
end
function gi()
return z0("$`れ`tね⌂ク}ed~るヲsu}▤p▒ち,/ユ~82マs01…6☉ュタ~ゆ2ツdcね❎とiた_kっk▒")
end
function gj()
return z0("$f⧗^Eちユけろ0ひた^Jクろ2も▤ひiた_c}^H~…3✽ミッ8ゆ1る⧗^Cちナさッ8ゆ4マd@とiた^cもd@も^Cきメニ~マ^Cレ❎▥01ぬ6▒る8あ7☉iた^cユけ●0ツdhねゆコ")
end
ec="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gk()
return z0("$pれork,alkb~8.クマンさ◆6マ_dとork,`kx_ofadbゅ▒ヌ3.ワち❎●ねむ▒めぬ3~マd@とiた^cカて6Cレヘ▒ラテ▒るカ7♪●/ツea…a☉1…a✽g●/")
end
function gl()
return z0("$pト▥フ⌂7ヒq^q~る⧗ンむネナゅ▒つゅ~もm[_bclアク85ツdhね❎▥01ぬ6▒ˇ8あ🐱`8.あて6ッ8ゆ5…めめ▒る⧗s/6●0ツdlねッ8ゆ/|^1ほ15ナ●4❎⧗d`っGカ🐱613あ🐱a6あ🐱613マ`N⧗`N⌂きマ_d▥23.も_d…🐱^メニい0a☉😐_☉シヨあc✽d_⧗ea}`l`ア^qb▒ゆ0あ7✽d_ヨ7|_5✽_}`lアprjb▒}^pp◜qいま☉d_}`lpq^qrp▒むx7チ1☉6チ1★.ヘ▒キテ▒ゆフゆ07|^bこ23.ユけミ0ˇとork,`kx_ofadい^3こgミ0❎⧗`@い★★へ♪^っG~い4b☉pヲdaレひたda⌂みメ^uい42☉i▤[qfjb|ほほい6^くい^2/^s5レもs5カ4ロ`れddねる▥04む▒やっj~821ツbVねか|ま✽dfねy1ょ♪#け825ッ8ゆ25い7て6kい04✽ゅ◆も▤ひiたbb}^H~83y1や✽dkい37え`▥てy103✽g83いb7✽`N⌂6}&~ウ3^こ34ツokaねっo▒91xi▤,agxkbuq[mloqっqxい_2✽😐5★へ7★ゅ▒⌂7ワふ0をヒcい7a★あa☉▥19へcま{にゆ3y156✽^p⌂いコ☉{ei|64☉`gちっr~る▥7むそ1い67✽4/ツdgねゆ4/")
end
function gm()
z0("$ソ[れ`^j◜^ね]😐1★mスね")
if ag=="lab_dead" then
dM()return
elseif ag=="lab_clear" then
ed()
return
end
z3("$4~1/もdnっio▒も`^j[v😐て7{w1◆")z0("$ソ[▥/ひiた^AっP~")
for h in all(lab.bn)do cp(h)end
z0("$ソ[▥て◝3⌂5っf◆]😐b★64█76っO~😐7えエ.⌂.😐^♪░iた^Wを}XY~█3っs~")
for i,b in ipairs(lab.aY)do z3("$サりをナ}aP~",b,i)end
for i=4,5 do dS(lab.aZ[i])end
z0("$ソ[とiた`r9.ク}aP~")
if (not gn) local d=lab.ee z3("$4~10らuらvテ◆",d)
local bf=lab.bf
dV(bf,true)
if aK(ab,bf)then z3("$4~11らuらvテ◆",bf)end
if z3("$/x▤ひiたbb}^H~")then z3("$4~12らuらvテ◆",lab.ee)end
z3("$4~13もd@むそ6},,~ひiた^c😐🐱^/xuらvらeテな",bf)
for cz=1,2 do local ef=lab.dj[cz]
z3("$4▒5.らuり⌂ナゅ▒⌂1ワふみらvりふあ🐱6{w1そ",ef,cz)
end
z3("$ュ⌂クムスq~⌂39.😐6く")
for b in all(as)do
z3("$4~14ら^l⌂みョ}(~らtらeらuらvテネ",b)
end
palt()
for p in all(cj)do z0("$ソ[ヨおuらvら`ムpbq◆",p)end
z0("$ソ[れaDね]|せ★`^j◜^😐1ほaFね")
if v18 then eg()end
end
function ed()
local bO=z3("$웃_d█7.}-~っio▒")
cls(0)
if bO>=2 then
z3("$4▒しも`Nャ}&~をタ~ゅ▒ちu3^3^ワちu^3^3テ~")
if z3("$웃`N█7.}&~⌂3タ~")then z3("$zX!!OB@Y█72█32◝ムoニqそ⌂め█34⌂ョ}`fo`cfiiそ")end
end
z3("$ュ⌂✽⌂05|ょ☉.}ア`qcfiiなふふ⌂03|ょ☉0}ア`qな█OBA!MOLQL@LI!-!@>J+んャョョムoニqそつャ⌂😐_せ",z3("$サむ~/6⌂クヒmifq◆",ec)[bO+1])
if (bO>=4) local x=z3("$ュ⌂6みも_dを4.み⌂,3}-~…^こz20メfa◆") z3("$ュ⌂クムスq~⌂39.😐6ヤ42█74⌂6⌂0つャ0😐1え{ppmoセあめ3zく.つみあ`♪チ4こppmox7チc✽.",x)
z3("$4~15も`N█3.}&~|え✽うテ~")
if (bg>=450) z3("$z17⌂コヌ5⌂て◝}ア`qな█cヌ0⌂ヤ◝ムoニqそ█@lkqニrb█3…2まcNそ")
end
bP=aJ("$T>IIBxDo^sfqv!pbkplo!◜olo# Te◜b!^j!F=▒ュね9BSBxVlro!pbkplo!fp!cニb, Qeb!_i^pq!p`o^j_iba qeb!i▤!clo`b!cfbia,▒웃429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ュね9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cニa,,,▒웃429BSBxEb!fp!`ljニd#!Ifpqbk lk!o^afl!mloq!20, F!pbkq!vlr!qeb!hbv,▒웃429PFDK>IxXO^afl!pq^qf`Yネそネ29Ao,ObaxQeb!i▤!fp!^!jbpp# Cニa!qeb!do^sfqv pbkplo,!T!アs◜pbp do^sfqv!lk`b!clrka,セお749Ao,ObaxQebk!アpqlア!mlt◜, @liib`q!_^qq◜fbp* アqrok!e◜b!rmpfab altk!^ka!mアpp!C,セ~x749PFDK>IxXO^afl!pq^qf`Yネそネ2")
function cv()
v17=0
if bP[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function go()
v17+=1
local ai,eh=z3("0|9;6|43;4|fm|2"),bP[v18][4]==3
if z3("$サゅ◆もsルヌ3ユけろ2つクゅ▒り",eh,ai)then
v18+=1
if v18>#bP then
run.cn.lab=true
v18=nil v10=z3("$zフヌ2ヒq^q~")v9=z3("$zフふ4ヒq^q~")
else cv()end
end
end
function eg()
return z0("$pトミx_Mxs/6❎ト⌂}XY~つふ|せま1|せま2|せ✽z1}#けゅ◆つ█3…🐱6{`jそる8あ6く/ナ83ヘ▒ょテ▒ゆルあわ20あて66ヘ▒んあ0て1あて6ルは~▥/は◆▥3る●~ホタけ●4はそ▥52もsル◝}(~り⌂1}(~きヌ2}&😐♪6ヘ▒✽♥そ♥|__☉&~ち};い0c✽/█3ワちテ◆は~●い05☉うゆ/|b6/b#けヨ.ヘな2い/^★て")
end
gp=aJ("$Ao,ObaxA^jk!fq*!T>IIB# Vlr!tア`hba!jv!i▤#セx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#セx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObs◜pb!do^sfqv!ql アqrok!cfア, Aolkb!altk8 )3!bk◜dv,▒░4{/9BSBxT>IIB#!?^qq◜fbp ニ`ljニd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^アelrpb allo#▒░4{19BSBxAlk'q!tloov!▤lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqe◜# E◜!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mlt◜!qeb!ibcq!_^v,▒ュね9Ao,ObaxVlr!a^ア!`ljb!_^`h= Tfqelrq!e◜!ql!d^qe◜ p`^qq◜ba!_^qq◜fbp* vlr!pq^ka!kl!`e^k`b#セx74▒9Ao,ObaxVlr!a^jk!qeニd, Qov!qefp#セx74▒")
function ei(bj,ej)
return z0("$p●~●~ワつるミxork,`k▒87るトりタ~83❎ト⌂きり}bf~ゆ5マafスld8.マsモ●~あ4★ッ8ゆ7…bま웃dmあ1ほ/…てa[i^pq|_🐱cソc[_bclア▥フ█7ヒq^q~",bj,ej)
end
function ek(ai)
return z0("$f⧗afスld●.るト86ˇミxork,`kxsモ8.クマsモ|✽✽⌂きる😐2☉ケ3★[i^pqユ~85ˇカcこ.ゆ5ゆ6ッカ♪_g●.",ai)
end
function el()
return z0("$f⧗^aを}#けろ1もンむな}#けミッ8ゆ1ˇれork,alkb◆8.クマンさ▒☉|せ✽t⧗^tろ0む▒♪ぬ2あて7doと^txuもdnタ~ろ59😐^☉^txtき…5✽zコ6きユ~ゅネちあ5✽z37み…b☉jfa◆ワもdn❎▥♪}bf▒")
end
function em(ai)
if ag=="capture" then
z0("$ソdn⧗dnヌみもdo9😐6ほうメfa◆")
if (gq!=gr) return
if aw then
if (v19!=8) ei(7)return
bb={aw}
z0("$pと^txuと^txuひ^txtふ}-~きˇと^txvと^txvひ^txe…5/6^>▥エ.マaNケb✽z02みマs02▥26")
z3("0|-1;4|music|1")
z0("$ソ[と^txv⌂き}aA▒")aw=nil
z0("$ソ[●x^V♥xeb}abi~")aj=nil bs()
else
local f=bb[1]
f.aA-=1 z3("1|fN;0|0;4|fu|2")z0("$ソ[●xcLち,コっr~")
if (f.aA==0) z3("$ュu1リ9|☉ほコ🐱}アil^a◆")z3("$z5⌂3🐱◝メrpf`◆") bb={z4("x:236|y:56|aA:0|eT:t")} ag="choice" cA=false choice=nil
end
elseif ag=="choice" then
local a,d=z3("$zフヌヒq^q~"),z3("$zフ◝ヒq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$ソ`elf`bトゅ▒⌂ワふ",a)end
if ai and choice then
if choice==1 then run.gs[3]=true ag="normal_end"
else
en=z3("$4~16ひたuひたvも^Cも^Eぬ{3")
cB()
end
end
end
end
function gt()
return z0("$f⧗afスld●.は▒ミxafスldxsモ❎トっB▒る⧗^aをナゅなつ█3}XY~⌂ナさヘ▒くテ▒ゆ7る8あくコあ♪67ヘ▒コあ♪`g●4チc✽dむ▒/|6♪6●1❎⧗`elf`b}bs▒あわ12あて7|72✽3カ1★エ")
end
function cB(gu)
local aP=en z5(aP,"x:228|y:32")
bg=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zフ⌂7ヒq^q~")
aF=aP.aF aH=aP.aH ab.x=aP.x ab.y=aP.y
z0("$ソ[●x▤む▒エぬ3~")
aZ[5]=nil aZ[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$ソ[●x^V♥xeb}abi~")
local eo=aZ[3] z5(eo,"y:184|h:8|w:256")z0("$ソ[●x^W♥x^Wヌ}XY~}abi~")
at={z4("bA:0|next:60"),z4("bA:0|next:90"),z4("bA:0|next:150"),z4("bA:0|next:120")}
for i=1,4 do at[i].ax=cE(i)end
bt(at[1].ax,au[3].bu)
ep={bQ[3],bQ[2]}
bb={z4("x:236|y:56|aA:0|eT:t")}
eq=false cF={}bs()z0("$ソ[れ◜ね]|せ★d?|せえz6█7}bf~")
z0("$ソdnレひたu█34み⌂フメfa◆っio▒マ`^j[vあ6★vあ6ま42あ5♪")
end
function gv(i)
return z0("$fトをナゅ◆ひたuふ2タ😐6まv⌂44タ~ミッ8ゆ1]へ_♪さッさ▒ルぬ{/か😐1☉6ぬ{/",i)
end
function er()
if z3("$웃bnクゅ◆ひたu⌂30タけ😐^こv⌂46ユけ")then
eq=true
for es in all(ep)do z0("$ソ[ト9.ク}_T~]😐a★_Nつ}abi~",es)end
bs()
end
local cx,cy=z3("$░たuョきョ}-~っio▒"),z3("$░たvョきョ}-~っio▒")
for y=z3("$ュつをみメ^u~",cy),z3("$z01つをきメニ~",cy)do
for x=z3("$ュつをみメ^u~",cx),z3("$z1/つをきメニ~",cx)do
if z3("$サりみ}▤p▒ホ♥そ😐4せ{うヌタけ",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f⧗^aをナ82ヘ▒モテ▒ッ8ゆ2は▒⧗`^j[vョ}-~っio▒は~▥019…5こコ5きあ1コメニ~るトりタけヨ/は◆⧗dnカbル2▥1/9…2☉カ_フ1♥そカ_✽モる●◆をタ~ろ1ホふ5ユ;😐4え/ふ/😐4こ5ホ⌂.へ♪7/…_☉/6…_★/セも`Cつを0}(~ホき}XY~ク●5はなトョ}(|`5☉z1ケaこ|_2✽|66✽●3あa☉3⌂3.メ^u~ゆノ❎●◆ケ4★♥な9😐てbzい31✽|6🐱a😐6えz3}ア`qcfiiなか|_2✽1●◆⌂きゆ7は▒ト😐6ほ4")
end
function et()
return z0("$pれork,alkbそ8.クヘ▒てもorkも^Cも^Eぬ{2}dA▒")
end
function cD(n)
return z0("$f⧗ork}qvmb▒む▒わ}#けミˇ…て6さ▒00}bjmqvね|★わw{3ゆ1るとorkxmbkaニdゅな9😐2まサ⌂みチb✽5ˇミxork,dpxork,mbkaニd8.クˇケ`ま8.ゆ5チて7alkbケ_くXY~ゅネひorkx`W…2エ{イ▒…`ほdp…`/a●.|71くあ🐱aか…1✽zi▤|✽✽ワい1c★ˇと_ax_lとorkx_lˇとi▤😐2せ/~ト█3.}(~るチ1えシ●5ケ🐱6^c●~ゆわ…5☉0…5✽てカ2☉…6こpとbM😐1✽ソ^F8|`4✽^Nとorkx`liib`qゅそむ▒01ひたuひたvぬ{1ワ9へ🐱6dw▥/いa♪azアt^oa[c▥フ█7ヒq^q~",n)
end
function eu()
return z0("$f⧗dwクさるとorkxmbkaニd😐^✽ろ3も^a⌂ナゅ▒もqrqlofス…_♪0…_コs/6ワもafスld😐♪_cfcqe[pqlovろ5もンむな}#へa✽1😐6★4😐6★|^6/`{c>ねワ/|^1ノ.ケ4✽a█3あbこ1も▤ひiた_c}^H~ワ.あ4★1へbル2へbこ0も^g}bN▒83マアt^oa[c▥フ█7ヒq^q~ッ▥/い7♪6ゆ3ゆ4は▒▥7む▒02っj~]いa_くロる●へ♪^●/ケわく/マdw8.😐6え1あ`く4ッ…てaエは~ウ1bまˇミxork,`W~あ🐱_p…5ま8.チ5え|7♪_f●~い`3えヨ3あ_☉_l▥3.ˇと_a|せほi▤😐🐱7|_`☉0いb5えヨ6へ6☉b>|b^ヤ0い`5えミ|_♪^abmilvあわ.😐b✽`liib`q|b7せz^Nさ▒01ひたuひたvぬ{1❎●ねむ▒03ぬ3~ˇれz7へ7えい4bえ")
end
function dJ(x,y)
return z0("$pトトョみは~●~ヌ😐2え1とorkxmbkaニdゅx5もcfcqe[rf[ンbワも`Nを.}&~⌂3タ~ゅ▒⌂/ワャヘ▒04つりホテそるチ^ま85ヘ▒05…a☉{w1◆ゆ5",x,y)
end
function ev(bR)
z3("${`^j◜^ねムスね⌂4ふ6⌂く█77⌂}ア`qcfiiな…4モ0}ア`qな⌂5ふ7⌂♪█76…1コ7を/⌂✽█74…1く00を3を4|★✽コ}iニb…て_5|7🐱615◝…♪`73█7/⌂.|え★へ2ほ♪/ョ7…2☉67へ4♪61ヌ0|★✽6|▤☉…て^5█36⌂やョ2◝}lsスい1^☉63ヌ3⌂ょャ1…4ノ5ヌ7へ`☉37ち…4♪7.█30█71█3い/a☉い^`ほ76…4✽♪/…5/^63ャ2ョ6◝5ャチわめや…4✽♪5…5✽|_cま")
if ag=="choice" then
z3("$zVLRO!@ELF@B=ふ0ヌ0◝っNそ")
z0("$ソ[トむ▒フむ▒07}dt◆",bR)
z3("$z>-A8!PBIB@Qふ1◝3◝っNそ")
else
z3("$z00ヌ/ふ6ヌ5█7}ア`qcfiiな9…3エ5}ア`qなふ3…♪73…♪66}iニbへて_1へて71…く.DFCQ!OB@BFSBAを.ヌ0◝っNそ")
local ew={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z3("$4~17つひorkxmbkaニd}XY~テ~",ew)
end
z3("$z01ョ1◝5█70◝}ア`qな█C8!@LKCFOJを.ョ4◝っNそ")
end
function ex()ev()end
function gw(bR,bp,aN)
return z0("$p●そ▥/はな▥0る●そ♥なタけ●.はネ▥わ♥そ⌂みを.}(~きはx5ト♥そナゅ▒⌂0ワ◝ヘ▒1.♥ネ♥x5テ◆はセ8カ4★へ♪_/xへ🐱6/◆ヘ▒1/♥セ♥ネ⌂2き♥セ}$▒ふ|7c☉にカ3こ2カ3えうゆ0",bR,bp,aN)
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
if z3("$웃^Nクろ1も^Cひ_ax_lユけ")then return end
local af,cI=nil,32767
for b in all(as)do
local dx,dy=b.x+b.w/2-aQ.x-3,b.y+b.h/2-aQ.y-3
local cJ=z3("$サふ}-~ふ}Z~♥|ま☉😐6ま{うヒnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aQ.x-3,af.y+af.h/2-aQ.y-3
local d=z3("$4~3/つりテ◆ふ}(~",dx,dy)local bF=min(1.6,d)
z0("$pと^Nxuと^Nxuつり}-~ホ}(~きˇと^Nxvと^Nxv♥そ…b/^",dx,d,bF,dy)cH(aQ,af)
end
function eC()
return z0("$f⧗^Nクミッ8ゆ1は▒⧗dOマdOさ~1ひ^Nxuをきひ^Nxv😐♪_{w{1ヘ▒10テ▒ツawねヘ▒11😐6✽ケb☉サ")
end
function bv()
if (ad==5) return bN
if (ad>=3) return aR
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
for eG in all(aS or{})do if aL(b,eG)then bU=true break end end
if (bU) ci(b)del(as,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ai=z3("$z00む~2.っj~")
if aI then
local cP=false
for s in all(bv())do if s==aI then cP=true end end
if z3("$サクワりろ5もンむな}#けゅ◆😐6★4}#け",cP,ai)then aI=nil return end
z0("$pヲuと^Fxuもduきˇヲvと^Fxvもdvき")
z0("$ソ[●x▤む~ロぬ3~")
elseif z3("$サゅ▒ひorkxabmilv😐1☉た^J",ai)then
for s in all(bv())do
if z3("$░たuらuらtきタ~ゅな9…3☉▤…🐱70おuユ~ゅ▒5ひたvひたe…5えvみ}▤p▒ち,カ♪^z6あ^★…a★0おeあ7/^",s)then
z0("$ソ^Fトマduヲuらuみ😐`✽vヲvらvみ",s)break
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
if z3("$웃^a⌂ユ~ゅx5もンむなナろ1😐6★4😐6★/~♥xafスldクゅ~もs/6😐4✽")then
cO()
for s in all(bv())do s.eE=s.x s.eF=s.y end
end
dw()
if z3("$웃ンむなナろ19😐6☉4ナ")then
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
return z0("$ソdfcq[ンb|ほほ⌂きは▒▥7むx56っj~る⧗d>⌂ナろ19😐6☉3ナ86…b✽ケa★23ユけ85マd>ケてbう😐^✽|^♪6ュゆ5ゆノるトゅx5チ1★2}#|6_せチ3★1.チ3✽ノチ40b|bbえ|a4☉ヤヘ▒12テ▒ゆヤ|7a✽あ🐱74あ🐱6わˇとork,`kxdfcqp8.オx😐_☉xmbkaニd▥/マンさ◆.マsロ▥1.ゆわ")
end
function eO()
local ar=gA
if z3("$サ⌂ナろ1つ█3ナ",ar)then
z0("$ソ[さ▒13む▒14⌂0}`j◆")
for i=1,5 do local y=z3("$z52もdfcq[ンb◝}(~つ⌂1}(~きヌ2}&😐♪6",i)z3("$4▒✽つりふ}&~ちナゅ▒█3ワちテ◆",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[ar-1],12)
z3("$z5█3ムス~ャ😐🐱cコ😐♪`")dA(64)z3("$ュムス▒█C8!Kbuq█74⌂わャっNそ")
if ar==3 then z0("$ソ[▥く2⌂✽}aG~")end
if ar==4 then z0("$ソ[▥く2⌂✽⌂ラ⌂もdfcq[ンbを.}-~メニ~}(~み}aG~")end
if z3("$サヌナゅなもdfcq[ンbャ}&~をタ~",ar)then z3("$4な4もaNもs02テ◆")end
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
for c in all(bw())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.aq<0)end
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
return z0("$pトトワ}bjmqvねマorkヨおorkワもorkる😐6☉{イ▒さˇれork,alkbそ8.😐_✽❎へa✽む▒15ぬ3~ゆ4ˇとorkxalkb|ええ|7め3orkx`W|☉☉…2/^k|☉☉…2モd|☉★…2くfとorkxmbkaニdゅ◆9😐2まz2}#け●2ˇミxork,dpxork,mbkaニdいラえカb✽😐^☉ゆヤカ^☉alkbヌ}XY~ゅそ9|b7☉😐^え{イ▒…てadp…わ1●5チ4コそか😐7✽zcfcqe[bkqovさ▒16ら^Cワちら^E😐♪7/らu😐🐱76.らvぬ{3ツdBね",aP)
end
function gE()
return z0("$`レちちu1🐱.}アil^a◆❎レu1リ9|☉ほコ…6まソ_J8.❎●ねむ▒17ぬ3~マ^Eとcfcqe[bkqovx^Eマi▤れbjmqvねˇと_ax_lとorkx_lワふ3ˇとiた_l…5✽チa✽K8.ツdbね…5☉`rさ▒2.ぬ{/あc★kれdJねあb★{`t😐🐱^k…7☉|aて^2/|aて^サとiた^V⌂}XY|b`★_|b`せu9😐🐱bvろ1らv⌂4み}ajへ5★C|b3✽あcせ^Cメニ…^☉d@8.|_a☉qroアqさ▒20|c7こz_lpp[olrqbさ▒21}^G😐b☉`Oさ▒22あ2こ`Oxemと`Oxn4い_🐱7p◜8カb✽^F|え★Nとorkx`liib`qゅそむ▒01ひたuひたvぬ{1いa^✽|`4✽w▥/オ|74☉アt^oa[c▥フ█7ヒq^q|c`☉s♪😐`✽22😐a★い_5★3い_5こ1さ▒24ヒmifq▒はそ▥/る●そホ}$▒タけミ5は~ミ◆そˇミよ0▥フり|7🐱`/そ●そ⌂きゆ1|^7✽cfcqe[rf[ンbい^cえabmilv[p|`3✽0ケてa웃kbuq[mloq8.いル☉prmmiv[`il`hへaえ_lj_😐3く^qq^`h😐5え`れdc|☉✽Rねヘ▒25テ▒るとork,`kxcfcqe[ニqolい7^✽827ヘx57}dC▒ゆ27")
end
function gF(bJ)
return z0("$ソcfcqe[pqlovト]😐4こmンb8.😐3ロpトむx57ナゅ▒む▒26ワむ▒27}^G▒",bJ)
end
function gG(be)
return z0("$f⧗ンむな}#けミッ8ゆ1マンさx7マsてトワむ▒3.…5✽F8|え✽dw▥/クヘ▒3/テ▒",be)
end
function gH()
return z0("$pトさ▒30ひ`Oxu⌂/きひ`Oxvひ`Oxeきぬ{1❎⧗^Pつ}^aa~ヘ▒31テ▒")
end
function gI()
local aB=bN local g=0.012*aH
for b in all(aS)do
b.aA-=1 local ah=false
for cL=1,4 do
eR(b,g,0.25)
if(b.q8 or b.q9)and bx(b,cR)then
z0("$ソ[●x^Pつ}abi~]😐7★/}`f▒",b)z0("$pと`Oxemレひ`Oxemふみメ^u~ˇと`Oxae▥2")z3("$zわをヒcu~")
if z3("$░`Oxemちナ")then eS()return end
ah=true break
elseif not b.q8 and bx(ab,b)then z0("$ソ[れ_Eね]|せ✽サ}`f▒😐1え^Pつ}abi~",b)ah=true break
else
if cL==4 then for s in all(aB)do
if bx(b,s)then z0("$ソ[ト}`f▒]😐1★^Pつ}abi~",b)ah=true break end
end
end
end
if (ah) break
end
if z3("$サクゅ▒/ひ░^>ちタけろ1ひ░v😐5✽😐4せ░iた^Aユ~",ah,b)then del(aS,b)end
end
end
function gJ()
return z0("$pト⧗_lpp[olrqbひ`Oxn5}XY~]sト⌂}XY~ひ`Oxuみ⌂2}+…7え0…7ほv…7★0み]m●◆]m●~はそ●~ホ}dK~る●そち,23タけ●/ˇと`Oxu|7く.|62えpと`Oxv|6_♪チbえpと`Oxn5|✽✽ヌ}&~⌂きゆロチ♪^░`Oxuり♥そ}-~|^🐱^(~})チcこ░`Oxvホあコ3aeレひ`Oxae⌂みメ^u…6★me^pbと`Oxemひ`Oxn4ふ}-~タけ∧x|の✽3よ/⌂マ_lj_[`il`h|せせ|c_えソ^qq^`h…`え😐♪`…bほ/な|7bえふ};|66こ4.|67☉7.るチ_♪/なユけヨチc✽|^7えュツdEねゆ00る⧗i^p◜クゅ◆9|^7ロわ.ケb✽13|aaヤュ]sいb1✽zヤき😐2✽vウ1a✽う]m●x5]m●ネ]sヲuョき♥ネy1ほ☉░たv😐aほ5y1めル6▥/9y1しまいc_ほzi^p◜さ▒32♥ネ♥x5り♥セ}-~ホ|まえ{w{3ゆ13い0cこ830ˇとi^p◜x_>|ええいa2えf😐5ま23ナ82.ヘ▒33テ▒ゆ2.い★ヤへ♪6uい♪/^…1✽vいエえ♪]m●x7は▒/●x7…6☉au}(~つ.😐4★vy13♪a|__ヤ<ウ6`✽1つ/█ウコ✽😐4ま1てy12てa.9チcほカ7✽チcま|73✽y1_🐱6▤p▒█7タ~826ツ_Eねゆ26|^わ1ウ4🐱^ウ^7✽3y1_🐱6i^p◜8.ゆ3/ゆ3ウc`✽▤も`O}^I~833カ5こ33")
end
function gK()
return z0("$fとqroアqxbk◜dvちタけろ19…♪7n♪ちユ~ミッ8ゆ1ˇへ1♪ケ1ロ/み❎⧗qroアqむ▒34ぬ3😐^☉^Pむ▒35チ3★u⌂4み😐4★vふきぬ{1}^aa~ヘ▒36テ▒")
end
function eS()
return z0("$f⧗ンむな}#けミッ8ゆ1マンさ▒37|せ✽F8.マi^p◜|ま☉^Pれbjmqvねˇと`Oxem▥…♪6_i^pq[`^j[uレひ`Oxu⌂2きャ2み⌂70⌂フみメfax|74✽へa★vへa★v⌂0へa★.みひiた^Aケめ2")
end
function gL()
return z0("$ソンさ▒4.マ_i^pq[ンb▥😐2✽aNと`Oxu⌂0みマs02▥26ヘ▒4/テ▒❎と`Oxvあて6うャ.}aA~")
end
function eJ()
return z0("$fれbrねミッ8ゆ1マcfcqe[rf[ンb😐く/⌂きは▒⧗^Fゅ◆ヌ2む▒40っj~]s▥7█7😐♪`04ふ4😐1こモ⌂…4☉m●そ]m●◆]m●~る⧗ンむx7ナ●5る●~●3ツdBねゆノッ8ゆルあ4こエ1あ6✽0あ6✽03❎レちちu1🐱.}アil^axいコ✽jゃfcp[ア^av8.マmloqo^fq😐6♪ork8.ツcnねゆ03ッ8ゆ0|6c✽cfcqe[pqlov83.る●~826い5cほmい5aまmい5_まへ6こmンb9|せまp}$▒ユ~82チ6ロむ▒42いリ612ˇとork,`kxcfcqe[アp`rb8.クゆ13…5コニqol…4えカ^/c22るとorkxmbkaニd█😐b★.ˇれork,dpそケ5えpあ3ま8.か…bこalkbなあ🐱czンさ▒41ヘ▒25テ▒ゆ22い4bほpqloい`て^s♪▥フヌ2ヒq^q~ゆ25ゆ26ッ8ゆ3.ウ3bほ3ウ74☉3い`^✽dn⧗dnヌみも_i^pq[`^j[u9…♪aうメfウ5^★`^j[v|★★へ7モv9…2♪へ`こf|66✽チb♪{シゅ◆へて_ケ`♪|a7✽4ツdIねゆ34ッ8ゆ36y144ま.…c✽4い✽✽_i^pqy22b☉|ま☉ウa🐱_`⧗cKちっr😐2★Lち,コ😐5✽fへ3コ4.ユけさ4いc^ま2❎8ウ6🐱6dC▒ゆ44ッ8ゆ46る●そ850ツbPねッ8ゆ50い5a✽N⧗`Ny2c3せ3とiた^Vを}XY~ˇと3xbBと3xuˇとi▤,`rxbC|こ★vツddねˇとqroアqxu…♪^u⌂.カb☉…1☉vへ2え⌂4みツ`Lxウ_`☉5レもs5⌂みメ^u~ˇヲdaレひたda…6ロf●◆863ツbVねか|ま✽dfxウc_ほ3}#け867ッ8ゆ67る●~870ツdLねゆ7|a🐱aci^peレ9😐1ま|_2ルqroアqxn♪あ2まn♪|_bノy475え/つ875ツdHねゆ7y4/_ほ|`て7リッ8ゆリツdG|b`ル♪2…^✽2ツdF…^モ6…^✽y1く✽prmmiv[`il`h😐く/y3b5く😐aせ02ウbb✽く3ケく2ュはネれokaねっo▒91xi▤,agxkbuq[mloqっq~ˇと4xsvレ,ウの✽…4☉▥19😐てaみゆく3❎⧗^p⌂y36♪6}ei~ツb?ね❎⧗`gy1bて_")
end
function gM()return{z3("$4~2/ひiた^Aョみぬ{0"),z4("x:8|y:0|w:176|h:8")}end
function gN(dx,dy)
return z0("$oトヌ}-~ふ}Z~り😐6ノ{うヒnoqあ_☉(~",dx,dy)
end
function gO()
return z0("$f⧗^Eちユけろ0ひた^Jクろ2も▤ひiた_c}^H~…3ほ1も^Cちタけミッレゆ1は▒8…2☉3.ひqroアqxbk◜dvみメニ~るトへaこ5へa☉5ˇ8あaせ😐め.つきマ^Cチ`✽サみヘ▒43テ▒ット")
end
gP=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gQ(x,y)
local a=z3("$웃`N⌂🐱}-~つりき█7😐7✽{う",x,y)
x=cR.x+14+x+sin(a)*0.5 y=cR.y+12+y+cos(a)*0.5
if z3("$サもdnみち⌂.みタ~ろ39…`ロロ6ユ~ろ5りも`^j[vケてa4ケく3…bヤロ2ユ~",x,y)then return end
gR=z4("!x:$1|y:$2",x,y)dz()
end
function gS()
return z0("$sとqroアqxu]|ほえv]m●~]mトヘ▒44つりテ◆は◆レはそ▥0る●◆♥そタけ●あc✽5つ█3きホ█3}(~😐2☉0つ◝…4/_{w1そは◆●◆⌂きゆ5る|`5★ci^peちユ~●2ヘ▒46|``♪g●2")
end
function gT()
return z0("$`▥/ひiた^AっP~は~とiた_kは◆▥/る●◆り}$▒タけ86は▒ミ~◆❎ト}`m▒は◆●◆⌂きゆ1ヘ▒47テ▒❎▥64█76っO~❎▥エ.⌂.😐2★░iた^Wを}XY~█3っs~はな…3✽Vはネ|_^☉4♥な|_^まわはそミなネる●そいせ✽Vカ2こ{#け●7❎●そ⌂ク}aP~ゆモはネ●ネ|c🐱aヤはx5▥2はセ▥3る●x5♥セ|6c☉5❎ミxi▤,^Wx5}aP▒はx5●x5ケ3ほ01いリ7_c9.|6cこS~はx7▥/は▒.▥0る●x7つ.チ1✽13は▒/ミxi▤,agx7ヘ▒5.ひくxu♥x7⌂ナゅ▒⌂1ワふみひくxv♥x7ふあ♪6{w1そはx78へa★うゆ1.")
end
function gU()
return z0("$`れmスねマjゃfcp[ア^av8😐3✽mloqo^fq😐6★`レ}a>▒❎レu31🐱ちuリ.をてメbj`mv◆]sと`Oxu|☉✽v]s⧗dn]s⧗`^j[v]m●そ]m●◆]m●~]mト❎⧗`Oむ▒5/ぬ3~❎●ねむ▒50😐1★4▒51テ▒はな▥/はネ▥4.る●な♥ネタけヨ2はx5●なち,4/6}(~はセ●なャ.}-~ヒnoq▒ふ4}(~❎●x5}`lp▒♥セ}(~♥x5ヒニ😐4ほ{dN~はな●な⌂きゆ/6]sとqroアqxu|ほこv]mト.]m●x7❎⧗qroアqむ▒52い✽★{dPねい7b✽c32ちu4.ムlhbい0`☉3い0`✽…^ま…5★ソdOさ▒54ぬ{/ツawカく0`カくルカコこれmスqねˇ|c6え●x7😐♪`vトチ🐱62ウ4c✽4.ウ56こウ5て_pト/レは▒0▥1るト/つ0いcb✽3.❎ト/ふ}&~⌂0い`て^😐_☉-~っio▒…1ほ{`^j◜^い57✽Qい/6☉6🐱.へて6.uハ.あ1☉う|`てb0|`わ4サ/ウハa22ˇと`Oxuト|ほ✽v●い^b★n●◆ˇy13_★●そ")
end
function gV(s)
return z0("$ソ_Sトワ⌂マe^トゅx5⌂フ⌂70つ}(~みふ}-~へ1☉.るト83ツ`^j◜^ねゆ4❎⧗dnっio▒も`^j[v😐て7あて70ヘセ6テ▒は~レは◆▥1る●~ホタけ●2❎レu3c32ちu6.りちuて|_^☉うムlhb~ヘ▒56もe^♥|a4☉&~⌂フ}(~も_Sへ3ほ…a★-~|`3☉あ3モzコ6へ6♪w1そは~●~⌂きゆ7|`cせ|_3★p●そとiた^Vを}XY~ヘx7/|`b✽░{u|_^ヤ░{v|7b♪|7`せz2|^aロ3はなとiた`rヘ▒57チ1★3チ1/63チ117`レuリ.ちu31🐱をてメbj`mv◆❎⧗^p9.█34}dW😐5★P⌂コ⌂コ😐`★4▒6.ウ44✽カ5せ`|☉✽リカ^せ😐cほ21…6モ4x51ケbまウ7`☉`いa🐱_`さ▒6い_5えqroアqxu⌂y14a✽い32ノqroアqい37コ1ウ5`コ4い3_ノf⧗ンむ▒4.}#けゅ◆9😐^え2😐^モ1}#けミ2ると`Oxaeちユ~ミ|ac✽0い☉✽g😐2★1|c1★`Oxu⌂6|bc/``Oxvふ.…3ヤz4ウ1cヤ2か|7`✽z^Nミ5ヘ▒62チa★^Nxuャチ`/`^Nxvをチ_エ/ウ`_く/へ6くw1なゆ15い54ま2ナ82/はネとiた_cヘ▒63ひ4xuひ4xvテ◆ゆ2ウ32♪ウ3♪`ウ`く0ウ^000p●x5れaCねはセミxdMx5る●x5むネ.|^`☉7はセ▥0ひたqア^ay3ょえ1y323☉0い2^こゆ27るヲda█ケ2✽ろ3も`Nヌへ♪a:~831はx7⧗_Sヘ▒64♥セ⌂4あ♪7y36🐱6😐7えy3^1まy3^♪`e^ひたu♥x7いc3♪_xv😐5えzエ|せえ웃s01も^Eちタいb`✽6ゆ31ツmスqねる⧗i^p◜さ/は▒.😐2★|aaまfと♪x_>ヌ3ユい02034.❎8|a5☉♪|a5ノ♪|a5ほ…cま░♪xauy34て7y4c♪`へ7ノ░♪xavあくa|``エサ⌂.y62🐱76}iニbなゆ4.ゆ4/y2^2コシさ2❎8y2ロ☉/|72★z_i^pq[ンbョっJ◆ゆ42",s)
end
function gW()
return z0("$f⧗ンむな}#けミッ8ゆ1ツ`^j◜^ねツaFねヘ▒65ひ`Oxemむそ6},,~ひ`Oxn4|せ✽{w1~る8…`✽ュユ~87ヘ▒66を⌂わケて7{(へ`ほ-~っio▒})😐`✽me^pbふナゅ▒█7ワョテ◆ゆ7る⧗^F●0ヘ▒67む▒7.ひqroアqxbk◜dv|_c✽|a^こz3.|a5せg●0")
end
function eM()
return z0("$`さx55テ▒る⧗ンむx7ナ83ツaJねッ8ゆ3…4こエ1…6✽くヘ▒7/へb✽`▥42◝0█30ふ2}dUそヘ▒70…`✽o8ゆく❎⧗^Fゅ◆⌂フひiた^A}-~}dS▒ツdTねる⧗cfcqe[pqlov●4❎ミxcfcqe[mンbp|こえ}dV▒ゆエる⧗dw●7ツbuねゆモ")
end
function gX(p,x,y,w)
return z0("$`レuリ.ちu`|☉✽リ.メbj`mv◆❎8😐cほ21…6/a3c32ちu`.ムlhb~ヘ▒71つャ2ナゅ▒█74∧ね😐a✽😐2☉…4せ10…4☉.りホ♥そテネ|6♪cチbこ{mスqね|``♪|ca☉|``せ",p,x,y,w)
end
function gY(ar)
return z0("$`ト⌂}XY~つふ|せま1|せ✽{`j◆]あ4✽2😐6✽z2ョ2を0}dUそヘな2テ▒",ar)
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
return z0("$`⧗__む▒72らuらtふ}-~きらvらe😐`く/~ぬ{2}^aa~❎ト}`f▒",b,eT)
end
function eU(c)
return z0("$`さx51テ▒るトも^tナ●/は~▥/は◆▥1る●~ホタけ87はそヨおuらtふ}-~きら^n⌂/りふ}(…🐱7|こ✽にヘ▒73♥そらvり|ま☉^n█3も`Nを}&へ6ヤテなは~●~⌂きゆ2ヘ▒749|_5/`{cio▒⌂ケ4✽0おvらe…c/_6…bえ^nちタ|73✽2ゆ/|b7✽5|``★2}&い/b☉:~ゅ▒█74ワ⌂コ|_2057|_10a4|_1/a3ツmスqね",c)
end
function hc()
z3("$z0⌂11⌂ムス◆を⌂12😐4せ.⌂オ😐6✽q~ヌ6ち|やえ10ふ2メ^mネ…`✽.")
z0("$ソ[▥2.⌂30っO~]😐^★010█75っO~")
if ad==4 then cG()end
for h in all(bT)do cp(h)end
for b in all(aR)do z0("$ソ[トらn13}aP~",b)end
if ad==3 then cG()end
z3("$ュ⌂クムスq~")
if aj then z3("$4~20ひ^gxuひ^gxvひ^gxtひ^gxeテな")end
z3("$zノ9.クムスq~")
for b in all(as)do z3("$4~14ら^l⌂みョ}(~らtらeらuらvテネ",b)end
for b in all(aS)do
z3("$4~21らtらeらuらvテな",b)
if z3("$0お_>ョ}&~ヌタ~",b)then z3("$4~22らuらvテ◆",b)end
end
palt()
for f in all(bb)do
if f.aA>0 then
if z3("$웃ンむ▒☉ナゅ~♥x^tク")then z0("$ソ[ヨおv⌂4.ら^>みョっJ◆",f)
else z0("$ソ[▥7を⌂0ら^>みを}-~っio▒メニ~きらu⌂4みらv😐♪`{cf◆",f)end
else z3("$4~23らuらvテ◆",f)end
end
for p in all(cj)do z0("$ソ[ヨおuらv♥xe_ら^>}XY~ムpbq◆",p)end
for c in all(bw())do eU(c)end
if z3("$░たdaちナろ3も`Nヌ}&~ふタ~")then dG()end
end
function hd()
if (not bM) z0("$ソ[さ~ヤちちuハ.9.ク}d^そ")bM=true
if bg!=true then z0("$ソ[さ~ノちu1リちuコ🐱}d^◆")end
end
eP={af=150}
function cC(eV)
srand(eV or 31415)
z5(_ENV,"ag:splay|ad:3|cQ:0|aH:1|aF:0|gC:0|as:e|aS:e|bb:e|cj:e")
ab=z3("$z02ャき⌂24⌂4み}aj~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
at={z4("bA:0|next:60"),z4("bA:0|next:90")}
for i=1,2 do at[i].ax=cE(i)end
aY=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hr:t;x:216|y:0|w:40|h:4|hr:t;x:4|y:0|w:20|h:4|hr:t")
au=aE("x:112|y:0|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bF:1|hr:t|q35:t;x:112|y:122|w:32|h:4|aq:1|aa:sx|lo:112|hi:184|bF:1|q35:t;x:80|y:168|w:32|h:4|aq:-1|aa:sy|lo:0|hi:168|bF:1|wait:60|hold:60|bu:0|q35:t")
bQ=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aZ=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dU:t;x:140|y:168|w:112|h:20|dU:t")
bs()
eW=z4("x:168|y:164|w:48|h:4")
bT={eW,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$ソ[トむ~エぬ3~]😐7✽{eaね",_ENV)
if not bg then z3("$ュち◝メrpf`◆")end
if bg!=true then cD(3)end
bt(at[1].ax,0)
he=aY[3] z3("0|3;0|4;4|ei|2")bg=nil
end
function bt(c,bu)
return z0("$p●◆●~ャ.きヌ34}&~ˇヨお^n●◆ふフタ~ゅ▒⌂ろ1ち⌂みはそあ2ル/◆あ2☉234ホあ4☉0おuヨおilらefらilみ♥そ}(~ケ7☉-~き",c,bu)
end
function cE(i)
return z0("$f⧗^aヌナゅ◆つをユけミット}ds▒か😐♪7z/あ7こ/む▒76ワむ▒77ぬ{/",i)
end
function bs()
aR={}
for bh in all({aY,au,bQ,aZ})do
for b in all(bh)do add(aR,b)end
end
end
function hf()
local cS,cT,eX,cU,cV=au[1].x,au[1].aq,ab.x,false,false
for m in all(au)do
m.ba=m.y
if z3("$0おt^fqワちちユ~",m)then z0("$pヨおt^fq|☉☉⌂みˇヨお_rヨお_rワち⌂きヌ34}&~",m)
else
local aG,bX=m[m.aa],m.aq
local br=z3("$░たeeつナろ1む~32つテ~",m)
z0("$ソ[トら_C9.クっd◆",m)
local bq,aT=m[m.aa]-aG,false
if br then
if (m.aa=="x") cV=true
ab[m.aa]+=bq
if z3("$웃^E⌂ナゅ◆ひたvヌタ~")then aT=true bX=1 end
for s in all(aR)do if z3("$サり}#けゅ◆♥x▤つ}^I~",s,m)then aT=true break end end
if (aT) ab[m.aa]-=bq
elseif aL(ab,m)then aT=true end
if aT then
if (m.aa=="x") cU=true
m[m.aa]=aG m.aq=bX
elseif br then
ab.vy=0
end
if z3("$サクゅ◆ひ░^nホ}#け",aT,m,bX)then z0("$pヨおt^fqヨおeliaワち",m)end
if not aT then z0("$pヨお_rヨお_rワち⌂きヌ34}&~",m)end
end
end
if cU then
au[1].x=cS au[2].x=cS
au[1].aq=cT au[2].aq=cT
if (cV) ab.x=eX
end
end
function eY()
return z0("$f⧗s5ちユ~ろ4も^aふナゅ~もdkクミッ▥/😐🐱6ゆ1マ^Eレも^Eみマs5▥1.ˇヲ^Jへてa`▥/6ぬ6▒は~⧗^Pワ}bjmqvねは◆▥/る●◆り}$▒タけ●2は▒ミ~◆ˇヨおn78.カb☉p●◆●◆⌂きゆ7ッ…2★")
end
function hg(aB,by)
if (aI) eH()return
local eZ,bI=ab.aM,ab.x
dn(aH)
local dt=1/4  local bz=z3("$サゅ▒ち,めワち",by)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuち}#け")then z0("$pヲuヲuひたsuつ}(~き",dt)
for b in all(aB)do
if bx(ab,b)then
if z3("$サひたtきひ░uタけ",ox,b)then z0("$pヲuヨおuひたtみˇヲsuレ",b)
elseif z3("$サひ░uひ░tきユけ",ox,b)then z0("$pヲuヨおuらtきˇヲsuレ",b)end
if (not by) ab.vx=0
end
end
end
z0("$ソ[●x▤ち,14も^E}(~つ}`i◆",dt)
z0("$pヲsvレョみひたsvョメfa◆ˇヲ^J▥/ク")local cW=false
if (by) ab.hh=nil
for b in all(aB)do
if z3("$░たuらuらtきタ~ゅな9…3☉▤…🐱70おuユ~",b)then
fa(ab,b,oy,bz)
if z3("$サゅ▒ひた^Jゅ~りク",by,cW)then z0("$pヲeeヨおn13ゅ▒つワ9.",b)cW=true end
end
end
end
dq(bI,eZ)
end
function hj()
return z0("$`⧗^O9.ク}ed~マdnレひたuョきャ2み⌂フメfa◆っio▒マ`^j[vへて^vへわ642へく/`⧗_Qっk▒")
end
function hk(be)
return z0("$f⧗ンむな}#けミッ8ゆ1マsわトツcmね❎▥わぬ6▒",be)
end
function fb(c)
return z0("$p●~▥/む~🐱らuらtふ}-~きらvらeきャ😐`えn11ワら^nぬ{2っq~るヨおs◜qf`ス[cfアさˇと░u8チ7こ░░tみ|63♪ˇと░v8|6aヤ…2✽`●~む~めぬ3~ゆ♪るヨお^^む~ラナ●.|63くチc♪+チ7ルい0わ00😐4せ+チ`✽pと░n7⧗^Eちタ~❎⧗^pり}abiカb☉^jト|a🐱_1|a🐱6`⧗^Pり}^aa~",c)
end
function cX(c,fc)
if (aw==c) return
for s in all(at)do
if s.ax==c then
z5(s,"ax:n|bA:300")
if z3("$웃^aをナゅ◆もンむなナ")then z0("$ソ^Cと_ax_lも^C█3きメニ~")
elseif fc then
for b in all(aS)do
if (b.am==c) z0("$ソ[●x^Pつ}abi~]😐7★/む~ルぬ3😐7ほ^pつ}^aa😐7え{bwね",b)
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
function hl(an,bc)
if (not bc and run.eA) eD()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aR or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cY=bc and bw()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bA=(b.bA or 0)+1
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
if bc then bH()ah=true
elseif aF<bd.bo then
aF=min(bd.bo,aF+b.ao)ah=true cZ=true z8(16)
end
end
if bc then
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
if z3("$サむ~てナゅ◆り⌂ナ",aa,i)then bt(c,au[3].bu)
else
z0("$pミお0ミお0ら^nら_Cワち,23}(~き",c,aa)
if z3("$1お0らilタ~",c,aa)then c[aa]=c.lo c.aq=1 end
if z3("$1お0らefユ~",c,aa)then z0("$pミお0ヨおefˇヨお^nレ⌂み",c,aa)end
end
else
s.bA-=1
if s.bA<=0 then
z0("$pヨお^u●~}`B▒ˇヨおkbuq⧗`Nャ.き",s,i)
if i==1 then bt(s.ax,au[3].bu)end
end
end
c=s.ax
if c then
for fd in all(aR)do
if aL(c,fd)then z0("$ソ[ト}`U▒]😐1✽zルぬ6▒",c)break end
end
if z3("$0お^uゅ◆も`Nらkbuqユけ",s)then fb(c)z0("$pヨおkbuq⧗`Nャ.き",s)end
end
end
if z3("$웃^aをナゅ◆も`Nを🐱ナ")then
aw=z3("$4~24も`Nを.きぬ{0")
z0("$ソ[▥3ャ}bf~")
end
if aw then
fe()
for s in all(at)do
if z3("$0お^uゅ◆♥x^tら^u}^H~",s)then cX(s.ax)end
end
end
for c in all(bw())do if z3("$サ♥x^t}#けゅ◆つ♥x▤}^H~",c)then bH()end end
end
function ho(tx,ty)
return z0("$p●◆トひ^txuみはそ▥/ホホ}(~ヒnoq▒メ^u~はな▥/,0♥そメニ~はネさセケ6✽/◆♥そ}-~♥なケて7うひ^txvひ^txtひ^txeぬ{3はx5⧗^rを}XY~はセさセひ5xuひ5xv◝,0みひ5xtひ5xe⌂2,2きケ^こ7と^txuへ3えt…4☉:~ゅな|`4✽░^t…🐱7░5xuユ~る●ネも^Oぬ7~ろ4♥x7クゅ◆♥ネ♥セ}^I~●/ˇと^txn148.…a✽ッ▥/|ま☉g…6えuと4xuあ5ほ…_えo●◆}▤p▒⌂,1タ~",tx,ty)
end
function fe()
return z0("$fと^tx^n⌂ナゅ▒ふょワふ6█30}el~ミˇあ^✽レ9へ4✽{にゆ1る⧗`Nひ^txkbuqユけ86は▒れokaねっo▒❎トむ~やひ^txuひ^txtきヌきひ^txvひ^txeふ}-~きぬ{1っq~|^5✽kbuq|7♪6z1.きゆ6")
end
function eQ(b)
return z0("$oヲuョきらuみらtふ}-~み}▤p▒ふ4タ~ゅ▒0ひたvへaせvへaえeへa01",b)
end
function ff()
return z0("$f⧗ンむな}#けミッ8ゆ1る⧗^g}bN▒ゅ▒ひた^Jゅ◆も^Cちユ~ゅx5も^aをナ∧ね…c✽Eちタ~●2マd@とbMx^cもd@ケ_✽{うメニ~マ^Cレ❎▥01ぬ6▒る8あ7☉bMx^cユけ●|`^☉|7♪`●/ツbiねゆコツbqねゆロゆヤ")
end
function hp()
local ai=z3("0|9;6|78;4|fm|2")
if z3("$웃ンむx7ナゅ▒つ",ai)then if ad>=4 then cB(true)else cC()end return end
if z3("$zモむ~わっj~")then
if ad==3 then el()elseif ag=="play" then et()end
return
end
if ek(ai)then return end
if z3("$웃ンむ▒☉ナろ19😐^★ロナ")then em(ai)return end
if (ag!="play") return
if cQ==30000 then
cQ=15000
for s in all(at)do s.next-=15000 end
if aw then z0("$pと^txkbuq|★★⌂3🐱.み")end
end
z0("$ソ`N⧗`N⌂きマs5レもs5⌂みメ^u~ˇヲdaレひたda…6コ")
if z3("$z04む~00っj~")then eY()end
z0("$ソ[れecね]|せえgね")
if ad==4 then er()end
z0("$ソ[れekね]|せ✽/x^p⌂ク}ei~…🐱`P9.😐bせ")
if ai then ff()end
if (ag!="play") return
for b in all(bb)do z0("$pヨお^>レら^>⌂みメ^u~",b)if z3("$0お^>ちタけゅ~らbQク",b)then del(bb,b)end end
z0("$ソ[●x`gち,✽っr~")
end
function hq()
return z0("$`さ~しテ▒る⧗ンむx7ナ83ツaJねッ8ゆ3…4こて4…6✽6ッ8ゆ6😐cこく2😐c✽コツdqへ6✽コ❎⧗dnも`^j[v}`^j◜^~ツe`ねは~⧗^qは◆▥/る●◆り}$▒タけヨ5は▒ミ~◆はそヨお^uる●そクゅ◆ら_>を.へ1☉0ヘ~んつも^q⌂}XY~ナゅ▒ふ.ワふフテ~ゆ03る●そゅならkbuqも`Nみ⌂3チ7☉3ヘ~✽ひ{uひ{vテ◆ゆ03は◆●◆⌂きゆエい55✽gゅネも^a█い6て6ろ0も^g}bN▒ミ3はな⧗d@むそ6},,~ひbMx^c},,~はネ8ケ5ヤ/x7ひ^gxvひ^gxeきをきいb🐱_zエきメ^u~ろ1へ♪6z5み❎●なひ^gxuひ^gxtふ}-~き♥な}$▒ふ}(~み♥ネ◝ムoニqそいハ6|_`くいロく2ヘ~☉チa✽/ネい61★12ゆ13❎8ウ▤☉.ツaFねウb1☉")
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
if p.vy>=0 and not b.hr and oy+p.h<=max(b.y,b.ba or b.y)+bz and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.aM=p.aM or aH==1
elseif p.vy<=0 and oy>=min(b.y,b.ba or b.y)+b.h-bz and p.y<=b.y+b.h then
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
