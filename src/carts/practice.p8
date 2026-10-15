pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local aj=bZ[ac]
if not aj then
aj={}
for aU in all(z3("$シぬ5▒へ~34⌂キヒmifq♪",ac))do
local p=z3("$シへ~12⌂キヒmifq♪",aU)local op=p[1]
if op=="j" then z0("$pよ/~ツの}XY~}qlkrj▒⌂さ",p)
elseif op=="p" then p[2]=z3("$シの}XY~へ~ミヒmifq~",p)
elseif op=="s" then p[2]=z3("$シの}XY~へ~ミヒmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pよ/♪ツゃ}XY~}qlkrj▒⌂さ",p)end end
add(aj,p)
end
bZ[ac]=aj
end
local ak={...}local i=1 local bB={}local n=0
while i<=#aj do
local p=aj[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],ak)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bB[n]=z2(p[2],ak)i+=1
elseif z3("$シへ~07テろ1とへ~11テ",op)then
local af=p[2] local ar=bB[n]
if op=="s" then ar=z2(p[3],ak)end
if (op=="p") bB[n]=nil n-=1
if z3("$シ⌂}XY~⌂テ",af)then ak[af[2]]=ar
else
local al=z3("$シりの}XY|モ⧗3ら3ハ…る4",ak,af,_ENV)
if not al then al=_ENV for aV in all(z3("$シの}XY~へ~35⌂キヒmifq♪",af))do al=al[aV] end end
al[af[1]==3 and(z3("$シりゃ}XY~|モ✽3ら3ハ…る4",ak,af,_ENV))or af[3]]=ar
end
i+=1
elseif op=="r" then return z2(p[2],ak)
else z2(p[2],ak)i+=1 end
end
end
cZ={"$░た^Jん~ョeiキんなョuゆuゆtさタ~…3◆▥…🐱70きuヤ~ん~/や^E⌂};;うc☉4~4/とナ~つ,/カお7z/う`こ.⌂まほ4ソ0ほ4◜","$は0c67c|るふ0c176リ😐4ふ`cムcすムは6c5😐`☉5cムcをる7は2c_😐6☉2c☉c✽🐱7は/は😐6☉/c☉c⧗🐱7はc7ムは2c17はは3cムcてる7`は717はち77う2✽`.4^`🐱7^は737bc`7はは☉7.0^400^7🐱77は757`cb7はac☉6る^`れ^6🐱76c772^77^は7☉は_c☉6🐱^cおお^6🐱74c675^677は7ムは^c☉ク/^c00れ^ク☉3c57^^575c473^47は7c☉4🐱^^お7^お^4🐱72c57_^575c375^37は6c☉5…4こク☉1c57`^475c277^37は5c☉4🐱▥お7_お^4🐱71c47a^474c377^37は4c☉4🐱^`お7`お^4🐱70…4こ^^2…4/_1^13/^む0…bせ3🐱ュお7aお^3…b◜|6お^3🐱▥02こ…bこa|`bふ3い/^☉4.い/^✽/い/^せほ`✽^ミ⧗ほ`☉い44✽☉/^174…^ふ70^☉…^こ7^577c07む17/^☉⧗ト17/^は3うれ11c673^777c07む⧗27⧗☉うれリ037^む71う4☉c757_c/う2☉07ト☉/c.カ6◜2は747_cむ17む07む1703は5…`ラ3は727_c⧗トち03ムむ27ち/う🐱_いおて4は707`c⧗ちむ⧗03ムむム/cむは^い56ラ5は7☉は/c034cト0cむい`6エ7ca7は1cト6cむ⧗は7ウ/`ラ_c77y2エ✽ウ46ソy226て😐b/`1ウcる1はは4cおモ|を◆◆は5y126ラはは4c🐱ト04.|をちは6y1^る11cモbcモは0cトれ.|をふせトy1_お6y1c`て1cエ2cミ2cエ5cミ5cむ.4モれ|をみる.4むは7y24る1エ/cみ16/cエ6cみ164cト04る|をてエトは^y2`🐱c7c.4.お6すクロ.お47c😐おb3cト/|a🐱cれトは_y30^ち_c.お6お✽.ミcエ|み⧗エ1cト.|a4ちれモほ6✽y36^✽_cソミソ3cモエ/cソミソ/cエモ.い7れ7`y3b4☉ac204c.42c202c.4ははは3y4おこち00bc00はははay43お_|る⧗3y46🐱_|る⧗6y4^bこy4`2てy4a6ソyクる02ウ6る3|を46◆/い1`◜|を46/y1エラ|を46せト/y13^◜|を46る.4む/y17^ラ|を46エト/y1``ト|を46ト/y2.4◜|を46トy1✽61y2✽5_お/c🐱|c`56む04🐱ウ626お3.4ウ645`y2⧗✽y2✽5404る.4トy37ミれ3y37モ`トy1て62y6エはy6エはy6エはy6エはy6エはy6エはy6エはy6エはy1て/`はははは7c4|て☉ははは6😐れ1☉2^☉😐4み^cリす1😐4み`cす1カ🐱^ははは_cす1😐^ヘほ4✽ほ^ソ^う2ム7😐^こ😐b⧗`c47ははは2イ2こイ6⧗^c77は3c131ちc3ほ2ト7c_7は0c63🐱は2…2ち…6⧗6c27/^37は/c33ムトス4ソス^⧗5c173^17はち2337トは0イ`ム5c174^07.4は23ム/^07トエbうれ1う4⧗4c075^17は13ム1^ム13b|7れ1|74⧗うれ5カ2/a174^17|76⧗13aうれ5う4⧗3|cb☉/c133|76/_|7`⧗3c271^27は/c23172|7^ム|7bて_7は2c^…`/aう🐱`77は6c43c|7る_い`4て57は_c13は.カ003^c07ははは/うるcウb2◆い0れ`y10bエ|るミ3cむちトy13れ.03⧗😐4◆2c/^3c/^3う🐱cac/^4c⧗.う🐱cy64れ6😐6/6う^てy3◆◜y614/^うbふy5a6ヘy^52/6|``てy57れ^.4.y5_る_.4|c`てy53れ4y4b^✽😐^エうbみy4^4/6😐6ヘス6ちy44る5😐^/6い522^yabbエy3^6◆y^cれ2…2み|b4おは7ya2れク/い66みは7y`b4ラ/い4bふは7ウエれは7y`0b◜|76せ|b.れ|る◆6c","$ワ⌂キマオq~⌂39.😐6ソシりハ♥し♥な♥ネハ♥x5ヒpmoチうお6.","$シりハ♥し♥し♥なヒmoネマオqね","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/ゃ🐱ホrpf`~","cinematic","$qrqlofオ8kxsソ8q","level5","level3","level4","aF:0|aH:1","$z5つ█5ホrpf`♪","level2","ad:1|aH:1","$^r8bx`g8bx^CあdBあs68cxm[_bclゅ8cxs◆8c","$u86{v86ztニ{eニ6","$_Rあkbuq[mloq●xdmあ`サ[vあs018c","!x:$1|y:$2","$サ8pmi^vxsお8kxafオld8kxs.あaL82{s02●をxcK8bxcJ8bxcュb8.","$qrqlofオ8pメqolxsエ●xsソ8c","$ワゃ🐱█5ホrpf`♪","$#u8%/xv8%░t8%1xe8%{su8%3xsvあ^o8%4","$シり█+/とさハ})😐7⧗0😐7☉2|⧗☉3}ゅ`qcfiiな","gift_intro","v13","title","$サ8p^``fabkqxs.あ`g8b","$z+/⌂お.ホrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofオ8pabifsヲvxsエ●","v8","$z4とさノり|み☉◜😐aふ3😐aこ/♪}ゅ`qcfiiなの.…bふ1…bせmpbq♪","$z4とさンり|み☉◜😐aこ/♪⌂/}iメbな","$zMゅpp!C8!Abifsヲと█+トりさ⌂/わMし","[","/","]","$シり█+6ハさ█4わMし","$ワ█50⌂05|.4☉.}ゅ`qcfiiな9…4トシ}ゅ`qなりノ/█56とわMし","\n","$シノ/り█5わMし","$zC8!Kbuq█74⌂れ█4わMし","$シりハ█7}`fo`cfiiし9😐a⧗2⌂.😐bふ","$シ⌂3█+/とさりさ😐b✽◆}iメbな","$シつ█+/とさりさの.つ}ゅ`qcfiiなつ⌂キマオq~⌂39.😐6せ","$zム4と⌂0ノのヒmoな","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cオi●{^mbuヨ0","$シり█+/とさハ|⧗☉2⌂}ゅ`qcfiiな","$シり█+6ハさ♥しわgし","emitter_fire","emitter_idle","${`サヲ^ねつ}`ip▒█T>II+B█30ゃ3ンわMしとり█32😐6てzC8!Obpq^oqノ2█55█5わMし","$z0⌂11⌂マオ♪ゃ⌂12😐4て","$ワ⌂キマオq~⌂39.😐6せ","battery_","$シ█+2りさ|ち✽1さわg♪","spark","${`サヲ^ねマオねの⌂11⌂マオ♪ゃ⌂12😐4て","f_before","intro","delivery","$z41█72█50⌂リ█3}ゅ`qcfiiな9…4◜4}ゅ`qな█42⌂.0█5/|こ☉.}iメbな█>█44█74█5わMしン3イb✽72|62/^…4ト|62ふ64ス7☉71|62エAン6|62ラ41⌂.4…ロせ3い☉ム…5せい⧗ラヘン5|こ☉|64ふPM>@Bいみ✽◆6|6_みGrjm|b4⧗7😐aこ","$ワ⌂キマオq~⌂39.😐6ヘ6█34█5⌂/⌂せ⌂を😐3⧗{ppmoチう7✽.","$ワ⌂キマオq~つ█74の2の6█75⌂を⌂0⌂2ヒpmoチう^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$をす2す4c.|.01b^🐱お🐱お🐱0お.04🐱3す3`🐱3すク|✽こ4🐱ク🐱1す4すクう🐱^2すお🐱◆🐱34🐱1…6こ3す54🐱お🐱/`…6⧗|を✽04🐱お.|a2☉2イ6こ0カ6✽す36😐🐱_b🐱お🐱/^🐱5c.お.04|64⧗|を✽エ|`お^|を✽54🐱1…6ち54🐱ク🐱2すク🐱/😐2ち4😐`✽い/b✽.😐`⧗24う2こ…6こ|ab✽い2お7イ🐱_|を☉|^🐱_…6◆カ2ふ6🐱0お.0^🐱00|a`⧗い54てお🐱26🐱5おモ6😐2こいてち2す40い54⧗|aロ◆🐱4|7る1いc4✽3す1|^2こ4い`4ち44…🐱^い4`てい/`✽1い36ち😐2て/イ🐱cう`✽い4`て|6`てい_`ヘ😐2て1う`こ|72☉い72こい7`☉4🐱5カ🐱`ウ_bこ|`6て34ウ`^⧗イ6☉い0`ち|`6✽い32て1い32ち|6`て|cロい72✽イロ|`6てy16b☉|をこ4😐2ちy164て😐2てい2🐱`|72☉ウ`る1ウ76てウ2`✽y102✽い0`て14ウ32⧗|を✽24y1/`⧗y27お7いを✽cをy1c6⧗2by2てこい6bちいエ✽16ウ.4み44イ4こ|cb✽6|`b⧗い3b✽4y2ミちミう🐱_す2カ`ラ34y12^⧗い4^✽2おをい1お64ウ6^⧗う2てy21^◆46🐱1ウ2お`6ウ1bち|_🐱_3す0…🐱_1す/|^`◆いをち…ロ1ウ04こ|b`ふす46ウ0おc😐🐱c0😐🐱_5😐🐱_ほロ3…🐱_|62✽ウソてy1bb✽おいす^いb4✽ウ^b◆…🐱7うロ6y334こy4^`2.|.0`ミ.","$ワ}`ip▒つ⌂キマオq~♥😐a☉|を✽02りホ^mネ","$ワ9|を✽シの2⌂6ホ^mネ","$ワ⌂キマオq~","$zエ⌂4とさ⌂⌂りハ⌂♥しヒpmoチ","$シりゃとさり█4}iメbな","$zエ⌂4ンノとりハ♥しヒpmoチ","$ワ⌂キマオq~つ█74の2の6とり😐お_う^て/♪ヒpmo▒.ほ6✽.","$z3とマオ~⌂1り😐◆_4ハ…◆`つ😐🐱_0😐🐱c2♥し😐🐱_1…🐱c7♥なイ🐱`.♥ネ😐◆_5♥x5😐ロ","$サ8piたqrqlofオ8kxュ웃_Rあi▥[qfjbあ^E●xdj8cxs5あs78cxs◆8cxs68c","$^Aニ03xifcq[qlm87░ifcq[_っqlj●おxn02け{n03●10","$u8クxvニをxt83░e829u●zv●54xt82ze829uけ{v●26xtヨ…6✽74xvけ2…ク`6xvあt83ze869u836xv870…2て◆xv●お😐2ふ14xvあt826xe86","$uあvあt86xeニ039u●62😐2せクxvニ✽xt83░e●5😐3⧗{tよeニ/9u●/6😐3ちxcifm8q","$u●{vニをxャ●9u●56😐◆^+/","$u87{vヨ3xt86xe●.","$u●zv86xtニ{eニ6","bU:0|v18:n","$z+/⌂3🐱ホrpf`~","$ワ⌂3🐱█5ホrpf`♪","v9","$z/のマオ~つ⌂キマオq~ノ6⌂.ノ█3.⌂3█5ホ^mネノ⌂🐱⌂01⌂モ█3}ゅ`qcfiiな…5ト.█4}iメbな⌂39.|64ヘ.ゃ2█56ののヒmoな…ク6.ゃ/█53█31█73ン}ゅ`q|61☉26|6お73/つ|^6みシわfiim▒う1◜イ2✽cfiiな…c☉.","$z◆6⌂を⌂ト|.4⧗0}ゅ`qcfiiな⌂☉⌂む⌂ヘ|.4☉5}ゅ`qな█t⌂◆9イ7✽.マoメqし","$ワ⌂キマオq~つ█74の2の6⌂.0⌂を⌂0⌂2ヒpmoチう_✽.","$z0と⌂03とり}iメbな","capture","$u●🐱xv83░t●zeけxャ●","$ワ⌂キマオq~⌂39.😐6ヘ42█74⌂6⌂0█7.😐2✽14の2ヒpmoチ⌂ソ|.4☉4█7⌂/6⌂◆😐2☉う◆7{mオqね","$zせ0⌂◆⌂✽ヒmo♪","choice","$zVLRO!@ELF@B!=ゃ6の2█5わMし","GET OUT","RETURN","$zMゅppの⌂リ█5わMしの1⌂るの7⌂☉█5}ゅ`qな█>の3うaヘ1/うa☉15うaエAゃ1うaソシゃ7イ5ヘ6.イク764イ5エCン|aせ3ql!`ellpbン6…れ/","to select,","normal_end","${`サヲ^ねつ}`ip▒█klojオ!bkaノ2█33█5マoメqし█qeb!qorqe!ib^sbp!qeb!t^ゅelrpb█5█47█4う6⧗","$suあsvあ^J8cxei8k","$#uニ1zv83{t●░eけx^^8pvxil83{ef●44xャ●x_C8.,1xsヲqf`オ[cfゅ8q","$#u85xv●44xt●░eけx^^8pvxilよef●44xャ8+/x_C8.,1xsヲqf`オ[cfゅ8q","$#u●をxv87{t●░eけx^^8puxil874xefニをxャ●x_C8.,23","$z2ノの1⌂65█3}ゅ`qcfiiなのム█30の3/…6/_2⌂27█53…5/^ヘ.⌂46イ_☉…7ヘ","!run:$1|aF:$2|aH:$3","table","$#alkb8%/x`V8%░do8%1xeオc8%{`k8%3x_lニ3","$#u8%/xv8%░tけxeけ","reward_e","v8:t|f_before:t","reward_f","f_before:t|v8:t","$シりつとさハ})😐6☉0😐6ラ7}ゅ`qcfiiな9ほ71^5}ゅ`qな♥しり♥しうせ_6}iメbス4☉3ス4ム/なう◆a","$zb⌂れ█4█5マoメqし","$シノ4█3.とさン0り}ゅ`qな⌂…🐱a25ノ7う2み/う2ふ","$z6⌂.マオ~⌂2█7😐◆6","$z6ンマオ~⌂2⌂2😐お6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|ez:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","$ュ83xサ8pmi^vx_R8.","$u●3zv87░tヨ░e82","aS:e|au:e|cj:e|fM:e|fN:e","$u●4zv854xtニ{e●4xbkヲdvあn◆あci^pe8.","$◆3♪7へ░61♥✽▒ソ♥3z60","$#u87/xvニ5xn5웃tニ6xeニ{n48%/xme^pb●xad8.","$s5あs018cxsお8k","4,7,8,9,19,22,26,44","$z5⌂お.█5ホrpf`♪","$Ao,Obax>d^メ= Tfqe!qeャ!grkh=チx749T>IIBxBSB,!F'j!eヲb, F'ii!pqlm!efj,▒ワ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfゅ, B8!dfcq,▒/ね","$BSBxVlr!`サb!_^`h# Vlr!ゅオiv😐4⧗,▒░429T>IIBxTb!ib^sb!qldbqeヲ, Kl!jlゅ!nrっ^p,▒ワ","was destroyed.","$zれゃヒcu~","$#u8%/xv8%░tけxe87xsuあsvあ^>ニ2zn78c","$zムゃヒcu~","$#u8%/xv8%░au8%1xav8%{_>8.","$zおゃヒcu~","q10:12|flash:3","$#u8%/xv8%░tけxe87xsu8+/,4xsvあ^>ニ2zn68q","$z00ゃヒcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01ゃヒcu~","$z0とさ⌂/り|ち☉01😐bみ3😐bふ3}ゅ`qcfiiな9ほ`0c😐bみ4}iメbな█3…^ふ0ほクb/ほ5/`|71せほ_1^4}ゅ`qな█4…^ふ1ほクb.😐aふい02み7|7せる5…bふ6…bふ1つ}`fo`cfiiしう002/う1✽…c005マpbq♪█+/|_^み2…_ふヘほ6/_い46せほ`0a😐aみ5いc_てほ6◆スクb|72/a.ほ6みウ6aみい_1み+7😐aふ7いc7ト|a`こほ`み|_cみ😐b◆|73/6","$シ⌂1りさハ⌂3😐1こz◆}iメbな","$z+ヘとさ█4り|み☉1⌂.}`fo`cfiiし","$z76ノ.の1つ}`fo`cfiiし9…るム}`fo`😐`ちエのう`/^エ⌂イa✽しン5😐a☉☉|こ✽7}iメbなうc✽07|⧗✽3/…◆a","$zbjfqqヲ[faibと█+6りさハわgし","x:18|y:20","gp:0|cam_y:0","${`サヲ^ね⌂3}`ip▒","x:92|y:4","$ワ⌂キマオq~⌂39.😐6ヘ6.ノゃ4⌂4█74ゃ0|む✽エヒpmoチ","x:111|y:56","$ワ⌂キマオq~⌂39.😐6ヘ.つゃ0|む✽42😐1ち{ppmoチ😐1✽…cみ74…c/^ほ_せz42|ちふう🐱_","$ワつ⌂ミ⌂ミとりハハヒpmoチ","$zエ⌂4ンノとりハ♥しヒpmoチつ⌂キマオq~⌂39.😐6せ","0|8;0|8;4|pal|2","$z74ゃ0|む✽エとりハ♥しヒpmoチ","$z6⌂.マオ~","$ワつ█42█42とりハハヒpmoチンンマオ~","$z6⌂.マオ~⌂2█7😐◆`.0█3.⌂6⌂0とりハ♥しヒpmoチンンほc◆ヘ😐お6","$z74つゃ0|む✽+0とさの3り|ち⧗2の2ヒpmoチ","$シり⌂4⌂4ハ♥し♥な♥な♥ネ♥x5ヒpmo▒.","$zAO,OBAのの/ンマoメqしと█7/😐`✽5😐`こz0⌂3⌂03⌂6█3}ゅ`qな","$z1⌂4と⌂5り}ゅ`qcfiiな","$シの⌂ソ⌂/マoメqし█pm^`b8!cfゅ!!!p8!bufqう◆6れ█5う🐱^","shells ","$ワ}`ip▒█QORB!BKAノ6ゃ0⌂/わMしつ⌂キマオq~⌂39.😐6ヘ.ゃ3█34ののヒmoな","${mオqね█Tb!ib^sb!qldbqeヲ,ゃ.ン6█5わMし█C8!Mi^v!^d^メゃ6⌂✽█4わMし","$ワ}`ip▒█VLRO!CFK>I!DFCQゃ2の.█5わMし","HALF BOSS HP","COLLECTOR","$z>-A8!PBIB@Q!!C8!@ELLPBの.⌂リ█5わMし","$ワ⌂キマオq~⌂39.😐6ソシりゃ0ゃ0ハ♥し♥な♥なヒpmoチ","$#u8%/xv8%░^>●░bP8%1","$シつりさハ|⧗☉2😐`ムzソ}iメbな","$z74█74の2⌂4とり😐おa1ヒpmox7","$z42と⌂6⌂0りハ😐おa2ヒpmox7","$uニ6xv86zt●░eけxャ●x^^8puxilニ6xefニを","$u●4{vあt●░eけxャ●x^^8pvxilあef●3{n118+/","$#u8%/xv8%░ャ8%1xqbjmlo^ov8q","vy:0|vx:0","y","aA:360|bA:0","!x:$1|y:$2|at:1","${`サヲ^ねマオね9😐1ラワ}`ip▒","fourth_end","$z#との.ンマoメqし","$z#と█+4りさ⌂.マoメqし","$zc8!abifsヲと█5りさ█5マoメqし","$ははcちち3c3はははは_🐱43ク4_🐱3cふ🐱3はは_cムa^ム/c6🐱4_ク46🐱3🐱46cむ…2せ4🐱4cク44ほ2ふ1c53ムaる7/c3🐱4c5◜.43…2ム2🐱4c51ク42…2ラ◆/^3る^◆ム/c1🐱4357むク41…bれお.415cリク40…b03◜cる4◆/う003◆.4◜c.おト🐱◜.4◆む🐱75ク7クう^☉1リ3い12✽◆.4モ2.0`ク0`2🐱ク4◆む◆53お26◆53/う^/_1🐱`0ク`3🐱`0ク`1ほおaロ6ほ🐱^7c1る2◆aう`☉2`3をう2こ2🐱41ロ5b/61🐱41う^ムス4/63🐱4◆`6◆.42ウ0お^うbこ◜1.0`ク0`1い02☉4🐱4🐱`6す4ウ36こる2◆aい6^☉1い66☉クb64い6^⧗2a73いabせク/61.041る…`せウ16◆ク/6おエモエ0う🐱aヘせ12/^◆131リ71ウ^🐱cク/6お2う4れy1/`てう2ムリ2a^ヘ1c7🐱47ク47🐱36ロ1.041ロ5…bト3🐱5エす47ク4🐱エモ3🐱36てうお_5…b/c7⧗66…b◜◆.45ク4/…b☉^✽67🐱3はは/c1リ3◆a7◆うれa3うれ`お.43ク40うお_ト✽3う4こト1リ312ク13◆/う^ムy1^6⧗う2ソ`🐱41ク4`…6みる3◆ト◆333リ31るca🐱4◜.4a…^れcち🐱3cむ.46y1b6✽/c◆33◆7c33/…2こ|7^こ…る/y37お6","$#u8%/xv8%░su8%1xsv8%{^>●◆x`8%3","$s018cxafオld8kxafオld[nrbrb8bxdR8k","HALF TARGET","vx:0|vy:0|aM:t","$c.|.0はちちちる3◆せヘ.お3.おク0010お5ラモリ0005◆む22リソ21をリ.031を🐱4/ほ2✽すほ4/aモ0れ1ヘ.4ほ6ラ7ほ6⧗◆むす◆2るをモ🐱◜ソラ0501モリ.005ラヘむ22ラ.021をソ31をる✽3ほ6/6おるお5ソリ00ほ^✽モソ◜◆ほ`ソせ/6れ✽い0お^す3ほbて0お5101ほ^て1をリす2れ01.021むリ.0411◆6る✽.|7b☉おむをせを.おリお50ほ`052◆6/ほ6☉1リ◆🐱32🐱3🐱2◆3るす3◆1◆.4◆リ◆る◆.4◜|`bち12む🐱23す322す2む🐱ト12む42む42む621せ2c.イ`⧗れむ◆むす31る3す3おれ|✽◜0|✽ちうロ|✽ふ◆1/cちす.い0^☉カb⧗す7む☉むおむおむ☉す7カ2✽る✽る.😐6ソ3てう6✽03…🐱a7むお|✽こ🐱3◆/い^お7る☉れ✽む2◆3☉す3す`おむおてお✽/カ4✽6せ.😐2◆7おて4😐4て`お0|✽て3◆.い`^☉✽🐱1◆`✽れ✽☉むす3す3ムす3🐱ムむおる/6😐ロ|_b✽😐2ふ0う2✽ソこい1お6/`😐4☉3.|てせす7✽れcちるい5お6い64⧗.|6`こ🐱7す`むす33🐱7む☉◆せ/いc2✽7む☉◆.れ|b2✽7.お_.いcb✽😐4⧗◆6る13てむ✽る☉む☉🐱1|66ふせい32✽|を✽おておむ4🐱`0ス^て🐱`0ス6☉おこ/ス2ふお✽せ.413てせす`ウ52✽ミ☉/6て26ム/`☉て07て07て☉🐱11☉て07✽☉✽☉て07ミ☉てム_😐🐱70`ムミ3`/6☉てム16cち🐱1を11モ21ソ◜.お5ソモ1お50おク2モ2🐱れ1む1🐱せ2y1c^⧗ラを31.お500010おクお1をリむ🐱03モラむおせヘc🐱4リエリエモ.4リエ11cモい1お7トy3b^⧗0^むおこむリエ15c✽る3お.…2こす^ちト◆/_y2ソ✽cて🐱3🐱y2`お^c🐱cおむ⧗/_ト◆13…2ト.03🐱02ト◆せをるc☉.03す2…6ふ3おむれト◆1/c☉🐱3◆/…2み.0y3aお^|76☉7🐱3◆0…6ふむおほ`◆…おa3🐱3ク3🐱35c🐱y3ab⧗3せ🐱1◆3るc🐱◆リ😐2こ1ソる3れす◆むソ🐱35/cモ3🐱33c.0ウ^6⧗2す2む12す/c🐱ク41ク1◜.4モをせむる15エラ0ク2🐱れ1504リ0ク21/cる31る3ヘ2🐱3y4``☉3y3エ✽2◆🐱/c🐱32🐱2すせ.イ4✽を0y4c4☉おを🐱れむおれをる◆カロソ1ク2る◜0お5cリ🐱3す2◆を1カるaい`^✽をおむる🐱/カれ3.おク00ク2れモ.お◆2cる.03るむをす3/y244✽/c🐱2🐱1`✽/`カbてす`/a✽ふ✽て/スお^2る/`0a✽てるす2れcすトy5a6✽れをス6⧗|b🐱_3|b🐱^す`おをす`🐱16ス2☉aす2せをてす7ミウ5^☉`🐱れをてる16るcすをるをれヘる22るをc🐱3.|b^⧗^てス2☉🐱2✽ス2⧗✽0y63^⧗`ス4こ◆6おる🐱|7ロ0|6b☉🐱/_⧗こc🐱2るヘれ◜ス6✽|b6✽す◆2せこい4🐱73るふをすaスb/^て.|6🐱7すa.|62⧗`せ😐b☉ロるこ⧗こ.4c🐱2る22◜れ/いす6ウ02✽◆2るウ32✽36て✽クヘふ🐱1◆`を☉おせヘふ🐱11てをてをラソヘ✽を😐2⧗1cを13🐱トる43をる22る/カ2☉ス4✽2スお_✽を1ス4み1ス4トロ🐱ラ/ウみ⧗😐4☉1_を1◆27◆2せヘれす3せをせをcる34ス🐱^`2カbこ0`/cてを☉ミせ😐お_る6ムソを🐱1`/cて🐱16せを2◆2せ32るを/い2ロ🐱3.😐お7ス🐱c22◆3をクヘるおラウ7ロ1/😐お^ヘ🐱1032|て☉3を33す◆リ6す3ウ`ロをy2`2✽れをc.033カ`⧗.カ`て1🐱カ`ち1る1をリモ10…れお53おクお🐱cトちモ.お22せ2す3🐱1スる02む1ス020_🐱1cモこを4◆3🐱2y1^お7_2|a6☉🐱◜🐱2す302◜い54✽1/😐2✽05お13…れ3む3す0い2`✽52す332cる3_y2`6✽3れをむるクるむ🐱れ◆るむ🐱3◆3🐱れ70😐^☉お|^^✽い14✽クc/`ちモ.0cちモむ055c01お3◆ト🐱ソむ◆トcすト◆れトおせをモトふ✽/`y554✽🐱`ク🐱ク12🐱ク🐱3ちむ.れ3ふ.お3ち13ふトちむ◆むふ…2✽カお6モむ◆れむモ0れ1をモ03🐱0カお7モ_お🐱533モ◆るす5◆む.0おモ3.|_6☉/イ4ふお3y3bロイ^☉1y53^✽y6ソ✽すお5`モ5◆こ16む00ミ20y^^^☉3せ|て⧗c🐱5ソむヘせむイ2◆0イお^3.0`🐱お50お🐱5◆せ.4ソすソお33カ🐱_1◆3🐱せc🐱5ソ|_お7イbせせy7ソ✽モむ.0053🐱00カ4◜7カれ500カ🐱^るy^て⧗カおc◆🐱3れモ🐱ラる🐱ラす1るを1せ1ya/b☉_せふ🐱0y4/b✽😐4⧗73スる🐱ラをリト◆る🐱せcち🐱せ.れ.お5せ1カ2☉れリせ🐱5ウ_`✽み/c🐱500れをむ🐱yba^✽y77`✽クモソ◜おむせ01を.お3をむせリモリク◜ソラる🐱130ウ22✽る3◆モ🐱◜11151135ヘク3ク24ク🐱1イ`✽モむ◆03る01を.れ.れリむるク◜ソ01モむ◆トい34✽y74b☉2す2🐱◜11を0511を25ヘクを2ク3モ31をリcモる1.お3モ.おカ`⧗103れモリクモ.おク001モ.れ3す3リをリ03◆をるを|`bト3.0カ4⧗リるむソモ🐱03せラをリるす◆3.い1お7カbて0お5おモ03おむす0カ4◆2クお3い14こソ1.おクる302ウ`b☉い72ふカお61115ソをリ.4リ040y`6お6|✽⧗^リ.4⧗エこモク.4ちエ⧗エち3ク1モcモ🐱1せリ.おクれ3れをリをリる◆|a^みソモ11をソモソむリ⧗ち⧗◆せこ⧗ち⧗🐱0|て◆3ちエ⧗モ.4こク.4リ⧗エ⧗リむ0_🐱せむこcモ.01るソモ◆1せ|c`☉ウソ⧗6る3🐱12🐱03🐱ト.お^ちおる/_/^◆せ/_⧗ち◆せ/_む🐱03ヘむクむ🐱13す3/_🐱れちこcモリ1◆モ◆るをせ/いa2◜ソモ11◜0お5ソ⧗むお0_⧗おる0_⧗む◆る0_トおせ7🐱いcお63こる🐱せこちこ4ク23🐱ク14ク16を3す3🐱c333す3🐱23す3◆/|を/cむ☉/`☉c.41をモy`c^☉る1を2ク1モ5◆24◆2cト◆24◆2るヘ/|を/_むるヘるイ`⧗42ラ4ク13◆2る62cト/62るヘ3|をこ1/う^✽17c.|b4⧗3ク1モ53🐱4|b4☉43す3◆3|をちむおむcむ2リをこ◜こ◜ちモ.4ちエち.4リこむ42む🐱0305ト30b◆✽52お3モ🐱◜2お🐱53む1をモるをせ🐱ソモc.ミ0お3✽をこモ.4こモリこ.4リ⧗リ.4ち.4◆1◆る◆🐱3お00カ4✽5おカ6こ🐱1お🐱53リ1る.カbラ/c13ち✽ヘむ02す2む🐱/y`02✽3🐱ヘせをむる◆む1✽3b/ウす^む🐱33◜すクれるお.45ラせ/カbラ✽10ミをる🐱れむる.ycエ⧗3る/カbち◆◜.|a`☉.れ5ソ◜.お53おクる5007るラカ`ラ|.0は|.お^c5c17132^.001b^1`😐^✽1こc☉36☉1c☉むム1◆^5c041c14😐2✽れをうお6ちモ4c☉46🐱16☉ち171◆^ち453c.41ク40c1う2ちエ1c☉0c26せ36リお13⧗5c04/c.4モ◆0ク4/cむお03う6☉.0cエちム1c/6せ56.お42🐱3⧗1c24◜ち.4モ◆て🐱0ク4ちむおス`て2cす3ちモすクcむる76.おク41🐱3⧗/c1425エおてモ🐱◜エむおるすほ^こ1c☉✽むち0ク6.05cミ.れク4おむ⧗て044ク3モおて◆0ク4むおせ🐱ほ4⧗0c☉/6トミソ^c.00ク4◆む.お`エ5ク3モ3う`せク1_◜トほお^ち207c17/bリ03⧗て.46うbこ4c⧗cモ🐱_モ/_ラせcちるc☉/60c00`cてす7み.4モるむ⧗てせク|`お62🐱ト6ち⧗cモリほ2ふ✽2c015c01ち17.4モせ⧗/cラ3お5エミをちすクれ12^/|6b✽500|`6✽/c☉✽1cリミリ3cリミリむお.お1ト⧗/c/^11ソ◜みち/6を✽/c.お13イおb|7^ふ1c213c21むお|7^✽2c☉/cエみせ✽☉/bムちみ1c☉1ほ^こリ.0ほ`み|7bソエせ⧗3c☉/c2クb1cみ◜/c☉2|72ふy_52✽/c☉/61い1🐱7む◆モ.4モす◆^4c☉.4/b151b0クc☉3ほ6◆いc6こは/cむ🐱0ク◆🐱◆^1cモ04b54c⧗ウ44て16は16☉0c⧗5c◜1c07⧗0c/…^ふ1c☉367c36☉1c⧗5c◜0cム✽07/…`ち2c☉c616☉2…^☉07エ◆.…^ち4c☉0c`6☉4イ2て1エ◆む…`せb/6みち66☉7c⧗6cモ1c☉リ.4✽◆むモ5うお_3cむみ.4モ.4ちむ56☉ちム✽3c⧗6c3クa16ふう4み1cエむみ.4す4ちむせ3う^ふ7c2クa✽せ✽ふ6う`こちモエ/cむをみ/6をむ/6せ🐱/6☉/ほお7^c251b7う^み41c✽ヘソを26るうれ.4^す^う2て3c✽☉をソち☉36☉0う🐱_/^モ3うるせ70…`せはa…4こ`c☉16☉`😐^せac☉/6☉a😐^せはは⧗は3c4ク😐6ラ…`◆c^c^","$/6☉す^す1をこす`😐🐱_a🐱…🐱abす`すcす1をす◆7🐱せリを.お◆`|み☉1😐`⧗ヘるて✽むるリをるを.お2リ0|ては|ては|て764るみすお◆b🐱ウc6☉^す`す4y1ヘ☉ロおをc.|.お^4🐱◆ロおて☉ふ🐱ムふす4☉こす6ムす2ムすお7モ◆☉モすb✽むす`✽むす^✽リ🐱/6リ◆✽るカ4⧗おるす`1🐱_☉すa⧗モ🐱/^むす6⧗う2ソcみ🐱◆🐱3😐2てcちを🐱0…^みcちむ😐4251🐱b.お4すb.お2すクお4すクお2す7.お4す^|✽こ2.う600ほる6`う6こほ🐱`ほ6/6う6◆`|6る5|`.ミ◆1|6🐱^0い.4✽_☉.4むこ☉.お🐱c✽.4むち✽😐る3うる2…6◆う.お…🐱_ム.4むム.お🐱a✽.4むふ✽😐る2…`せ…2◆…`/`😐`☉|c^☉6るてこ1ロ☉.4こ1ロむ⧗こ😐bム😐2⧗…6ヘイを_ウ^4ふいb40`ウ^43.😐ロ…ロウ^44.|`🐱aい^`☉ク7.4むモ☉.お🐱_✽.4むこウ44☉😐🐱bうる2…6◆う.お….0`|6リcウ^b0れbを.|.4ラモみ.4す`|✽こ2🐱/b.4うる3◆c.4…🐱bう`◆ほ2れうる5イ`ヘう6ふ3ち.4す1…6⧗|b.おスれ4カれ6う^/^う002…`ヘ|a2み|み✽るち😐b☉|✽て|bお63ちをy24^7`✽む✽こ😐🐱a4こ/|_2✽3|aお_い5おcウ52☉ク😐🐱^|✽ヘい3🐱aい1`◆/ウ_6み^|✽こウ5`12ウ/^ふカ`◜ウ6🐱cリい^4ヘ✽☉をこい1b✽😐🐱_い0^✽😐ロう.お…る.ほ.お|6モaいc^☉1いcれ0y176ミい6402y1_402y1c4/`y162れy172/61ちy43お_1ちをウを✽ウbリ4y2ミヘ|b`ヘウa`◆ウb2/^y33^おy25604y3400by42れ6y34`0`y3441^ス4☉いa424y1`2b^y3_b/_y`cれ.|.0は|.0は|.0341🐱`⧗ちむて☉ちる☉すbる.お🐱bるて✽ふ🐱/6ふす4✽ふす2✽ふす1✽こす4✽こす◆6こ😐6✽◆✽☉すお6☉|み☉2|み☉ク🐱◆6モ|み✽/|て✽3すお6む|み☉4|み⧗◆✽リす2✽リ◆|.4エむす6るお☉2🐱2み✽むこみ✽むすc✽むモち✽むい/6み◆.02🐱2る✽る⧗る.4るすお2y17^◆3🐱12🐱`✽⧗るリ☉⧗る⧗☉てせ/^る✽⧗.4う6みa🐱12ロふ✽す1ふ.4🐱/`をイbみ4ロ2ロふ⧗す`ふ⧗すcふ⧗す2み✽うおbおむ2.","gp:0|cam_y:64","ar:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hl:n|aM:f|q37:n","aM:f|q16:0","$ワ⌂キマオq~⌂39.😐6ソシつゃ0|む✽2ン2😐1こ{ppmoチうク6.","$シりハのの♥し♥なヒmox5マオqね","$シりゃとさノりさハ}ゅ`qcfiiな","$z+/とさノり|み☉😐`み3😐`ふ3}ゅ`qcfiiなと█4…1こシハ⌂0}iメb…6トz5マpbq♪","$z0⌂11⌂マオ♪ゃ⌂12😐4ふシり}`サヲ^~","$ワ⌂キマオq~⌂おノ6ン⌂.とり😐◆^{ppmoチうク6.","$zc8!rkilュと⌂0りさ⌂/マoメqし","$zt8!ゅsヲpb█+ソとさ█+6り|ち☉5マoメqし","$シりノハさ♥しさ⌂.マoメqし","$シ█34りハ♥し♥な😐🐱7{ppmoチ","$z2と⌂01とン}iメbな","!x:$1|y:$2|aF:$3|aH:$4","deploy_s","!x:8|y:$1|w:176|h:8","$ワ█74の2の6とりハ♥しヒpmoチ","$zせ0⌂ソとりハ♥し😐🐱7{ppmoチ","$z0とさノり|み☉6マpbq♪","$ワ⌂キマオq~⌂39.😐6ト74█+エとさ█+6り|ち☉2のヒmoなうb✽.","$#uニ6xv83░t●zeけxャ●xkbuq8%/","`",".","$z/と█43}-~ホメ~","$シの}-~わio▒","$ワ,🐱/との}-~の}Z~♥|み☉😐6み{えヒnoq▒ホ^u~","$░たvョeさゆvま}▥p▒","$░たvゆvまゆeま}▥p▒","$░た^Jん~ョeiキんなョuゆuゆtさタ~…3◆▥…🐱70きuヤ~ん~/や^E⌂};;うc☉4~4/とナ~つ,/カお7z/う`こ.⌂まほ4ソ0ほ4◜"}
cb={}
da={["empty"]=function()return{}end,["[]"]=function(a,b)return a[b] end,["+"]=function(a,b)return a+b end,[".."]=function(a,b)return a..b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z1(aj)
local ae=aJ(aj)
for s in all(ae)do
if s[1]==6 then
s[1]=0 s[2]=z7(cZ[s[2]])
elseif s[1]==4 then s[2]=da[s[2]] or _ENV[s[2]]
end
end
return ae
end
function z2(aj,ak)
ak[0]=_ENV
local st,n,i=aj.st or{},0,1 aj.st=st
while i<=#aj do
local s=aj[i] local op,a,b=s[1],s[2],s[3]
if op==0 then n+=1 st[n]=a
elseif op==1 then
local v=type(a)=="string" and _ENV or ak
n+=1 st[n]=v[a]
elseif op==2 or op==3 then
local al=ak[a] or _ENV[a]
if not al then al=_ENV for aV in all(split(a,".",false))do al=al[aV] end end
n+=1 st[n]=al[op==2 and b or ak[b] or _ENV[b]]
elseif op==4 then
local bj=n-b+1
local ar=a(unpack(st,bj,n))n=bj st[n]=ar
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
local db={...}
if sub(aW,1,1)=="!" then aW=sub(aW,2)end
for aU in all(z3("$シへ~ミ⌂キヒmifq♪",aW))do
local cc=z3("$シへ~12⌂キヒmifq♪",aU)local v=cc[2] local cd=sub(v,1,1)
if cd=="$" then v=db[tonum(sub(v,2))]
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
dc="00~00110022008058040500409a060f0070d060a70903003110f0cff0~150ba1~1c0e012215117818~5~16220e521~411d912~1314719f9~323~1f~2183192b0b~c11961a~1a4af14~5ad0243a3f6~c~5fa225~3282a3582e1~426429aaff253566a~51c546274757f7~9394de292c347284f44476c2ca1e38464f689798a3a5d1d~~85558a6b1d3f~23272f6c6faaade~f5333e47597396a83957666e8595bfc3daf9fa2e49888f99d4f31b3643484c63647778f6fd2d375e7a869ca4a7acb2b6bac6cfd23c697b838c9db3c8e2eaf7fc~7~c454d5c5d6d7987899bb7c5d5d9dcdfe3f865677c7e8a9ea9b5dde4e6e8fe~62b3b4e7d8db9beced6d8fb~9~a8b8ebcc4ccd7e5edef~f4b5babaeb4b8bdc7c9ecee~d"
bk={}for i=1,#bC do bk[ord(bC,i)]=i end
function z6(ac)
local ae,i="",3
while i<=#ac do
local b=bk[ord(ac,i)]-1 i+=1
if z3("$シり}$▒⌂まテ",b,bC)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dc,z3("$シの}(~⌂さ",b),z3("$シの}(~のさ",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|/x1/.|0웃z.^]p9░]`93^_8zy/|1)~0.]g▒x;~84._}えx2🐱.//90▥x.c█..`♥▒x3+~}wx.█0ccˇ●.a94|2}に.b.3か8]f∧zそき8{xz♥~./0/▤ら}c.2▤▒lq█1obkっ}ょ|3y0/4^i|4ア▒5.;くp★^j/▒|5❎よ/0}:x6●▒}ケ/3ぬ180❎けx4█2♥♪}pˇ★/2}j}m06/7fk.5}<あ.81/1.1]o웃た🐱6z.bo█6ろ/^q^a∧た/5コ["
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
local p=bD[i] local dd=#ac-tonum("0x"..sub(p,1,3))+1
local aC=tonum("0x"..sub(p,4,5))local bE=sub(ac,dd)
while aC>0 do ac..=sub(bE,1,min(aC,#bE))aC-=#bE end
ac..=sub(p,6)
end
return ac
end
de=split("59,60,61,19,20,62,22,63")
function z8(id)
sfx(ad==3 and de[id-15] or id,3)
end
function z9(as,an,df,bl)
local dg=bl and aK or aL
for b in all(an)do if b!=df and dg(as,b)then return true end end
end
function ff(as,bF,bl)
local aa=as.aa local az=z3("$1き0ゆャハ}(~さ",as,aa,bF)
if z3("$シ∧░efヤ~ろ3ハん♪9…◆aケ",az,as,bl)then az=as.hi z0("$pニきャユ⌂ま",as)end
if z3("$シ∧░ilタ~ろ3ハん♪9…◆aケ",az,as,bl)then az=as.lo as.at=1 end
as[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aU in all(split(ac,";",false))do add(ae,ce and ce(aU)or split(aU,"|"))end
return ae
end
fg=aJ("$61♪░0{6⌂せ~{6⌂ム~{6そ{せ/~{6ノ5▒ミチ█33▒ミチ█41▒ミチ█5シミチ925ら1░10957ら1░10█57♪░1091░57♪░10⌂05き/と05き/∧ソ5き/91▒05き/925♪░/6▒0へ3♪░/6▒0へ{57~3~3つし5し5")
function fh(id,x,y,bm,aD)
return z0("$f★jっfcp[ゅュvキ82ヌ~つubすンム0わW♪ˇう^せ8.う`✽め2ひネヨxcd▒ひし●しろ1♥ネゃ}XY~❎ユu3c32つub.マlhb~ヌう🐱7/}XY~♥ネの|ち⧗2♥ネノ😐1⧗0ハ♥なス1ふ…◆7{w1チス^ちスク7",id,x,y,bm,aD)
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
function fj(dh,x,y,flip)
return z0("$p●なヨxcf▒ひネ●な⌂🐱タ~ん▒のッ⌂ヌし♥なりハ♥ネ♥しナネ",dh,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
bd=z4("af:50|bo:25|jump:0")
z0("$p웃_axn01あエの}(~ˇ웃_axgrjmあ0つ,14}(~9う3✽つ,む})う7✽ヒnoq▒")
fk=aE("mass:1|ar:1|w:6|h:9;mass:2|ar:2|w:7|h:11;mass:4|ar:3|w:8|h:13")
function fl(aV,cf)
local bG=false
if aV==9 then
while stat(30)do
local ch=stat(31)bG=bG or ch=="f" or ch=="F"
end
end
local cg=stat(28,aV)
local ah=z3("$シッりん~91♪しキ",cg,bG,_ENV,cf)
_ENV[cf]=cg return ah
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bH()
return z0("$f★サへな}#くん♪9😐6☉4😐6⧗z1ョd`つヤ~ヨル8め1フ^C★^C⌂.まも😐2⧗.タ~●4😐4✽a⌂テ86セclねめト…2て3…2✽せセdF…3ラ0…3☉2ヌx5}dd▒めト😐お7ek▒め/6ˇレd`あ1.❎あれぬ6▒")
end
function fm(an)
for h in all(an)do
if z3("$/x▥と}ag▒}^I~",h)then
bH()
z0("$pレvニきv⌂6.ヤ~ろ5やュゃテん♪と♥xbS😐4⧗z59ほ4✽ほ2⧗/♪や^E😐5ラ/xvョeまろ3😐7☉/xeッンさˇレsvレvゆvタイ6☉ワ∧_axgrjmイ7こ/😐4⧗",h)z3("$/x▥へ~13ぬ3~")
return true
end
end
end
fn={"was destroyed.","was chopped up.","was shredded to bits."}
di=aE("x:16|y:26|at:1;x:176|y:36|at:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dj(h)
return z0("$oけチゆu⌂さゆvッ⌂ラゆtのまゆe…お76ぬ{3",h)
end
function dk(b)
return z0("$p●♪★_kひしあ/も●しハ}$▒タく87ひ~ヨ♪しもニきu∧░uヤくんx59😐7✽/xtさ∧░u∧0😐お7{:く85ル●~め5ひし●し⌂さめ0",b)
end
function fo()
return z0("$f★サへx7テヨル8め1フsお★ckゃ}oka▒わio▒⌂さ}XY~フサけx7ˇレ^Jあ/キフafオld8.うお6F8.も★ュノ}#く●/ヌ▒.ナ▒めせ")
end
function _init()
return z0("$コork8.❎ユu3c0a⌂マlhb~セcmねもあ4ヒqャ▒へ▒/テ87❎●ねへ▒0ぬ3~フsせ8.キフdBあ◆.セcsねめ03カる11カロソセdC…`/^2テろ29😐c◆3ほ_✽れセ`@|aれ3…ク^.フbiけ▒4ぬ{/❎ユu1◆.9|☉ふソ🐱}ゅilュ♪ヌ▒5ナ▒セ`?ねめ0|`れ76ス`☉3セd_ねほ6ちgニ3")
end
function fp()
return z0("$f★_J82❎ユつつu1す}ゅilュ♪ˇ…7✽.め2も★サへx7}#く85フork8.め5❎●ねへ▒7ぬ3~フ▥あ6.█70}ai~…`☉お…`みsヘユイ`✽b`v`iヲけ~/ぬ{/う_⧗0う_✽`よarう4☉dRけ~1ョuの4さョv⌂6まぬ{1イ2⧗2|6c◆8イ4✽s08.…6⧗3…6◆/あ/キフc[_bclゅあミ█7ヒqャ~❎あ/}`A▒も웃ork,`kxメqolニ3フqrqlofオ8.め03…^てabifsヲvニ7|63て|61ちsソ😐2こgニ7セcQねセcVねヌ~4ナ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fq(n)
return z0("$oツつ,3タ~ん▒⌂ろ59…ロ6…🐱c0ッゃ",n)
end
function dl(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fr:0|gc:0",x,y)
end
function dm(dn)
local at=0
if z3("$zミノヒqャ~")then at-=1 end
if z3("$zミ█5ヒqャ~")then at+=1 end
z0("$pレsu|✽✽つつ,6まとゃ,0}(~9…6✽{に…^☉jfa♪さ",at)
if z3("$z22へ▒45わi~ん▒ョ^J")then
z0("$pレsvユとま∧_axgrjm}(~",dn)z3("$/x▥へ~14ぬ3~")z8(17)
end
z0("$pレcoユョco⌂まホ^u~")
end
function dp(bI,dq)
z0("$pレqゅュ|ここョuさとま█4}&~",bI)
if not ab.aM then z0("$pレnエ|☉☉⌂さ")end
if z3("$░た^Jん~とキ",dq)then ab.fr=5 end
end
function fs(bJ,p)
return z0("$p●♪ヨxch▒ひしあ0つ,76}(~∧1xj^pp}-~ヒnoq▒ひなけ~5∧░u∧1xtの…^☉に∧░v∧1xe😐`ラ1xt∧1xe∧░ャ♥しス6こ^oぬ{5❎★^r♥な}ュa~も웃░qbjmlo^ovキ85セbvねめ5ル●な",bJ,p)
end
function ci(b)
b.dr=b.x+b.w/2 b.ds=b.y+b.h/2
for i=1,6 do
add(cj,{x=b.dr,y=b.ds,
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
return z0("$`け~6ゆuゆvゆtゆeりナネ",b,c)
end
function fv()
return z0("$f★サへな}#くヨル8め1ˇヨxork,alkbxュ8.キも웃ork,`kxdfcqp😐7✽●/フサけ~7フdfcq[^dbユ😐1✽@あ/❎あ2ぬ6▒ル8かほ1ち1うロsラあ1.")
end
function fw()
return z0("$f웃ork,`kx^``fabkq82フサけ♪/ル8め2❎●ねへ♪0ぬ3~ˇレsuユヌ♪1ナ▒")
end
function fx()
return z0("$コ_R★_R⌂さもレn1585❎★▥つ,14⌂}`h♪セarね❎★_kわj▒ル8め5ひ▒웃ゅ`v`iヲxu9|ふこtの}-~さ∧▥😐クcにひ~レuˇレuレuつ9.…_✽とョuまのホfa♪さほ◆6sほお7/カ7こ░たqゅュ|ここョsuさ█4}&う🐱^vレvョsvい0^⧗|acみ|6🐱bv|✽✽…c✽い5`ふvョeス2☉◆6ヤく●6ス^⧗z◆6…`⧗にい_◆^4♪2ぬ3~め/6い_🐱^f|c`⧗/ま}▥p▒⌂タ~▤xい2b☉^Jニ0セctねめ00")
end
function ck(b,ay,dt)
b.x+=b.vx*dt
cl(b,ay,dt)
end
function cl(b,ay,dt)
b.y+=b.vy*dt+ay*dt*dt/2
b.vy+=ay*dt
end
function du()
return z0("$コdmユョuョtの}-~さ█42ま⌂70⌂ミまホfa♪フ`サ[v★サへ♪3テんな9カ`☉v█クほ1こk~ッつ")
end
function fy()
return z0("$sレ^J]sレu]m●~]mツ❎あ/}aj▒ひ♪ユ,14ひしあ/ノ}-~ひなあ/ひネあ2も●な♥ネタく827ひx5レvョeさ❎★▥ハ♥し}`h♪もレuンタ~●3…b⧗4♪4ぬ3~めトう🐱^░たtさ⌂62ヤ~●7ˇレuあ/62…_⧗に😐`✽suユめムイ2✽v⌂4タ~ニ1…^✽vあエう6☉vユョsvホ^u~かう◆_^Jあ/キイb⧗い◆て⌂✽ヤくん♪イ2☉ワヤくヨ2ひチいち✽{ahイ1⧗n15カ4✽ん~♥チ😐おa1♥x5カ`☉:くヨ.|a7ふ✽|76⧗+い^6て4♪2い5^⧗11も●チヨ|bク7n15●チめ11め12|7ク_822ウ5ク6n15ウ6おb◆]m●xい^4こ░7いa◆6u9|ふ✽7いaa☉い_cてホfaウ16てシ.}#く82|7a☉いac☉21め22も★_kわj▒825め27め25ひな●な⌂さめ7❎●~と}am~セarね")
end
function dv()
return z0("$f★ュゃヤく82セepねル8め2も★サへネテろ19😐6☉15😐7/66テ86セdhイ6✽6ひ▒あミ⌂7ヒqャ~ス◆`3イ6⧗シとん~やm[_bclゅキニ0フqrqlofオ8.フdB웃_ax^c❎●ねへ♪7ぬ3~ˇレu웃ゅ`v`iヲxu9|ふこtの}-~さ∧▥😐クc+ほ^⧗vあ◆6ョeま❎★▥へし.ス_⧗1xork,alkbxュ8.|``✽セctねセarx|`^✽|c3✽…_こo8か|c`⧗…◆7シもいちみ05セcGい64✽05い4bて7い`4/6/い`4✽1/|`6✽う🐱cシやcmッやd_わF|^1✽1|7ロdRヨ2セc@ねめ1ウ44ふ1.カc✽24フ_R★_R⌂さセcvいム☉sラ|✽✽⌂}+ウ2`み|^b✽82/ル8め2|7ロsラつタく822フサけし/め22ル8め24イお`2い/6☉3.セcuい37✽3.|aおaウ`6✽832セcC…7☉|c_ふ3}#く835ル8め35い.れ_pレd`ユョd`|ca⧗ホ^uい0^ていみヘ41ル8め41もカ1⧗14}&~█|b3☉45セokaねわn▒91xafxkbuq[mloqわpxウ6^✽😐ク78ウ2b✽…7てにめ45ウ3◆6r⌂ウa2✽}elい_c⧗C∧_ax_lヤウ5◆60やs/う3☉853ウて☉/y12_ふ/ねへし0y1cお`zcy12_☉~6█y261こpレsu8.い^7✽53❎★`gつ,✽わq~もあ7へし1わi~857セc>ねめ57|7ク72ユやsヘい^^ソ")
end
function fz()
return z0("$oレ^Jん♪や▥やゅ`v`iヲ}^H~")
end
function fA()
return z0("$f★qrqlofオろ0やsソキろ1やサへな}#くろ0わwね…aヘCつタくヨル8め1フdB웃_ax^cやdBう1✽{えホメ~フ^Cユフsヘあ1.❎あエぬ6▒も8ほ6☉_ax^cヤく●.セcsねめ◆")
end
function fB()
return z0("$`★ゅ`v`iヲ⌂キ}aQ~ひ▒★sヘつヤ~ヌし2そうa☉xu|ふてvとん▒█5ッ⌂/ナしもツけヌし3ほ7/_|ふふz6さや_Rゃ}&~さイb✽gけも★qrqlofオ|a7☉3き/わwねん♪やサへなテ●1も★sソ…3てCいリ⧗●.ヌし4|_aムtの}-|7c☉z10ま|a6み{w1♪め◆ひ~けし5やdB},,~へし6|て✽░_ax^c😐_こ7},,~ヌな.♥カ2み|77/c/~}$▒の}(x|^6/^2めラ")
end
function fC()
return z0("$pツ★s01ん♪つ⌂.まろ1ョt😐6✽えひ~あソョuとさ⌂70⌂0まホfa♪も★サへ♪3テん♪やs.⌂3.ヤ😐^ラ0クタ~83ひ~★dm█42さめ3ひ♪レv⌂3まや_Rの3}-~ヒメ▒ゃ}(~さ|^6せ#く87ひ♪あ04ハ⌂リ|a`☉g87ˇ웃dRxu웃dRxuり∧dRxuまつ,エカ`ふp웃dRxv웃dRxvハ∧dRxvう2て0う2て")
end
function dw()z0("$◝★_Rノ}&~のタ~ん▒⌂5ッ⌂6∧dRxuやdmまわio▒█7ま∧dRxvや`サ[v…7せ4😐お^e♪")end
function dz(bK)
if (not dA) z0("$◝け~ムつu`すのを6わW♪")dA=true
z0("$◝ユu3c32つu`.マlhb~")z3("$4~15とつテ▤x😐◆63ら3と█42…るリ0▤ね😐a⧗w1~",bK)z0("$◝ユu3c32つマlhb~")
end
function cm(dB,bL,c,bK)
return z0("$`けな/ハとナ♪も●し82❎●し}aw▒め2ひなあ67ひx5●~へな0⌂キヒmifq♪ひチあ/も●チ♥x5}$▒タく●1ひネヨx5チヌな1♥ネ♥な|6c✽p●な●な█5さひチ●チ⌂さめ5",dB,bL,c,bK)
end
function fD(ao)
return z0("$`ツ⌂}XY~との|ちみ1|ちみ2|ち✽{`jしヌな2ナ▒",ao)
end
function fE(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fF()
z0("$コs.★s.⌂さフ_R★_R😐^⧗")
local t=v0
if (t==270) z0("$コs/あ40やdmさフs0あ◆.や`サ[vさ")
if (t==450) z0("$コs1レuンさやdmまフs2レvや`サ[vまの3…_み3イお6ほ6ヘ4ほ6◜")
if t==180 then z3("$z5⌂お.█5ホrpf`♪")end
if (t==90) dC(18)
z0("$◝●xcJつわq~]😐6こKつ,ソわq~")
if t<270 then
z0("$pレuレuつのま∧ゅ`v`iヲxu|ふてtの}-~さ∧▥😐クc+😐ク6uまのホfa♪さ")
elseif t<450 then
z0("$◝●x▥つつ,る6ま⌂}`h♪")
z0("$pレ^Jあ/キˇレnエ|☉☉⌂さ")
end
if z3("$シのクヤくん♪とノ3.タ~",t)then
for b in all(au)do
z0("$◝ツつつ,る0ま⌂}`h♪",b)
if z3("$0きvつ⌂4まタ~",b)then del(au,b)end
end
end
du()
z0("$コcュbユとノおま█4}-~わio▒█3ホfa♪",t)
if (t>=555) z5(_ENV,"au:e|cj:e|fN:e|fM:e|dialog:n|aF:0") run.cn.accident=true am="title"
end
function dD(x,y,r)
z3("$4な3とりハハの}-~ナな",x,y,r)
end
function fG()
return z0("$pツ★s.もツ█7.タ~け😐1☉4}&~ゃタ~83ヌな4やaLやs02ナ♪め3めトヌな5…4◜p●~★aLひ♪8…7せえ⌂まも●~ハタく●1ヌな6りナ~ひ~●~ゃ0さめ7セmオqね❎あ◜9|c1こにの.わI♪")
end
function dE()
return z0("$fレcoつヤ~ヨルけな7め1もレ^Jけルレsu}▥p▒つ,/ヤ~ん▒へネ.ッへネ/め4ほ2✽nエゃタく87ルけネ0め7…1✽svつつ,3まタ~●0ルけネ1めソ…cみ,3ヤ~●3ルけネ2か|て☉3")
end
function dF()
if z3("$░zュ⌂ヤ~ん♪ョd`つ😐6こ3や_Rノ}&~のヤく")then return end
local co=dE()
if z3("$░たsu}▥p▒つ,/ヤ~")then z0("$コs01レsuつタ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqゅュわio▒")%3*2
if z3("$░zサへ♪3テん♪やs.のクヤく")then
dG(ab)
return
end
z3("$ワ⌂キマオq~⌂39.😐6せ")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~16とョuわio|ち✽v|ち☉/~やュ⌂ヤ~ん♪や^Eつタ~ナネ",id,flip)
end
function cp(h)
return z0("$`けネ5ゆuゆvッ⌂ラゆt😐6◜e😐お76さ⌂まナなひ~ニきuひ♪8カ7⧗tう3◆も●~ハタく85❎ニきtの2テん▒つ|6🐱72や_R⌂6}-~ゆu█74}-~カbふ&~ノ}(~わio▒…おaえり|c_ラzソ6い1◆_|`6✽/~|ca☉jメ~ゆeわeいこ☉/~⌂ミさめ1",h)
end
function fH()
return z0("$`ユ⌂22わO~ひ~★_kひ♪あ/も●♪り}$▒タく86ひ▒ヨ~♪❎ツ}`m▒ひ♪●♪⌂さめ1❎あ/やcュbつヤ~ん▒つッ⌂マオ~セc?ねひしあ/ひなあ0も●し♥な|74✽/6ひネヨxafしひx5★_R⌂まゃ4}&~ヌネ6♥しゃやkbuq[mloqまテん♪♥x5█4タ|_^☉4ネ7ッへxク∧4xu♥し⌂うcて/⌂1|b4☉0ま∧4xv♥し9.カc⧗{w1なひし8ほ`⧗えめソ")
end
function dH()
local aC=bd.bo/5 local aN=4+aC*9
rect(3,2,aN,10,7)rectfill(aN+1,4,aN+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fI(dI,dJ)
if z3("$z7へし1わi~んしと⌂キ}#く",dJ)then dI()end
end
function dK()
return z0("$`けx5/やsお█42|ふ☉{$▒の}(~まナ♪")
end
function dL()
return z0("$f★ュゃヤく82セeqねル8め2も★サへネテろ19😐6☉15😐7/66テ86セdiイ6✽6ヌx50ナ▒カ4て7う2✽ラセaHう3✽ラ…6て1/…7☉6セ`サヲ^ね❎あ333わU▒ル8め/6う`ふ3|_お^/♪やs.ノ3.いこ✽01イ4◆░zs.イクa01ひ▒イ_017イ^✽😐7◆せ3タ~んなや_Rゃ}&~⌂まッつ|`aトニ5セcSねめ05❎★dmわio▒とさや`サ[v😐`☉|b`☉0セcEねヌx51い^4✽p●♪★^rひしあ/も●しハ}$▒タく820ひ~ヨ♪しひな★cfへx52∧░^o},,~}XY~]s웃░t]s웃░e]m●x5]m●ネ❎●な⌂4い/^☉6}(~9😐7こ-~|a2☉…◆`4♥x5∧░u…🐱7░░い.お^░░t∧░eヒpmoチひし●し9.い1a✽め10セmオqねひx7★`gひ▒.い/^☉◆♥x7い/_み3.ひチヨx7▒.ヌx53へx54つ⌂0∧6x^>まゃ|a_せ1ホfa♪い21✽░6xu∧6xvぬい54✽◆ツ.|`🐱a23ウ21エ31セcDねか|み✽aCウこ✽5ウこ✽`よatねセaEウ7おbほb☉40も★qrqlofオけ/セcHねめ4/め4y17_み.y22a◜2y1c🐱743セcBねうcソス`⧗6セcTねめ46")
end
function fJ()
return z0("$fあ7へx56わi~●1フsエ|✽✽⌂さひ▒★qrqlofオへx57テん▒█4ッゃもほク7シヤ~●0もほ4◆6.テ85|61☉08.キめ5ˇヨxork,`kう^☉…お_pイ1ふ8.ほク66あミ█7ヒqャ~カお7.😐`✽22😐a⧗g●0めラ")
end
function fK()
return z0("$pツ★sエやqrqlofオへチ.テん▒█4ッつさ❎ヨxcL▒わA▒もツノテ83ヌチ/ナ▒め/…4⧗3…4✽6ヌチ0…4ト6…4✽せヌチ1…ク`")
end
function dC(y,dM)
z5(_ENV,"fM:e|fN:e")
for i=1,12 do
z0("$◝●xcJへチ2やaLやs02}oka▒さとン😐4ちワ,3😐2☉ワ,03まつつ,/う2てにン█5ほ^ち{w{4}ュa~",y)
end
z0("$◝ツろ5やュゃヤくん▒█36ッ█4.ゃヒcu~",dM)
for i=1,32 do
z0("$◝●xcKへ~おやaLやs02}oka▒さと█3😐4☉z0,3まの😐6☉/~ゃ}&~つテん▒⌂.▤ねほb☉w{4}ュa~",y,i)
end
end
function fL(y,t,dN)
for p in all(fM)do
z0("$◝ニきuゆvゆo⌂4.ゆ^>まつ,リ3}(~さ…◆6z4.ヤ~ん▒█3ッ⌂}`fo`cfiiし",p)
end
if t<40 then
local r=z3("$z/ノ0とつ,6}(~まホ^u~",t)
for x=dO+8,dO+v24-8,dN do
dD(x,y,r)
end
end
for p in all(fN)do
z3("$4~17ゆuゆvゆ`ナし",p)
end
end
fO=aJ("$Ao,ObaxEbv,チx749Ao,ObaxT>II+B#チx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!メ qeャ!peゅaaヲ=チx749Ao,ObaxRpbチx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_ャqヲfbp,チx749Ao,ObaxJlsb*!jlsb#チx749Ao,ObaxDっ!qebj!オi*!ere=チx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odメd!pqャflk,チx749Ao,ObaxMゅpp!C!ql!abifsヲ ャ!qeb!pqャflk,チx74")
function fP(bL,x,y,c)
if (not dP) z0("$◝けチ3つu34🐱つu6🐱わW♪")dP=true
print("\014"..bL.."\015",x,y,c)
end
function fQ(x,y)z0("$◝あムと⌂0まり█|み✽{ce♪",x,y)end
function fR(ao,aD)
return z0("$`けチ4との2}(~りン}-~}`bfi▒ナ♪も★`サ[vつタ~87ひ♪ユノ10まひしユ⌂22まも●♪♥しタく86ヌチ5ハナ~ひ♪●♪う_☉えめ2め7セmオqね",ao,aD)
end
function dQ(b,dR)
if (b.dS) return
z3("$ワ⌂キマオq~")
if b.w==4 then
for x=0,3 do z3("$4チ7と∧░u∧░cifmん♪ゃとまッとさ∧░v∧░eナな",x,b)end
z3("$4x7.ゆuゆvナ♪",b)
else
z3("$4x7/ゆuゆvゆtゆeナな",b)
end
palt()
if dR then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~2.と∧░v∧░v█7さや_Rの}&~さナし",x,b)
end
end
end
function dT(p,dU)
z3("$4x70ゆuゆvりナし",p,dU)
end
fS={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fT()
dV=aJ("$ワ♥ね∧.91ね⌂}/の}0ゃハ∧191♪ノ∧2█391な█4}4へ▒95ね96ね97ね♥ワへ~へ♪へし95♪96♪97♪へなへネへx595ネ96ネ97ネ♥z4♥░.♥4▒♥░/♥4~♥░0♥4♪♥░1♥4し♥░2♥4な♥1な♥3な♥{4♥6ね♥7ねそワそ/ねそ░.♥6▒♥6~♥6♪♥7♪そz1そ/♪♥6し♥6な♥6ネ♥7ネそz4そ/ネそ░4そ{.そ3ねそ4▒そ5ねそ{/そ6▒そ{0そ6~そ{1そ3♪そ4しそ5♪そ{2そ4なそ{3そ5なそ{4そ6ネ91/ね91░.911ね91{.91z/91z091/♪91░1911♪91{291{391z491/ネ91░4911ネ914▒915ね916ね917ね92ワ914~914♪914し915♪916♪917♪914な914ネ914x5915ネ916ネ917ネ92z4921ね921▒921~921♪921な921ネ")
end
function fU(cx,cy,aX,aO,c,dW)
local ca,sa=cos(aO),sin(aO)
for p in all(dV)do
if (p[1]<43 or dW) local dx,dy=(p[1]-20)*aX,(p[2]-3)*aX local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aX-1),y+max(0,aX-1),c)
end
end
function fV()
return z0("$pツ★cュbもツつタく82ル8め2ヌx71とのヤく▤xうロ3ら/⌂…1003とゃ…1002カ700…1/_2と█3…1/^7…1004ナチ")
end
function dX(t)
return z0("$p●~ユとのクまホ^u~も●~█4.タ~82ルユ,39😐7こ-~}(~め2う2☉ソう3✽5う3✽か|て⧗9|.4✽/9う🐱`+イ5◆jメイc✽さ",t)
end
function fW()
return z0("$pツ★s.もツのクタ~86ひ~ツ█7.}-~わio▒⌂さ❎●~わB▒も●~ゃテ85❎あ40⌂🐱つ,5つン9.キわRネめ5めヘひ♪|72ふにひしあ/ハゃ|74⧗jメ~ひな★s/ろ1ョuンさ⌂♥しま}(~…3ソ/し}(~さひネ★s0イ7てvの3}+イ^/`…4ふイ_ヘ5●♪⌂.タ~ん▒ンろ5ハの😐c◆7ッ⌂.❎●なやdmカ`☉4や`サ[v|^4☉.,5つ,1|6`◆と}aU▒♥x5い^る/")
end
function dY(t)
local dt=z3("$ワとノ3.まホ^u~",t)
local dZ=z3("$z/との.}-~ホメ~",dt)
local bp=z3("$z/つとの.まノ3}-~ホ^u~ホメ~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*dZ,bp
end
function fX(t)
if (t>=515) z0("$◝ユu4すと█323ヤくん▒つu^すッつu6すつuお🐱ホbj`mv♪",t) return
cls(0)
local dt=z3("$ワとノ3.まホ^u~",t)
local aO=z3("$z/へ~36とナ~さ",dt)
local aX=z3("$z/へ~36とナ~⌂,43}(~さ",dt)
local cq=z3("$z/と█43}-~ホメ~",dt)
local cy=z3("$░zs2ッノ3⌂とま}(~の4と}(~さ",cq)
local cx=z3("$░zs1ッ█42⌂とま}(~█42と}(~さ",cq)
if dt<65 then
z0("$◝ツりハ♥し⌂.⌂キわRネ",cx,cy,aX,aO)
local rx,ry=dY(t)
z3("$ワ⌂キマオq~⌂39.😐6ヘ.とりののヒmoな…3✽.",rx,ry)
else
z0("$◝ユu4すと█323ヤくん▒つu^すッつu6すつuお🐱ホbj`mv♪",t)
end
end
function fY()
return z0("$`★cP⌂}XY~つu6すつuお🐱わW♪❎ユu^😐_✽…2◆jbj`mv♪]イ3こ0イ3てう^☉お🐱9.キわWし")
end
function fZ(ac,cr,ap,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,ap)end
for i=1,#ac,2 do
if z3("$シんなり█42}&~⌂テ",ga,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$シ⌂4}-~わio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$シへ~37りナ~さ",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$シの}&~ノ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gb()
if (bM) z3("$ワつつu1す}ゅilュ♪")bM=nil
z0("$◝よdaね]|ち✽シへx72ぬ3~",_ENV)p_before=z3("$zミ⌂7ヒqャ~")
z5(_ENV,"aF:0|gE:0|au:e|cj:e|next_port:1|v20:n")
ab=dl(80,lab.aY[1].y-16)ab.gc=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$◝あ0}`A▒]😐1✽シへ~れぬ3~😐7☉{dbね",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zミ█7ヒqャ~")
if v18 then cv()end
end
function gd()
return z0("$コmiャcloj[d^mあミ❎★i▥へx73ぬ3~ˇ웃iた^Vけx74}^B▒😐ク^Wけx75😐5◆afけx76😐5◆b`けx77ぬ2😐ク__cけ▒🐱ぬ{/")
end
function ge()
return z0("$コdmユョuンさ█42ま⌂70⌂ミまホfa♪フ`サ[vほ4⧗vほ4ふ50ま∧iた^Aほ7ヘ")
end
function cw()
if z3("$░zュ█3テん▒と",bN)then return bN end
local ae={}
for b in all(lab.aZ)do add(ae,b)end
for b in all(lab.aY)do add(ae,b)end
z0("$◝ツ∧iた`r}ュa~",ae)
return ae
end
function gf()
for m in all({lab.aY[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pニきuあ42り█42ま⌂や_Rゃ4.}-~ヒメ▒さ}(~の😐b☉cio😐b✽",m,aN)
if br then z0("$pレuレuゆuりまさ",m,aG)end
end
local l=lab.cu local ba=l.y z0("$pニき_^●~ˇニきv웃iたn029|⧗✽3|⧗☉2ま⌂や_Rゃ4.}-~ヒメ▒さ}(~の😐b☉え",l,ba)
if z3("$░た^Jんチ♥x▥へチゆuりゆtゆeぬ{3}^H~",l,ba)then
z0("$pレvレvゆvりまさˇレsvユ",l,ba)
end
end
function gg(be)
return z0("$コサけ♪5フs00ツ|み☉.★ckゃ}oka▒わio▒⌂さ}XY~❎あれぬ6▒",be)
end
function gh()
return z0("$`よ`tね⌂キ}eh~もレsu}▥p▒つ,/ヤ~82フs01…6☉ワタ~め2セdbね❎웃iた_kわj▒")
end
function gi()
return z0("$f★^Eつヤくろ0ョ^Jキろ2や▥∧iた_c}^H~…3✽ヨル8め1も★^Cつテけル8め4フdB웃iた^cやdBや^Cさホメ~フ^Cユ❎あ01ぬ6▒も8う7☉iた^cヤく●0セdgねめソ")
end
ea="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gj()
return z0("$pよork,alkb~8.キフサけ♪6フ_d웃ork,`kx_ofadbん▒ノ3.ッつ❎●ねへ▒るぬ3~フdB웃iた^cカお6Cユヌ▒.0ナ▒もカ7◆●/セed…a☉1…a✽g●/")
end
function gk()
return z0("$pツあミ⌂7ヒqャ~も★サへネテん▒とん~やm[_bclゅキ85セdgね❎あ01ぬ6▒ˇ8う🐱`8.うお6ル8め5…るる▒も★s/6●0セdkねル8め/|^1ふ15テ●4❎★d_わFカロ13う🐱a6うロ13フ_R★_R⌂さ😐^✽dあ23.や_d…🐱^ホメい0a☉😐_☉ケニうc✽d^★ed}`l`ゅャb▒め0う7✽d^ニ7|_ク6^}`lゅprjb▒}^ppヲqいみ☉d^}`lpqャrp▒へx7ス1☉6ス1⧗.ヌ▒リナ▒めミめ07|^bて23.ヤくヨ0ˇ웃ork,`kx_ofadい^3てgヨ0❎★`@い⧗⧗ほ◆^わF~い4b☉pレd`ユョd`⌂まホ^uい42☉i▥[qfjb|ふふい6^ソい^2ムs5ユやs5カ4ラ`よdcねもあ04へ▒をわi~821セbUねか|み✽deねy1.4◆#く825ル8め25い7お6jい04✽ん♪や▥∧iたb`}^H~83y1を✽djい37こ`あおy103✽g83いb7✽_R⌂6}&~ウ3^て34セokaねわn▒91xi▥,afxkbuq[mloqわpxい_2✽😐ク^ほ7⧗ん▒⌂7ッの0ゃヒcい7a⧗うa☉あ19ほcみ{にめ3y156✽^r⌂いソ☉{el|64☉`gつわq~もあ7へし1い67✽4/セdfねめ4/")
end
function gl()
z0("$◝よ`サヲ^ね]😐1⧗mオね")
if am=="lab_dead" then
dK()return
elseif am=="lab_clear" then
eb()
return
end
z3("$4~2/やdmわio▒や`サ[v😐お7{w1♪")z0("$◝あ/∧iた^AわO~")
for h in all(lab.bn)do cp(h)end
z0("$◝あお█53⌂5わe♪]😐b⧗64█76わN~😐7こエ.⌂.😐^◆░iた^Wゃ}XY~█3わr~")
for i,b in ipairs(lab.aY)do z3("$シりゃテ}aN~",b,i)end
for i=4,5 do dQ(lab.aZ[i])end
z0("$◝웃iた`r9.キ}aN~")
if (not gm) local d=lab.ec z3("$4~20ゆuゆvナ♪",d)
local bf=lab.bf
dT(bf,true)
if aK(ab,bf)then z3("$4~21ゆuゆvナ♪",bf)end
if z3("$/x▥∧iたb`}^H~")then z3("$4~22ゆuゆvナ♪",lab.ec)end
z3("$4~23やdBへし6},,~∧iた^c😐🐱^/xuゆvゆeナな",bf)
for cz=1,2 do local ed=lab.di[cz]
z3("$4▒53ゆuり⌂テん▒⌂1ッのまゆvりのうロ{w1し",ed,cz)
end
z3("$ワ⌂キマオq~⌂39.😐6せ")
for b in all(au)do
z3("$4~24ゆ^o⌂まン}(~ゆtゆeゆuゆvナネ",b)
end
palt()
for p in all(cj)do z0("$◝ニきuゆvゆ`マpbq♪",p)end
z0("$◝よaCね]|ち⧗`サヲ^😐1ふaEね")
if v18 then ee()end
end
function eb()
local bO=z3("$░z_d█7.}-~わio▒")
cls(0)
if bO>=2 then
z3("$4▒むや_R█4}&~ゃタ~ん▒つu3^3^ッつu^3^3ナ~")
if z3("$░z_R█7.}&~⌂3タ~")then z3("$zX!!OB@Y█72█32█5マoメqし⌂る█34⌂ン}`fo`cfiiし")end
end
z3("$ワ⌂✽⌂05|.4☉.}ゅ`qcfiiなのの⌂03|.4☉0}ゅ`qな█OBA!MOLQL@LI!-!@>J+モ█4ンンマoメqしと█4⌂😐_ち",z3("$シへ~ミ⌂キヒmifq♪",ea)[bO+1])
if (bO>=4) local x=z3("$ワ⌂6まや_dゃ4.ま⌂,3}-~…^てz20ホfa♪") z3("$ワ⌂キマオq~⌂39.😐6ヘ42█74⌂6⌂0と█40😐1こ{ppmoチうる3zせ.とまう`◆ス4てppmox7スc✽.",x)
z3("$4~25や_R█3.}&~|こ✽えナ~")
if (bg>=450) z3("$z17⌂ソノ5⌂お█5}ゅ`qな█cノ0⌂ヘ█5マoメqし█@lkqメrb█3…2みcMし")
end
bP=aJ("$T>IIBxDo^sfqv!pbkplo!ヲolo# Teヲb!サ!F=▒ワね9BSBxVlro!pbkplo!fp!cメb, Qeb!_i^pq!p`oサ_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ワね9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cメa,,,▒░z429BSBxEb!fp!`ljメd#!Ifpqbk lk!oュfl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXOュfl!pqャf`Yネしネ29Ao,ObaxQeb!i▥!fp!^!jbpp# Cメa!qeb!do^sfqv pbkplo,!T!ゅsヲpbp do^sfqv!lk`b!clrka,チき749Ao,ObaxQebk!ゅpqlゅ!mltヲ, @liib`q!_ャqヲfbp* ゅqrok!eヲb!rmpfab altk!^ka!mゅpp!C,チ~x749PFDK>IxXOュfl!pqャf`Yネしネ2")
function cv()
v17=0
if bP[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gn()
v17+=1
local ah,ef=z3("0|9;6|43;4|fl|2"),bP[v18][4]==3
if z3("$シん♪やs◜ノ3ヤくろ2とキん▒り",ef,ah)then
v18+=1
if v18>#bP then
run.cn.lab=true
v18=nil v10=z3("$zミノ2ヒqャ~")v9=z3("$zミの4ヒqャ~")
else cv()end
end
end
function ee()
return z0("$pツヨx_Mxs/6❎ツ⌂}XY~との|ちみ1|ちみ2|ち✽z1}#くん♪と█3…ロ{`jしも8う6せ/テ83ヌ▒.4ナ▒め◜うれ20うお66ヌ▒モう0お1うお6◜ひ~あ/ひ♪あ3も●~ハタく●4ひしあ52やs◜█5}(~り⌂1}(~さノ2}&😐◆6ヌ▒✽♥し♥|__☉&~つ};い0c✽/█3ッつナ♪ひ~●い0ク7えめ/|b6/b#くニ.ヌな2い/^⧗お")
end
go=aJ("$Ao,ObaxAサk!fq*!T>IIB# Vlr!tゅ`hba!jv!i▥#チx74▒9Ao,ObaxAolkbp#!?lj_!qeャ p`o^m!eb^m#チx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsヲpb!do^sfqv!ql ゅqrok!cfゅ, Aolkb!altk8 )3!bkヲdv,▒░4{/9BSBxT>IIB#!?ャqヲfbp メ`ljメd#▒░4{09BSBx@e^odb!qeb!_^v!ャ qeb!qlm!ofdeq!ql lmbk!qeb!t^ゅelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeヲ# Eヲ!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltヲ!qeb!ibcq!_^v,▒ワね9Ao,ObaxVlr!a^ゅ!`ljb!_^`h= Tfqelrq!eヲ!ql!dャeヲ p`ャqヲba!_ャqヲfbp* vlr!pq^ka!kl!`e^k`b#チx74▒9Ao,ObaxVlr!aサk!qeメd, Qov!qefp#チx74▒")
function eg(bj,eh)
return z0("$p●~●~ッともヨxork,`k▒87もツりタ~83❎ツ⌂さり}bd~め5フafオld8.フsム●~う4⧗ル8め7…bみ░zdlう1ふ/…おa[i^pq|_🐱cコc[_bclゅあミ█7ヒqャ~",bj,eh)
end
function ei(ah)
return z0("$f★afオld●.もツ86ˇヨxork,`kxsム8.キフsム|✽✽⌂さも😐2☉イ3⧗[i^pqヤ~85ˇカcて.め5め6ルカ◆_g●.",ah)
end
function ej()
return z0("$f★ュゃ}#くろ1やサへな}#くヨル8め1ˇよork,alkb♪8.キフサけ▒☉|ち✽t★^tろ0へ▒◆ぬ2うお7dn웃^txuやdmタ~ろ59😐^☉^txtさ…ク6zソ6さヤ~んネつうク6z37ま…b☉jfa♪ッやdm❎あ◆}bd▒")
end
function ek(ah)
if am=="capture" then
z0("$コdm★dmノまやdn9😐6ふえホfa♪")
if (gp!=gq) return
if aw then
if (v19!=8) eg(7)return
bb={aw}
z0("$p웃^txu웃^txu∧^txtの}-~さˇ웃^txv웃^txv∧^txe…5/6^>あエ.フaLイb✽z02まフs02あ26")
z3("0|-1;4|music|1")
z0("$◝웃^txv⌂さ}a@▒")aw=nil
z0("$◝●x^V♥xee}abi~")ai=nil bs()
else
local f=bb[1]
f.aA-=1 z3("1|fM;0|0;4|ft|2")z0("$◝●xcKつ,ソわq~")
if (f.aA==0) z3("$ワu1◆.9|☉ふソ🐱}ゅilュ♪")z3("$z5⌂3🐱█5ホrpf`♪") bb={z4("x:236|y:56|aA:0|eS:t")} am="choice" cA=false choice=nil
end
elseif am=="choice" then
local a,d=z3("$zミノヒqャ~"),z3("$zミ█5ヒqャ~")
if (not a and not d) cA=true
if cA and a!=d then z0("$コ`elf`bツん▒⌂ッの",a)end
if ah and choice then
if choice==1 then run.gr[3]=true am="normal_end"
else
el=z3("$4~26ョuョvや^Cや^Eぬ{3")
cB()
end
end
end
end
function gs()
return z0("$f★afオld●.ひ▒ヨxafオldxsム❎ツわA▒もツ█3}XY~⌂テけヌ▒せナ▒め7うせ20う◆67ヌ▒ソう◆`g●6も★サへ▒ラうロトヌ▒ヘう◆6`★`elf`bへ▒トへ▒エ}du♪ヌ▒◜へ▒/6ナ~カれ17カお76ヌ▒お|71⧗/6")
end
function cB(gt)
local aP=el z5(aP,"x:228|y:32")
bg=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zミ⌂7ヒqャ~")
aF=aP.aF aH=aP.aH ab.x=aP.x ab.y=aP.y
z0("$◝●x▥へ▒れぬ3~")
aZ[5]=nil aZ[6]=nil
ai=z4("x:5|y:8|w:18|h:20")z0("$◝●x^V♥xee}abi~")
local em=aZ[3] z5(em,"y:184|h:8|w:256")z0("$◝●x^W♥x^Wノ}XY~}abi~")
aq={z4("bA:0|next:60"),z4("bA:0|next:90"),z4("bA:0|next:150"),z4("bA:0|next:120")}
aq[5]=z4("bA:0|next:120")
for i=1,5 do aq[i].ax=cE(i)end
bt(aq[1].ax,av[3].bu)
en={bQ[3],bQ[2]}
bb={z4("x:236|y:56|aA:0|eS:t")}
eo=false cF={}bs()z0("$◝よbmね]|ち⧗dA|ちこz6█7}bd~")
z0("$コdmユョu█34ま⌂ミホfa♪わio▒フ`サ[vう6⧗vう6み42う5◆")
end
function gu(i)
return z0("$fツ█3テヨルけ▒00ぬ{/め1]…4✽1テん♪ョuの2タ😐6みv⌂44タ~けル8め4ほ_せ87ルけ▒01ス◆^😐1✽2ぬ{/",i)
end
function ep()
if z3("$░zblキん♪ョu⌂30タく😐^てv⌂46ヤく")then
eo=true
for eq in all(en)do z0("$◝ツ9.キ}_T~]😐a⧗_Nと}abi~",eq)end
bs()
end
local cx,cy=z3("$░たuンさン}-~わio▒"),z3("$░たvンさン}-~わio▒")
for y=z3("$ワとゃまホ^u~",cy),z3("$z01とゃさホメ~",cy)do
for x=z3("$ワとゃまホ^u~",cx),z3("$z1/とゃさホメ~",cx)do
if z3("$シりま}▥p▒ハ♥し😐4ち{えノタく",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f★ュゃテ82ヌ▒03ナ▒ル8め2ひ▒★`サ[vン}-~わio▒ひ~あ019…ク`ソ5さう1ソホメ~もツりタくニ/ひ♪★dmカb◜2あ1/9…2☉カ_ミ1♥しカ_✽ムも●♪ゃタ~ろ1ハの5ヤ;😐4こ/の/😐4て5ハ⌂.ほ◆7/…_☉/6…_⧗/チや`Cとゃ0}(~ハさ}XY~キ●5ひなツン}(|`ク7z1イaて|_2✽|66✽●3うa☉3⌂3.ホ^u~めト❎●♪イ4⧗♥な9😐おbzい31✽|6🐱a😐6こz3}ゅ`qcfiiなか|_2✽1●♪⌂さめ7ひ▒ツ😐6ふ4")
end
function er()
return z0("$pよork,alkbし8.キヌ▒04やorkや^Cや^Eぬ{2}dC▒")
end
function cD(n)
return z0("$f★ork}qvmb▒へ▒05}#くヨˇ…お6け▒ミ}bjmqvね|⧗0_w{4め1も웃orkxd?んな9|ち☉シ⌂まスb✽5ˇヨxork,doxork,d?8.キˇほa☉8.め5イb☉alkbイせ/XY~んネ∧orkx`V…2エ{ょ▒…`ふdo…`/a●.|6bて…_ふか😐b✽zi▥|✽✽ッい04⧗ˇ웃_ax_l웃orkx_lˇ웃i▥😐2ち/~ツ█3.}(~91xork,eオc▒ん▒の▤ね|6^☉-~も|7^こケ●5スク6^c●~めれ…ク70…ク6お|6_☉…6てp웃bL😐1✽コ^F8|ba✽^N웃orkx`liib`qんしへ▒07ョuョvぬ{1|_ロフd>あ/いbbふzゅt^oa[`elf`b8.",n)
end
function gv()
return z0("$o★ュ⌂テん▒∧_ax^cろ39…4☉0…4◆i▥…ク6/∧bLx^c")
end
function gw()
return z0("$f★dB}dsねタ~ヨル8め1も★ュ⌂テけセcsねめ/…2ふ0…2✽7セdg…2ラ1…2✽ソセb…3☉`よヲね")
end
function es()
return z0("$pツあ6へ▒1.わi~も★d>キ●.もツ😐◆6ろ0∧orkxd?😐クa/やqrqlofオ😐1こs/6|みこafオldろ5やサへな}#くん♪😐6⧗4}#く83ル8.|67⧗め3フd>8.😐ク7コゅt^oa[`elf`b8.😐4みゅュvほ`ふ`●ねへ▒1/ぬ3~め◆]sあミノヒqャ~😐2⧗5😐2⧗m●♪]m●~も●~い/6こ/~ハい3お^5|6bト|a6こ◜も…れ/ん♪9ほb⧗#くニ|a_ち`elf`b●~ん▒9.い7`☉z0めおもあ7へ▒10わi…`☉ほ6ソ22ひし8いcロˇヨxork,`Vしス7ソ|_6み`elf`b⌂テニ4ほ◆7eオcxュ|c7ふ15も●しう1ふ7ˇ웃orkx_lあ3.…7み0…7✽10…7☉bwイ5/61…b☉3…b☉abmilい6おb15😐b☉`liib`qウ4れ/^Nけ▒07ョuョvぬ{1うb☉d?8.ひな★^N❎★ュ}`Aほbて/なy103こ^Nウ73こ1ウ73✽`よdtねめ22ル|73⧗")
end
function et(x,y,ap)
return z0("$pツツハの}-~まひ~●~😐bト`け▒12と9…2✽ほ^ヘえ…🐱7z1😐6ふ{w1ネも●~の.タ~けヌ▒13ナ▒め4",x,y,ap)
end
function eu()
z3("${`サヲ^ねつ}`ip▒█@ELLPB!VLRO!DFCQゃ2の0█5わMし")
local ev={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z0("$◝★ゅt^oa[`elf`bへ~00と∧orkxd?}XY~}du♪",ev)
z3("$z>-A8!PBIB@Q!!C8!@ELLPBの.⌂リ█5わMし")
end
function gx(ew,bp,aN)
return z0("$p●しあ/ひなあ0も●し♥なタく●.ひネあ◆♥し⌂ま█36}(~さひx5ツ♥しテん▒⌂.ッ█5ヌ▒14♥ネ♥x5ナ♪ひチ8カ4⧗ほ◆_/~ッハ❎●チ♥ネの3さ♥チ}$▒の|77☉に█40♥x5わMしひしカ6こえめ0",ew,bp,aN)
end
function cH(ex,b)
if bd.bo<=aF or not aK(ex,b)then return false end
aF=min(bd.bo,aF+b.ar)del(au,b)sfx(ad==3 and 59 or 16,3)return true
end
function ey()
if (not run.ez) return
local bR=0
for b in all(au)do bR+=b.ar end
while bR>25 do local b=au[1] bR-=b.ar del(au,b)end
end
function eA()
if z3("$░z^Nキろ1や^C∧_ax_lヤく")then return end
local af,cI=nil,32767
for b in all(au)do
local dx,dy=b.x+b.w/2-aQ.x-3,b.y+b.h/2-aQ.y-3
local cJ=z3("$シの}-~の}Z~♥|み☉😐6み{えヒnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aQ.x-3,af.y+af.h/2-aQ.y-3
local d=z3("$4~4.とりナ♪の}(~",dx,dy)local bF=min(1.6,d)
z0("$p웃^Nxu웃^Nxuとり}-~ハ}(~さˇ웃^Nxv웃^Nxv♥し…b/^",dx,d,bF,dy)cH(aQ,af)
end
function eB()
return z0("$f★^Nキヨル8め1ひ▒★dRフdRけ~1∧^Nxuゃさ∧^Nxv😐◆_{w{1ヌ▒15ナ▒セatねヌ▒16😐6✽イb☉シ")
end
function bv()
if (ad==5) return bN
if (ad>=3) return aR
if ad==2 then return cw()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eC()
ey()
local aB=bv()local g=0.012*(ad==1 and 1 or aH)
local bm=ad>=3 and ad!=5 and 256 or 192 local aD=ad>=3 and ad!=5 and 192 or ad>=2 and lab.aD or 128
local cK={}
for h in all(ad>=3 and ad!=5 and bS or ad>=2 and lab.bn or bn)do add(cK,dj(h))end
for b in all(au)do
for cL=1,4 do
for aa in all({"x","y"})do
local aG=b[aa] local ap=aa=="x" and "w" or "h" local cM=aa=="x" and "vx" or "vy"
if aa=="x" then b.x+=b.vx/4 else cl(b,g,0.25)end
for s in all(aB)do
if aL(b,s)then
if aG+b[ap]<=s[aa] then b[aa]=s[aa]-b[ap] elseif aG>=s[aa]+s[ap] then b[aa]=s[aa]+s[ap]
else b[aa]=aG+b[ap]/2<s[aa]+s[ap]/2 and s[aa]-b[ap] or s[aa]+s[ap] end
local cN=aa=="x" and s.eD or s.eE
b[cM]=2*(cN and s[aa]-cN or 0)-b[cM] break
end
end
end
if (b.x<4 or b.x+b.w>bm-4) b.x=mid(4,b.x,bm-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aD) b.y=mid(0,b.y,aD-b.h)b.vy=-b.vy
local bT=false
for h in all(cK)do if aL(b,h)then bT=true break end end
for eF in all(aS or{})do if aL(b,eF)then bT=true break end end
if (bT) ci(b)del(au,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ah=z3("$z00へ~27わi~")
if aI then
local cP=false
for s in all(bv())do if s==aI then cP=true end end
if z3("$シキッりろ5やサへな}#くん♪😐6⧗4}#く",cP,ah)then aI=nil return end
z0("$pレu웃^Fxuやdvさˇレv웃^Fxvやdwさ")
z0("$◝●x▥へ~01ぬ3~")
elseif z3("$シん▒∧orkxabmilv😐1☉た^J",ah)then
for s in all(bv())do
if z3("$░たuゆuゆtさタ~んな9…3☉▥…🐱70きuヤ~ん▒5ョvョe…ク_vま}▥p▒つ,カ◆^z6う^⧗…a⧗0きeう7/^",s)then
z0("$コ^Fツフdvレuゆuま😐`✽wレvゆvま",s)break
end
end
end
end
function eG()
v10=stat(28,44)
ab.x=aI.x+gy ab.y=aI.y+gz ab.vx=0 ab.vy=0 ab.aM=true
end
function eH()
if (ad==5) eI()return
if es()then return end
if (am=="gift_intro") eJ()return
if z3("$░zュ⌂ヤ~んx5やサへなテろ1😐6⧗4😐6⧗/~♥xafオldキん~やs/6😐4✽")then
cO()
for s in all(bv())do s.eD=s.x s.eE=s.y end
end
dv()
if z3("$░zサへなテろ19😐6☉4テ")then
eA()
if aI then cO()end
end
end
function eK()
if (ad==5) eL()return
if (gA) eu()return
if aI and ad==4 then eM()else dL()end
camera()if run.gB then et(112,10,10+2*sin(bU/90))end
if am=="play" or am=="lab" then
if not aI then eB()end
end
if am=="gift_intro" then eN()end
end
function eJ()
return z0("$コdfcq[^db|ふふ⌂さひ▒あ7へx56わi~も★d@⌂テろ19😐6☉3テ86…b✽イa⧗23ヤく85フd@イおbえ😐^✽|^◆6ワめ5めトもツんx5ス1⧗2}#|6_ちス3⧗1.ス3✽トス40b|bbこ|a4☉ヘヌ▒17ナ▒めヘ|7a✽う🐱74うロれˇ웃ork,`kxdfcqp8.アx😐_☉xd?あ/フサけ♪.フsラあ1.めれ")
end
function eN()
local ao=gC
if z3("$シ⌂テろ1と█3テ",ao)then
z0("$◝け▒2.へ▒2/⌂0}`j♪")
for i=1,5 do local y=z3("$z52やdfcq[^db█5}(~と⌂1}(~さノ2}&😐◆6",i)z3("$4▒✽とりの}&~つテん▒█3ッつナ♪",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[ao-1],12)
z3("$z5█3マオ~█4😐🐱cソ😐◆`")dz(64)z3("$ワマオ▒█C8!Kbuq█74⌂れ█4わMし")
if ao==3 then z0("$◝あせ0⌂✽ン}bq♪")end
if ao==4 then z0("$◝あせ0⌂✽█76⌂やdfcq[^dbゃ.}-~ホメ~}(~まン}bq♪")end
if z3("$シノテんなやdfcq[^db█4}&~ゃタ~",ao)then z3("$4な4やaLやs02ナ♪")end
end
if ao==5 then z0("$◝あせ0⌂.ン}bq♪")end
end
function gD()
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
for s in all(aR)do
if not s.dS then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bS)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,bU%4<2 and 7 or 6)end
end
if ai then sspr(0,96,24,28,ai.x/2,24+ai.y/2,ai.w/2,ai.h/2)end
palt(15,true)
for bh in all({au,aS})do for b in all(bh)do
sspr(bh==aS and 112 or(b.ar-1)*8,bh==aS and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bw())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.at<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aQ then pal(8,10)pal(14,9)sspr(64,96,18,12,aQ.x/2-3,24+aQ.y/2-1.5,9,6)pal(0)end
dH()
if ai then
local y=max(16,24+(ai.y+ai.h)/2)
print(gE.."/"..eO.af,ai.x/2,y,7)
if eP(ai)then print("f: deliver",ai.x/2,y+7,7)end
end
end
function gF(aP)
return z0("$pツツッ}bjmqvねフorkニきorkッやorkも😐6☉{ょ▒けˇよork,alkbし8.😐_✽❎ほa✽へ▒20ぬ3~め4ˇ웃orkxalkb|ここ|7る3orkx`V|☉☉…2ムeオc|ここほ`/^k|☉☉…2ムdo|☉☉…2せf😐_✽?ん♪9|ち☉z2}#く●3ˇヨxork,doxork,d?い/_こカ6☉?8.めトイ4☉alkbノ}XY~んし9|ca☉😐^こ{ょ▒…おado…れ1●6ス◆aしか😐2✽zcfcqe[bkqovけ▒21ゆ^Cッつゆ^E😐◆7/ゆu😐🐱76.ゆvぬ{3セdDね",aP)
end
function gG()
return z0("$`ユつつu1す}ゅilュ♪❎ユu1◆.9|☉ふソ…6みコ_J8.❎●ねへ▒22ぬ3~フ^E웃cfcqe[bkqovx^Eフi▥よbjmqvねˇ웃_ax_l웃orkx_lッの3ˇ웃iた_l…ク6スa✽K8.セdaね…ク7`rけ▒23ぬ{/うc⧗kよdLねうb⧗{`t😐🐱^k…7☉|aお_4|aお^シ웃iた^V⌂}XY|b`⧗_|b`ちu9😐🐱bvろ1ゆv⌂4ま}aiほク^C|b3✽うcち^Cホメ…^☉dB8.|_a☉qroゅqけ▒25|c7てz_lpp[olrqbけ▒26}^G😐b☉`Nけ▒27の🐱∧orkxeオc█3}XY~ん▒のい74☉/}-~ぬ{0ˇ웃`Nxem웃`Nxn4いb4☉pヲ8|^2✽^F|こ⧗N웃orkx`liib`qんしへ▒07ョuョvぬ{1ス^✽|c`✽>あ/ア|``☉ゅt^oa[`elf`bカ_☉s◆あミノ2ヒqャ~いbお^3.いbお`1け▒3/ヒmifq▒ひしあ/も●しハ}$▒タくヨ5ひ~ヨ♪しˇヨら0あミりス1⧗p●し●し⌂さめ1いaロcfcqe[rf[^dbいa^こabmilv[p|`3✽0イおa░zkbuq[mloq8.いて☉prmmiv[`il`hほaこ_lj_😐3せャq^`h😐ク_`よdb|☉✽Uねヌ▒30ナ▒も웃ork,`kxcfcqe[メqolい6c✽827ヌx57}dE▒め27")
end
function gH(bJ)
return z0("$コcfcqe[pqlovツ]😐4てm^db8.😐3ラpツへx57テん▒へ▒31ッへ▒32}^G▒",bJ)
end
function gI(be)
return z0("$f★サへな}#くヨル8め1フサけx7フsおツッへ▒33…ク6F8.フd>あ/キヌ▒34ナ▒",be)
end
function gJ()
return z0("$pツけ▒35∧`Nxu⌂/さ∧`Nxv∧`Nxeさぬ{1❎★^Pと}ュa~ヌ▒36ナ▒")
end
function gK()
local aB=bN local g=0.012*aH
for b in all(aS)do
b.aA-=1 local ag=false
for cL=1,4 do
eQ(b,g,0.25)
if(b.q8 or b.q9)and bx(b,cQ)then
z0("$◝●x^Pと}abi~]😐7⧗/}`f▒",b)z0("$p웃`Nxemユ∧`Nxemのまホ^u~ˇ웃`Nxadあ2")z3("$zれゃヒcu~")
if z3("$░`Nxemつテ")then eR()return end
ag=true break
elseif not b.q8 and bx(ab,b)then z0("$◝よ_Eね]|ち✽シ}`f▒😐1こ^Pと}abi~",b)ag=true break
else
if cL==4 then for s in all(aB)do
if bx(b,s)then z0("$◝ツ}`f▒]😐1⧗^Pと}abi~",b)ag=true break end
end
end
end
if (ag) break
end
if z3("$シキん▒/∧░^>つタくろ1∧░v😐ク6😐4ち░iた^Aヤ~",ag,b)then del(aS,b)end
end
end
function gL()
return z0("$pツ★_lpp[olrqb∧`Nxn5}XY~]sツ⌂}XY~∧`Nxuま⌂2}+…7こ0…7ふv…7⧗0ま]m●♪]m●~ひし●~ハ}dM~も●しつ,23タく●/ˇ웃`Nxu|7せ.|62こp웃`Nxv|6_◆スbこp웃`Nxn5|✽✽ノ}&~⌂さめラス◆^░`Nxuり♥し}-~|^🐱^(~})スcて░`Nxvハうソ3adユ∧`Nxad⌂まホ^u…6⧗me^pb웃`Nxem∧`Nxn4の}-~タく▤x|は✽3ら/⌂フ_lj_[`il`h|ちち|c_こコャq^`h…`こ😐◆`…bふ/な|7bこの};|66て4.|67☉7.もス_◆/なヤくニスc✽|^7こワセdGねめ00も★i^pヲキん♪9|^7ラれ.イb✽13|aaヘワ]sいb1✽zヘさ😐2✽vウ1a✽え]m●x5]m●ネ]sレuンさ♥ネy1ふ☉░たv😐aふ5y1る◜6あ/9y1むみいc_ふzi^pヲけ▒37♥ネ♥x5り♥チ}-~ハ|みこ{w{3め13い0cて830ˇ웃i^pヲx_>|ここいa2こf😐クb23テ82.ヌ▒4.ナ▒め2.い⧗ヘほ◆6uい◆/^…1✽vいエこ◆]m●x7ひ▒/●x7…6☉au}(~と.😐4⧗vy13◆a|__ヘ<ウ6`✽1と/█ウソ✽😐4み1おy12おa.9スcふカ7✽スcみ|73✽y1_ロ▥p▒█7タ~826セ_Eねめ26|^れ1ウ4🐱^ウ^7✽3y1_ロi^pヲ8.め3/め3ウc`✽▥や`N}^I~833カク`33")
end
function gM()
return z0("$f웃qroゅqxbkヲdvつタくろ19…◆7n◆つヤ~ヨル8め1ˇほ1◆イ1ラ/ま❎★qroゅqへ▒4/ぬ3😐^☉^Pへ▒40ス3⧗u⌂4}+x😐4こvのさぬ{1}ュa~ヌ▒41ナ▒")
end
function eR()
return z0("$f★サへな}#くヨル8め1フサけ▒42|ち✽F8.フi^pヲ|み☉^Pよbjmqvねˇ웃`Nxemあ…◆6_i^pq[`サ[uユ∧`Nxu⌂2さ█42ま⌂70⌂ミまホfax|74✽ほa⧗vほa⧗v⌂0ほa⧗.ま∧iた^Aイる2")
end
function gN()
return z0("$コサけ▒43フ_i^pq[^dbユフaL웃`Nxu⌂0まフs02あ26ヌ▒44ナ▒❎웃`Nxvうお6え█4.}a@~")
end
function eI()
return z0("$コcfcqe[rf[^db😐せ/⌂さひ▒★^Fん♪ノ2へ▒45わi~]sあ6ン😐◆`7█7😐◆`04の4😐1てム⌂…4☉m●な]m●し]m●♪]m●~も★サへx7テ●4も●♪●2セdDねめヘル8めエう4てエ6う6✽0う6✽02❎ユつつu1す}ゅilュ♪フjっfcp[ゅュv8.フmloqo^fq😐6◆ork8.セcmねめ02ル8め0|6c✽cfcqe[pqlov827も●♪825]い74てmい72みmい7おbほ6てm^db9|ちみp}$▒ヤ~82ス6ラへ▒4い26☉11ˇ웃ork,`kxcfcqe[ゅp`rb8.キめ12…5ソメqol…4こカ^/c21も웃orkxd?ノ|61☉7ˇよork,doしイお_pう🐱78.か…7てalkbな…_ちzサけ▒46ヌ▒30ナ▒め2いa◆6い6お`い_6✽s◆あミノ2ヒqャ~め24め25ル8め27ウ32み|`◆73い`ロdm★dmノまや_i^pq[`サ[u9…◆aえホfウク⧗`サ[v|⧗⧗ほ7ムv9…2◆ほ`てf|66✽スb◆{ケん♪ほお_イ`◆|a7✽3セdKねめ33ル8め35い✽み3…c✽4い✽✽_i^pqy23_☉|み☉ウ`4こ`★cJつわq😐2⧗Kつ,ソ😐ク6fほ3ソ4.ヤくけ3いc^み7❎8ウ54✽dE▒め43ル8め45も●~9いb^✽いb7☉😐お65😐お^/♪}dNし8クル8めクも●な852セbOx😐^✽2|c6✽R★_Ry32おc4웃iた^Vゃ}XY~ˇ웃4xbA웃4xuˇ웃i▥,`rxbB|て⧗vセdcねˇ웃qroゅqxu…◆^u⌂.カb☉…1☉vほ2こ⌂4まセ`Lxウc`☉5ユやs5⌂まホ^u~ˇレd`ユョd`…6ラf●し865セbUねか|み✽deねウ11て3}#く87/ル8め7/も●♪872セdOねめ72|a🐱`ci^peユ9😐1み|_2◜qroゅqxn◆う2みn◆|_bトy4b2こ/と877セdJねめ7y1caふ|`お7◆0ル8め◆0セdI|b`◜◆4…^✽4セdH…^/6◆ル8めせい^3✽prmmiv[`il`h😐せ/y4/aせ😐aち02y10b✽せy1^お6イ◆aワひx5よokaねわn▒91xi▥,afxkbuq[mloqわp~ˇ웃5xsvユ,0ˇ웃.…4⧗あ19😐おaまめせ5❎★^r⌂y3`◆6}el~セb>ね❎★`gy20お_")
end
function gO()return{z3("$4~3.∧iた^Aンまぬ{0"),z4("x:8|y:0|w:176|h:8")}end
function gP(dx,dy)
return z0("$oツノ}-~の}Z~り😐6ト{えヒnoqう_☉(~",dx,dy)
end
function gQ(e,a,d,f)
return z0("$f★d>キ87もツ😐ロろ1∧orkxd?ノ}#く82ル8.…^⧗め2フd>8.😐ク7コゅt^oa[`elf`b8.😐4みゅュvほ`ふoほ◆_g87も●~|72こ/~ハ|_4☉ソイれ3ほ2こソも…れ/ん♪9ほb⧗#く●3|_3ト/~ん▒⌂ッのめトも●しん▒9う_ソ1/ˇよork,`Vしイaソˇ8い41✽い/a☉d>いラふ|_bふ`elf`b⌂テニ6カ1☉eオcない61ふ/な웃`Nxn4∧`Nxemまˇ😐6✽あお.の}-😐^⧗emユ9うb✽/なまホ^u~も…6✽つ|6c☉5セbOねめ05め1.|b4☉`liib`qウ04せ^Nけ▒07ョuョvぬ{1め1ウ/^ふ",e,a,d,f)
end
function gR()
return z0("$f★^Eつヤくろ0ョ^Jキろ2や▥∧iた_c}^H~…3ふ1や^Cつタくヨルユめ1ひ▒8…2☉3.∧qroゅqxbkヲdvまホメ~もツほaて5ほa☉5ˇ8うaち😐る.とさフ^Cス`✽シまヌ▒クナ▒ルツ")
end
gS=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gT(x,y)
local a=z3("$░z_R⌂🐱}-~とりさ█7😐7✽{え",x,y)
x=cQ.x+14+x+sin(a)*0.5 y=cQ.y+12+y+cos(a)*0.5
if z3("$シやdmまつ⌂.まタ~ろ39…`ララ6ヤ~ろ5りや`サ[vイおa4イせ3…bヘラ2ヤ~",x,y)then return end
gU=z4("!x:$1|y:$2",x,y)dw()
end
function gV()
return z0("$s웃qroゅqxu]|ふこv]m●~]mツヌ▒5/とりナ♪ひ♪ユひしあ0も●♪♥しタく●うc✽0と█3さハ█3}(~😐2☉…4✽5…4/_{w1しひ♪●♪⌂さめ5も|`ク^ci^peつヤ~●2ヌ▒51|``◆g●2")
end
function gW()
return z0("$`あ/∧iた^AわO~ひ~웃iた_kひ♪あ/も●♪り}$▒タく86ひ▒ヨ~♪❎ツ}`m▒ひ♪●♪⌂さめ1ヌ▒52ナ▒❎あ64█76わN~❎あエ.⌂.😐2⧗░iた^Wゃ}XY~█3わr~ひな…3✽Vひネ|_^☉4♥な|_^みれひしヨなネも●しいち✽Vカ2て{#く●7❎●し⌂キ}aN~めムひネ●ネ|c🐱aヘひx5あ2ひチあ3も●x5♥チ|6c☉5❎ヨxi▥,^Wx5}aN▒ひx5●x5イ3ふ01い◆☉_c9.|6cてQ~ひx7あ/ひ▒.あ0も●x7と.ス1✽13ひ▒/ヨxi▥,afx7ヌ▒53∧せxu♥x7⌂テん▒⌂1ッのま∧せxv♥x7のう◆6{w1しひx78ほa⧗えめ1.")
end
function gX()
return z0("$`よmオねフjっfcp[ゅュv8😐3✽mloqo^fq😐6⧗`ユ}aw▒❎ユu31🐱つu◆🐱ゃおホbj`mv♪]s웃`Nxu|☉✽v]s★dm]s★`サ[v]m●し]m●♪]m●~]mツ❎★`Nへ▒54ぬ3~❎●ねへ▒55😐1⧗4▒56ナ▒ひなあ/ひネあ4.も●な♥ネタくニ2ひx5●なつ,4/6}(~ひチ●な█4.}-~ヒnoq▒の4}(~❎●x5}`lp▒♥チ}(~♥x5ヒメ😐4ふ{dQ~ひな●な⌂さめ/6]s웃qroゅqxu|ふてv]mツ.]m●x7❎★qroゅqへ▒57い✽⧗{dSねい7b✽c32つu4.マlhbい0`✽6.い0`✽…^み…ク^コdRけ▒6/ぬ{/セatカせ0`カせソカソてよmオqねˇ|c6こ●x7😐◆`vツスロ2ウ4c✽4.ウ56てウ5お_pツ/ユひ▒0あ1もツ/と0いcb✽3.❎ツ/の}&~⌂0い`お^😐_☉-~わio▒…1ふ{`サヲ^い57✽Tい/6☉6すほお6.uお🐱う1☉え|`おb0|`れ4シ/ウおふ22ˇ웃`Nxuツ|ふ✽v●い^b⧗m●♪ˇy13_⧗●し")
end
function gY(s)
return z0("$コ_Sツッ⌂フeaツんx5⌂ミ⌂70と}(~まの}-~ほ1☉.もツ83セ`サヲ^ねめ4❎★dmわio▒や`サ[v😐お7うお70ヌチ6ナ▒ひ~ユひ♪あ1も●~ハタく●2❎ユu3c32つu6.りつuお|_^☉えマlhb~ヌ▒61やea♥|a4☉&~⌂ミ}(~や_Sほ3ふ…a⧗-~|`3☉う3ムzソ6ほ6◆w1しひ~●~⌂さめ7|`cち|_3⧗p●し웃iた^Vゃ}XY~ヌx7/|`b✽░{u|_^ヘ░{v|7b◆|7`ちz2|ュラ3ひな웃iた`rヌ▒62ス1⧗3ス1/63ス117`ユu◆🐱つu31🐱ゃおホbj`mv♪❎★^r9.█34}e`😐ク^P⌂ソ⌂ソ😐`⧗4▒63ウ44✽カクc`|☉✽◆.カ^ち😐cふ21…6ム4x51イbみウ7`☉`いa🐱_`け▒64い22⧗qroゅqxu⌂y14a✽い32トqroゅqい37ソ1ウ5`ソ4い3_トf★サへ▒43}#くん♪9😐^こ7😐^ム6}#くヨ2も웃`Nxadつヤ~ヨ|ac✽5い☉✽g😐2⧗6|c1⧗`Nxu⌂6|bc/``Nxvの.…3ヘz4ウ1cヘ2か|7`✽z^Nヨ5ヌ▒67スa⧗^Nxu█4ス`/`^Nxvゃス_エ/ウ`_せ/ほ6せw1なめ15い54み7テ82/ひネ웃iた_cヌ▒7.∧4xu∧4xvナ♪め2ウ32◆ウ3◆`ウ`せ0ウ^000p●x5よaBねひチヨxdPx5も●x5へネ.|^`☉7ひチあ0ョqゅュy3.4こ1y323☉0い2^てめ27もレd`█イ2✽ろ3や_Rノほ◆a:~831ひx7★_Sヌ▒7/♥チ⌂4う◆7y36ロ😐7こy3^1みy3^◆`eaョu♥x7いc3◆_xv😐ク_zエ|ちこ░zs01や^Eつタいb`✽6め31セmオqねも★i^pヲけ/ひ▒.😐2⧗|aaみf웃◆x_>ノ3ヤい02034.❎8|aク7◆|a5ト◆|aクa…cみ░◆xauy34お7y4c◆`ほ7ト░◆xavうせa|``エシ⌂.y62🐱76}iメbなめ4.め4/y2^2ソケけ2❎8y2ラ☉/|72⧗z_i^pq[^dbンわI♪め42",s)
end
function gZ()
return z0("$`よ`サヲ^ねセaEねヌ▒70∧`Nxemへし6},,~∧`Nxn4|ち✽{w1~も8…`✽ワヤ~けヌ▒71ゃ⌂れイお7{(ほ`ふ-~わio▒})😐`✽me^pbのテん▒█7ッンナ♪め4も웃orkxd?ノう3て1やサへなテ●.ひ▒あ◆のやcfcqe[rf[^db█7.|7c☉pメ▒}(~さ❎あせ0⌂.と}bq♪め◆も★^F●1ヌ▒72へ▒73∧qroゅqxbkヲdvい2`✽い4ク`z3.い42ちg●1")
end
function eL()
return z0("$`けx55ナ▒も★サへx7テ83セaHねル8め3…4てエ6…6✽せヌ▒74ほb✽`あ42█50█30の2}e^しヌ▒7ス^☉o8め/|6お6d>●5ヌ▒76ほc⧗░zゅt^oa[`elf`bへ▒77へ~🐱}du♪ヌ~るイ7み5❎★^Fん♪⌂ミ∧iた^A}-~}dV▒セdWねも★cfcqe[pqlovニ0❎ヨxcfcqe[m^dbp|てこ}e_▒め00")
end
function ha(p,x,y,w)
return z0("$`ユu◆🐱つu`|☉✽◆🐱ホbj`mv♪❎8😐cふ21…6/a3c32つu`.マlhb~ヌ~.0と█42テん▒█74▤ね😐a✽😐2☉…4ち10…4☉.りハ♥しナネ|6◆cスbて{mオqね|``◆|ca☉|``ち",p,x,y,w)
end
function hb(ao)
return z0("$`ツ⌂}XY~との|ちみ1|ち✽{`j♪]う4✽2😐6✽z2ン2ゃ0}e^しヌな2ナ▒",ao)
end
function hc(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.ar-1)*8,sy,b.w,b.h,hd+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
bx=aL eQ=ck
he=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eS)
return z0("$`★__へ~リゆuゆtの}-~さゆvゆe😐`せ/~ぬ{2}ュa~❎ツ}`f▒",b,eS)
end
function eT(c)
return z0("$`けx51ナ▒もツや^tテ●/ひ~あ/ひ♪あ1も●~ハタく87ひしニきuゆtの}-~さゆャ⌂/りの}(…🐱7|て✽にヌ~を♥しゆvり|み☉ャ█3や_Rゃ}&ほ6ヘナなひ~●~⌂さめ2ヌ~む9|_5/`{cio▒⌂イ4✽0きvゆe…c/_6…bこャつタ|73✽2め/|b7✽4|``⧗2}&い/b☉:~ん▒█74ッ⌂ソ|_2057|_10a4|_1/a3セmオqね",c)
end
function hf()
z3("$z0⌂11⌂マオ♪ゃ⌂12😐4ち.⌂ア😐6✽q~ノ6つ|をこ10の2ホ^mネ…`✽.")
z0("$◝あ2.⌂30わN~]😐^⧗010█75わN~")
if ad==4 then cG()end
for h in all(bS)do cp(h)end
for b in all(aR)do z0("$◝ツゆn13}aN~",b)end
if ad==3 then cG()end
z3("$ワ⌂キマオq~")
if ai then z3("$4~3/∧^fxu∧^fxv∧^fxt∧^fxeナな")end
z3("$zト9.キマオq~")
for b in all(au)do z3("$4~24ゆ^o⌂まン}(~ゆtゆeゆuゆvナネ",b)end
for b in all(aS)do
z3("$4~30ゆtゆeゆuゆvナな",b)
if z3("$0き_>ン}&~ノタ~",b)then z3("$4~31ゆuゆvナ♪",b)end
end
palt()
for f in all(bb)do
if f.aA>0 then
if z3("$░zサへ▒☉テん~♥x^tキ")then z0("$◝ニきv⌂4.ゆ^>まンわI♪",f)
else z0("$◝あ7ゃ⌂0ゆ^>まゃ}-~わio▒ホメ~さゆu⌂4まゆv😐◆`{ce♪",f)end
else z3("$4~32ゆuゆvナ♪",f)end
end
for p in all(cj)do z0("$◝ニきuゆv♥xebゆ^>}XY~マpbq♪",p)end
for c in all(bw())do eT(c)end
if z3("$░たd`つテろ3や_Rノ}&~のタ~")then dF()end
end
function hg()
if (not bM) z0("$◝け~02つつuお🐱9.キわWし")bM=true
if bg!=true then z0("$◝け~03つu1◆.つuソ🐱わW♪")end
end
eO={af=150}
function cC(eU)
srand(eU or 31415)
z5(_ENV,"am:splay|ad:3|bU:0|aH:1|aF:0|gE:0|au:e|aS:e|bb:e|cj:e")
ab=z3("$z02█4さ⌂24⌂4ま}ai~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
aq={z4("bA:0|next:60"),z4("bA:0|next:90")}
for i=1,2 do aq[i].ax=cE(i)end
aY=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hu:t;x:216|y:0|w:40|h:4|hu:t;x:4|y:0|w:20|h:4|hu:t")
av=aE("x:112|y:0|w:32|h:4|at:1|aa:sx|lo:112|hi:184|bF:1|hu:t|q35:t;x:112|y:122|w:32|h:4|at:1|aa:sx|lo:112|hi:184|bF:1|q35:t;x:80|y:168|w:32|h:4|at:-1|aa:sy|lo:0|hi:168|bF:1|wait:60|hold:60|bu:0|q35:t")
bQ=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aZ=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dS:t;x:140|y:168|w:112|h:20|dS:t")
bs()
eV=z4("x:168|y:164|w:48|h:4")
bS={eV,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
ai=z4("x:228|y:28|w:16|h:20")
z0("$◝ツへ~04ぬ3~]😐7✽{edね",_ENV)
if not bg then z3("$ワつ█5ホrpf`♪")end
if bg!=true then cD(3)end
bt(aq[1].ax,0)
hh=aY[3] z3("0|3;0|4;4|eg|2")bg=nil
end
function bt(c,bu)
return z0("$p●♪●~█4.さノ34}&~ˇニきャ●♪のミタ~ん▒⌂ろ1つ⌂まひしう2◜/♪う2☉234ハう4☉0きuニきilゆefゆilま♥し}(~イ7☉-~さ",c,bu)
end
function cE(i)
return z0("$f★ュノテん♪とゃヤくヨルツ}dr▒か😐◆7z/う7て/へ~モッへ~✽ぬ{/",i)
end
function bs()
aR={}
for bh in all({aY,av,bQ,aZ})do
for b in all(bh)do add(aR,b)end
end
end
function hj()
local cR,cS,eW,cT,cU=av[1].x,av[1].at,ab.x,false,false
for m in all(av)do
m.ba=m.y
if z3("$0きt^fqッつつヤ~",m)then z0("$pニきt^fq|☉☉⌂まˇニき_rニき_rッつ⌂さノ34}&~",m)
else
local aG,bX=m[m.aa],m.at
local br=z3("$░たeiとテろ1へ~41とナ~",m)
z0("$◝ツゆ_C9.キわc♪",m)
local bq,aT=m[m.aa]-aG,false
if br then
if (m.aa=="x") cU=true
ab[m.aa]+=bq
if z3("$░z^E⌂テん♪ョvノタ~")then aT=true bX=1 end
for s in all(aR)do if z3("$シり}#くん♪♥x▥と}^I~",s,m)then aT=true break end end
if (aT) ab[m.aa]-=bq
elseif aL(ab,m)then aT=true end
if aT then
if (m.aa=="x") cT=true
m[m.aa]=aG m.at=bX
elseif br then
ab.vy=0
end
if z3("$シキん♪∧░ャハ}#く",aT,m,bX)then z0("$pニきt^fqニきeliaッつ",m)end
if not aT then z0("$pニき_rニき_rッつ⌂さノ34}&~",m)end
end
end
if cT then
av[1].x=cR av[2].x=cR
av[1].at=cS av[2].at=cS
if (cU) ab.x=eW
end
end
function eX()
return z0("$f★s5つヤ~ろ4やュのテん~やdjキヨルあ/😐ロめ1フ^Eユや^Eまフs5あ1.ˇレ^Jほおa`あ/6ぬ6▒ひ~★^Pッ}bjmqvねひ♪あ/も●♪り}$▒タく●2ひ▒ヨ~♪ˇニきn78.カb☉p●♪●♪⌂さめ7ル…2⧗")
end
function hk(aB,by)
if (aI) eG()return
local eY,bI=ab.aM,ab.x
dm(aH)
local dt=1/4  local bz=z3("$シん▒つ,るッつ",by)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuつ}#く")then z0("$pレuレuョsuと}(~さ",dt)
for b in all(aB)do
if bx(ab,b)then
if z3("$ショtさ∧░uタく",ox,b)then z0("$pレuニきuョtまˇレsuユ",b)
elseif z3("$シ∧░u∧░tさヤく",ox,b)then z0("$pレuニきuゆtさˇレsuユ",b)end
if (not by) ab.vx=0
end
end
end
z0("$◝●x▥つ,14や^E}(~と}`i♪",dt)
z0("$pレsvユンまョsvンホfa♪ˇレ^Jあ/キ")local cV=false
if (by) ab.hl=nil
for b in all(aB)do
if z3("$░たuゆuゆtさタ~んな9…3☉▥…🐱70きuヤ~",b)then
eZ(ab,b,oy,bz)
if z3("$シん▒ョ^Jん~りキ",by,cV)then z0("$pレeiニきn13ん▒とッ9.",b)cV=true end
end
end
end
dp(bI,eY)
end
function hm()
return z0("$`★^O9.キ}eh~フdmユョuンさ█42ま⌂ミホfa♪わio▒フ`サ[vほお^vほれ642ほせ/`★_Pわj▒")
end
function hn(be)
return z0("$f★サへな}#くヨル8め1フsれツセclね❎あれぬ6▒",be)
end
function fa(c)
return z0("$p●~あ/へ~☉ゆuゆtの}-~さゆvゆeさ█4😐`こn11ッゆャぬ{2わp~もニきsヲqf`オ[cfゅけˇ웃░u8ス7て░░tま|63◆ˇ웃░v8|6aヘ…2✽`●~へ~◆ぬ3~め◆もニき^^へ~せテ●.|63せスc◆+ス7◜い0れ00😐4ち+ス`✽p웃░n7★^Eつタ~❎★^rり}abiカb☉オツ|a🐱_0|aロ`★^Pり}ュa~",c)
end
function cW(c,fb)
if (aw==c) return
for s in all(aq)do
if s.ax==c then
z5(s,"ax:n|bA:300")
if z3("$░zュゃテん♪やサへなテ")then z0("$コ^C웃_ax_lや^C█3さホメ~")
elseif fb then
for b in all(aS)do
if (b.al==c) z0("$◝●x^Pと}abi~]😐7⧗/へ~05ぬ3😐7ふ^rと}ュa😐7こ{bvね",b)
end
end
bW(c)
return
end
end
end
function bw()
local ae={}
for s in all(aq)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function ho(an,bc)
if (not bc and run.ez) eC()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aR or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cX=bc and bw()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bA=(b.bA or 0)+1
for i=1,4  do
local ag,cY=false,false
if not bi or not b.hp then
ck(b,g,dt)
if bi then ag=z9(b,aB,nil,true)end
end
if bi and(b.y+b.h>=lab.aD or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ag=true end
if bc and aw and aK(b,aw)then
bW(b)z8(17)del(an,b)break
end
if not ag and aK(ab,b)then
if bc then bH()ag=true
elseif aF<bd.bo then
aF=min(bd.bo,aF+b.ar)ag=true cY=true z8(16)
end
end
if bc then
for c in all(cX)do
if(c!=b.al or b.bA>6)and aK(b,c)then cW(c,b.q9)del(cX,c)ag=true break end
end
end
if bY then
if (z9(b,aB)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.aA<=0) ag=true
elseif ad==1 and not ag then
ag=(b.y+b.h>=108  and not dk(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if ag then
if bi or ad==1 then
if not cY then ci(b)end
elseif bc then bW(b)z8(17)end
del(an,b)break
end
end
end
end
function hq()
for i=1,#aq do
local s=aq[i] local c=s.ax
if c then
local aa=c.aa
if z3("$シへ~1.テん♪り⌂テ",aa,i)then bt(c,av[3].bu)
else
z0("$pヨき0ヨき0ゆャゆ_Cッつ,23}(~さ",c,aa)
if z3("$1き0ゆilタ~",c,aa)then c[aa]=c.lo c.at=1 end
if z3("$1き0ゆefヤ~",c,aa)then z0("$pヨき0ニきefˇニきャユ⌂ま",c,aa)end
end
else
s.bA-=1
if s.bA<=0 then
z0("$pニき^u●~}`B▒ˇニきkbuq★_R█4.さ",s,i)
if i==1 then bt(s.ax,av[3].bu)end
end
end
c=s.ax
if c then
for fc in all(aR)do
if aL(c,fc)then z0("$◝ツ}`T▒]😐1✽z◜ぬ6▒",c)break end
end
if z3("$0き^uん♪や_Rゆkbuqヤく",s)then fa(c)z0("$pニきkbuq★_R█4.さ",s)end
end
end
if z3("$░zュゃテん♪や_Rゃ🐱テ")then
aw=z3("$4~33や_Rゃ.さぬ{0")
z0("$◝あ3█4}bd~")
end
if aw then
fd()
for s in all(aq)do
if z3("$0き^uん♪♥x^tゆ^u}^H~",s)then cW(s.ax)end
end
end
for c in all(bw())do if z3("$シ♥x^t}#くん♪と♥x▥}^H~",c)then bH()end end
end
function hr(tx,ty)
return z0("$p●♪ツ∧^txuまひしあ/ハハ}(~ヒnoq▒ホ^u~ひなあ/,0♥しホメ~ひネけチイ6✽/♪♥し}-~♥なイお7え∧^txv∧^txt∧^txeぬ{3ひx5★^sゃ}XY~ひチけチ∧5xu∧5xv█5,0ま∧5xt∧5xe⌂2,2さイ^て7웃^txuほ3こt…4☉:~んな|`4✽░^t…🐱7░5xuヤ~も●ネや^Oぬ7~ろ4♥x7キん♪♥ネ♥チ}^I~●/ˇ웃^txn148.…a✽ルあ/|み☉g…6こu웃4xuうクa…_こo●♪}▥p▒⌂,1タ~",tx,ty)
end
function fd()
return z0("$f웃^txャ⌂テん▒の.4ッの6█30}eo~ヨˇう^✽ユ9ほ4✽{にめ1も★_R∧^txkbuqヤく86ひ▒よokaねわn▒❎ツへ~ラ∧^txu∧^txtさノさ∧^txv∧^txeの}-~さぬ{1わp~|^ク6kbuq|7◆6z1.さめ6")
end
function eP(b)
return z0("$oレuンさゆuまゆtの}-~ま}▥p▒の4タ~ん▒0ョvほaちvほaこeほa01",b)
end
function fe()
return z0("$f★サへな}#くヨル8め1も★^f}bM▒ん▒ョ^Jん♪や^Cつヤ~んx5やュゃテ▤ね…c✽Eつタ~●2フdB웃bLx^cやdBイ_✽{えホメ~フ^Cユ❎あ01ぬ6▒も8う7☉bLx^cヤく●|`^☉|7◆`●/セbgねめソセヲねめラめヘ")
end
function hs()
local ah=z3("0|9;6|78;4|fl|2")
if z3("$░zサへx7テん▒と",ah)then if ad>=4 then cB(true)else cC()end return end
if z3("$zムへ~1/わi~")then
if ad==3 then ej()elseif am=="play" then er()end
return
end
if ei(ah)then return end
if z3("$░zサへ▒☉テろ19😐^⧗ラテ")then ek(ah)return end
if (am!="play") return
if bU==30000 then
bU=15000
for s in all(aq)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|⧗⧗⌂3すま")end
end
z0("$コ_R★_R⌂さフs5ユやs5⌂まホ^u~ˇレd`ユョd`…6ソ")
if z3("$z04へ~10わi~")then eX()end
z0("$◝よegね]|ちこjね")
if ad==4 then ep()end
z0("$◝よenね]|ち✽/x^r⌂キ}el~…🐱`P9.😐bち")
if ah then fe()end
if (am!="play") return
for b in all(bb)do z0("$pニき^>ユゆ^>⌂まホ^u~",b)if z3("$0き^>つタくん~ゆbPキ",b)then del(bb,b)end end
z0("$◝●x`gつ,✽わq~")
end
function ht()
return z0("$`け~ヘナ▒も★サへx7テ83セaHねル8め3…4てれ3…6✽6ル8め6😐cてせほク6ろ19😐^こ1う7✽ソセdpカお6ソ❎★dmや`サ[v}`サヲ^~セecねひ~★^nひ♪あ/も●♪り}$▒タくニ5ひ▒ヨ~♪ひしニき^uも●しキん♪ゆ_>ゃ.ほ1☉0ヌ~エとや^n⌂}XY~|bb⧗シの.ッのミナ~め03も●しんなゆkbuqや_Rま⌂3ス7☉3ヌ~◜∧{u∧{vナ♪め03ひ♪●♪⌂さめエい7◆6fんネやュノい7`て0や^f}bM▒ヨ3ひな★dBへし6},,~∧bLx^c},,~ひネ8イ5ヘ/x7∧^fxv∧^fxeさゃさいb🐱_zエさホ^uウ12こ^fxv█5ま❎●な∧^fxu∧^fxtの}-~さ♥な}$▒の}(~ま♥ネ█5マoメqしいお✽|_`せいラせ2ヌ~/6スa✽/ネい61⧗12め13❎8ウ▥☉.セaEねウb1☉")
end
function _update()eH()end
function _draw()eK()end
function dG(p)
local aO=dX(v0)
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
function eZ(p,b,oy,bz)
if p.vy>=0 and not b.hu and oy+p.h<=max(b.y,b.ba or b.y)+bz and p.y+p.h>=b.y then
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
