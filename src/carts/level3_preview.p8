pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aU in all(z3("$ケぬ5▒へ~33⌂キノmifq♪",ac))do
local p=z3("$ケへ~11⌂キノmifq♪",aU)local op=p[1]
if op=="j" then z0("$pら/~ツは}XY~}qlkrj▒⌂け",p)
elseif op=="p" then p[2]=z3("$ケは}XY~へ~05ノmifq~",p)
elseif op=="s" then p[2]=z3("$ケは}XY~へ~05ノmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pら/♪ツん}XY~}qlkrj▒⌂け",p)end end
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
elseif z3("$ケへ~ネテれ1なへ~10テ",op)then
local af=p[2] local ap=bB[n]
if op=="s" then ap=z2(p[3],al)end
if (op=="p") bB[n]=nil n-=1
if z3("$ケ⌂}XY~⌂テ",af)then al[af[2]]=ap
else
local am=z3("$ケりは}XY|レ⧗3ゆ3ナˇゃ4",al,af,_ENV)
if not am then am=_ENV for aV in all(z3("$ケは}XY~へ~34⌂キノmifq♪",af))do am=am[aV] end end
am[af[1]==3 and(z3("$ケりん}XY~|レ✽3ゆ3ナˇゃ4",al,af,_ENV))or af[3]]=ap
end
i+=1
elseif op=="r" then return z2(p[2],al)
else z2(p[2],al)i+=1 end
end
end
cZ={"$░た^Jわ~ッejキわてッuよuよtけセ~ˇ3◆▥ˇ🐱70きuム~わ~/も^E⌂};;いc☉4~4.なト~つ,/エさ7z/い`お.⌂まほ4ソ/ほ4ワ","$ひ0c67c|ゃふ0c176ヨ😐4ふ`cミcすミひ6c5😐`☉5cミcょゃ7ひ2c_😐6☉2c☉c✽🐱7ひ/ひ😐6☉/c☉c⧗🐱7ひc7ミひ2c17ひひ3cミcとゃ7`ひ717ひち77い2✽`◜^`🐱7^ひ737bc`7ひひ☉7.0^400^7🐱77ひ757`cb7ひac☉6ゃ^`ろ^6🐱76c772^77^ひ7☉ひ_c☉6🐱^cささ^6🐱74c675^677ひ7ミひ^c☉む/^c00ろ^む☉3c57^^575c473^47ひ7c☉4🐱^^さ7^さ^4🐱72c57_^575c375^37ひ6c☉5ˇ4おむ☉1c57`^475c277^37ひ5c☉4🐱▥さ7_さ^4🐱71c47a^474c377^37ひ4c☉4🐱^`さ7`さ^4🐱70ˇ4お^^2ˇ4/_1^13/^る0ˇbそ3🐱ンさ7aさ^3ˇbワ|6さ^3🐱▥02おˇbおa|`bふ3う/^☉4.う/^✽/う/^そほ`✽^ネ⧗ほ`☉う44✽☉/^174ˇ^ふ70^☉ˇ^お7^577c07る17/^☉⧗チ17/^ひ3いろ11c673^777c07る⧗27⧗☉いろヨ037^る71い4☉c757_c/い2☉07チ☉/c.エ6ワ2ひ747_cる17る07る1703ひ5ˇ`ユ3ひ727_c⧗チち03ミる27ち/い🐱_うさと4ひ707`c⧗ちる⧗03ミるミ/cるひ^う56ユ5ひ7☉ひ/c034cチ0cるう`6オ7ca7ひ1cチ6cる⧗ひ7イ/`ユ_c77y2オ✽イ46ソy226と😐b/`1イcゃ1ひひ4cさレ|ょ◆◆ひ5y126ユひひ4c🐱チ04.|ょちひ6y1^ゃ11cレbcレひ0cチろ.|ょふそチy1_さ6y1c`と1cオ2cネ2cオ5cネ5cる◜レろ|ょやゃ◜るひ7y24ゃ1オ/cや16/cオ6cや164cチ04ゃ|ょとオチひ^y2`🐱c7c◜.さ6すむリ.さ47c😐さb3cチ/|a🐱cろチひ_y30^ち_c.さ6さ✽.ネcオ|や⧗オ1cチ.|a4ちろレほ6✽y36^✽_cソネソ3cレオ/cソネソ/cオレ.う7ろ7`y3b4☉ac204c◜2c202c◜ひひひ3y4さおち00bc00ひひひay43さ_|ゃ⧗3y46🐱_|ゃ⧗6y4^bおy4`2とy4a6ソyむゃ02イ6ゃ3|ょ46◆/う1`ワ|ょ46/y1オユ|ょ46そチ/y13^ワ|ょ46ゃ◜る/y17^ユ|ょ46オチ/y1``チ|ょ46チ/y2◜ワ|ょ46チy1✽61y2✽5_さ/c🐱|c`56る04🐱イ626さ3◜イ645`y2⧗✽y2✽5404ゃ◜チy37ネろ3y37レ`チy1と62y6オひy6オひy6オひy6オひy6オひy6オひy6オひy6オひy1と/`ひひひひ7c4|と☉ひひひ6😐ろ1☉2^☉😐4や^cヨす1😐4や`cす1エ🐱^ひひひ_cす1😐^フほ4✽ほ^ソ^い2ミ7😐^お😐b⧗`c47ひひひ2カ2おカ6⧗^c77ひ3c131ちc3ほ2チ7c_7ひ0c63🐱ひ2ˇ2ちˇ6⧗6c27/^37ひ/c33ミチヌ4ソヌ^⧗5c173^17ひち2337チひ0カ`ミ5c174^07◜ひ23ミ/^07チオbいろ1い4⧗4c075^17ひ13ミ1^ミ13b|7ろ1|74⧗いろ5エ2/a174^17|76⧗13aいろ5い4⧗3|cb☉/c133|76/_|7`⧗3c271^27ひ/c23172|7^ミ|7bと_7ひ2c^ˇ`/aい🐱`77ひ6c43c|7ゃ_う`4と57ひ_c13ひ.エ003^c07ひひひ/いゃcイb2◆う0ろ`y10bオ|ゃネ3cるちチy13ろ.03⧗😐4◆2c/^3c/^3い🐱cac/^4c⧗.い🐱cy64ろ6😐6/6い^とy3◆ワy614/^いbふy5a6フy^52/6|``とy57ろ^◜.y5_ゃ_◜|c`とy53ろ4y4b^✽😐^オいbやy4^4/6😐6フヌ6ちy44ゃ5😐^/6う522^yabbオy3^6◆y^cろ2ˇ2や|b4さひ7ya2ろむ/う66やひ7y`b4ユ/う4bふひ7イオろひ7y`0bワ|76そ|b.ろ|ゃ◆6c","$ロ⌂キマクq~⌂39.😐6ソケりナ♥こ♥て♥タナ♥x5ノpmoスいさ6.","$ケりナ♥こ♥こ♥てノmoタマクqの","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/ん🐱ヘrpf`~","cinematic","$qrqlofク8kxsソ8q","level5","level3","level4","aF:0|aH:1","$z5つ█5ヘrpf`♪","level2","ad:1|aH:1","$^q8bx`g8bx^CあdCあs68cxm[_bclゅ8cxs◆8c","$u86{v86ztメ{eメ6","$_Jあkbuq[mloq●xdoあ`^j[vあs018c","!x:$1|y:$2","$^f8pmi^vxsさ8kxafクld8kxs.あaM82{s02●ょxcM8bxcL8bxcンb8.","$qrqlofク8pモqolxsオ●xsソ8c","$ロん🐱█5ヘrpf`♪","$#u8%/xv8%░t8%1xe8%{su8%3xsvあ^m8%4","$ケり█+/なけナ})😐7⧗0😐7☉2|⧗☉3}ゅ`qcfiiて","gift_intro","v13","title","$^f8p^``fabkqxs.あ`g8b","$z+/⌂さ.ヘrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofク8pabifsャvxsオ●","v8","$z4なけハり|や☉ワ😐aふ3😐aお/♪}ゅ`qcfiiては.ˇbふ1ˇbそmpbq♪","$z4なけュり|や☉ワ😐aお/♪⌂/}iモbて","$zMゅpp!C8!Abifsャな█+チりけ⌂/っOこ","[","/","]","$ケり█+6ナけ█4っOこ","$ロ█50⌂05|◜☉.}ゅ`qcfiiて9ˇ4チケ}ゅ`qてりハ/█56なっOこ","\n","$ケハ/り█5っOこ","$zC8!Kbuq█74⌂ろ█4っOこ","$ケりナ█7}`fo`cfiiこ9😐a⧗2⌂.😐bふ","$ケ⌂3█+/なけりけ😐b✽◆}iモbて","$ケつ█+/なけりけは.つ}ゅ`qcfiiてつ⌂キマクq~⌂39.😐6そ","$zミ4な⌂0ハはノmoて","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cクi●{^mbuホ0","$ケり█+/なけナ|⧗☉2⌂}ゅ`qcfiiて","$ケり█+6ナけ♥こっgこ","emitter_fire","emitter_idle","${`^jャ^のつ}`ip▒█T>II+B█30ん3ュっOこなり█32😐6とzC8!Obpq^oqハ2█55█5っOこ","$z0⌂11⌂マク♪ん⌂12😐4と","$ロ⌂キマクq~⌂39.😐6そ","battery_","$ケ█+2りけ|ち✽1けっg♪","spark","${`^jャ^のマクのは⌂11⌂マク♪ん⌂12😐4と","f_before","intro","delivery","$z41█72█50⌂ヨ█3}ゅ`qcfiiて9ˇ4ワ4}ゅ`qて█42⌂.0█5/|お☉.}iモbて█>█44█74█5っOこュ3カb✽72|62/^ˇ4チ|62ふ64ヌ7☉71|62オAュ6|62ユ41⌂◜ˇリそ3う☉ミˇ5そう⧗ユフュ5|お☉|64ふPM>@Bうや✽◆6|6_やGrjm|b4⧗7😐aお","$ロ⌂キマクq~⌂39.😐6フ6█34█5⌂/⌂そ⌂ょ😐3⧗{ppmoスい7✽.","$ロ⌂キマクq~つ█74は2は6█75⌂ょ⌂0⌂2ノpmoスい^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$ょす2す4c.|.01b^🐱さ🐱さ🐱0さ.04🐱3す3`🐱3すむ|✽お4🐱む🐱1す4すむい🐱^2すさ🐱◆🐱34🐱1ˇ6お3す54🐱さ🐱/`ˇ6⧗|ょ✽04🐱さ.|a2☉2カ6お0エ6✽す36😐🐱_b🐱さ🐱/^🐱5c.さ.04|64⧗|ょ✽オ|`さ^|ょ✽54🐱1ˇ6ち54🐱む🐱2すむ🐱/😐2ち4😐`✽う/b✽.😐`⧗24い2おˇ6お|ab✽う2さ7カ🐱_|ょ☉|^🐱_ˇ6◆エ2ふ6🐱0さ.0^🐱00|a`⧗う54とさ🐱26🐱5さレ6😐2おうとち2す40う54⧗|aリ◆🐱4|7ゃ1うc4✽3す1|^2お4う`4ち44ˇ🐱^う4`とう/`✽1う36ち😐2と/カ🐱cい`✽う4`と|6`とう_`フ😐2と1い`お|72☉う72おう7`☉4🐱5エ🐱`イ_bお|`6と34イ`^⧗カ6☉う0`ち|`6✽う32と1う32ち|6`と|cリう72✽カリ|`6とy16b☉|ょお4😐2ちy164と😐2とう2🐱`|72☉イ`ゃ1イ76とイ2`✽y102✽う0`と14イ32⧗|ょ✽24y1/`⧗y27さ7うょ✽cょy1c6⧗2by2とおう6bちうオ✽16イ◜や44カ4お|cb✽6|`b⧗う3b✽4y2ネちネい🐱_す2エ`ユ34y12^⧗う4^✽2さょう1さ64イ6^⧗い2とy21^◆46🐱1イ2さ`6イ1bち|_🐱_3す0ˇ🐱_1す/|^`◆うょちˇリ1イ04お|b`ふす46イ0さc😐🐱c0😐🐱_5😐🐱_ほリ3ˇ🐱_|62✽イソとy1bb✽さうす^うb4✽イ^b◆ˇ🐱7いリ6y334おy4^`2.|.0`ネ.","$ロ}`ip▒つ⌂キマクq~♥😐a☉|ょ✽02りヘ^mタ","$ロ9|ょ✽ケは2⌂6ヘ^mタ","$ロ⌂キマクq~","$zオ⌂4なけ⌂⌂りナ⌂♥こノpmoス","$ケりんなけり█4}iモbて","$zオ⌂4ュハなりナ♥こノpmoス","$ロ⌂キマクq~つ█74は2は6なり😐さ_い^と/♪ノpmo▒.ほ6✽.","$z3なマク~⌂1り😐◆_4ナˇ◆`つ😐🐱_0😐🐱c2♥こ😐🐱_1ˇ🐱c7♥てカ🐱`.♥タ😐◆_5♥x5😐リ","$^f8piたqrqlofク8kxン웃_Jあi▥[qfjbあ^E●xdl8cxs5あs78cxs◆8cxs68c","$^Aメ03xifcq[qlm87░ifcq[_をqlj●さxn02し{n03●10","$u8むxvメょxt83░e829u●zv●54xt82ze829uし{v●26xtホˇ6✽74xvし2ˇむ`6xvあt83ze869u836xv870ˇ2と◆xv●さ😐2ふ14xvあt826xe86","$uあvあt86xeメ039u●62😐2そむxvメ✽xt83░e●5😐3⧗{tらeメ/9u●/6😐3ちxcifm8q","$u●{vメょx^o●9u●56😐◆^+/","$u87{vホ3xt86xe●.","$u●zv86xtメ{eメ6","bM:0|v18:n","$z+/⌂3🐱ヘrpf`~","$ロ⌂3🐱█5ヘrpf`♪","v9","$z/はマク~つ⌂キマクq~ハ6⌂.ハ█3.⌂3█5ヘ^mタハ⌂🐱⌂01⌂レ█3}ゅ`qcfiiてˇ5チ.█4}iモbて⌂39.|64フ.ん2█56ははノmoてˇむ6.ん/█53█31█73ュ}ゅ`q|61☉26|6さ73/つ|^6やケっfiim▒い1ワカ2✽cfiiてˇc☉.","$z◆6⌂ょ⌂チ|◜⧗0}ゅ`qcfiiて⌂☉⌂る⌂フ|◜☉5}ゅ`qて█t⌂◆9カ7✽.マoモqこ","$ロ⌂キマクq~つ█74は2は6⌂.0⌂ょ⌂0⌂2ノpmoスい_✽.","$z0な⌂03なり}iモbて","capture","$u●🐱xv83░t●zeしx^o●","$ロ⌂キマクq~⌂39.😐6フ42█74⌂6⌂0█7.😐2✽14は2ノpmoス⌂ソ|◜☉4█7⌂/6⌂◆😐2☉い◆7{mクqの","$zそ0⌂◆⌂✽ノmo♪","choice","$zVLRO!@ELF@B!=ん6は2█5っOこ","GET OUT","RETURN","$zMゅppは⌂ヨ█5っOこは1⌂ゃは7⌂☉█5}ゅ`qて█>は3いaフ1/いa☉15いaオAん1いaソケん7カ5フ6.カむ764カ5オCュ|aそ3ql!`ellpbュ6ˇろ/","to select,","normal_end","${`^jャ^のつ}`ip▒█klojク!bkaハ2█33█5マoモqこ█qeb!qorqe!ib^sbp!qeb!t^ゅelrpb█5█47█4い6⧗","$suあsvあ^J8cxej8k","$#u85xv●44xt●░eしx^^8pvxilらef●44x^o8+/x_C8.,1xsャqf`ク[cfゅ8q","$#u●ょxv87{t●░eしx^^8puxil874xefメょx^o●x_C8.,23","$z2ハは1⌂65█3}ゅ`qcfiiてはミ█30は3/ˇ6/_2⌂27█53ˇ5/^フ.⌂46カ_☉ˇ7フ","!run:$1|aF:$2|aH:$3","table","$#alkb8%/x`V8%░dq8%1xeクc8%{`k8%3x_lメ3","$#u8%/xv8%░tしxeし","reward_e","v8:t|f_before:t","reward_f","f_before:t|v8:t","$ケりナつりけ♥こけ█7}ゅ`qcfiiて9い3045}ゅ`qて♥てり♥ていそ_6}iモbエさ74ナ♥タ😐a◆5♥ス♥x7な.エ`おcfiiて","$ケりつナけ♥こ|⧗☉3█5}ゅ`qcfiiて","$ケハ4█3.なけュ0り}ゅ`qて⌂ˇ🐱a25ハ7い2や/い2ふ","$z6⌂.マク~⌂2█7😐◆6","$z6ュマク~⌂2⌂2😐さ6","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|ez:t|deploy:t","!aF:$1|aH:$2|x:$3|y:$4","ad:5|ai:splay|bM:0","$u●3zv87░tホ░e82","aS:e|at:e|cj:e|fO:e|fP:e","$u●4zv854xtメ{e●4xbkャdvあn◆あci^pe8.","$◆3♪7へ░61♥✽▒ソ♥3z60","$#u87/xvメ5xn5웃tメ6xeメ{n48%/xme^pb●xad8.","$s5あs018cxsさ8k","4,7,8,9,19,22,26,44","$z5⌂さ.█5ヘrpf`♪","$Ao,Obax>d^モ= Tfqe!qe^q!grkh=スx749T>IIBxBSB,!F'j!eャb, F'ii!pqlm!efj,▒ロ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfゅ, B8!dfcq,▒/の","$BSBxVlr!`^jb!_^`h# Vlr!ゅクiv😐4⧗,▒░429T>IIBxTb!ib^sb!qldbqeャ, Kl!jlゅ!nrを^p,▒ロ","was destroyed.","$zろんノcu~","$#u8%/xv8%░tしxe87xsuあsvあ^>メ2zn78c","$zミんノcu~","$#u8%/xv8%░au8%1xav8%{_>8.","$zさんノcu~","q10:12|flash:3","$#u8%/xv8%░tしxe87xsu8+/,4xsvあ^>メ2zn68q","$z00んノcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01んノcu~","$z0なけ⌂/り|ち☉01😐bや3😐bふ3}ゅ`qcfiiて9ほ`0c😐bや4}iモbて█3ˇ^ふ0ほむb/ほ5/`|71そほ_1^4}ゅ`qて█4ˇ^ふ1ほむb.😐aふう02や7|7そゃ5ˇbふ6ˇbふ1つ}`fo`cfiiこい002/い1✽ˇc005マpbq♪█+/|_^や2ˇ_ふフほ6/_う46そほ`0a😐aや5うc_とほ6◆ヌむb|72/a.ほ6やイ6aやう_1や+7😐aふ7うc7チ|a`おほ`や|_cや😐b◆|73/6","$ケ⌂1りけナ⌂3😐1おz◆}iモbて","$z+フなけ█4り|や☉1⌂.}`fo`cfiiこ","$z76ハ.は1つ}`fo`cfiiこ9ˇゃミ}`fo`😐`ちオはい`/^オ⌂カa✽こュ5😐a☉☉|お✽7}iモbていc✽07|⧗✽3/ˇ◆a","$zbjfqqャ[faibな█+6りけナっgこ","x:18|y:20","gr:0|cam_y:0","${`^jャ^の⌂3}`ip▒","x:92|y:4","$ロ⌂キマクq~⌂39.😐6フ6.ハん4⌂4█74ん0|る✽オノpmoス","x:111|y:56","$ロ⌂キマクq~⌂39.😐6フ.つん0|る✽42😐1ち{ppmoス😐1✽ˇcや74ˇc/^ほ_そz42|ちふい🐱_","$ロつ⌂ネ⌂ネなりナナノpmoス","$zオ⌂4ュハなりナ♥こノpmoスつ⌂キマクq~⌂39.😐6そ","0|8;0|8;4|pal|2","$z74ん0|る✽オなりナ♥こノpmoス","$z6⌂.マク~","$ロつ█42█42なりナナノpmoスュュマク~","$z6⌂.マク~⌂2█7😐◆`.0█3.⌂6⌂0なりナ♥こノpmoスュュほc◆フ😐さ6","$z74つん0|る✽+0なけは3り|ち⧗2は2ノpmoス","$ケり⌂4⌂4ナ♥こ♥て♥て♥タ♥x5ノpmo▒.","$zAO,OBAはは/ュマoモqこな█7/😐`✽5😐`おz0⌂3⌂03⌂6█3}ゅ`qて","$z1⌂4な⌂5り}ゅ`qcfiiて","$ケは⌂ソ⌂/マoモqこ█pm^`b8!cfゅ!!!p8!bufqい◆6ろ█5い🐱^","shells ","$ロ}`ip▒█QORB!BKAハ6ん0⌂/っOこつ⌂キマクq~⌂39.😐6フ.ん3█34ははノmoて","${mクqの█Tb!ib^sb!qldbqeャ,ん.ュ6█5っOこ█C8!Mi^v!^d^モん6⌂✽█4っOこ","$ロ}`ip▒█VLRO!CFK>I!DFCQん2は.█5っOこ","HALF BOSS HP","COLLECTOR","$z>-A8!PBIB@Q!!C8!@ELLPBは.⌂ヨ█5っOこ","$ロ⌂キマクq~⌂39.😐6ソケりん0ん0ナ♥こ♥て♥てノpmoス","$#u8%/xv8%░^>●░bP8%1","$ケつりけナ|⧗☉2😐`ミzソ}iモbて","$z74█74は2⌂4なり😐さa1ノpmox7","$z42な⌂6⌂0りナ😐さa2ノpmox7","$uメ6xv86zt●░eしx^o●x^^8puxilメ6xefメょ","$u●4{vあt●░eしx^o●x^^8pvxilあef●3{n118+/","!x:$1|y:$2|ar:$3|temporary:t","vy:0|vx:0","y","aA:360|bA:0","!x:$1|y:$2|ar:1","${`^jャ^のマクの9😐1ユロ}`ip▒","fourth_end","$z#なは.ュマoモqこ","$z#な█+4りけ⌂.マoモqこ","$zc8!abifsャな█5りけ█5マoモqこ","$ひひcちち3c3ひひひひ_🐱43む4_🐱3cふ🐱3ひひ_cミa^ミ/c6🐱4_む46🐱3🐱46cるˇ2そ4🐱4cむ44ほ2ふ1c53ミaゃ7/c3🐱4c5ワ◜3ˇ2ミ2🐱4c51む42ˇ2ユ◆/^3ゃ^◆ミ/c1🐱4357るむ41ˇbろさ◜15cヨむ40ˇb03ワcゃ4◆/い003◆◜ワc.さチ🐱ワ◜◆る🐱75む7むい^☉1ヨ3う12✽◆◜レ2.0`む0`2🐱む4◆る◆53さ26◆53/い^/_1🐱`0む`3🐱`0む`1ほさaリ6ほ🐱^7c1ゃ2◆aい`☉2`3ょい2お2🐱41リ5b/61🐱41い^ミヌ4/63🐱4◆`6◆◜2イ0さ^いbおワ1.0`む0`1う02☉4🐱4🐱`6す4イ36おゃ2◆aう6^☉1う66☉むb64う6^⧗2a73うabそむ/61.041ゃˇ`そイ16◆む/6さオレオ0い🐱aフそ12/^◆131ヨ71イ^🐱cむ/6さ2い4ろy1/`とい2ミヨ2a^フ1c7🐱47む47🐱36リ1.041リ5ˇbチ3🐱5オす47む4🐱オレ3🐱36といさ_5ˇb/c7⧗66ˇbワ◆◜5む4/ˇb☉^✽67🐱3ひひ/c1ヨ3◆a7◆いろa3いろ`さ◜3む40いさ_チ✽3い4おチ1ヨ312む13◆/い^ミy1^6⧗い2ソ`🐱41む4`ˇ6やゃ3◆チ◆333ヨ31ゃca🐱4ワ◜aˇ^ろcち🐱3cる◜6y1b6✽/c◆33◆7c33/ˇ2お|7^おˇゃ/y37さ6","$#u8%/xv8%░su8%1xsv8%{^>●◆x`8%3","$s018cxafクld8kxafクld[nrbrb8bxdS8k","HALF TARGET","vx:0|vy:0|aM:t","$c.|.0ひちちちゃ3◆そフ.さ3.さむ0010さ5ユレヨ0005◆る22ヨソ21ょヨ.031ょ🐱4/ほ2✽すほ4/aレ0ろ1フ◜ほ6ユ7ほ6⧗◆るす◆2ゃょレ🐱ワソユ0501レヨ.005ユフる22ユ.021ょソ31ょゃ✽3ほ6/6さゃさ5ソヨ00ほ^✽レソワ◆ほ`ソそ/6ろ✽う0さ^す3ほbと0さ5101ほ^と1ょヨす2ろ01.021るヨ.0411◆6ゃ✽.|7b☉さるょそょ.さヨさ50ほ`052◆6/ほ6☉1ヨ◆🐱32🐱3🐱2◆3ゃす3◆1◆◜◆ヨ◆ゃ◆◜ワ|`bち12る🐱23す322す2る🐱チ12る42る42る621そ2c.カ`⧗ろる◆るす31ゃ3す3さろ|✽ワ0|✽ちいリ|✽ふ◆1/cちす.う0^☉エb⧗す7る☉るさるさる☉す7エ2✽ゃ✽ゃ.😐6ソ3とい6✽03ˇ🐱a7るさ|✽お🐱3◆/う^さ7ゃ☉ろ✽る2◆3☉す3す`さるさとさ✽/エ4✽6そ.😐2◆7さと4😐4と`さ0|✽と3◆.う`^☉✽🐱1◆`✽ろ✽☉るす3す3ミす3🐱ミるさゃ/6😐リ|_b✽😐2ふ0い2✽ソおう1さ6/`😐4☉3.|とそす7✽ろcちゃう5さ6う64⧗.|6`お🐱7す`るす33🐱7る☉◆そ/うc2✽7る☉◆.ろ|b2✽7.さ_.うcb✽😐4⧗◆6ゃ13とる✽ゃ☉る☉🐱1|66ふそう32✽|ょ✽さとさる4🐱`0ヌ^と🐱`0ヌ6☉さお/ヌ2ふさ✽そ◜13とそす`イ52✽ネ☉/6と26ミ/`☉と07と07と☉🐱11☉と07✽☉✽☉と07ネ☉とミ_😐🐱70`ミネ3`/6☉とミ16cち🐱1ょ11レ21ソワ.さ5ソレ1さ50さむ2レ2🐱ろ1る1🐱そ2y1c^⧗ユょ31.さ500010さむさ1ょヨる🐱03レユるさそフc🐱4ヨオヨオレ◜ヨオ11cレう1さ7チy3b^⧗0^るさおるヨオ15c✽ゃ3さ.ˇ2おす^ちチ◆/_y2ソ✽cと🐱3🐱y2`さ^c🐱cさる⧗/_チ◆13ˇ2チ.03🐱02チ◆そょゃc☉.03す2ˇ6ふ3さるろチ◆1/c☉🐱3◆/ˇ2や.0y3aさ^|76☉7🐱3◆0ˇ6ふるさほ`◆ˇさa3🐱3む3🐱35c🐱y3ab⧗3そ🐱1◆3ゃc🐱◆ヨ😐2お1ソゃ3ろす◆るソ🐱35/cレ3🐱33c.0イ^6⧗2す2る12す/c🐱む41む1ワ◜レょそるゃ15オユ0む2🐱ろ1504ヨ0む21/cゃ31ゃ3フ2🐱3y4``☉3y3オ✽2◆🐱/c🐱32🐱2すそ.カ4✽ょ0y4c4☉さょ🐱ろるさろょゃ◆エリソ1む2ゃワ0さ5cヨ🐱3す2◆ょ1エゃaう`^✽ょさるゃ🐱/エろ3.さむ00む2ろレ.さ◆2cゃ.03ゃるょす3/y244✽/c🐱2🐱1`✽/`エbとす`/a✽ふ✽と/ヌさ^2ゃ/`0a✽とゃす2ろcすチy5a6✽ろょヌ6⧗|b🐱_3|b🐱^す`さょす`🐱16ヌ2☉aす2そょとす7ネイ5^☉`🐱ろょとゃ16ゃcすょゃょろフゃ22ゃょc🐱3.|b^⧗^とヌ2☉🐱2✽ヌ2⧗✽0y63^⧗`ヌ4お◆6さゃ🐱|7リ0|6b☉🐱/_⧗おc🐱2ゃフろワヌ6✽|b6✽す◆2そおう4🐱73ゃふょすaヌb/^と.|6🐱7すa.|62⧗`そ😐b☉リゃお⧗お◜c🐱2ゃ22ワろ/うす6イ02✽◆2ゃイ32✽36と✽むフふ🐱1◆`ょ☉さそフふ🐱11とょとょユソフ✽ょ😐2⧗1cょ13🐱チゃ43ょゃ22ゃ/エ2☉ヌ4✽2ヌさ_✽ょ1ヌ4や1ヌ4チリ🐱ユ/イや⧗😐4☉1_ょ1◆27◆2そフろす3そょそょcゃ34ヌ🐱^`2エbお0`/cとょ☉ネそ😐さ_ゃ6ミソょ🐱1`/cと🐱16そょ2◆2そ32ゃょ/う2リ🐱3.😐さ7ヌ🐱c22◆3ょむフゃさユイ7リ1/😐さ^フ🐱1032|と☉3ょ33す◆ヨ6す3イ`リょy2`2✽ろょc.033エ`⧗.エ`と1🐱エ`ち1ゃ1ょヨレ10ˇろさ53さむさ🐱cチちレ.さ22そ2す3🐱1ヌゃ02る1ヌ020_🐱1cレおょ4◆3🐱2y1^さ7_2|a6☉🐱ワ🐱2す302ワう54✽1/😐2✽05さ13ˇろ3る3す0う2`✽52す332cゃ3_y2`6✽3ろょるゃむゃる🐱ろ◆ゃる🐱3◆3🐱ろ70😐^☉さ|^^✽う14✽むc/`ちレ.0cちレる055c01さ3◆チ🐱ソる◆チcすチ◆ろチさそょレチふ✽/`y554✽🐱`む🐱む12🐱む🐱3ちる.ろ3ふ.さ3ち13ふチちる◆るふˇ2✽エさ6レる◆ろるレ0ろ1ょレ03🐱0エさ7レ_さ🐱533レ◆ゃす5◆る.0さレ3.|_6☉/カ4ふさ3y3bリカ^☉1y53^✽y6ソ✽すさ5`レ5◆お16る00ネ20y^^^☉3そ|と⧗c🐱5ソるフそるカ2◆0カさ^3.0`🐱さ50さ🐱5◆そ◜ソすソさ33エ🐱_1◆3🐱そc🐱5ソ|_さ7カbそそy7ソ✽レる.0053🐱00エ4ワ7エろ500エ🐱^ゃy^と⧗エさc◆🐱3ろレ🐱ユゃ🐱ユす1ゃょ1そ1ya/b☉_そふ🐱0y4/b✽😐4⧗73ヌゃ🐱ユょヨチ◆ゃ🐱そcち🐱そ.ろ.さ5そ1エ2☉ろヨそ🐱5イ_`✽や/c🐱500ろょる🐱yba^✽y77`✽むレソワさるそ01ょ.さ3ょるそヨレヨむワソユゃ🐱130イ22✽ゃ3◆レ🐱ワ11151135フむ3む24む🐱1カ`✽レる◆03ゃ01ょ.ろ.ろヨるゃむワソ01レる◆チう34✽y74b☉2す2🐱ワ11ょ0511ょ25フむょ2む3レ31ょヨcレゃ1.さ3レ.さエ`⧗103ろレヨむレ.さむ001レ.ろ3す3ヨょヨ03◆ょゃょ|`bチ3.0エ4⧗ヨゃるソレ🐱03そユょヨゃす◆3.う1さ7エbと0さ5さレ03さるす0エ4◆2むさ3う14おソ1.さむゃ302イ`b☉う72ふエさ61115ソょヨ◜ヨ040y`6さ6|✽⧗^ヨ◜⧗オおレむ◜ちオ⧗オち3む1レcレ🐱1そヨ.さむろ3ろょヨょヨゃ◆|a^やソレ11ょソレソるヨ⧗ち⧗◆そお⧗ち⧗🐱0|と◆3ちオ⧗レ◜おむ◜ヨ⧗オ⧗ヨる0_🐱そるおcレ.01ゃソレ◆1そ|c`☉イソ⧗6ゃ3🐱12🐱03🐱チ.さ^ちさゃ/_/^◆そ/_⧗ち◆そ/_る🐱03フるむる🐱13す3/_🐱ろちおcレヨ1◆レ◆ゃょそ/うa2ワソレ11ワ0さ5ソ⧗るさ0_⧗さゃ0_⧗る◆ゃ0_チさそ7🐱うcさ63おゃ🐱そおちお4む23🐱む14む16ょ3す3🐱c333す3🐱23す3◆/|ょ/cる☉/`☉c◜1ょレy`c^☉ゃ1ょ2む1レ5◆24◆2cチ◆24◆2ゃフ/|ょ/_るゃフゃカ`⧗42ユ4む13◆2ゃ62cチ/62ゃフ3|ょお1/い^✽17c.|b4⧗3む1レ53🐱4|b4☉43す3◆3|ょちるさるcる2ヨょおワおワちレ◜ちオち◜ヨおる42る🐱0305チ30b◆✽52さ3レ🐱ワ2さ🐱53る1ょレゃょそ🐱ソレc.ネ0さ3✽ょおレ◜おレヨお◜ヨ⧗ヨ◜ち◜◆1◆ゃ◆🐱3さ00エ4✽5さエ6お🐱1さ🐱53ヨ1ゃ.エbユ/c13ち✽フる02す2る🐱/y`02✽3🐱フそょるゃ◆る1✽3b/イす^る🐱33ワすむろゃさ◜5ユそ/エbユ✽10ネょゃ🐱ろるゃ.ycオ⧗3ゃ/エbち◆ワ.|a`☉.ろ5ソワ.さ53さむゃ5007ゃユエ`ユ|.0ひ|.さ^c5c17132^.001b^1`😐^✽1おc☉36☉1c☉るミ1◆^5c041c14😐2✽ろょいさ6ちレ4c☉46🐱16☉ち171◆^ち453c◜1む40c1い2ちオ1c☉0c26そ36ヨさ13⧗5c04/c◜レ◆0む4/cるさ03い6☉.0cオちミ1c/6そ56.さ42🐱3⧗1c24ワち◜レ◆と🐱0む4ちるさヌ`と2cす3ちレすむcるゃ76.さむ41🐱3⧗/c1425オさとレ🐱ワオるさゃすほ^お1c☉✽るち0む6.05cネ.ろむ4さる⧗と044む3レさと◆0む4るさそ🐱ほ4⧗0c☉/6チネソ^c.00む4◆る.さ`オ5む3レ3い`そむ1_ワチほさ^ち207c17/bヨ03⧗と◜6いbお4c⧗cレ🐱_レ/_ユそcちゃc☉/60c00`cとす7や◜レゃる⧗とそむ|`さ62🐱チ6ち⧗cレヨほ2ふ✽2c015c01ち17◜レそ⧗/cユ3さ5オネょちすむろ12^/|6b✽500|`6✽/c☉✽1cヨネヨ3cヨネヨるさ.さ1チ⧗/c/^11ソワやち/6ょ✽/c.さ13カさb|7^ふ1c213c21るさ|7^✽2c☉/cオやそ✽☉/bミちや1c☉1ほ^おヨ.0ほ`や|7bソオそ⧗3c☉/c2むb1cやワ/c☉2|72ふy_52✽/c☉/61う1🐱7る◆レ◜レす◆^4c☉◜/b151b0むc☉3ほ6◆うc6おひ/cる🐱0む◆🐱◆^1cレ04b54c⧗イ44と16ひ16☉0c⧗5cワ1c07⧗0c/ˇ^ふ1c☉367c36☉1c⧗5cワ0cミ✽07/ˇ`ち2c☉c616☉2ˇ^☉07オ◆.ˇ^ち4c☉0c`6☉4カ2と1オ◆るˇ`そb/6やち66☉7c⧗6cレ1c☉ヨ◜✽◆るレ5いさ_3cるや◜レ◜ちる56☉ちミ✽3c⧗6c3むa16ふい4や1cオるや◜す4ちるそ3い^ふ7c2むa✽そ✽ふ6い`おちレオ/cるょや/6ょる/6そ🐱/6☉/ほさ7^c251b7い^や41c✽フソょ26ゃいろ◜^す^い2と3c✽☉ょソち☉36☉0い🐱_/^レ3いゃそ70ˇ`そひaˇ4お`c☉16☉`😐^そac☉/6☉a😐^そひひ⧗ひ3c4む😐6ユˇ`◆c^c^","$/6☉す^す1ょおす`😐🐱_a🐱ˇ🐱abす`すcす1ょす◆7🐱そヨょ.さ◆`|や☉1😐`⧗フゃと✽るゃヨょゃょ.さ2ヨ0|とひ|とひ|と764ゃやすさ◆b🐱イc6☉^す`す4y1フ☉リさょc.|.さ^4🐱◆リさと☉ふ🐱ミふす4☉おす6ミす2ミすさ7レ◆☉レすb✽るす`✽るす^✽ヨ🐱/6ヨ◆✽ゃエ4⧗さゃす`1🐱_☉すa⧗レ🐱/^るす6⧗い2ソcや🐱◆🐱3😐2とcちょ🐱0ˇ^やcちる😐4251🐱b.さ4すb.さ2すむさ4すむさ2す7.さ4す^|✽お2.い600ほゃ6`い6おほ🐱`ほ6/6い6◆`|6ゃ5|`.ネ◆1|6🐱^0う◜✽_☉◜るお☉.さ🐱c✽◜るち✽😐ゃ3いゃ2ˇ6◆い.さˇ🐱_ミ◜るミ.さ🐱a✽◜るふ✽😐ゃ2ˇ`そˇ2◆ˇ`/`😐`☉|c^☉6ゃとお1リ☉◜お1リる⧗お😐bミ😐2⧗ˇ6フカょ_イ^4ふうb40`イ^43.😐リˇリイ^44.|`🐱aう^`☉む7◜るレ☉.さ🐱_✽◜るおイ44☉😐🐱bいゃ2ˇ6◆い.さˇ.0`|6ヨcイ^b0ろbょ.|◜ユレや◜す`|✽お2🐱/b◜いゃ3◆c◜ˇ🐱bい`◆ほ2ろいゃ5カ`フい6ふ3ち◜す1ˇ6⧗|b.さヌろ4エろ6い^/^い002ˇ`フ|a2や|や✽ゃち😐b☉|✽と|bさ63ちょy24^7`✽る✽お😐🐱a4お/|_2✽3|aさ_う5さcイ52☉む😐🐱^|✽フう3🐱aう1`◆/イ_6や^|✽おイ5`12イ/^ふエ`ワイ6🐱cヨう^4フ✽☉ょおう1b✽😐🐱_う0^✽😐リい.さˇゃ.ほ.さ|6レaうc^☉1うcろ0y176ネう6402y1_402y1c4/`y162ろy172/61ちy43さ_1ちょイょ✽イbヨ4y2ネフ|b`フイa`◆イb2/^y33^さy25604y3400by42ろ6y34`0`y3441^ヌ4☉うa424y1`2b^y3_b/_y`cろ.|.0ひ|.0ひ|.0341🐱`⧗ちると☉ちゃ☉すbゃ.さ🐱bゃと✽ふ🐱/6ふす4✽ふす2✽ふす1✽おす4✽おす◆6お😐6✽◆✽☉すさ6☉|や☉2|や☉む🐱◆6レ|や✽/|と✽3すさ6る|や☉4|や⧗◆✽ヨす2✽ヨ◆|◜オるす6ゃさ☉2🐱2や✽るおや✽るすc✽るレち✽るう/6や◆.02🐱2ゃ✽ゃ⧗ゃ◜ゃすさ2y17^◆3🐱12🐱`✽⧗ゃヨ☉⧗ゃ⧗☉とそ/^ゃ✽⧗◜い6やa🐱12リふ✽す1ふ◜🐱/`ょカbや4リ2リふ⧗す`ふ⧗すcふ⧗す2や✽いさbさる2.","gr:0|cam_y:64","ap:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hm:n|aM:f|q37:n","aM:f|q16:0","$ロ⌂キマクq~⌂39.😐6ソケつん0|る✽2ュ2😐1お{ppmoスいむ6.","$ケりナはは♥こ♥てノmox5マクqの","$ケりんなけハりけナ}ゅ`qcfiiて","$z+/なけハり|や☉😐`や3😐`ふ3}ゅ`qcfiiてな█4ˇ1おケナ⌂0}iモbˇ6チz5マpbq♪","$z0⌂11⌂マク♪ん⌂12😐4ふケり}`^jャ^~","$ロ⌂キマクq~⌂さハ6ュ⌂.なり😐◆^{ppmoスいむ6.","$zc8!rkilンな⌂0りけ⌂/マoモqこ","$zt8!ゅsャpb█+ソなけ█+6り|ち☉5マoモqこ","$ケりハナけ♥こけ⌂.マoモqこ","$ケ█34りナ♥こ♥て😐🐱7{ppmoス","$z2な⌂01なュ}iモbて","!x:$1|y:$2|aF:$3|aH:$4","deploy_s","!x:8|y:$1|w:176|h:8","$ロ█74は2は6なりナ♥こノpmoス","$zそ0⌂ソなりナ♥こ😐🐱7{ppmoス","$z0なけハり|や☉6マpbq♪","$ロ⌂キマクq~⌂39.😐6チ74█+オなけ█+6り|ち☉2はノmoていb✽.","$#uメ6xv83░t●zeしx^o●xkbuq8%/","`",".","$z/な█43}-~ヘモ~","$ケは}-~っio▒","$ロ,🐱/なは}-~は}Z~♥|や☉😐6や{えノnoq▒ヘ^u~","$░たvッeけよvま}▥p▒","$░たvよvまよeま}▥p▒","$░た^Jわ~ッejキわてッuよuよtけセ~ˇ3◆▥ˇ🐱70きuム~わ~/も^E⌂};;いc☉4~4.なト~つ,/エさ7z/い`お.⌂まほ4ソ/ほ4ワ"}
cb={}
da={["empty"]=function()return{}end,["[]"]=function(a,b)return a[b] end,["+"]=function(a,b)return a+b end,[".."]=function(a,b)return a..b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z1(ak)
local ae=aJ(ak)
for s in all(ae)do
if s[1]==6 then
s[1]=0 s[2]=z7(cZ[s[2]])
elseif s[1]==4 then s[2]=da[s[2]] or _ENV[s[2]]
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
local ap=a(unpack(st,bj,n))n=bj st[n]=ap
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
for aU in all(z3("$ケへ~05⌂キノmifq♪",aW))do
local cc=z3("$ケへ~11⌂キノmifq♪",aU)local v=cc[2] local cd=sub(v,1,1)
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
if z3("$ケり}$▒⌂まテ",b,bC)then b+=bk[ord(ac,i)]-1 i+=1 end
ae..=sub(dc,z3("$ケは◝~⌂け",b),z3("$ケは◝~はけ",b))
end
return sub(ae,1,#ae-bk[ord(ac,2)]+1)
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|/x1/.웃z]p.^|09░93]`^_8z|1y/)~._]g▒x;~}えx20.84🐱.90//▥x.c█.x3.`♥▒+~}w★●x.█0cc.a94|2}にか85.]f∧z.bxzせき8{♥~.3❎ゆ0/❎▒lq█1}c./ob.2kをy0ア▒|4/4|3}ウ^i/▒;くp…▤らx6}:/0x4/3●▒}コぬ1♥♪▤し|506}p█2★…/2}j81}m/7}<80fkあ./1.1]o🐱6웃た.5z./5れ/^a∧たbo█6サ[.4}("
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
function z9(aq,an,df,bl)
local dg=bl and aK or aL
for b in all(an)do if b!=df and dg(aq,b)then return true end end
end
function ff(aq,bF,bl)
local aa=aq.aa local az=z3("$1き0よ^oナ◝~け",aq,aa,bF)
if z3("$ケ∧░efム~れ3ナわ♪9ˇ◆aコ",az,aq,bl)then az=aq.hi z0("$pメき^oヤ⌂ま",aq)end
if z3("$ケ∧░ilセ~れ3ナわ♪9ˇ◆aコ",az,aq,bl)then az=aq.lo aq.ar=1 end
aq[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aU in all(split(ac,";",false))do add(ae,ce and ce(aU)or split(aU,"|"))end
return ae
end
fg=aJ("$61♪░0{6⌂そ~{6⌂ミ~{6せ{そ/~{6ハ5▒ネス█33▒ネス█41▒ネス█5ケネス925ゆ1░10957ゆ1░10█57♪░1091░57♪░10⌂05き/な05き/∧ソ5き/91▒05き/925♪░/6▒0へ3♪░/6▒0へ{57~3~3つこ5こ5")
function fh(id,x,y,bm,aD)
return z0("$f…jをfcp[ゅンvキ82ニ~つubすュミ0}d_♪★い^そ8.い`✽み2ねタホxcd▒ねこ●これ1♥タん}XY~▤ヤu3c32つub.マlhb~ニい🐱7/}XY~♥タは|ち⧗2♥タハ😐1⧗0ナ♥てヌ1ふˇ◆7{w1スヌ^ちヌむ7",id,x,y,bm,aD)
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
return z0("$p●てホxcf▒ねタ●て⌂🐱セ~わ▒はヲ⌂ニこ♥てりナ♥タ♥こトタ",dh,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
bd=z4("af:50|bo:25|jump:0")
z0("$p웃_axn01あオは◝~★웃_axgrjmあ0つ,14◝~9い3✽つ,る})い7✽ノnoq▒")
fk=aE("mass:1|ap:1|w:6|h:9;mass:2|ap:2|w:7|h:11;mass:4|ap:3|w:8|h:13")
function fl(aV,cf)
local bG=false
if aV==9 then
while stat(30)do
local ch=stat(31)bG=bG or ch=="f" or ch=="F"
end
end
local cg=stat(28,aV)
local ah=z3("$ケヲりわ~91♪こキ",cg,bG,_ENV,cf)
_ENV[cf]=cg return ah
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bH()
return z0("$f…^fへて}#くわ♪9😐6☉4😐6⧗z1ッdbつム~ホラ8み1ヒ^C…^C⌂.まめ😐2⧗.セ~●4😐4✽a⌂テ86シclのみチˇ2と3ˇ2✽そシdGˇ3ユ0ˇ3☉2ニx5}df▒みチ😐さ7el▒み/6★ルdbあ1.▤あろぬ6▒")
end
function fm(an)
for h in all(an)do
if z3("$/x▥な}ag▒}^I~",h)then
bH()
z0("$pルvメきv⌂6.ム~れ5もンんテわ♪な♥xbS😐4⧗z59ほ4✽ほ2⧗/♪も^E😐5ユ/xvッeまれ3😐7☉/xeヲュけ★ルsvルvよvセカ6☉ロ∧_axgrjmカ7お/😐4⧗",h)z3("$/x▥へ~12ぬ3~")
return true
end
end
end
fn={"was destroyed.","was chopped up.","was shredded to bits."}
di=aE("x:16|y:26|ar:1;x:176|y:36|ar:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dj(h)
return z0("$oしスよu⌂けよvヲ⌂ユよtはまよeˇさ76ぬ{3",h)
end
function dk(b)
return z0("$p●♪…_kねこあ/め●こナ}$▒セく87ね~ホ♪こめメきu∧░uムくわx59😐7✽/xtけ∧░u∧0😐さ7{:く85ラ●~み5ねこ●こ⌂けみ0",b)
end
function fo()
return z0("$f…^fへx7テホラ8み1ヒsさ…ckん}oka▒っio▒⌂け}XY~ヒ^fしx7★ル^Jあ/キヒafクld8.いさ6F8.め…ンハ}#く●/ニ▒.ト▒みそ")
end
function _init()
return z0("$サork8.▤ヤu3c0a⌂マlhb~シcmのめあ4ノq^q▒へ▒/テ87▤●のへ▒0ぬ3~ヒsそ8.キヒdCあ◆.シcsのみ03エゃ11エリソシdDˇ`/^2テれ29😐c◆3ほ_✽ろシ`@|aろ3ˇむ^.ヒbjし▒4ぬ{/▤ヤu1◆.9|☉ふソ🐱}ゅilン♪ニ▒5ト▒シ`?のみ0|`ろ76ヌ`☉3シdaのほ6ちgメ3")
end
function fp()
return z0("$f…_K82▤ヤつつu1す}ゅilン♪★ˇ7✽.み2め…^fへx7}#く85ヒork8.み5▤●のへ▒7ぬ3~ヒcG8.ヒ▥あ6.█70}ai~いむ7さいむbsフあい^✽ゅ`v`iャし~/ぬ{/い_⧗0い_✽`らarい4☉dSし~1ッuは4けッv⌂6まぬ{1カ2⧗2|6c◆|`4☉s08.ˇ6⧗3ˇ6◆/あ/キうょ✽[_bclゅあネ█7ノq^q~▤あ/}`A▒め웃ork,`kxモqolメ4ヒqrqlofク8.み04ˇ^とabifsャvホ|^さ7そ8.|61ちsソ😐2おgホ.シcSのシd^のニ~4ト▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fq(n)
return z0("$oツつ,3セ~わ▒⌂れ59ˇリ6ˇ🐱c0ヲん",n)
end
function dl(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fr:0|ge:0",x,y)
end
function dm(dn)
local ar=0
if z3("$zネハノq^q~")then ar-=1 end
if z3("$zネ█5ノq^q~")then ar+=1 end
z0("$pルsu|✽✽つつ,6まなん,0◝~9ˇ6✽{にˇ^☉jfa♪け",ar)
if z3("$z22へ▒44っi~わ▒ッ^J")then
z0("$pルsvヤなま∧_axgrjm◝~",dn)z3("$/x▥へ~13ぬ3~")z8(17)
end
z0("$pルcoヤッco⌂まヘ^u~")
end
function dp(bI,dq)
z0("$pルqゅン|おおッuけなま█4}&~",bI)
if not ab.aM then z0("$pルnオ|☉☉⌂け")end
if z3("$░た^Jわ~なキ",dq)then ab.fr=5 end
end
function fs(bJ,p)
return z0("$p●♪ホxch▒ねこあ0つ,76◝~∧1xj^pp}-~ノnoq▒ねてし~5∧░u∧1xtはˇ^☉に∧░v∧1xe😐`ユ1xt∧1xe∧░^o♥こヌ6お^mぬ{5▤…^q♥て}ンa~め웃░qbjmlo^ovキ85シbvのみ5ラ●て",bJ,p)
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
return z0("$`し~6よuよvよtよeりトタ",b,c)
end
function fv()
return z0("$f…^fへて}#くホラ8み1★ホxork,alkbxン8.キめ웃ork,`kxdfcqp😐7✽●/ヒ^fし~7ヒdfcq[^dbヤ😐1✽Aあ/▤あ2ぬ6▒ラ8かほ1ち1いリsユあ1.")
end
function fw()
return z0("$f웃ork,`kx^``fabkq82ヒ^fし♪/ラ8み2▤●のへ♪0ぬ3~★ルsuヤニ♪1ト▒")
end
function fx()
return z0("$サ_J…_J⌂けめルn1585▤…▥つ,14⌂}`h♪シarの▤…_kっj▒ラ8み5ね▒웃ゅ`v`iャxu9|ふおtは}-~け∧▥😐むcにね~ルu★ルuルuつ9.ˇ_✽なッuまはヘfa♪けほ◆6sほさ7/エ7お░たqゅン|おおッsuけ█4}&い🐱^vルvッsvう0^⧗|acや|6🐱bv|✽✽ˇc✽う5`ふvッeヌ2☉◆6ムく●6ヌ^⧗z◆6ˇ`⧗にう_◆^4♪2ぬ3~み/6う_🐱^f|c`⧗/ま}▥p▒⌂セ~❎xう2b☉^Jメ0シctのみ00")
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
return z0("$サdoヤッuッtは}-~け█42ま⌂70⌂ネまヘfa♪ヒ`^j[v…^fへ♪3テわて9エ`☉v█むほ1おk~ヲつ")
end
function fy()
return z0("$sル^J]sルu]m●~]mツ▤あ/}aj▒ね♪ヤ,14ねこあ/ハ}-~ねてあ/ねタあ2め●て♥タセく827ねx5ルvッeけ▤…▥ナ♥こ}`h♪めルuュセ~●3ˇb⧗4♪4ぬ3~みチい🐱^░たtけ⌂62ム~●7★ルuあ/62ˇ_⧗に😐`✽suヤみミカ2✽v⌂4セ~メ1ˇ^✽vあオい6☉vヤッsvヘ^u~かい◆_^Jあ/キカb⧗う◆と⌂✽ムくわ♪カ2☉ロムくホ2ねスうち✽{ahカ1⧗n15エ4✽わ~♥ス😐さa1♥x5エ`☉:くホ.|a7ふ✽|76⧗+う^6と4♪2う5^⧗11め●スホ|bむ7n15●スみ11み12|7む_822イ5む6n15イ6さb◆]m●xう^4お░7うa◆6u9|ふ✽7うaa☉う_cとヘfaイ16とケ.}#く82|7a☉うac☉21み22め…_kっj▒825み27み25ねて●て⌂けみ7▤●~な}am~シarの")
end
function dv()
return z0("$f…ンんムく82シeqのラ8み2め…^fへタテれ19😐6☉15😐7/66テ86シdjカ6✽6ね▒あネ⌂7ノq^q~ヌ◆`3カ6⧗ケなわ~もm[_bclゅキメ0ヒqrqlofク8.ヒdC웃_ax^c▤●のへ♪7ぬ3~★ルu웃ゅ`v`iャxu9|ふおtは}-~け∧▥😐むc+ほ^⧗vあ◆6ッeま▤…▥へこ.ヌ_⧗1xork,alkbxン8.|``✽シctのシarx|`^✽|c3✽ˇ_おo8か|c`⧗ˇ◆7ケめうちや05シcIう64✽05う4bと7う`4/6/う`4✽1/|`6✽い🐱cケもcmヲもdaっH|^1✽1|7リdSホ2シc@のみ1イ44ふ1.エc✽24ヒ_J…_J⌂けシcvうミ☉sユ|✽✽⌂}+イ2`や|^b✽82/ラ8み2|7リsユつセく822ヒ^fしこ/み22ラ8み24カさ`2う/6☉3.シcuう37✽3.|aさaイ`6✽832シcCˇ7☉|c_ふ3}#く835ラ8み35う.ろ_pルdbヤッdb|ca⧗ヘ^uう0^とうやフ41ラ8み41めエ1⧗14}&~█|b3☉45シokaのっn▒91xafxkbuq[mloqっpxイ6^✽😐む78イ2b✽ˇ7とにみ45イ3◆6q⌂イa2✽}emう_c⧗C∧_ax_lムイ5◆60もs/い3☉853イと☉/y12_ふ/のへこ0y1cさ`zcy12_☉~6█y261おpルsu8.う^7✽53▤…`gつ,✽っq~めあ7へこ1っi~857シc>のみ57|7む72ヤもsフう^^ソ")
end
function fz()
return z0("$oル^Jわ♪も▥もゅ`v`iャ}^H~")
end
function fA()
return z0("$f…qrqlofクれ0もsソキれ1も^fへて}#くれ0っwのˇaフCつセくホラ8み1ヒdC웃_ax^cもdCい1✽{えヘモ~ヒ^Cヤヒsフあ1.▤あオぬ6▒め8ほ6☉_ax^cムく●.シcsのみ◆")
end
function fB()
return z0("$`…ゅ`v`iャ⌂キ}aR~ね▒…sフつム~ニこ2せいa☉xu|ふとvなわ▒█5ヲ⌂/トこめツしニこ3ほ7/_|ふふz6けも_Jん}&~けカb✽gしめ…qrqlofク|a7☉3き/っwのわ♪も^fへてテ●1め…sソˇ3とCうヨ⧗●.ニこ4|_aミtは}-|7c☉z10ま|a6や{w1♪み◆ね~しこ5もdC},,~へこ6|と✽░_ax^c😐_お7},,~ニて.♥エ2や|77/c/~}$▒は◝x|^6/^2みユ")
end
function fC()
return z0("$pツ…s01わ♪つ⌂.まれ1ッt😐6✽えね~あソッuなけ⌂70⌂0まヘfa♪め…^fへ♪3テわ♪もs.⌂3.ム😐^ユ0むセ~83ね~…do█42けみ3ね♪ルv⌂3まも_Jは3}-~ノモ▒ん◝~け|^6そ#く87ね♪あ04ナ⌂ヨ|a`☉g87★웃dSxu웃dSxuり∧dSxuまつ,オエ`ふp웃dSxv웃dSxvナ∧dSxvい2と0い2と")
end
function dw()z0("$ョ…_Jハ}&~はセ~わ▒⌂5ヲ⌂6∧dSxuもdoまっio▒█7ま∧dSxvも`^j[vˇ7そ4😐さ^e♪")end
function dz(bK)
if (not dA) z0("$ョし~/6つu`すはょ6}d_♪")dA=true
z0("$ョヤu3c32つu`.マlhb~")z3("$4~14なつテ❎x😐◆63ゆ3な█42ˇゃヨ0❎の😐a⧗w1~",bK)z0("$ョヤu3c32つマlhb~")
end
function cm(dB,bL,c,bK)
return z0("$`して/ナなト♪め●こ82▤●こ}aw▒み2ねてあ67ねx5●~へて0⌂キノmifq♪ねスあ/め●ス♥x5}$▒セく●1ねタホx5スニて1♥タ♥て|6c✽p●て●て█5けねス●ス⌂けみ5",dB,bL,c,bK)
end
function fD(as)
return z0("$`ツ⌂}XY~なは|ちや1|ちや2|ち✽{`jこニて2ト▒",as)
end
function fE(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fF()
z0("$サs.…s.⌂けヒ_J…_J😐^⧗")
local t=v0
if (t==270) z0("$サs/あ40もdoけヒs0あ◆.も`^j[vけ")
if (t==450) z0("$サs1ルuュけもdoまヒs2ルvも`^j[vまは3ˇ_や3カさ6ほ6フ4ほ6ワ")
if t==180 then z3("$z5⌂さ.█5ヘrpf`♪")end
if (t==90) dC(18)
z0("$ョ●xcLつっq~]😐6おMつ,ソっq~")
if t<270 then
z0("$pルuルuつはま∧ゅ`v`iャxu|ふとtは}-~け∧▥😐むc+😐む6uまはヘfa♪け")
elseif t<450 then
z0("$ョ●x▥つつ,ゃ6ま⌂}`h♪")
z0("$pル^Jあ/キ★ルnオ|☉☉⌂け")
end
if z3("$ケはむムくわ♪なハ3.セ~",t)then
for b in all(at)do
z0("$ョツつつ,ゃ0ま⌂}`h♪",b)
if z3("$0きvつ⌂4まセ~",b)then del(at,b)end
end
end
du()
z0("$サcンbヤなハさま█4}-~っio▒█3ヘfa♪",t)
if (t>=555) z5(_ENV,"at:e|cj:e|fP:e|fO:e|dialog:n|aF:0") run.cn.accident=true ai="title"
end
function dD(x,y,r)
z3("$4て3なりナナは}-~トて",x,y,r)
end
function fG()
return z0("$pツ…s.めツ█7.セ~し😐1☉4}&~んセ~83ニて4もaMもs02ト♪み3みチニて5ˇ4ワp●~…aMね♪8ˇ7そえ⌂まめ●~ナセく●1ニて6りト~ね~●~ん0けみ7シmクqの▤あワ9|c1おには.っK♪")
end
function dE()
return z0("$fルcoつム~ホラして7み1めル^Jしラルsu}▥p▒つ,/ム~わ▒へタ.ヲへタ/み4ほ2✽nオんセく87ラしタ0み7ˇ1✽svつつ,3まセ~●0ラしタ1みソˇcや,3ム~●3ラしタ2か|と☉3")
end
function dF()
if z3("$░zン⌂ム~わ♪ッdbつ😐6お3も_Jハ}&~はムく")then return end
local co=dE()
if z3("$░たsu}▥p▒つ,/ム~")then z0("$サs01ルsuつセ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqゅンっio▒")%3*2
if z3("$░z^fへ♪3テわ♪もs.はむムく")then
dG(ab)
return
end
z3("$ロ⌂キマクq~⌂39.😐6そ")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~15なッuっio|ち✽v|ち☉/~もン⌂ム~わ♪も^Eつセ~トタ",id,flip)
end
function cp(h)
return z0("$`しタ5よuよvヲ⌂ユよt😐6ワe😐さ76け⌂まトてね~メきuね♪8エ7⧗tい3◆め●~ナセく85▤メきtは2テわ▒つ|6🐱72も_J⌂6}-~よu█74}-~エbふ&~ハ◝~っio▒ˇさaえり|c_ユzソ6う1◆_|`6✽/~|ca☉jモ~よeっeうお☉/~⌂ネけみ1",h)
end
function fH()
return z0("$`ヤ⌂22っQ~ね~…_kね♪あ/め●♪り}$▒セく86ね▒ホ~♪▤ツ}`m▒ね♪●♪⌂けみ1▤あ/もcンbつム~わ▒つヲ⌂マク~シc?のねこあ/ねてあ0め●こ♥て|74✽/6ねタホxafこねx5…_J⌂まん4}&~ニタ6♥こんもkbuq[mloqまテわ♪♥x5█4セ|_^☉4タ7ヲへxむ∧4xu♥こ⌂いcと/⌂1|b4☉0ま∧4xv♥こ9.エc⧗{w1てねこ8ほ`⧗えみソ")
end
function dH()
if (ai!="play" and ai!="lab") return
if run.fI then dI(114,6,1+sin((fJ or bM)/90))end
local aC=bd.bo/5 local aN=4+aC*9
rect(3,2,aN,10,7)rectfill(aN+1,4,aN+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fK(dJ,dK)
if z3("$z7へこ1っi~わこな⌂キ}#く",dK)then dJ()end
end
function dL()
return z0("$`しx5/もsさ█42|ふ☉{$▒は◝~まト♪")
end
function dM()
return z0("$f…ンんムく82シerのラ8み2め…^fへタテれ19😐6☉15😐7/66テ86シdkカ6✽6ニx50ト▒エ4と7い2✽ユシaIい3✽ユˇ6と1/ˇ7☉6シ`^jャ^の▤あ333っW▒ラ8み/6い`ふ3|_さ^/♪もs.ハ3.うお✽01カ4◆░zs.カむa01ね▒カ_017カ^✽😐7◆そ3セ~わても_Jん}&~⌂まヲつ|`aチメ5シcUのみ05▤…doっio▒なけも`^j[v😐`☉|b`☉0シcEのニx51う^4✽p●♪…^qねこあ/め●こナ}$▒セく820ね~ホ♪こねて…cfへx52∧░^m},,~}XY~]s웃░t]s웃░e]m●x5]m●タ▤●て⌂4う/^☉6◝~9😐7お-~|a2☉ˇ◆`4♥x5∧░uˇ🐱7░░う.さ^░░t∧░eノpmoスねこ●こ9.う1a✽み10シmクqのねx7…`gね▒.う/^☉◆♥x7う/_や3.ねスホx7▒.ニx53へx54つ⌂0∧6x^>まん|a_そ1ヘfa♪う21✽░6xu∧6xvぬう54✽◆ツ.|`🐱a23イ21オ31シcDのか|や✽aCイお✽5イお✽`らatのシaEイ7さbほb☉40め…qrqlofクし/シcJのみ4/み4y17_や.y22aワ2y1c🐱743シcBのいcソヌ`⧗6シcVのみ46")
end
function fL()
return z0("$fあ7へx56っi~●1ヒsオ|✽✽⌂けね▒…qrqlofクへx57テわ▒█4ヲんめほむ7ケム~●0めほ4◆6.テ85|61☉08.キみ5★ホxork,`kい^☉ˇさ_pカ1ふ8.ほむ66あネ█7ノq^q~エさ7.😐`✽22😐a⧗g●0みユ")
end
function fM()
return z0("$pツ…sオもqrqlofクへス.テわ▒█4ヲつけ▤ホxcN▒っA▒めツハテ83ニス/ト▒み/ˇ4⧗3ˇ4✽6ニス0ˇ4チ6ˇ4✽そニス1ˇむ`")
end
function dC(y,dN)
z5(_ENV,"fO:e|fP:e")
for i=1,12 do
z0("$ョ●xcLへス2もaMもs02}oka▒けなュ😐4ちロ,3😐2☉ロ,03まつつ,/い2とにュ█5ほ^ち{w{4}ンa~",y)
end
z0("$ョツれ5もンんムくわ▒█36ヲ█4.んノcu~",dN)
for i=1,32 do
z0("$ョ●xcMへ~ミもaMもs02}oka▒けな█3😐4☉z0,3まは😐6☉/~ん}&~つテわ▒⌂.❎のほb☉w{4}ンa~",y,i)
end
end
function fN(y,t,dO)
for p in all(fO)do
z0("$ョメきuよvよo⌂4.よ^>まつ,ヨ3◝~けˇ◆6z4.ム~わ▒█3ヲ⌂}`fo`cfiiこ",p)
end
if t<40 then
local r=z3("$z/ハ0なつ,6◝~まヘ^u~",t)
for x=dP+8,dP+v24-8,dO do
dD(x,y,r)
end
end
for p in all(fP)do
z3("$4~16よuよvよ`トこ",p)
end
end
fQ=aJ("$Ao,ObaxEbv,スx749Ao,ObaxT>II+B#スx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!モ qe^q!peゅaaャ=スx749Ao,ObaxRpbスx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qqャfbp,スx749Ao,ObaxJlsb*!jlsb#スx749Ao,ObaxDを!qebj!クi*!ere=スx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odモd!pq^qflk,スx749Ao,ObaxMゅpp!C!ql!abifsャ ^q!qeb!pq^qflk,スx74")
function fR(bL,x,y,c)
if (not dQ) z0("$ョしス3つu34🐱つu6🐱}d_♪")dQ=true
print("\014"..bL.."\015",x,y,c)
end
function fS(x,y)z0("$ョあミな⌂0まり█|や✽{ce♪",x,y)end
function fT(as,aD)
return z0("$`しス4なは2◝~りュ}-~}`bfi▒ト♪め…`^j[vつセ~87ね♪ヤハ10まねこヤ⌂22まめ●♪♥こセく86ニス5ナト~ね♪●♪い_☉えみ2み7シmクqの",as,aD)
end
function dR(b,dS)
if (b.dT) return
z3("$ロ⌂キマクq~")
if b.w==4 then
for x=0,3 do z3("$4ス7な∧░u∧░cifmわ♪んなまヲなけ∧░v∧░eトて",x,b)end
z3("$4x7.よuよvト♪",b)
else
z3("$4x7/よuよvよtよeトて",b)
end
palt()
if dS then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~17な∧░v∧░v█7けも_Jは}&~けトこ",x,b)
end
end
end
function dU(p,dV)
z3("$4x70よuよvりトこ",p,dV)
end
fU={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fV()
dW=aJ("$ロ♥の∧.91の⌂}/は}0んナ∧191♪ハ∧2█391て█4}4へ▒95の96の97の♥ロへ~へ♪へこ95♪96♪97♪へてへタへx595タ96タ97タ♥z4♥░.♥4▒♥░/♥4~♥░0♥4♪♥░1♥4こ♥░2♥4て♥1て♥3て♥{4♥6の♥7のせロせ/のせ░.♥6▒♥6~♥6♪♥7♪せz1せ/♪♥6こ♥6て♥6タ♥7タせz4せ/タせ░4せ{.せ3のせ4▒せ5のせ{/せ6▒せ{0せ6~せ{1せ3♪せ4こせ5♪せ{2せ4てせ{3せ5てせ{4せ6タ91/の91░.911の91{.91z/91z091/♪91░1911♪91{291{391z491/タ91░4911タ914▒915の916の917の92ロ914~914♪914こ915♪916♪917♪914て914タ914x5915タ916タ917タ92z4921の921▒921~921♪921て921タ")
end
function fW(cx,cy,aX,aO,c,dX)
local ca,sa=cos(aO),sin(aO)
for p in all(dW)do
if (p[1]<43 or dX) local dx,dy=(p[1]-20)*aX,(p[2]-3)*aX local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aX-1),y+max(0,aX-1),c)
end
end
function fX()
return z0("$pツ…cンbめツつセく82ラ8み2ニx71なはムく❎xいリ3ゆ/⌂ˇ1003なんˇ1002エ700ˇ1/_2な█3ˇ1/^7ˇ1004トス")
end
function dY(t)
return z0("$p●~ヤなはむまヘ^u~め●~█4.セ~82ラヤ,39😐7お-~◝~み2い2☉ソい3✽5い3✽か|と⧗9|◜✽/9い🐱`+カ5◆jモカc✽け",t)
end
function fY()
return z0("$pツ…s.めツはむセ~86ね~ツ█7.}-~っio▒⌂け▤●~っB▒め●~んテ85▤あ40⌂🐱つ,5つュ9.キっTタみ5みフね♪|72ふにねこあ/ナん|74⧗jモ~ねて…s/れ1ッuュけ⌂♥こま◝~ˇ3ソ/こ◝~けねタ…s0カ7とvは3}+カ^/`ˇ4ふカ_フ5●♪⌂.セ~わ▒ュれ5ナは😐c◆7ヲ⌂.▤●てもdoエ`☉4も`^j[v|^4☉.,5つ,1|6`◆な}aV▒♥x5う^ゃ/")
end
function dZ(t)
local dt=z3("$ロなハ3.まヘ^u~",t)
local ea=z3("$z/なは.}-~ヘモ~",dt)
local bp=z3("$z/つなは.まハ3}-~ヘ^u~ヘモ~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*ea,bp
end
function fZ(t)
if (t>=515) z0("$ョヤu4すな█323ムくわ▒つu^すヲつu6すつuさ🐱ヘbj`mv♪",t) return
cls(0)
local dt=z3("$ロなハ3.まヘ^u~",t)
local aO=z3("$z/へ~35なト~け",dt)
local aX=z3("$z/へ~35なト~⌂,43◝~け",dt)
local cq=z3("$z/な█43}-~ヘモ~",dt)
local cy=z3("$░zs2ヲハ3⌂なま◝~は4な◝~け",cq)
local cx=z3("$░zs1ヲ█42⌂なま◝~█42な◝~け",cq)
if dt<65 then
z0("$ョツりナ♥こ⌂.⌂キっTタ",cx,cy,aX,aO)
local rx,ry=dZ(t)
z3("$ロ⌂キマクq~⌂39.😐6フ.なりははノmoてˇ3✽.",rx,ry)
else
z0("$ョヤu4すな█323ムくわ▒つu^すヲつu6すつuさ🐱ヘbj`mv♪",t)
end
end
function ga()
return z0("$`…cR⌂}XY~つu6すつuさ🐱}d_♪▤ヤu^😐_✽ˇ2◆jbj`mv♪]カ3お0カ3とい^☉さ🐱9.キ}d_こ")
end
function gb(ac,cr,ao,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,ao)end
for i=1,#ac,2 do
if z3("$ケわてり█42}&~⌂テ",gc,i)then yield()end
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$ケ⌂4}-~っio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$ケへ~36りト~け",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$ケは}&~ハ◝~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function gd()
if (bN) z3("$ロつつu1す}ゅilン♪")bN=nil
z0("$ョらdcの]|ち✽ケへx72ぬ3~",_ENV)p_before=z3("$zネ⌂7ノq^q~")
z5(_ENV,"aF:0|gF:0|at:e|cj:e|next_port:1|v20:n")
ab=dl(80,lab.aY[1].y-16)ab.ge=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$ョあ0}`A▒]😐1✽ケへ~さぬ3~😐7☉{ddの",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zネ█7ノq^q~")
if v18 then cv()end
end
function gf()
return z0("$サmi^qcloj[d^mあネ▤…i▥へx73ぬ3~★웃iた^Vしx74}^B▒😐む^Wしx75😐5◆afしx76😐5◆baしx77ぬ2😐む__cし▒🐱ぬ{/")
end
function gg()
return z0("$サdoヤッuュけ█42ま⌂70⌂ネまヘfa♪ヒ`^j[vほ4⧗vほ4ふ50ま∧iた^Aほ7フ")
end
function cw()
if z3("$░zン█3テわ▒な",bO)then return bO end
local ae={}
for b in all(lab.aZ)do add(ae,b)end
for b in all(lab.aY)do add(ae,b)end
z0("$ョツ∧iた`r}ンa~",ae)
return ae
end
function gh()
for m in all({lab.aY[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pメきuあ42り█42ま⌂も_Jん4.}-~ノモ▒け◝~は😐b☉cio😐b✽",m,aN)
if br then z0("$pルuルuよuりまけ",m,aG)end
end
local l=lab.cu local ba=l.y z0("$pメき_^●~★メきv웃iたn029|⧗✽3|⧗☉2ま⌂も_Jん4.}-~ノモ▒け◝~は😐b☉え",l,ba)
if z3("$░た^Jわス♥x▥へスよuりよtよeぬ{3}^H~",l,ba)then
z0("$pルvルvよvりまけ★ルsvヤ",l,ba)
end
end
function gi(be)
return z0("$サ^fし♪5ヒs00ツ|や☉.…ckん}oka▒っio▒⌂け}XY~▤あろぬ6▒",be)
end
function gj()
return z0("$`ら`tの⌂キ}ei~めルsu}▥p▒つ,/ム~82ヒs01ˇ6☉ロセ~み2シddの▤웃iた_kっj▒")
end
function gk()
return z0("$f…^Eつムくれ0ッ^Jキれ2も▥∧iた_c}^H~ˇ3✽ホラ8み1め…^Cつテしラ8み4ヒdC웃iた^cもdCも^Cけヘモ~ヒ^Cヤ▤あ01ぬ6▒め8い7☉iた^cムく●0シdiのみソ")
end
eb="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gl()
return z0("$pらork,alkb~8.キヒ^fし♪6ヒ_d웃ork,`kx_ofadbわ▒ハ3.ヲつ▤●のへ▒ゃぬ3~ヒdC웃iた^cエさ6Cヤニ▒.0ト▒めエ7◆●/シeeˇa☉1ˇa✽g●/")
end
function gm()
return z0("$pツあネ⌂7ノq^q~め…^fへタテわ▒なわ~もm[_bclゅキ85シdiの▤あ01ぬ6▒★8い🐱`8.いさ6ラ8み5ˇゃゃ▒め…s/6●0シdmのラ8み/|^1ふ15テ●4▤…daっHエリ13い🐱a6いリ13ヒ_J…_J⌂け😐^✽dあ23.も_dˇ🐱^ヘモう0a☉😐_☉コメいc✽d`…ee}`l`ゅ^qb▒み0い7✽d`メ7|_む6`}`lゅprjb▒}^ppャqうや☉d`}`lpq^qrp▒へx7ヌ1☉6ヌ1⧗.ニ▒ヨト▒みネみ07|^bと23.ムくホ0★웃ork,`kx_ofadう^3とgホ0▤…`@う⧗⧗ほ◆^っH~う4b☉pルdbヤッdb⌂まヘ^uう42☉i▥[qfjb|ふふう6^ソう^2ミs5ヤもs5エ4ユ`らdeのめあ04へ▒ょっi~821シbUのか|や✽dgのy1◜◆#く825ラ8み25う7さ6lう04✽わ♪も▥∧iたba}^H~83y1ょ✽dlう37お`あさy103✽g83うb7✽_J⌂6}&~イ3^と34シokaのっn▒91xi▥,afxkbuq[mloqっpxう_2✽😐む^ほ7⧗わ▒⌂7ヲは0んノcう7a⧗いa☉あ19ほcや{にみ3y156✽^エ1✽ウ}em|64☉`gつっq~めあ7へこ1う67✽4/シdhのみ4/")
end
function gn()
z0("$ョら`^jャ^の]😐1⧗mクの")
if ai=="lab_dead" then
dL()return
elseif ai=="lab_clear" then
ec()
return
end
z3("$4~2.もdoっio▒も`^j[v😐さ7{w1♪")z0("$ョあ/∧iた^AっQ~")
for h in all(lab.bn)do cp(h)end
z0("$ョあさ█53⌂5っe♪]😐b⧗64█76っP~😐7おオ.⌂.😐^◆░iた^Wん}XY~█3っr~")
for i,b in ipairs(lab.aY)do z3("$ケりんテ}aO~",b,i)end
for i=4,5 do dR(lab.aZ[i])end
z0("$ョ웃iた`r9.キ}aO~")
if (not go) local d=lab.ed z3("$4~2/よuよvト♪",d)
local bf=lab.bf
dU(bf,true)
if aK(ab,bf)then z3("$4~20よuよvト♪",bf)end
if z3("$/x▥∧iたba}^H~")then z3("$4~21よuよvト♪",lab.ed)end
z3("$4~22もdCへこ6},,~∧iた^c😐🐱^/xuよvよeトて",bf)
for cz=1,2 do local ee=lab.di[cz]
z3("$4▒52よuり⌂テわ▒⌂1ヲはまよvりはいリ{w1こ",ee,cz)
end
z3("$ロ⌂キマクq~⌂39.😐6そ")
for b in all(at)do
z3("$4~23よ^m⌂まュ◝~よtよeよuよvトタ",b)
end
palt()
for p in all(cj)do z0("$ョメきuよvよ`マpbq♪",p)end
z0("$ョらaCの]|ち⧗`^jャ^😐1ふaEの")
if v18 then ef()end
end
function ec()
local bP=z3("$░z_d█7.}-~っio▒")
cls(0)
if bP>=2 then
z3("$4▒るも_J█4}&~んセ~わ▒つu3^3^ヲつu^3^3ト~")
if z3("$░z_J█7.}&~⌂3セ~")then z3("$zX!!OB@Y█72█32█5マoモqこ⌂ゃ█34⌂ュ}`fo`cfiiこ")end
end
z3("$ロ⌂✽⌂05|◜☉.}ゅ`qcfiiてはは⌂03|◜☉0}ゅ`qて█OBA!MOLQL@LI!-!@>J+レ█4ュュマoモqこな█4⌂😐_ち",z3("$ケへ~05⌂キノmifq♪",eb)[bP+1])
if (bP>=4) local x=z3("$ロ⌂6まも_dん4.ま⌂,3}-~ˇ^とz20ヘfa♪") z3("$ロ⌂キマクq~⌂39.😐6フ42█74⌂6⌂0な█40😐1お{ppmoスいゃ3zそ.なまい`◆ヌ4とppmox7ヌc✽.",x)
z3("$4~24も_J█3.}&~|お✽えト~")
if (bg>=450) z3("$z17⌂ソハ5⌂さ█5}ゅ`qて█cハ0⌂フ█5マoモqこ█@lkqモrb█3ˇ2やcOこ")
end
bQ=aJ("$T>IIBxDo^sfqv!pbkplo!ャolo# Teャb!^j!F=▒ロの9BSBxVlro!pbkplo!fp!cモb, Qeb!_i^pq!p`o^j_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒ロの9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cモa,,,▒░z429BSBxEb!fp!`ljモd#!Ifpqbk lk!oンfl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXOンfl!pq^qf`Yタこタ29Ao,ObaxQeb!i▥!fp!^!jbpp# Cモa!qeb!do^sfqv pbkplo,!T!ゅsャpbp do^sfqv!lk`b!clrka,スき749Ao,ObaxQebk!ゅpqlゅ!mltャ, @liib`q!_^qqャfbp* ゅqrok!eャb!rmpfab altk!^ka!mゅpp!C,ス~x749PFDK>IxXOンfl!pq^qf`Yタこタ2")
function cv()
v17=0
if bQ[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gp()
v17+=1
local ah,eg=z3("0|9;6|43;4|fl|2"),bQ[v18][4]==3
if z3("$ケわ♪もsワハ3ムくれ2なキわ▒り",eg,ah)then
v18+=1
if v18>#bQ then
run.cn.lab=true
v18=nil v10=z3("$zネハ2ノq^q~")v9=z3("$zネは4ノq^q~")
else cv()end
end
end
function ef()
return z0("$pツホx_Nxs/6▤ツ⌂}XY~なは|ちや1|ちや2|ち✽z1}#くわ♪な█3ˇリ{`jこめ8い6そ/テ83ニ▒◜ト▒みワいろ20いさ66ニ▒レい0さ1いさ6ワね~あ/ね♪あ3め●~ナセく●4ねこあ52もsワ█5◝~り⌂1◝~けハ2}&😐◆6ニ▒✽♥こ♥|__☉&~つ};う0c✽/█3ヲつト♪ね~●う0む7えみ/|b6/b#くメ.ニて2う/^⧗さ")
end
gq=aJ("$Ao,ObaxA^jk!fq*!T>IIB# Vlr!tゅ`hba!jv!i▥#スx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#スx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsャpb!do^sfqv!ql ゅqrok!cfゅ, Aolkb!altk8 )3!bkャdv,▒░4{/9BSBxT>IIB#!?^qqャfbp モ`ljモd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ゅelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeャ# Eャ!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltャ!qeb!ibcq!_^v,▒ロの9Ao,ObaxVlr!a^ゅ!`ljb!_^`h= Tfqelrq!eャ!ql!d^qeャ p`^qqャba!_^qqャfbp* vlr!pq^ka!kl!`e^k`b#スx74▒9Ao,ObaxVlr!a^jk!qeモd, Qov!qefp#スx74▒")
function eh(bj,ei)
return z0("$p●~●~ヲなめホxork,`k▒87めツりセ~83▤ツ⌂けり}be~み5ヒafクld8.ヒsミ●~い4⧗ラ8み7ˇbや░zdnい1ふ/ˇさa[i^pq|_🐱cサc[_bclゅあネ█7ノq^q~",bj,ei)
end
function ej(ah)
return z0("$f…afクld●.めツ86★ホxork,`kxsミ8.キヒsミ|✽✽⌂けめ😐2☉カ3⧗[i^pqム~85★エcと.み5み6ラエ◆_g●.",ah)
end
function ek()
return z0("$f…ンん}#くれ1も^fへて}#くホラ8み1★らork,alkb♪8.キヒ^fし▒☉|ち✽t…^tれ0へ▒◆ぬ2いさ7dp웃^txuもdoセ~れ59😐^☉^txtけˇむ6zソ6けム~わタついむ6z37まˇb☉jfa♪ヲもdo▤あ◆}be▒")
end
function el(ah)
if ai=="capture" then
z0("$サdo…doハまもdp9😐6ふえヘfa♪")
if (gr!=gs) return
if aw then
if (v19!=8) eh(7)return
bb={aw}
z0("$p웃^txu웃^txu∧^txtは}-~け★웃^txv웃^txv∧^txeˇ5/6^>あオ.ヒaMカb✽z02まヒs02あ26")
z3("0|-1;4|music|1")
z0("$ョ웃^txv⌂け}a@▒")aw=nil
z0("$ョ●x^V♥xeg}abi~")aj=nil bs()
else
local f=bb[1]
f.aA-=1 z3("1|fO;0|0;4|ft|2")z0("$ョ●xcMつ,ソっq~")
if (f.aA==0) z3("$ロu1◆.9|☉ふソ🐱}ゅilン♪")z3("$z5⌂3🐱█5ヘrpf`♪") bb={z4("x:236|y:56|aA:0|eS:t")} ai="choice" cA=false choice=nil
end
elseif ai=="choice" then
local a,d=z3("$zネハノq^q~"),z3("$zネ█5ノq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$サ`elf`bツわ▒⌂ヲは",a)end
if ah and choice then
if choice==1 then run.gt[3]=true ai="normal_end"
else
em=z3("$4~25ッuッvも^Cも^Eぬ{3")
cB()
end
end
end
end
function gu()
return z0("$f…afクld●.ね▒ホxafクldxsミ▤ツっA▒めツ█3}XY~⌂テしニ▒そト▒み7いそ20い◆67ニ▒ソい◆`g●6め…^fへ▒ユいリチニ▒フい◆6`…`elf`bへ▒チへ▒オ}dw♪ニ▒ワへ▒/6ト~エろ17エさ76ニ▒さ|71⧗/6")
end
function cB(gv)
local aP=em z5(aP,"x:228|y:32")
bg=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zネ⌂7ノq^q~")
aF=aP.aF aH=aP.aH ab.x=aP.x ab.y=aP.y
z0("$ョ●x▥へ▒ろぬ3~")
aZ[5]=nil aZ[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$ョ●x^V♥xeg}abi~")
local en=aZ[3] z5(en,"y:184|h:8|w:256")z0("$ョ●x^W♥x^Wハ}XY~}abi~")
au={z4("bA:0|next:60"),z4("bA:0|next:90"),z4("bA:0|next:150"),z4("bA:0|next:120")}
for i=1,4 do au[i].ax=cE(i)end
bt(au[1].ax,av[3].bu)
eo={bR[3],bR[2]}
bb={z4("x:236|y:56|aA:0|eS:t")}
ep=false cF={}bs()z0("$ョらbnの]|ち⧗dB|ちおz6█7}be~")
z0("$サdoヤッu█34ま⌂ネヘfa♪っio▒ヒ`^j[vい6⧗vい6や42い5◆")
end
function gw(i)
return z0("$fツんテわ♪ッuは2セ😐6やv⌂44セ~ホラ8み1]ほ_◆しラし▒00ぬ{/か😐1☉1ぬ{/",i)
end
function eq()
if z3("$░zbmキわ♪ッu⌂30セく😐^とv⌂46ムく")then
ep=true
for er in all(eo)do z0("$ョツ9.キ}_T~]😐a⧗_Oな}abi~",er)end
bs()
end
local cx,cy=z3("$░たuュけュ}-~っio▒"),z3("$░たvュけュ}-~っio▒")
for y=z3("$ロなんまヘ^u~",cy),z3("$z01なんけヘモ~",cy)do
for x=z3("$ロなんまヘ^u~",cx),z3("$z1/なんけヘモ~",cx)do
if z3("$ケりま}▥p▒ナ♥こ😐4ち{えハセく",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f…ンんテ82ニ▒02ト▒ラ8み2ね▒…`^j[vュ}-~っio▒ね~あ019ˇむ`ソ5けい1ソヘモ~めツりセくメ/ね♪…doエbワ2あ1/9ˇ2☉エ_ネ1♥こエ_✽ミめ●♪んセ~れ1ナは5ム;😐4お/は/😐4と5ナ⌂.ほ◆7/ˇ_☉/6ˇ_⧗/スも`Cなん0◝~ナけ}XY~キ●5ねてツュ◝|`む7z1カaと|_2✽|66✽●3いa☉3⌂3.ヘ^u~みチ▤●♪カ4⧗♥て9😐さbzう31✽|6🐱a😐6おz3}ゅ`qcfiiてか|_2✽1●♪⌂けみ7ね▒ツ😐6ふ4")
end
function es()
return z0("$pらork,alkbこ8.キニ▒03もorkも^Cも^Eぬ{2}dD▒")
end
function cD(n)
return z0("$f…ork}qvmb▒へ▒04}#くホ★ˇさ6し▒05}bjmqvの|⧗0_w{4み1め웃orkxcFわて9|ち☉ケ⌂まヌb✽5★ホxork,dqxork,cF8.キ★ほa☉8.み5カb☉alkbカそ/XY~わタ∧orkx`Vˇ2オ{ウˇ`ふdqˇ`/a●.|6bとˇ_ふか😐b✽zi▥|✽✽ヲう04⧗★웃_ax_l웃orkx_l★웃i▥😐2ち/~ツ█3.◝~91xork,eクc▒わ▒は❎の|6^☉-~め|7^おコ●5ヌむ6^c●~みろˇむ70ˇむ6さ|6_☉ˇ6とp웃bL😐1✽サ^F8|ba✽^N웃orkx`liib`qわこへ▒ネッuッvぬ{1|_リヒd@あ/うbbふzゅt^oa[`elf`b8.",n)
end
function gx()
return z0("$o…ン⌂テわ▒∧_ax^cれ39ˇ4☉0ˇ4◆i▥ˇむ6/∧bLx^c")
end
function gy()
return z0("$f…dC}duのセ~ホラ8み1め…ン⌂テしシcsのみ/ˇ2ふ0ˇ2✽7シdiˇ2ユ1ˇ2✽ソシbhˇ3✽`らbpの")
end
function et()
return z0("$pツあ6へ▒07っi~め…d@キ●.めツ😐◆6れ0∧orkxcF😐むa/もqrqlofク😐1おs/6|やおafクldれ5も^fへて}#くわ♪😐6⧗4}#く83ラ8.|67⧗み3ヒd@8.😐む7サゅt^oa[`elf`b8.😐4やゅンvほ`ふ`●のへ▒1.ぬ3~み◆]sあネハノq^q~😐2⧗5😐2⧗m●♪]m●~め●~う/6お/~ナう3さ^5|6bチ|a6おワめˇろ/わ♪9ほb⧗#くメ|a_ち`elf`b●~わ▒9.う7`☉z0みさめあ7へ▒1/っiˇ`☉ほ6ソ22ねこ8うcリ★ホxork,`Vこヌ7ソ|_6や`elf`b⌂テメ4ほ◆7eクcxン|c7ふ15め●こい1ふ7★웃orkx_lあ3.ˇ7や0ˇ7✽10ˇ7☉bwカ5/61ˇb☉3ˇb☉abmilう6さb15😐b☉`liib`qイ4ろ/^Nし▒ネッuッvぬ{1いb☉cF8.ねて…^N▤…ン}`Aほbと/てy103お^Nイ73お0イ73✽`らdvのみ22ラ|73⧗")
end
function dI(x,y,ao)
return z0("$sあオナは◝~け]sあ6😐^チm●て]m●こね▒ツ♥こは}-~まね~●~♥て😐bそ`し▒11なり9ほ4フえ♥て😐`お2😐`ちカ`✽1😐6ち/⌂1♥こ◝~⌂4い`そz0♥てˇ1☉6ほ4フ2ほ4/`z/}+カ🐱75カゃ_ˇ`⧗{w1▒/ねタヤねx5あ0め●タ♥x5セく●1ニ▒12|a60c4う_`◆|b`/c/こりんいb0c|a^ち4ねタ●タ⌂けみ7",x,y,ao)
end
function eu()
z3("${`^jャ^のつ}`ip▒█@ELLPB!VLRO!DFCQん2は0█5っOこ")
local ev={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z0("$ョ…ゅt^oa[`elf`bへ~ろな∧orkxcF}XY~}dw♪",ev)
z3("$z>-A8!PBIB@Q!!C8!@ELLPBは.⌂ヨ█5っOこ")
end
function gz(ew,bp,aN)
return z0("$p●こあ/ねてあ0め●こ♥てセく●.ねタあ◆♥こ⌂ま█36◝~けねx5ツ♥こテわ▒⌂.ヲ█5ニ▒13♥タ♥x5ト♪ねス8エ4⧗ほ◆_/~ヲナ▤●ス♥タは3け♥ス}$▒は|77☉に█40♥x5っOこねこエ6おえみ0",ew,bp,aN)
end
function cH(ex,b)
if bd.bo<=aF or not aK(ex,b)then return false end
aF=min(bd.bo,aF+b.ap)del(at,b)sfx(ad==3 and 59 or 16,3)return true
end
function ey()
if (not run.ez) return
local bS=0
for b in all(at)do bS+=b.ap end
while bS>25 do local b=at[1] bS-=b.ap del(at,b)end
end
function eA()
if z3("$░z^Nキれ1も^C∧_ax_lムく")then return end
local af,cI=nil,32767
for b in all(at)do
local dx,dy=b.x+b.w/2-aQ.x-3,b.y+b.h/2-aQ.y-3
local cJ=z3("$ケは}-~は}Z~♥|や☉😐6や{えノnoq▒",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aQ.x-3,af.y+af.h/2-aQ.y-3
local d=z3("$4~37なりト♪は◝~",dx,dy)local bF=min(1.6,d)
z0("$p웃^Nxu웃^Nxuなり}-~ナ◝~け★웃^Nxv웃^Nxv♥こˇb/^",dx,d,bF,dy)cH(aQ,af)
end
function eB()
return z0("$f…^Nキホラ8み1ね▒…dSヒdSし~1∧^Nxuんけ∧^Nxv😐◆_{w{1ニ▒14ト▒シatのニ▒15😐6✽カb☉ケ")
end
function bv()
if (ad==5) return bO
if (ad>=3) return aR
if ad==2 then return cw()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eC()
ey()
local aB=bv()local g=0.012*(ad==1 and 1 or aH)
local bm=ad>=3 and ad!=5 and 256 or 192 local aD=ad>=3 and ad!=5 and 192 or ad>=2 and lab.aD or 128
local cK={}
for h in all(ad>=3 and ad!=5 and bT or ad>=2 and lab.bn or bn)do add(cK,dj(h))end
for b in all(at)do
for cL=1,4 do
for aa in all({"x","y"})do
local aG=b[aa] local ao=aa=="x" and "w" or "h" local cM=aa=="x" and "vx" or "vy"
if aa=="x" then b.x+=b.vx/4 else cl(b,g,0.25)end
for s in all(aB)do
if aL(b,s)then
if aG+b[ao]<=s[aa] then b[aa]=s[aa]-b[ao] elseif aG>=s[aa]+s[ao] then b[aa]=s[aa]+s[ao]
else b[aa]=aG+b[ao]/2<s[aa]+s[ao]/2 and s[aa]-b[ao] or s[aa]+s[ao] end
local cN=aa=="x" and s.eD or s.eE
b[cM]=2*(cN and s[aa]-cN or 0)-b[cM] break
end
end
end
if (b.x<4 or b.x+b.w>bm-4) b.x=mid(4,b.x,bm-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aD) b.y=mid(0,b.y,aD-b.h)b.vy=-b.vy
local bU=false
for h in all(cK)do if aL(b,h)then bU=true break end end
for eF in all(aS or{})do if aL(b,eF)then bU=true break end end
if (bU) ci(b)del(at,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ah=z3("$z00へ~26っi~")
if aI then
local cP=false
for s in all(bv())do if s==aI then cP=true end end
if z3("$ケキヲりれ5も^fへて}#くわ♪😐6⧗4}#く",cP,ah)then aI=nil return end
z0("$pルu웃^Fxuもd>け★ルv웃^Fxvもd?け")
z0("$ョ●x▥へ~00ぬ3~")
elseif z3("$ケわ▒∧orkxabmilv😐1☉た^J",ah)then
for s in all(bv())do
if z3("$░たuよuよtけセ~わて9ˇ3☉▥ˇ🐱70きuム~わ▒5ッvッeˇむ_vま}▥p▒つ,エ◆^z6い^⧗ˇa⧗0きeい7/^",s)then
z0("$サ^Fツヒd>ルuよuま😐`✽?ルvよvま",s)break
end
end
end
end
function eG()
v10=stat(28,44)
ab.x=aI.x+gA ab.y=aI.y+gB ab.vx=0 ab.vy=0 ab.aM=true
end
function eH()
if (ad==5) eI()return
if et()then return end
if (ai=="gift_intro") eJ()return
if z3("$░zン⌂ム~わx5も^fへてテれ1😐6⧗4😐6⧗/~♥xafクldキわ~もs/6😐4✽")then
cO()
for s in all(bv())do s.eD=s.x s.eE=s.y end
end
dv()
if z3("$░z^fへてテれ19😐6☉4テ")then
eA()
if aI then cO()end
end
end
function eK()
if (ad==5) eL()return
if (gC) eu()return
if aI and ad==4 then eM()else dM()end
if ai=="play" or ai=="lab" then
if not aI then eB()end
end
if ai=="gift_intro" then eN()end
end
function eJ()
return z0("$サdfcq[^db|ふふ⌂けね▒あ7へx56っi~め…dA⌂テれ19😐6☉3テ86ˇb✽カa⧗23ムく85ヒdAカさbえ😐^✽|^◆6ロみ5みチめツわx5ヌ1⧗2}#|6_ちヌ3⧗1.ヌ3✽チヌ40b|bbお|a4☉フニ▒16ト▒みフ|7a✽い🐱74いリろ★웃ork,`kxdfcqp8.}アx😐_☉xcFあ/ヒ^fし♪.ヒsユあ1.みろ")
end
function eN()
local as=gD
if z3("$ケ⌂テれ1な█3テ",as)then
z0("$ョし▒17へ▒2.⌂0}`j♪")
for i=1,5 do local y=z3("$z52もdfcq[^db█5◝~な⌂1◝~けハ2}&😐◆6",i)z3("$4▒✽なりは}&~つテわ▒█3ヲつト♪",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[as-1],12)
z3("$z5█3マク~█4😐🐱cソ😐◆`")dz(64)z3("$ロマク▒█C8!Kbuq█74⌂ろ█4っOこ")
if as==3 then z0("$ョあそ2⌂✽つ}aF♪")end
if as==4 then z0("$ョあそ2⌂✽⌂.0⌂もdfcq[^dbん.}-~ヘモ~◝~まつ}aF♪")end
if z3("$ケハテわてもdfcq[^db█4}&~んセ~",as)then z3("$4て4もaMもs02ト♪")end
end
end
function gE()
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
if not s.dT then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bT)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,bM%4<2 and 7 or 6)end
end
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bh in all({at,aS})do for b in all(bh)do
sspr(bh==aS and 112 or(b.ap-1)*8,bh==aS and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bw())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.ar<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aQ then pal(8,10)pal(14,9)sspr(64,96,18,12,aQ.x/2-3,24+aQ.y/2-1.5,9,6)pal(0)end
dH()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gF.."/"..eO.af,aj.x/2,y,7)
if eP(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gG(aP)
return z0("$pツツヲ}bjmqvのヒorkメきorkヲもorkめ😐6☉{ウし★らork,alkbこ8.😐_✽▤ほa✽へ▒2/ぬ3~み4★웃orkxalkb|おお|7ゃ3orkx`V|☉☉ˇ2ミeクc|おおほ`/^k|☉☉ˇ2ミdq|☉☉ˇ2そf웃orkxcFわ♪9|ち☉z2}#く●3★ホxork,dqxork,cFう/_おエ6✽cF8.みチカ4☉alkbハ}XY~わこ9|ca☉😐^お{ウˇさadqˇろ1●6ヌ◆aこか😐2✽zcfcqe[bkqovし▒20よ^Cヲつよ^E😐◆7/よu😐🐱76.よvぬ{3シdEの",aP)
end
function gH()
return z0("$`ヤつつu1す}ゅilン♪▤ヤu1◆.9|☉ふソˇ6やサ_K8.▤●のへ▒21ぬ3~ヒ^E웃cfcqe[bkqovx^Eヒi▥らbjmqvの★웃_ax_l웃orkx_lヲは3★웃iた_lˇむ6ヌa✽L8.シdcのˇむ7`rし▒22ぬ{/いc⧗kらdMのいb⧗{`t😐🐱^kˇ7☉|aさ_3|aさ^ケ웃iた^V⌂}XY|b`⧗_|b`ちu9😐🐱bvれ1よv⌂4ま}aiほむ^C|b3✽いcち^Cヘモˇ^☉dC8.|_a☉qroゅqし▒24|c7とz_lpp[olrqbし▒25}^G😐b☉`Nし▒26は🐱∧orkxeクc█3}XY~わ▒はう74☉/}-~ぬ{0★웃`Nxem웃`Nxn4うb4☉pャ8|^2✽^F|お⧗N웃orkx`liib`qわこへ▒ネッuッvぬ{1ヌ^✽|c`✽@あ/}ア|``☉ゅt^oa[`elf`bエ_☉s◆あネハ2ノq^q~うbさ_7うbさ`1し▒3.ノmifq▒ねこあ/め●こナ}$▒セくホ5ね~ホ♪こ★ホゆ0あネりヌ1⧗p●こ●こ⌂けみ1うaリcGうa🐱_abmilv[p|__✽0ほ6ふ░zkbuq[mloq8.う.さ7prmmiv[`il`hほaお_lj_😐3そ^qq^`h😐む_`らdd|☉✽Vのニ▒3/ト▒め웃ork,`kxcfcqe[モqolう63✽827ニx57}dF▒み27")
end
function gI(bJ)
return z0("$サcfcqe[pqlovツ]😐4とm^db8.😐3ユpツへx57テわ▒へ▒30ヲへ▒31}^G▒",bJ)
end
function gJ(be)
return z0("$f…^fへて}#くホラ8み1ヒ^fしx7ヒsさツヲへ▒32ˇむ6F8.ヒd@あ/キニ▒33ト▒",be)
end
function gK()
return z0("$pツし▒34∧`Nxu⌂/け∧`Nxv∧`Nxeけぬ{1▤…^Pな}ンa~ニ▒35ト▒")
end
function gL()
local aB=bO local g=0.012*aH
for b in all(aS)do
b.aA-=1 local ag=false
for cL=1,4 do
eQ(b,g,0.25)
if(b.q8 or b.q9)and bx(b,cQ)then
z0("$ョ●x^Pな}abi~]😐7⧗/}`f▒",b)z0("$p웃`Nxemヤ∧`Nxemはまヘ^u~★웃`Nxadあ2")z3("$zろんノcu~")
if z3("$░`Nxemつテ")then eR()return end
ag=true break
elseif not b.q8 and bx(ab,b)then z0("$ョら_Eの]|ち✽ケ}`f▒😐1お^Pな}abi~",b)ag=true break
else
if cL==4 then for s in all(aB)do
if bx(b,s)then z0("$ョツ}`f▒]😐1⧗^Pな}abi~",b)ag=true break end
end
end
end
if (ag) break
end
if z3("$ケキわ▒/∧░^>つセくれ1∧░v😐む6😐4ち░iた^Aム~",ag,b)then del(aS,b)end
end
end
function gM()
return z0("$pツ…_lpp[olrqb∧`Nxn5}XY~]sツ⌂}XY~∧`Nxuま⌂2}+ˇ7お0ˇ7ふvˇ7⧗0ま]m●♪]m●~ねこ●~ナ}dN~め●こつ,23セく●/★웃`Nxu|7そ.|62おp웃`Nxv|6_◆ヌbおp웃`Nxn5|✽✽ハ}&~⌂けみユヌ◆^░`Nxuり♥こ}-~|^🐱^(~})ヌcと░`Nxvナいソ3adヤ∧`Nxad⌂まヘ^uˇ6⧗me^pb웃`Nxem∧`Nxn4は}-~セく❎x|ひ✽3ゆ/⌂ヒ_lj_[`il`h|ちち|c_おサ^qq^`hˇ`お😐◆`ˇbふ/て|7bおは};|66と4.|67☉7.めヌ_◆/てムくメヌc✽|^7おロシdHのみ00め…i^pャキわ♪9|^7ユろ.カb✽13|aaフロ]sうb1✽zフけ😐2✽vイ1a✽え]m●x5]m●タ]sルuュけ♥タy1ふ☉░たv😐aふ5y1ゃワ6あ/9y1るやうc_ふzi^pャし▒36♥タ♥x5り♥ス}-~ナ|やお{w{3み13う0cと830★웃i^pャx_>|おおうa2おf😐むb23テ82.ニ▒37ト▒み2.う⧗フほ◆6uう◆/^ˇ1✽vうオお◆]m●x7ね▒/●x7ˇ6☉au◝~な.😐4⧗vy13◆a|__フ<イ6`✽1な/█イソ✽😐4や1さy12さa.9ヌcふエ7✽ヌcや|73✽y1_リ▥p▒█7セ~826シ_Eのみ26|^ろ1イ4🐱^イ^7✽3y1_リi^pャ8.み3/み3イc`✽▥も`N}^I~833エむ`33")
end
function gN()
return z0("$f웃qroゅqxbkャdvつセくれ19ˇ◆7n◆つム~ホラ8み1★ほ1◆カ1ユ/ま▤…qroゅqへ▒4.ぬ3😐^☉^Pへ▒4/ヌ3⧗u⌂4ま😐4⧗vはけぬ{1}ンa~ニ▒40ト▒")
end
function eR()
return z0("$f…^fへて}#くホラ8み1ヒ^fし▒4|ち☉F8.ヒi^pャ|や☉^Pらbjmqvの★웃`Nxemあˇ◆6_i^pq[`^j[uヤ∧`Nxu⌂2け█42ま⌂70⌂ネまヘfax|6む6ほa⧗vほa⧗v⌂0ほa⧗.ま∧iた^Aカゃ2")
end
function gO()
return z0("$サ^fし▒42ヒ_i^pq[^dbヤヒaM웃`Nxu⌂0まヒs02あ26ニ▒43ト▒▤웃`Nxvいさ6え█4.}a@~")
end
function eI()
return z0("$サcG…cG⌂けね▒…^Fわ♪ハ2へ▒44っi~]sあ6ュ😐◆`7█7😐◆`04はい3ふミ⌂ˇ4☉m●て]m●こ]m●♪]m●~め…^fへx7テ●4め●♪●2シdEのみフラ8みオい4とオ5い6✽0い6✽02▤ヤつつu1す}ゅilン♪ヒjをfcp[ゅンv8.ヒmloqo^fq😐6◆ork8.シcmのみ02ラ8み0|6c✽cfcqe[pqlov827め●♪825★😐bおm^db|ちちう7さ_ほ6とm^db9|ちやp}$▒ム~82ヌ6ユへ▒46う◆✽11★웃ork,`kxcfcqe[ゅp`rb8.キみ12ˇ5ソモqolˇ4おエ^/c21め웃orkxcFハ|61☉7★らork,dqこカさ_pい🐱78.かˇ7とalkbてˇ_ちz^fし▒45ニ▒3/ト▒み2うa◆6う6さ`う_6✽s◆あネハ2ノq^q~み24み25ラ8み27イ32や1|`◆63う`リdo…doハまも_i^pq[`^j[u9ˇ◆aえヘfイむ⧗`^j[v|⧗⧗ほ7ミv9ˇ2◆ほ`とf|66✽ヌb◆{コわ♪ほさ_カ`◆|a7✽3シdLのみ33ラ8み35う✽やう`7☉4う✽✽_i^pq[イ`む6|や☉イ`4お`…cLつっq😐2⧗Mつ,ソ😐む6fほ3ソ4.ムくし3うc^や6▤8イ54✽dF▒み43ラ8み45め●~9うb^✽うb7☉😐さ65😐さ^/♪}dOこ8むラ8みむめ●て852シbOx😐^✽2|c6✽J…_Jy32さc4웃iた^Vん}XY~★웃4xbA웃4xu★웃i▥,`rxbB|と⧗vシdeの★웃qroゅqxuˇ◆^u⌂.エb☉ˇ1☉vほ2お⌂4まシ`Lxイc`☉5ヤもs5⌂まヘ^u~★ルdbヤッう`^☉ˇ6とf●こ865シbUのか|や✽dgのイ11と3}#く87/ラ8み7/め●♪872シdPのみ72|a🐱`ci^peヤ9😐1や|_2ワqroゅqxn◆い2やn◆|_bチy4b2お/な877シdKのみ7y1caふ|`さ7◆0ラ8み◆0シdJ|b`ワ◆4ˇ^✽4シdIˇ^/6◆ラ8みそう^3✽prmmiv[`il`h😐そ/y4/aそ😐aち02y10b✽そy1^さ6カ◆aロねx5らokaのっn▒91xi▥,afxkbuq[mloqっp~★웃5xsvヤ,0★웃.ˇ4⧗あ19😐さaまみそ5▤…^q⌂y3`◆6}em~シb>の▤…`gy20さ_")
end
function gP()return{z3("$4~27∧iた^Aュまぬ{0"),z4("x:8|y:0|w:176|h:8")}end
function gQ(dx,dy)
return z0("$oツハ}-~は}Z~り😐6チ{えノnoqい_☉(~",dx,dy)
end
function gR(e,a,d,f)
return z0("$f…d@キ87めツ😐リれ1∧orkxcFハ}#く82ラ8.ˇ^⧗み2ヒd@8.😐む7サゅt^oa[`elf`b8.😐4やゅンvほ`ふoほ◆_g87め●~|72お/~ナ|_4☉ソカろ3ほ2おソめˇろ/わ♪9ほb⧗#く●3|_3チ/~わ▒⌂ヲはみチめ●こわ▒9い_ソ1/★らork,`Vこカaソ★8う41✽う/a☉d@うユふ|_bふ`elf`b⌂テメ6エ1☉eクcてう61ふ/て웃`Nxn4∧`Nxemま★😐6✽あさ.は}-😐^⧗emヤ9いb✽/てまヘ^u~めˇ6✽つ|6c☉5シbOのみ05み1.|b4☉`liib`qイ04そ^Nし▒ネッuッvぬ{1み1イ/^ふ",e,a,d,f)
end
function gS()
return z0("$f…^Eつムくれ0ッ^Jキれ2も▥∧iた_c}^H~ˇ3ふ1も^Cつセくホラヤみ1ね▒8ˇ2☉3.∧qroゅqxbkャdvまヘモ~めツほaと5ほa☉5★8いaち😐ゃ.なけヒ^Cヌ`✽ケまニ▒47ト▒ラツ")
end
gT=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gU(x,y)
local a=z3("$░z_J⌂🐱}-~なりけ█7😐7✽{え",x,y)
x=cQ.x+14+x+sin(a)*0.5 y=cQ.y+12+y+cos(a)*0.5
if z3("$ケもdoまつ⌂.まセ~れ39ˇ`ユユ6ム~れ5りも`^j[vカさa4カそ3ˇbフユ2ム~",x,y)then return end
gV=z4("!x:$1|y:$2",x,y)dw()
end
function gW()
return z0("$s웃qroゅqxu]|ふおv]m●~]mツニ▒むなりト♪ね♪ヤねこあ0め●♪♥こセく●いc✽/な█3けナ█3◝~😐2☉0な█5ˇ4/_{w1こね♪●♪⌂けみ5め|`む^ci^peつム~●2ニ▒50|``◆g●2")
end
function gX()
return z0("$`あ/∧iた^AっQ~ね~웃iた_kね♪あ/め●♪り}$▒セく86ね▒ホ~♪▤ツ}`m▒ね♪●♪⌂けみ1ニ▒51ト▒▤あ64█76っP~▤あオ.⌂.😐2⧗░iた^Wん}XY~█3っr~ねてˇ3✽Vねタ|_^☉4♥て|_^やろねこホてタめ●こうち✽Vエ2と{#く●7▤●こ⌂キ}aO~みミねタ●タ|c🐱aフねx5あ2ねスあ3め●x5♥ス|6c☉5▤ホxi▥,^Wx5}aO▒ねx5●x5カ3ふ01う◆☉_c9.|6cとR~ねx7あ/ね▒.あ0め●x7な.ヌ1✽13ね▒/ホxi▥,afx7ニ▒52∧そxu♥x7⌂テわ▒⌂1ヲはま∧そxv♥x7はい◆6{w1こねx78ほa⧗えみ1.")
end
function gY()
return z0("$`らmクのヒjをfcp[ゅンv8😐3✽mloqo^fq😐6⧗`ヤ}aw▒▤ヤu31🐱つu◆🐱んさヘbj`mv♪]s웃`Nxu|☉✽v]s…do]s…`^j[v]m●こ]m●♪]m●~]mツ▤…`Nへ▒53ぬ3~▤●のへ▒54😐1⧗4▒55ト▒ねてあ/ねタあ4.め●て♥タセくメ2ねx5●てつ,4/6◝~ねス●て█4.}-~ノnoq▒は4◝~▤●x5}`lp▒♥ス◝~♥x5ノモ😐4ふ{dR~ねて●て⌂けみ/6]s웃qroゅqxu|ふとv]mツ.]m●x7▤…qroゅqへ▒56う✽⧗{dTのう7b✽c32つu4.マlhbう0`☉7う0`✽ˇ^やˇむ^サdSし▒6.ぬ{/シatエそ0`エそ✽/エソとらmクqの★|c6お●x7😐◆`vツヌリ2イ4c✽4.イ56とイ5さ_pツ/ヤね▒0あ1めツ/な0うcb✽3.▤ツ/は}&~⌂0う`さ^😐_☉-~っio▒ˇ1ふ{`^jャ^う57✽Uう/6☉6すほさ6.uさ🐱い1☉え|`さb0|`ろ4ケ/イさふ22★웃`Nxuツ|ふ✽v●う^b⧗o●♪★y13_⧗●こ")
end
function gZ(s)
return z0("$サ_Sツヲ⌂ヒebツわx5⌂ネ⌂70な◝~まは}-~ほ1☉.めツ83シ`^jャ^のみ4▤…doっio▒も`^j[v😐さ7いさ70ニス6ト▒ね~ヤね♪あ1め●~ナセく●2▤ヤu3c32つu6.りつuさ|_^☉えマlhb~ニ▒60もeb♥|a4☉&~⌂ネ◝~も_Sほ3ふˇa⧗-~|`3☉い3ミzソ6ほ6◆w1こね~●~⌂けみ7|`cち|_3⧗p●こ웃iた^Vん}XY~ニx7/|`b✽░{u|_^フ░{v|7b◆|7`ちz2|ンユ3ねて웃iた`rニ▒61ヌ1⧗3ヌ1/63ヌ117`ヤu◆🐱つu31🐱んさヘbj`mv♪▤…^q9.█34}ea😐む^P⌂ソ⌂ソ😐`⧗4▒62イ44✽エむc`|☉✽◆.エ^ち😐cふ21ˇ6ミ4x51カbやイ7`☉`うa🐱_`し▒63う22⧗qroゅqxu⌂y14a✽う32チqroゅqう37ソ1イ5`ソ4う3_チf…^fへ▒42}#くわ♪9😐^お6😐^ミ5}#くホ2め웃`Nxadつム~ホ|ac✽4う☉✽g😐2⧗5|c1⧗`Nxu⌂6|bc/``Nxvは.ˇ3フz4イ1cフ2か|7`✽z^Nホ5ニ▒66ヌa⧗^Nxu█4ヌ`/`^Nxvんヌ_オ/イ`_そ/ほ6そw1てみ15う54や6テ82/ねタ웃iた_cニ▒67∧4xu∧4xvト♪み2イ32◆イ3◆`イ`そ0イ^000p●x5らaBのねスホxdQx5め●x5へタ.|^`☉7ねスあ0ッqゅンy3◜お1y323☉0う2^とみ27めルdb█カ2✽れ3も_Jハほ◆a:~831ねx7…_Sニ▒7.♥ス⌂4い◆7y36リ😐7おy3^1やy3^◆`ebッu♥x7うc3◆_xv😐む_zオ|ちお░zs01も^Eつセうb`✽6み31シmクqのめ…i^pャし/ね▒.😐2⧗|aaやf웃◆x_>ハ3ムう02034.▤8|aむ7◆|a5チ◆|aむaˇcや░◆xauy34さ7y4c◆`ほ7チ░◆xavいそa|``オケ⌂.y62🐱76}iモbてみ4.み4/y2^2ソコし2▤8y2ユ☉/|72⧗z_i^pq[^dbュっK♪み42",s)
end
function ha()
return z0("$f…^fへて}#くホラ8み1シ`^jャ^のシaEのニ▒7/∧`Nxemへこ6},,~∧`Nxn4|ち✽{w1~め8ˇ`✽ロム~87ニ▒70ん⌂0カさ^{(ほ`ふ-~っio▒})😐`✽me^pbはテわ▒█7ヲュト♪み7め…^F●0ニ▒71へ▒72∧qroゅqxbkャdv|_c✽|a^とz3.|aむcg●0")
end
function eL()
return z0("$`しx55ト▒め…^fへx7テ83シaIのラ8み3ˇ4とオ5ˇ6✽そニ▒73ほb✽`あ42█50█30は2}e_こニ▒74ˇ`✽o8み/|6さ6d@●5ニ▒7|7a☉`…ゅt^oa[`elf`bへ▒76へ▒77}dw♪ニ~🐱カ7や5▤…^Fわ♪⌂ネ∧iた^A}-~}dW▒シe^のめ…cfcqe[pqlovメ0▤ホxcfcqe[m^dbp|とお}e`▒み00")
end
function hb(p,x,y,w)
return z0("$`ヤu◆🐱つu`|☉✽◆🐱ヘbj`mv♪▤8😐cふ21ˇ6/a3c32つu`.マlhb~ニ~ゃな█42テわ▒█74❎の😐a✽😐2☉ˇ4ち10ˇ4☉.りナ♥こトタ|6◆cヌbと{mクqの|``◆|ca☉|``ち",p,x,y,w)
end
function hc(as)
return z0("$`ツ⌂}XY~なは|ちや1|ち✽{`j♪]い4✽2😐6✽z2ュ2ん0}e_こニて2ト▒",as)
end
function hd(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.ap-1)*8,sy,b.w,b.h,he+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
bx=aL eQ=ck
hf=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eS)
return z0("$`…__へ~.0よuよtは}-~けよvよe😐`そ/~ぬ{2}ンa~▤ツ}`f▒",b,eS)
end
function eT(c)
return z0("$`しx51ト▒めツも^tテ●/ね~あ/ね♪あ1め●~ナセく87ねこメきuよtは}-~けよ^o⌂/りは◝ˇ🐱7|と✽にニ~ヨ♥こよvり|や☉^o█3も_Jん}&ほ6フトてね~●~⌂けみ2ニ~ょ9|_5/`{cio▒⌂カ4✽0きvよeˇc/_6ˇbお^oつセ|73✽2み/|b7✽|``お2}&う/b☉:~わ▒█74ヲ⌂ソ|_2057|_10a4|_1/a3シmクqの",c)
end
function hg()
z3("$z0⌂11⌂マク♪ん⌂12😐4ち.⌂}ア😐6✽q~ハ6つ|ょお10は2ヘ^mタˇ`✽.")
z0("$ョあ2.⌂30っP~]😐^⧗010█75っP~")
if ad==4 then cG()end
for h in all(bT)do cp(h)end
for b in all(aR)do z0("$ョツよn13}aO~",b)end
if ad==3 then cG()end
z3("$ロ⌂キマクq~")
if aj then z3("$4~3.∧^gxu∧^gxv∧^gxt∧^gxeトて")end
z3("$zチ9.キマクq~")
for b in all(at)do z3("$4~23よ^m⌂まュ◝~よtよeよuよvトタ",b)end
for b in all(aS)do
z3("$4~3/よtよeよuよvトて",b)
if z3("$0き_>ュ}&~ハセ~",b)then z3("$4~30よuよvト♪",b)end
end
palt()
for f in all(bb)do
if f.aA>0 then
if z3("$░z^fへ▒☉テわ~♥x^tキ")then z0("$ョメきv⌂4.よ^>まュっK♪",f)
else z0("$ョあ7ん⌂0よ^>まん}-~っio▒ヘモ~けよu⌂4まよv😐◆`{ce♪",f)end
else z3("$4~31よuよvト♪",f)end
end
for p in all(cj)do z0("$ョメきuよv♥xecよ^>}XY~マpbq♪",p)end
for c in all(bw())do eT(c)end
if z3("$░たdbつテれ3も_Jハ}&~はセ~")then dF()end
end
function hh()
if (not bN) z0("$ョし~01つつuさ🐱9.キ}d_こ")bN=true
if bg!=true then z0("$ョし~02つu1◆.つuソ🐱}d_♪")end
end
eO={af=150}
function cC(eU)
srand(eU or 31415)
z5(_ENV,"ai:splay|ad:3|bM:0|aH:1|aF:0|gF:0|at:e|aS:e|bb:e|cj:e")
ab=z3("$z02█4け⌂24⌂4ま}ai~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
au={z4("bA:0|next:60"),z4("bA:0|next:90")}
for i=1,2 do au[i].ax=cE(i)end
aY=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hv:t;x:216|y:0|w:40|h:4|hv:t;x:4|y:0|w:20|h:4|hv:t")
av=aE("x:112|y:0|w:32|h:4|ar:1|aa:sx|lo:112|hi:184|bF:1|hv:t|q35:t;x:112|y:122|w:32|h:4|ar:1|aa:sx|lo:112|hi:184|bF:1|q35:t;x:80|y:168|w:32|h:4|ar:-1|aa:sy|lo:0|hi:168|bF:1|wait:60|hold:60|bu:0|q35:t")
bR=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aZ=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dT:t;x:140|y:168|w:112|h:20|dT:t")
bs()
eV=z4("x:168|y:164|w:48|h:4")
bT={eV,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$ョツへ~03ぬ3~]😐7✽{eeの",_ENV)
if not bg then z3("$ロつ█5ヘrpf`♪")end
if bg!=true then cD(3)end
bt(au[1].ax,0)
hj=aY[3] z3("0|3;0|4;4|eh|2")bg=nil
end
function bt(c,bu)
return z0("$p●♪●~█4.けハ34}&~★メき^o●♪はネセ~わ▒⌂れ1つ⌂まねこい2ワ/♪い2☉234ナい4☉0きuメきilよefよilま♥こ◝~カ7☉-~け",c,bu)
end
function cE(i)
return z0("$f…ンハテわ♪なんムくホラツ}dt▒か😐◆7z/い7と/へ~◜ヲへ~レぬ{/",i)
end
function bs()
aR={}
for bh in all({aY,av,bR,aZ})do
for b in all(bh)do add(aR,b)end
end
end
function hk()
local cR,cS,eW,cT,cU=av[1].x,av[1].ar,ab.x,false,false
for m in all(av)do
m.ba=m.y
if z3("$0きt^fqヲつつム~",m)then z0("$pメきt^fq|☉☉⌂ま★メき_rメき_rヲつ⌂けハ34}&~",m)
else
local aG,bX=m[m.aa],m.ar
local br=z3("$░たejなテれ1へ~40なト~",m)
z0("$ョツよ_C9.キっc♪",m)
local bq,aT=m[m.aa]-aG,false
if br then
if (m.aa=="x") cU=true
ab[m.aa]+=bq
if z3("$░z^E⌂テわ♪ッvハセ~")then aT=true bX=1 end
for s in all(aR)do if z3("$ケり}#くわ♪♥x▥な}^I~",s,m)then aT=true break end end
if (aT) ab[m.aa]-=bq
elseif aL(ab,m)then aT=true end
if aT then
if (m.aa=="x") cT=true
m[m.aa]=aG m.ar=bX
elseif br then
ab.vy=0
end
if z3("$ケキわ♪∧░^oナ}#く",aT,m,bX)then z0("$pメきt^fqメきeliaヲつ",m)end
if not aT then z0("$pメき_rメき_rヲつ⌂けハ34}&~",m)end
end
end
if cT then
av[1].x=cR av[2].x=cR
av[1].ar=cS av[2].ar=cS
if (cU) ab.x=eW
end
end
function eX()
return z0("$f…s5つム~れ4もンはテわ~もdlキホラあ/😐リみ1ヒ^Eヤも^Eまヒs5あ1.★ル^Jほさa`あ/6ぬ6▒ね~…^Pヲ}bjmqvのね♪あ/め●♪り}$▒セく●2ね▒ホ~♪★メきn78.エb☉p●♪●♪⌂けみ7ラˇ2⧗")
end
function hl(aB,by)
if (aI) eG()return
local eY,bI=ab.aM,ab.x
dm(aH)
local dt=1/4  local bz=z3("$ケわ▒つ,ゃヲつ",by)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuつ}#く")then z0("$pルuルuッsuな◝~け",dt)
for b in all(aB)do
if bx(ab,b)then
if z3("$ケッtけ∧░uセく",ox,b)then z0("$pルuメきuッtま★ルsuヤ",b)
elseif z3("$ケ∧░u∧░tけムく",ox,b)then z0("$pルuメきuよtけ★ルsuヤ",b)end
if (not by) ab.vx=0
end
end
end
z0("$ョ●x▥つ,14も^E◝~な}`i♪",dt)
z0("$pルsvヤュまッsvュヘfa♪★ル^Jあ/キ")local cV=false
if (by) ab.hm=nil
for b in all(aB)do
if z3("$░たuよuよtけセ~わて9ˇ3☉▥ˇ🐱70きuム~",b)then
eZ(ab,b,oy,bz)
if z3("$ケわ▒ッ^Jわ~りキ",by,cV)then z0("$pルejメきn13わ▒なヲ9.",b)cV=true end
end
end
end
dp(bI,eY)
end
function hn()
return z0("$`…^O9.キ}ei~ヒdoヤッuュけ█42ま⌂ネヘfa♪っio▒ヒ`^j[vほさ^vほろ642ほそ/`…_Qっj▒")
end
function ho(be)
return z0("$f…^fへて}#くホラ8み1ヒsろツシclの▤あろぬ6▒",be)
end
function fa(c)
return z0("$p●~あ/へ~✽よuよtは}-~けよvよeけ█4😐`おn11ヲよ^oぬ{2っp~めメきsャqf`ク[cfゅし★웃░u8ヌ7と░░tま|63◆★웃░v8|6aフˇ2✽`●~へ~☉ぬ3~み◆めメき^^へ~◆テ●.|63そヌc◆+ヌ7ワう0ろ00😐4ち+ヌ`✽p웃░n7…^Eつセ~▤…^qり}abiエb☉^jツ|a🐱^そ|aリ`…^Pり}ンa~",c)
end
function cW(c,fb)
if (aw==c) return
for s in all(au)do
if s.ax==c then
z5(s,"ax:n|bA:300")
if z3("$░zンんテわ♪も^fへてテ")then z0("$サ^C웃_ax_lも^C█3けヘモ~")
elseif fb then
for b in all(aS)do
if (b.am==c) z0("$ョ●x^Pな}abi~]😐7⧗/へ~04ぬ3😐7ふ^qな}ンa😐7お{bvの",b)
end
end
bW(c)
return
end
end
end
function bw()
local ae={}
for s in all(au)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function hp(an,bc)
if (not bc and run.ez) eC()return
local bY,bi=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aR or bi and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cX=bc and bw()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bA=(b.bA or 0)+1
for i=1,4  do
local ag,cY=false,false
if not bi or not b.hq then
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
aF=min(bd.bo,aF+b.ap)ag=true cY=true z8(16)
end
end
if bc then
for c in all(cX)do
if(c!=b.am or b.bA>6)and aK(b,c)then cW(c,b.q9)del(cX,c)ag=true break end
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
function hr()
for i=1,#au do
local s=au[i] local c=s.ax
if c then
local aa=c.aa
if z3("$ケへ~07テわ♪り⌂テ",aa,i)then bt(c,av[3].bu)
else
z0("$pホき0ホき0よ^oよ_Cヲつ,23◝~け",c,aa)
if z3("$1き0よilセ~",c,aa)then c[aa]=c.lo c.ar=1 end
if z3("$1き0よefム~",c,aa)then z0("$pホき0メきef★メき^oヤ⌂ま",c,aa)end
end
else
s.bA-=1
if s.bA<=0 then
z0("$pメき^u●~}`B▒★メきkbuq…_J█4.け",s,i)
if i==1 then bt(s.ax,av[3].bu)end
end
end
c=s.ax
if c then
for fc in all(aR)do
if aL(c,fc)then z0("$ョツ}`T▒]😐1✽zワぬ6▒",c)break end
end
if z3("$0き^uわ♪も_Jよkbuqムく",s)then fa(c)z0("$pメきkbuq…_J█4.け",s)end
end
end
if z3("$░zンんテわ♪も_Jん🐱テ")then
aw=z3("$4~32も_Jん.けぬ{0")
z0("$ョあ3█4}be~")
end
if aw then
fd()
for s in all(au)do
if z3("$0き^uわ♪♥x^tよ^u}^H~",s)then cW(s.ax)end
end
end
for c in all(bw())do if z3("$ケ♥x^t}#くわ♪な♥x▥}^H~",c)then bH()end end
end
function hs(tx,ty)
return z0("$p●♪ツ∧^txuまねこあ/ナナ◝~ノnoq▒ヘ^u~ねてあ/,0♥こヘモ~ねタしスカ6✽/♪♥こ}-~♥てカさ7え∧^txv∧^txt∧^txeぬ{3ねx5…^sん}XY~ねスしス∧5xu∧5xv█5,0ま∧5xt∧5xe⌂2,2けカ^と7웃^txuほ3おtˇ4☉:~わて|`4✽░^tˇ🐱7░5xuム~め●タも^Oぬ7~れ4♥x7キわ♪♥タ♥ス}^I~●/★웃^txn148.ˇa✽ラあ/|や☉gˇ6おu웃4xuいむaˇ_おo●♪}▥p▒⌂,1セ~",tx,ty)
end
function fd()
return z0("$f웃^tx^o⌂テわ▒は◜ヲは6█30}ep~ホ★い^✽ヤ9ほ4✽{にみ1め…_J∧^txkbuqムく86ね▒らokaのっn▒▤ツへ~ソ∧^txu∧^txtけハけ∧^txv∧^txeは}-~けぬ{1っp~|^む6kbuq|7◆6z1.けみ6")
end
function eP(b)
return z0("$oルuュけよuまよtは}-~ま}▥p▒は4セ~わ▒0ッvほaちvほaおeほa01",b)
end
function fe()
return z0("$f…^fへて}#くホラ8み1め…^g}bM▒わ▒ッ^Jわ♪も^Cつム~わx5もンんテ❎のˇc✽Eつセ~●2ヒdC웃bLx^cもdCカ_✽{えヘモ~ヒ^Cヤ▤あ01ぬ6▒め8い7☉bLx^cムく●|`^☉|7◆`●/シbhのみソシbpのみユみフ")
end
function ht()
local ah=z3("0|9;6|78;4|fl|2")
if z3("$░z^fへx7テわ▒な",ah)then if ad>=4 then cB(true)else cC()end return end
if z3("$zミへ~1.っi~")then
if ad==3 then ek()elseif ai=="play" then es()end
return
end
if ej(ah)then return end
if z3("$░z^fへ▒☉テれ19😐^⧗ユテ")then el(ah)return end
if (ai!="play") return
if bM==30000 then
bM=15000
for s in all(au)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|⧗⧗⌂3すま")end
end
z0("$サ_J…_J⌂けヒs5ヤもs5⌂まヘ^u~★ルdbヤッdbˇ6ソ")
if z3("$z04へ~1/っi~")then eX()end
z0("$ョらehの]|ちおkの")
if ad==4 then eq()end
z0("$ョらeoの]|ち✽/x^q⌂キ}em~ˇ🐱`P9.😐bち")
if ah then fe()end
if (ai!="play") return
for b in all(bb)do z0("$pメき^>ヤよ^>⌂まヘ^u~",b)if z3("$0き^>つセくわ~よbPキ",b)then del(bb,b)end end
z0("$ョ●x`gつ,✽っq~")
end
function hu()
return z0("$`し~ユト▒め…^fへx7テ83シaIのラ8み3ˇ4とろ2ˇ6✽6ラ8み6😐cとそほむ6れ19😐^お1い7✽ソシdrエさ6ソ▤…doも`^j[v}`^jャ^~シedのね~…^rね♪あ/め●♪り}$▒セくメ5ね▒ホ~♪ねこメき^uめ●こキわ♪よ_>ん.ほ1☉0ニ~チなも^r⌂}XY~|bb⧗ケは.ヲはネト~み03め●こわてよkbuqも_Jま⌂3ヌ7☉3ニ~オ∧{u∧{vト♪み03ね♪●♪⌂けみオう7◆6gわタもン█う__✽れ0も^g}bM▒ホ3ねて…dCへこ6},,~∧bLx^c},,~ねタ8カ5フ/x7∧^gxv∧^gxeけんけうb🐱_zオけヘ^uイ12お^gxv█5ま▤●て∧^gxu∧^gxtは}-~け♥て}$▒は◝~ま♥タ█5マoモqこうさ✽|_`そうユそ2ニ~ワヌa✽/タう61⧗12み13▤8イ▥☉.シaEのイb1☉")
end
function _update()eH()end
function _draw()eK()end
function dG(p)
local aO=dY(v0)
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
if p.vy>=0 and not b.hv and oy+p.h<=max(b.y,b.ba or b.y)+bz and p.y+p.h>=b.y then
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
