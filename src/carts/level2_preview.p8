pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
bZ={}
function z0(ac,...)
local ak=bZ[ac]
if not ak then
ak={}
for aU in all(z3("$シね5▒へ~34⌂カヒmifq♪",ac))do
local p=z3("$シへ~12⌂カヒmifq♪",aU)local op=p[1]
if op=="j" then z0("$pゆ/~ツの}XY~}qlkrj▒⌂こ",p)
elseif op=="p" then p[2]=z3("$シの}XY~へ~モヒmifq~",p)
elseif op=="s" then p[2]=z3("$シの}XY~へ~モヒmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pゆ/♪ツゅ}XY~}qlkrj▒⌂こ",p)end end
add(ak,p)
end
bZ[ac]=ak
end
local ai={...}ai[0]=_ENV local i=1 local bB={}local n=0
while i<=#ak do
local p=ak[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],ai)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bB[n]=z2(p[2],ai)i+=1
elseif z3("$シへ~07チれ1とへ~11チ",op)then
local af=p[2] local aq=bB[n]
if op=="s" then aq=z2(p[3],ai)end
if (op=="p") bB[n]=nil n-=1
if z3("$シ⌂}XY~⌂チ",af)then ai[af[2]]=aq
else
local al=z3("$シるの}XY|ム⧗3ら3ノ…り4",ai,af,_ENV)
if not al then al=_ENV for aV in all(z3("$シの}XY~へ~35⌂カヒmifq♪",af))do al=al[aV] end end
al[af[1]==3 and(z3("$シるゅ}XY~|ム✽3ら3ノ…り4",ai,af,_ENV))or af[3]]=aq
end
i+=1
elseif op=="r" then return z2(p[2],ai)
else z2(p[2],ai)i+=1 end
end
end
cZ={"$░た^Jっ~ャehカ▤き3ャuよuよtこタ~…3◆▥…🐱70きuヤ~っ~/や^E⌂};;いc☉4~4/とテ~ち,/エ0☉z/い`さ.⌂ほま4ソ0ま4ュ","$は0c67c|.◆a0c176ル😐4ふ`cミcすミは6c5😐`☉5cミcをり7は2c_◜☉2c☉c✽🐱7は/は◜☉/c☉c⧗🐱7はc7ミは2c17はは3cミcてり7`は717はつ77い2✽`.4^`🐱7^は737bc`7はは☉7.0^400^7🐱77は757`cb7はac☉6り^`わ^6🐱76c772^77^は7☉は_c☉6🐱^cえ0⧗6🐱74c675^677は7ミは^c☉5り^c00わ^5🐱73c57^^575c473^47は7c☉4🐱^^0☉^0⧗4🐱72c57_^575c375^37は6c☉5…4さ5🐱71c57`^475c277^37は5c☉4🐱▥0☉_0⧗4🐱71c47a^474c377^37は4c☉4🐱^`0☉`0⧗4🐱70…4さ^^2…4/_1^13/^む0…bそ3🐱ッ0☉a0⧗3…bュ|60⧗3🐱▥02さ…bさa|`bふ3う/^☉4.う/^✽/う/^そま`✽^モ⧗ま`☉う44✽☉/^174…^ふ70^☉…^さ7^577c07む17/^☉⧗ト17/^は3いわ11c673^777c07む⧗27⧗☉い0◆1037^む71い4☉c757_c/い2☉07ト☉/c.エ6ュ2は747_cむ17む07む1703は5…`ラ3は727_c⧗トつ03ミむ27つ/い🐱_う0🐱`4は707`c⧗つむ⧗03ミむミ/cむは^う56ラ5は7☉は/c034cト0cむう`6オ7ca7は1cト6cむ⧗は7yわ`ラ_c77y2オ✽イ46ソy226て😐b/`1イcり1はは4c0🐱5|を◆◆は5y126ラはは4c🐱ト04.|をつは6y1^り11cムbcムは0cト0◆|をふそトy1_0✽y1c`て1cオ2cモ2cオ5cモ5cむ.4ムわ|をみ.◆4むは7y24り1オ/cみ16/cオ6cみ164cト04り|をてオトは^y2`🐱c7c.4.0✽す5🐱✽.え47c😐えb3cト/|a🐱c0そ3は_y30^つ_c.0✽0リ.モcオ|み⧗オ1cト.|a4つ0◆5ま6✽y36^✽_cソモソ3cムオ/cソモ/わcオ.クう7わ7`y3b4☉ac204c.42c202c.4ははは3y40🐱_つ00bc00はははay43え_|.◆^3y46🐱_|.◆^6y4^bさy4`2てy4a6ソy5🐱ソ2イ6り3|を46◆/う1`ュ|を46/y1オラ|を46そト/y13^ュ|を46.◆4む/y17^ラ|を46オト/y1``ト|を46ト/y2.4ュ|を46トy1✽61y2✽5_え/c🐱|c`56む04🐱イ626え3.4イ645`y2⧗✽y2✽5404.◆4トy37モわ3y37ム`トy1て62y6オはy6オはy6オはy6オはy6オはy6オはy6オはy6オはy1て/`はははは7c4|て☉ははは6😐わ1☉2^☉😐4み^cルす1😐4み`cす1エ🐱^ははは_cす1😐^ヘま4✽ま^ソ^い2ミ7😐^さ😐b⧗`c47ははは2ウ2さウ6⧗^c77は3c131つc3ま2ト7c_7は0c63🐱は2…2つ…6⧗6c27/^37は/c33ミトナ4ソナ^⧗5c173^17はつ2337トは0ウ`ミ5c174^07.4は23ミ/^07トオbいわ1い4⧗4c075^17は13ミ1^ミ13b|7わ1|74⧗いわ5エ2/a174^17|76⧗13aいわ5い4⧗3|cb☉/c133|76/_|7`⧗3c271^27は/c23172|7^ミ|7bて_7は2c^…`/aい🐱`77は6c43c|7り_う`4て57は_c13は.エ003^c07ははは/いりcイb2◆う0わ`y10bオ|りモ3cむつトy130◆03⧗😐4◆2c/^3c/^3い🐱cac/^4c⧗.い🐱cy64わ6◜/6い^てy3◆ュy614/^いbふy5a6ヘy^52/6|``てy57わ^.4.y5_り_.4|c`てy53わ4y4b^✽😐^オいbみy4^4/6◜ヘナ6つy44り5😐^/6う522^yabbオy3^6◆y^cわ2…2み|b4えは7ya2わ5りう66みは7y`b4ラ/う4bふは7yわ4わは7y`0bュ|76そ|b.わ|.そ✽c","$ワ⌂カホキq~⌂39.◜/わ▒るノ♥し♥な♥フノ♥x5ヒpmoセい0✽.","$シるノ♥し♥し♥なヒmoフホキqぬ","play","lab","walle destroyed","$#u8%/◝8%░t8%1xe8%2","dead","$z+/ゅ🐱マrpf`~","cinematic","$qrqlofキ8kxsソ8q","level5","level3","level4","aF:0|aH:1","$z5ち█5マrpf`♪","level2","ad:1|aH:1","$^q8bx`g8bx^CあdAあs68cxm[_bclょ8cxs◆8c","$u86{v86ztニ{eニ6","$_Rあkbuq[mloq●xdlあ`コ[vあs018c","!x:$1|y:$2","$コ8pmi^vxsえ8kxafキld8kxs.あaL82{s02●.{cK8bxcJ8bxcッb8.","$qrqlofキ8pメqolxsオ●xsソ8c","$ワゅ🐱█5マrpf`♪","$#u8%/◝8%░t8%1xe8%{su8%3xsvあ^n8%4","$シる█+/とこノ})😐7⧗0😐7☉2|⧗☉3}ょ`qcfiiな","gift_intro","v13","title","$コ8p^``fabkqxs.あ`g8b","$z+/⌂0🐱マrpf`~","vy:0|aM:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aM:t|q37:n","approach","$qrqlofキ8pabifsンvxsオ●","v8","$z4とこヌる|み☉ュ😐aふ3😐aさ/♪}ょ`qcfiiな█え…bふ1…bそmpbq♪","$z4とこョる|み☉ュ😐aさ/♪⌂/}iメbな","$zMょpp!C8!Abifsンと█+トるこ⌂/ろMし","[","/","]","$シる█+6ノこ█4ろMし","$ワ█50⌂05|.4☉.}ょ`qcfiiな9…4トシ}ょ`qなるヌ/█56とろMし","\n","$シヌ/る█5ろMし","$zC8!Kbuq█74⌂わ█4ろMし","$シるノ█7}`fo`cfiiし9😐a⧗2⌂.😐bふ","$シ⌂3█+/とこるこ😐b✽◆}iメbな","$シち█+/とこるこ█えち}ょ`qcfiiなち⌂カホキq~⌂39.◜そ","$zミ4と⌂0ヌのヒmoな","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cキi●{^mbuヨ0","$シる█+/とこノ|⧗☉2⌂}ょ`qcfiiな","$シる█+6ノこ♥しろgし","emitter_fire","emitter_idle","${`コン^ぬち}`ip▒█T>II+B█30ゅ3ョろMしとる█32◜てzC8!Obpq^oqヌ2█55█5ろMし","$z0⌂11⌂ホキ♪ゅ⌂12😐4て","$ワ⌂カホキq~⌂39.◜そ","battery_","$シ█+2るこ|つ✽1ころg♪","spark","${`コン^ぬホキぬの⌂11⌂ホキ♪ゅ⌂12😐4て","f_before","intro","delivery","$z41█72█50⌂ル█3}ょ`qcfiiな9…4ュ4}ょ`qな█42⌂.0█5/|さ☉.}iメbな█>█44█74█5ろMしョ3ウb✽72|62/^…4ト|62ふ64ナ7☉71|62オAョ6|62ラ41⌂.4…リそ3う☉ミ…5そy◆^ラヘョ5|さ☉|64ふPM>@By◆b✽/✽|6_みGrjm|b4⧗7😐aさ","$ワ⌂カホキq~⌂39.◜ヘ6█34█5⌂/⌂そ⌂を😐3⧗{ppmoセい7✽.","$ワ⌂カホキq~ち█74の2の6█75⌂を⌂0⌂2ヒpmoセい^✽.","$#u8%/◝8%░su8%1xsv8%{^>●4zo8%3","$をす2す4c.|.01b^🐱0す0す00🐱04🐱3す3`🐱3すク|✽さ4🐱5す1す4すクい🐱^2す0す/す34🐱1…6さ3す54🐱0す/`…6⧗|を✽04🐱0🐱|a2☉2ウ6さ0エ6✽す36😐🐱_b🐱0す/^🐱5c.0🐱04|64⧗|を✽オ|`0⧗|を✽54🐱1…6つ54🐱5す2す5す/😐2つ4😐`✽う/b✽.😐`⧗24い2さ…6さ|ab✽う20☉ウ🐱_|を☉|^🐱_…6◆エ2ふ6🐱00🐱0^🐱00|a`⧗う54て0す26🐱50🐱56😐2さy◆`つ2す40う54⧗|aリ/す4|7り1うc4✽3す1|^2さ4う`4つ44…🐱^う4`てう/`✽1う36つ😐2て/ウ🐱cい`✽う4`て|6`てう_`ヘ😐2て1い`さ|72☉う72さう7`☉4🐱5エ🐱`イ_bさ|`6て34イ`^⧗ウ6☉う0`つ|`6✽う32て1う32つ|6`て|cリう72✽ウリ|`6てy16b☉|をさ4😐2つy164て😐2てう2🐱`|72☉イ`り1イ76てイ2`✽y102✽う0`て14イ32⧗|を✽24y1/`⧗y270☉y◆2✽cをy1c6⧗2by2てさう6bつうオ✽16yえ4み44ウ4さ|cb✽6|`b⧗う3b✽4y2モつモい🐱_す2エ`ラ34y12^⧗う4^✽20🐱2う10✽4イ6^⧗い2てy21^◆46🐱1イ2え`6イ1bつ|_🐱_3す0…🐱_1す/|^`◆y◆2つ…リ1イ04さ|b`ふす46イ0えc😐🐱c0😐🐱_5😐🐱_まリ3…🐱_|62✽yわえ`y1bb✽えう🐱⧗うb4✽イ^b◆…🐱7いリ6y334さy4^`2.|.0`モ.","$ワ}`ip▒ち⌂カホキq~♥😐a☉|を✽02るマ^mフ","$ワ9|を✽シの2⌂6マ^mフ","$ワ⌂カホキq~","$zオ⌂4とこ⌂⌂るノ⌂♥しヒpmoセ","$シるゅとこる█4}iメbな","$zオ⌂4ョヌとるノ♥しヒpmoセ","$ワ⌂カホキq~ち█74の2の6とる😐え_い^て/♪ヒpmo▒.ま6✽.","$z3とホキ~⌂1る😐◆_4ノ…◆`ち😐🐱_0😐🐱c2♥し😐🐱_1…🐱c7♥なウ🐱`.♥フ😐◆_5♥x5😐リ","$コ8piたqrqlofキ8kxッ웃_Rあi▥[qfjbあ^E●xdi8cxs5あs78cxs◆8cxs68c","$^Aニ03xifcq[qlm87░ifcq[_lqqlj●0zn02け{n03●10","$u85zv8え{t83░e829u●zv●54xt82ze829uけ{v●26xtヨ…6✽74◝け2…5て6◝あt83ze869u836◝870…2て/zv●え😐2ふ14◝あt826xe86","$uあvあt86xeニ039u●62😐2そ5zvニ✽xt83░e●5😐3⧗{tゆe8わ9u●/6😐3つxcifm8q","$u●{v8え{^p●9u●56😐◆^+/","$u87{vヨ3xt86xe●.","$u●zv86xtニ{eニ6","bU:0|v18:n","$z+/⌂3🐱マrpf`~","$ワ⌂3🐱█5マrpf`♪","v9","$z/のホキ~ち⌂カホキq~ヌ6⌂.ヌ█3.⌂3█5マ^mフヌ⌂🐱⌂01⌂ム█3}ょ`qcfiiな…5ト.█4}iメbな⌂39.|64ヘ.ゅ2█56ののヒmoな…5✽.ゅ/█53█31█73ョ}ょ`q|61☉26|60☉3/ち|^6みシろfiim▒い1ュウ2✽cfiiな…c☉.","$z/✽⌂を⌂ト|.4⧗0}ょ`qcfiiな⌂☉⌂む⌂ヘ|.4☉5}ょ`qな█t⌂◆9ウ7✽.ホoメqし","$ワ⌂カホキq~ち█74の2の6⌂.0⌂を⌂0⌂2ヒpmoセい_✽.","$z0と⌂03とる}iメbな","capture","$u●.zv83░t●zeけx^p●","$ワ⌂カホキq~⌂39.◜ヘ42█74⌂6⌂0█7.😐2✽14の2ヒpmoセ⌂ソ|.4☉4█7⌂/6⌂◆😐2☉い/☉{mキqぬ","$zそ0⌂◆⌂✽ヒmo♪","choice","$zVLRO!@ELF@B!=ゅ6の2█5ろMし","GET OUT","RETURN","$zMょppの⌂ル█5ろMしの1⌂りの7⌂☉█5}ょ`qな█>の3いaヘ1/いa☉15いaオAゅ1いa/わ▒ゅ7ウ5ヘ6.ウ5☉64ウ5オCョ|aそ3ql!`ellpbョ6…0そ","to select,","normal_end","${`コン^ぬち}`ip▒█ゃojキ!bkaヌ2█33█5ホoメqし█qeb!qorqe!ib^sbp!qeb!t^ょelrpb█5█47█4い6⧗","$suあsvあ^J8cxeh8k","$#uニ1zv83{t●░eけx^^8pvxil83{ef●44x^p●x_C8.,1xsンqf`キ[cfょ8q","$#u85◝●44xt●░eけx^^8pvxilゆef●44x^p8+/x_C8.,1xsンqf`キ[cfょ8q","$#u●.{v87{t●░eけx^^8puxil874xef8え{^p●x_C8.,23","$z2ヌの1⌂65█3}ょ`qcfiiなのミ█30の3/…6/_2⌂27█53…5/^ヘ.⌂46ウ_☉…7ヘ","!run:$1|aF:$2|aH:$3","table","$#alkb8%/x`V8%░dn8%1xeキc8%{`k8%3x_lニ3","$#u8%/◝8%░tけxeけ","reward_e","v8:t|f_before:t","reward_f","f_before:t|v8:t","$シるちとこノ})◜☉0◜ラ7}ょ`qcfiiな9ま71^5}ょ`qな♥しる♥しいそ_6}iメbナ4☉3ナ4ミ/ない◆a","$シヌ4█3.とこョ0る}ょ`qな⌂…🐱a25ヌ7い2み/い2ふ","$z6⌂.ホキ~⌂2█7😐/✽","$z6ョホキ~⌂2⌂2😐0✽","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bo:50|ez:t|deploy:t","$#^C8%/x^E8%░u8%1◝8%2","$ッ83xコ8pmi^vx_R8.","$u●3zv87░tヨ░e82","aS:e|at:e|cj:e|fM:e|fN:e","$u●4zv854xtニ{e●4xbkンdvあn◆あci^pe8.","$◆3♪7へ░61♥✽▒ソ♥3z60","$#u87/◝ニ5xn5웃tニ6xeニ{n48%/xme^pb●xad8.","$s5あs018cxsえ8k","4,7,8,9,19,22,26,44","$z5⌂0🐱█5マrpf`♪","$Ao,Obax>d^メ= Tfqe!qe^q!grkh=セx749T>IIBxBSB,!F'j!ebょ, F'ii!pqlm!efj,▒ワ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfょ, B8!dfcq,▒/ぬ","$BSBxVlr!`コb!_^`h# Vlr!ょキiv😐4⧗,▒░429T>IIBxTb!ib^sb!qldbqeン, Kl!jlょ!nrlq^p,▒ワ","was destroyed.","$zわゅヒcu~","$#u8%/◝8%░tけxe87xsuあsvあ^>ニ2zn78c","$zミゅヒcu~","$#u8%/◝8%░au8%1xav8%{_>8.","$zえゅヒcu~","q10:12|flash:3","$#u8%/◝8%░tけxe87xsu8+/,4xsvあ^>ニ2zn68q","$z00ゅヒcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01ゅヒcu~","$z0とこ⌂/る|つ☉01😐bみ3😐bふ3}ょ`qcfiiな9ま`0c😐bみ4}iメbな█3…^ふ0ま5み/ま5/`|71そま_1^4}ょ`qな█4…^ふ1ま5み.😐aふう02み7|7/◆ュ…bふ6…bふ1ち}`fo`cfiiしい002/い1✽…c005ホpbq♪█+/|_^み2…_ふヘま6/_う46そま`0a😐aみ5うc_てま6◆ナ5み|72/a.ま6みイ6aみう_1み+7😐aふ7うc7ト|a`さま`み|_cみ😐b◆|73/6","$シ⌂1るこノ⌂3😐1さz◆}iメbな","$z+ヘとこ█4る|み☉1⌂.}`fo`cfiiし","$z76ヌ.の1ち}`fo`cfiiし9….そ7}`fo`😐`つオのい`/^オ⌂ウa✽しョ5😐a☉☉|さ✽7}iメbないc✽07|⧗✽3/…◆a","$zbjfqqン[faibと█+6るこノろgし","x:18|y:20","go:0|cam_y:0","${`コン^ぬ⌂3}`ip▒","x:92|y:4","$ワ⌂カホキq~⌂39.◜ヘ6.ヌゅ4⌂4█74ゅ0|む✽オヒpmoセ","x:111|y:56","$ワ⌂カホキq~⌂39.◜ヘ.ちゅ0|む✽42😐1つ{ppmoセ😐1✽…cみ74…c/^ま_そz42|つふい🐱_","$ワち⌂モ⌂モとるノノヒpmoセ","$zオ⌂4ョヌとるノ♥しヒpmoセち⌂カホキq~⌂39.◜そ","0|8;0|8;4|pal|2","$z74ゅ0|む✽オとるノ♥しヒpmoセ","$z6⌂.ホキ~","$ワち█42█42とるノノヒpmoセョョホキ~","$z6⌂.ホキ~⌂2█7😐◆`.0█3.⌂6⌂0とるノ♥しヒpmoセョョまc◆ヘ😐0✽","$z74ちゅ0|む✽+0とこの3る|つ⧗2の2ヒpmoセ","$シる⌂4⌂4ノ♥し♥な♥な♥フ♥x5ヒpmo▒.","$zAO,OBAのの/ョホoメqしと█7/😐`✽5😐`さz0⌂3⌂03⌂6█3}ょ`qな","$z1⌂4と⌂5る}ょ`qcfiiな","$zb⌂わ█3█5ホoメqし","$シの⌂ソ⌂/ホoメqし█pm^`b8!cfょ!!!p8!bufqい/✽わ█5い🐱^","shells ","$ワ}`ip▒█QORB!BKAヌ6ゅ0⌂/ろMしち⌂カホキq~⌂39.◜ヘ.ゅ3█34ののヒmoな","${mキqぬ█Tb!ib^sb!qldbqeン,ゅ.ョ6█5ろMし█C8!Mi^v!^d^メゅ6⌂✽█4ろMし","$ワ}`ip▒█VLRO!CFK>I!DFCQゅ2█え█5ろMし","HALF BOSS HP","COLLECTOR","$z>-A8!PBIB@Q!!C8!@ELLPB█え⌂ル█5ろMし","$ワ⌂カホキq~⌂39.◜/わ▒るゅ0ゅ0ノ♥し♥な♥なヒpmoセ","$#u8%/◝8%░^>●░bP8%1","$シちるこノ|⧗☉2😐`ミzソ}iメbな","$z74█74の2⌂4とる😐えa1ヒpmox7","$z42と⌂6⌂0るノ😐えa2ヒpmox7","$uニ6◝86zt●░eけx^p●x^^8puxilニ6xef8え2","$u●4{vあt●░eけx^p●x^^8pvxilあef●3{n118+/","$#u8%/◝8%░^p8%1xqbjmlo^ov8q","vy:0|vx:0","y","aA:360|bA:0","!x:$1|y:$2|as:1","${`コン^ぬホキぬ9😐1ラワ}`ip▒","fourth_end","$z#と█えョホoメqし","$z#と█+4るこ⌂.ホoメqし","$zc8!abifsンと█5るこ█5ホoメqし","$ははcつつ3c3はははは_🐱43ク4_🐱3cふ🐱3はは_cミa^ミ/c6🐱4_ク46🐱3🐱46cむ…2そ4🐱4cク44ま2ふ1c53ミaり7/c3🐱4c5/ク43…2ミ2🐱4c51ク42…2ラ◆/^3り^◆ミ/c1🐱4357むク41…bわ0🐱415cルク40…b03ュcり4◆/い003/🐱4ュc.えト🐱/ク4/🐱3🐱755☉クい^☉1ル3う12✽/🐱4ム2.0`ク0`2🐱ク4/🐱3◆53え26◆53/い^/_1🐱`05て3🐱`05て1まえaリ6ま🐱^7c1り2◆aい`☉2`3をい2さ2🐱41リ5b/61🐱41い^ミナ4/63🐱4◆`6/🐱42イ00⧗いbさュ1.0`ク0`1う02☉4🐱4🐱`6す4イ36さり2◆aう6^☉1う66☉5み64う6^⧗2a73うabそ5り61.041り…`そイ16◆5り6えオムオ0い🐱aヘそ12/^◆131ル71イ^🐱c5り6え2い4わy1/`てい2ミル2a^ヘ1c7🐱47ク47🐱36リ1.041リ5…bト3🐱5オす47ク4🐱オム3🐱36ていえ_5…b/c7⧗66…bュ/🐱45ク4/…b☉^✽67🐱3はは/c1ル3◆a7◆いわa3いわ`0🐱43ク40いえ_ト✽3い4さト1ル312ク13◆/い^ミy1^6⧗い2ソ`🐱41ク4`…6みり3◆ト◆333ル31りca🐱4/ク4a…^わcつ🐱3cむ.46y1b6✽/c◆33/☉c33/…2さ|7^さ….そy370✽","$#u8%/◝8%░su8%1xsv8%{^>●/z`8%3","$s018cxafキld8kxafキld[nrbrb8bxdQ8k","HALF TARGET","vx:0|vy:0|aM:t","$c.|.0はつつつり3◆そヘ.え3.えク0010え5ラ.ク10005/🐱322ルソ21をル.031を🐱4/ま2✽すま4/aム0わ1ヘ.4ま6ラ7ま6⧗/🐱3す◆2.◆2ム🐱ュ/わ10501.ク1.005ラヘむ22ラ.021をソ31をり✽3ま6/60🐱/え5/え100ま^✽ム/わ5◆ま`ソそ/6わ✽う00⧗す3まbて0え5101ま^て1をルす2わ01.021むル.0411/✽り✽.|7b☉0🐱3を/◆2.0🐱1え50ま`052/✽/ま6☉1ル/す32🐱3🐱2◆3りす3◆1/🐱4/🐱1/🐱そ🐱4ュ|`bつ12む🐱23す322す2む🐱ト12む42む42む621そ2c.ウ`⧗0◆3/🐱3す31り3す3えわ|✽ュ0|✽ついリ|✽ふ◆1/cつ🐱🐱う0^☉エb⧗🐱☉む☉む0🐱30🐱3☉🐱☉エ2✽り✽.◆◜ソ3てい6✽03…🐱a7むえ|✽さ🐱3◆/う^0☉り☉わ✽む2◆3☉す3す`0🐱30🐱`0リ/エ4✽6/◆😐2/☉0🐱`4😐4て`え0|✽て3/🐱う`^☉✽🐱1◆`✽わ✽☉むす3す3ミす3🐱ミむ0🐱そ6😐リ|_b✽😐2ふ0い2✽/え_う10✽/`😐4☉3.|てそ🐱☉✽わcつりう50✽う64⧗.|6`さ🐱7す`むす33🐱7む☉◆そ/うc2✽7む☉/🐱わ|b2✽7.え_.うcb✽😐4⧗/✽り13てむ✽り☉む☉🐱1|66ふそう32✽|を✽0🐱`0🐱34🐱`0ナ^て🐱`0ナ6☉0🐱_/ナ2ふ0リ/◆413てそす`イ52✽モ☉/6て26ミ/`☉て07て07て☉🐱11☉て07✽☉✽☉て07モ☉てミ_😐🐱70`ミモ3`/6☉てミ16cつ🐱1を11ム21/わクえ5/え51え50え5をム2🐱わ1む1🐱そ2y1c^⧗ラを31.え500010えクえ1をルむ🐱03ムラむえそヘc🐱4ルオルオ.ク4ルオ11cムう10☉トy3b^⧗0^む0🐱_むルオ15c✽り30🐱…2さ🐱⧗つト◆/_y2ソ✽cて🐱3🐱y2`0⧗c🐱c0🐱3⧗/_ト◆13…2ト.03🐱02ト◆/◆2りc☉.03す2…6ふ30🐱30そ3◆1/c☉🐱3◆/…2み.0y3a0⧗|76☉7🐱3◆0…6ふむえま`◆…えa3🐱35む🐱35c🐱y3ab⧗3そ🐱1◆3りc🐱/🐱1😐2さ1/えトわす/🐱3ソ🐱35/cム3🐱33c.0イ^6⧗2す2む12す/c🐱ク41ク1/ク4ムを/◆3り15オラ05を🐱わ1504ル05を1/cり31り3ヘ2🐱3y4``☉3y3オ✽2/す/c🐱32🐱2す/◆ウ4✽を0y4c4☉0🐱2🐱0◆3え0◆2り◆エリソ15を.そ50え5cル🐱3す2/🐱21エりaう`^✽を0🐱3り🐱/エわ3.えク005を0◆クえ◆2c.◆03.◆3をす3/y244✽/c🐱2🐱1`✽/`エbてす`/a✽ふ✽て/ナ0⧗2.そ`0a✽てりす2わcすトy5a6✽0◆2ナ6⧗|b🐱_3|b🐱^す`0🐱2す`🐱16ナ2☉aす2/◆2て🐱☉モイ5^☉`🐱0◆2てり16りc🐱🐱2.◆20そ2り22.◆2c🐱3.|b^⧗^てナ2☉🐱2✽ナ2⧗✽0y63^⧗`ナ4さ/✽0🐱/🐱|7リ0|6b☉🐱/_⧗さc🐱2.そ20そ5ナ6✽|b6✽す◆2/◆_う4🐱73.◆aをすaナb/^て.|6🐱7すa.|62⧗`そ😐b☉リ.◆_⧗さ.4c🐱2り22ュ0そう🐱✽イ02✽◆2りイ32✽36て✽5り2ふ🐱1◆`を☉えそヘふ🐱11てをてをラ/わ2✽を😐2⧗1cを13🐱トり43をり22.そエ2☉ナ4✽2ナえ_✽を1ナ4み1ナ4トリ🐱ラ/yえb⧗😐4☉1_を1◆27◆2そヘわす3/◆2/◆2cり34ナ🐱^`2エbさ0`/cてを☉モそ😐え_り6ミ/え2🐱1`/cて🐱16/◆22◆2そ32.◆2/う2リ🐱3.😐0☉ナ🐱c22◆3を5り2りえライ7リ1/😐0⧗ヘ🐱1032|て☉3を33す/🐱16す3イ`リをy2`2✽0◆2c.033エ`⧗.エ`て1🐱エ`つ1り1をルム10…わえ53えク0すcトつ.クえ22そ2す3🐱1ナり02む1ナ020_🐱1cムさを4◆3🐱2y1^0☉_2|a6☉🐱ュ🐱2す302ュう54✽1/😐2✽05え13…わ3む3す0う2`✽52す332cり3_y2`6✽30◆2むり5🐱◆3🐱0そ🐱◆3🐱3◆3🐱わ70😐^☉え|^^✽う14✽5つ/`つ.ク0cつムむ055c01え3◆ト🐱/え3◆トcすト◆0そ3え/◆2ムトふ✽/`y554✽🐱`5すク12🐱5す3つむ.わ3ふ.え3つ13ふトつむ/🐱3ふ…2✽エ0✽ムむ◆0◆3ム0わ1をム03🐱0エ0☉ム_0す533ム/🐱/す5/🐱3.00🐱53.|_6☉/ウ4ふえ3y3bリウ^☉1y53^✽y6ソ✽すえ5`ム5/🐱_16む00モ20y^^^☉3そ|て⧗c🐱5/え3ヘ/◆3ウ2◆0ウ0⧗3.0`🐱え500す5◆/◆4ソすソえ33エ🐱_1◆3🐱そc🐱5ソ|_0☉ウbそそy7ソ✽ムむ.0053🐱00エ4ュ7エわ500エ🐱^りy^て⧗エえc/す30◆5🐱ラり🐱ラす1.◆21そ1ya/b☉_/◆a🐱0y4/b✽😐4⧗73ナり🐱ラをルト/🐱/🐱そcつ🐱/◆0◆え5そ1エ2☉0◆1そ🐱5イ_`✽み/c🐱5000◆2む🐱yba^✽y77`✽5🐱5/わ50🐱3そ01を.え3をむ/◆1.ク15り5/わ1り🐱130イ22✽り3/🐱5🐱ュ11151135ヘ5む5を45す1ウ`✽ムむ◆03り01を.0◆0◆1むり5り5ソ01ムむ◆トう34✽y74b☉2す2🐱ュ11を0511を25ヘ5🐱225むム31をルcムり1.え3.クえエ`⧗1030◆ク15🐱クえク001.クわ3す3ルをル03/🐱2.◆2|`bト3.0エ4⧗ル.◆3/え5🐱03そラをルりす◆3.う10☉エbて0え50🐱5030🐱3す0エ4◆2クえ3う14さソ1.え5🐱ト02イ`b☉う72ふエ0✽1115/え2ル.4ル040y`60✽|✽⧗^ル.4⧗オさム5🐱4つオ⧗オつ3ク1ムcム🐱1/◆1.えクわ30◆2ルをルり◆|a^み/え511を/え5/え3ル⧗つ⧗◆/◆_⧗つ⧗🐱0|て◆3つオ⧗.ク4さ5🐱4ル⧗オ⧗ルむ0_🐱/◆3さc.ク01.そえ5◆1そ|c`☉yわ0⧗6り3🐱12🐱03🐱ト.0⧗つ0🐱そ_/^◆そ/_⧗つ◆そ/_む🐱03ヘむ5🐱3🐱13す3/_🐱0◆cさc.ク11/🐱5/🐱◆2そ/うa2ュ/え511ュ0え5ソ⧗むえ0_⧗0🐱ソ_⧗む/🐱ソ_トえそ7🐱うc0✽3さり🐱/◆_つさ45を3🐱ク14ク16を3す3🐱c333す3🐱23す3◆/|を/cむ☉/`☉c.41をムy`c^☉り1を2ク1ム5◆24◆2cト◆24◆2.そ2/|を/_む.そ2りウ`⧗42ラ4ク13◆2り62cト/62.そ23|をさ1/い^✽17c.|b4⧗3ク1ム53🐱4|b4☉43す3◆3|をつむ0🐱3cむ2ルをさュさュつ.ク4つオつ.4ルさむ42む🐱0305ト30b/リ52え3ム🐱ュ20す53む1を.ク◆2そ🐱/え5c.モ0え3✽をさ.ク4さ.ク1さ.4ル⧗ル.4つ.4◆1/🐱そす3え00エ4✽5えエ6さ🐱10す53ル1.◆エbラ/c13つ✽ヘむ02す2む🐱/y`02✽3🐱ヘ/◆2む.そ🐱31✽3b/イ🐱⧗む🐱33ュすク0◆ソ🐱45ラそ/エbラ✽10モをり🐱0◆3.◆ycオ⧗3.そエbつ◆/ク|a`☉.わ5/わクえ53え5🐱ュ007.そ1エ`ラ|.0は|.0⧗c5c17132^.001b^1`😐^✽1さc☉36☉1c☉むミ1◆^5c041c14😐2✽0◆2い0✽つム4c☉46🐱16☉つ171◆^つ453c.41ク40c1い2つオ1c☉0c26そ36ルえ13⧗5c04/c.4ム◆0ク4/cむえ03い6☉.0cオつミ1c/6そ56.え42🐱3⧗1c24ュつ.4ム/🐱`🐱0ク4つむえナ`て2cす3つムす5つむり76.えク41🐱3⧗/c1425オ0🐱`ム🐱ュオむ0🐱/すま^さ1c☉✽むつ05✽.05cモ.わク40🐱3⧗て0445むム0🐱`◆0ク4むえそ🐱ま4⧗0c☉/6トモソ^c.00ク4/🐱3.え`オ55むム3い`そク1_ュトま0⧗つ207c17/bル03⧗て.46いbさ4c⧗cム🐱_ム/_ラそcつりc☉/60c00`cて🐱☉み.4.ク◆3⧗てそク|`0✽2🐱ト6つ⧗c.ク1ま2ふ✽2c015c01つ17.4ム/◆^/cラ3え5オモをつすクわ12^/|6b✽500|`6✽/c☉✽1cルモル3cルモルむ0🐱え1ト⧗/c/^11/わ5みつ/6を✽/c.え13ウえb|7^ふ1c213c21むえ|7^✽2c☉/cオみそ✽☉/bミつみ1c☉1ま^さル.0ま`み|7b/わ4/◆^3c☉/c25み1cみュ/c☉2|72ふy_52✽/c☉/61う1🐱7む/🐱ク4ムす◆^4c☉.4/b151b05つ☉3ま6◆うc6さは/cむ🐱05りす◆^1cム04b54c⧗イ44て16は16☉0c⧗5cュ1c07⧗0c/…^ふ1c☉367c36☉1c⧗5cュ0cミ✽07/…`つ2c☉c616☉2…^☉07オ/🐱…^つ4c☉0c`6☉4ウ2て1オ/🐱3…`そb/6みつ66☉7c⧗6cム1c☉ル.4✽/🐱3ム5いえ_3cむみ.4.ク4つむ56☉つミ✽3c⧗6c35ふ16ふい4み1cオむみ.4す4つむそ3い^ふ7c25ふ✽そ✽ふ6い`さつムオ/cむをみ/6をむ/6そ🐱/6☉/ま0☉^c251b7い^み41c✽ヘ/え226りい0◆4^🐱⧗い2て3c✽☉を/えc☉36☉0い🐱_/^ム3い.そミ0…`そはa…4さ`c☉16☉`😐^そac☉/6☉a😐^そはは⧗は3c4ク◜ラ…`◆c^c^","$/6☉🐱⧗す1をさす`😐🐱_a🐱…🐱abす`すcす1をす/☉🐱/◆1を.え◆`|み☉1😐`⧗ヘ.◆`✽む.◆1を.◆2.え2ル0|ては|ては|て764.◆bすえ◆b🐱イc6☉^す`す4y1ヘ☉リ0🐱2c.|.0⧗4🐱/🐱✽0🐱`☉ふ🐱ミふす4☉さ🐱✽ミす2ミす0☉ム/🐱7ムすb✽むす`✽む🐱⧗✽ル🐱/6ル/リりエ4⧗0🐱/す`1🐱_☉すa⧗ム🐱/^む🐱✽⧗い2ソcみ🐱/す3😐2てcつを🐱0…^みcつむ😐4251🐱b.え4すb.え2すクえ4すクえ2🐱☉.え4🐱⧗|✽さ2.い600まり6`い6さま🐱`ま6/6い6◆`|6り5|`.モ◆1|6🐱^0y◆4✽_☉.4むさ☉.0すc✽.4むつ✽😐り3いり2…6◆い.え…🐱_ミ.4むミ.0すa✽.4むふ✽😐り2…`そ…2◆…`/`😐`☉|c^☉6.◆`さ1リ☉.4さ1リむ⧗さ😐bミ😐2⧗…6ヘウを_イ^4ふうb40`イ^43.😐リ…リイ^44.|`🐱aう^`☉5☉.4むム☉.0🐱さ✽.4むさイ44☉😐🐱bいり2…6◆い.え….0`|6ルcイ^b0わbを.|.4ラムみ.4す`|✽さ2🐱/b.4いり3◆c.4…🐱bい`◆ま2わいり5ウ`ヘい6ふ3つ.4す1…6⧗|b.えナわ4エわ6い^/^い002…`ヘ|a2み|み✽.◆c😐b☉|✽て|b0✽3つをy24^7`✽む✽さ😐🐱a4さ/|_2✽3|aえ_う5えcイ52☉ク😐🐱^|✽ヘう3🐱aう1`◆/イ_6み^|✽さイ5`12yわ^ふエ`ュイ6🐱cルう^4ヘ✽☉をさう1b✽😐🐱_う0^✽😐リい.え….◆ま.え|6ムaうc^☉1うcわ0y176モう6402y1_402y1c4/`y162わy172/61つy43え_1つをyえ2✽イbル4y2モヘ|b`ヘイa`◆イb2/^y33^えy25604y3400by42わ6y34`0`y3441^ナ4☉うa424y1`2b^y3_b/_y`c0◆|.0は|.0は|.0341🐱`⧗つむて☉つり☉すb.◆0すb.◆`✽ふ🐱/6ふす4✽ふす2✽ふす1✽さす4✽さす/✽さ◜✽/リ☉す0✽☉|み☉2|み☉5す/✽ム|み✽/|て✽3す0✽む|み☉4|み⧗/リルす2✽ル◆|.4オむ🐱✽り0🐱72🐱2み✽むさみ✽むすc✽むムつ✽むう/6み/🐱02🐱2り✽.◆^.◆4りすえ2y17^◆3🐱12🐱`✽⧗.◆1☉⧗.◆^☉てそ/^り✽⧗.4い6みa🐱12リふ✽す1ふ.4🐱/`をウbみ4リ2リふ⧗す`ふ⧗すcふ⧗す2み✽いえb0🐱32.","go:0|cam_y:64","aq:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hk:n|aM:f|q37:n","aM:f|q16:0","$ワ⌂カホキq~⌂39.◜/わ▒ちゅ0|む✽2ョ2😐1さ{ppmoセい5✽.","$シるノのの♥し♥なヒmox5ホキqぬ","$シるゅとこヌるこノ}ょ`qcfiiな","$z+/とこヌる|み☉😐`み3😐`ふ3}ょ`qcfiiなと█4…1さシノ⌂0}iメb…6トz5ホpbq♪","$z0⌂11⌂ホキ♪ゅ⌂12😐4ふシる}`コン^~","$ワ⌂カホキq~⌂えヌ6ョ⌂.とる😐◆^{ppmoセい5✽.","$zc8!rkilッと⌂0るこ⌂/ホoメqし","$zt8!ょsンpb█+ソとこ█+6る|つ☉5ホoメqし","$シるヌノこ♥しこ⌂.ホoメqし","$シ█34るノ♥し♥な😐🐱7{ppmoセ","$z2と⌂01とョ}iメbな","$#u8%/◝8%░^C8%1x^E8%2","deploy_s","$#u86◝8%/xt●54xe86","$ワ█74の2の6とるノ♥しヒpmoセ","$zそ0⌂ソとるノ♥し😐🐱7{ppmoセ","$z0とこヌる|み☉6ホpbq♪","$ワ⌂カホキq~⌂39.◜ト74█+オとこ█+6る|つ☉2のヒmoないb✽.","$#uニ6◝83░t●zeけx^p●xkbuq8%/","`",".","$z/と█43}-~マメ~","$シの}-~ろio▒","$ワ,🐱/との}-~の}Z~♥|み☉◜み{おヒnoんマ^u~","$░たvャeこよvほ}▥p▒","$░たvよvほよeほ}▥p▒","$░た^Jっ~ャehカ▤き3ャuよuよtこタ~…3◆▥…🐱70きuヤ~っ~/や^E⌂};;いc☉4~4/とテ~ち,/エ0☉z/い`さ.⌂ほま4ソ0ま4ュ"}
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
local bk=n-b+1
local aq=a(unpack(st,bk,n))n=bk st[n]=aq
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
for aU in all(z3("$シへ~モ⌂カヒmifq♪",aW))do
local cc=z3("$シへ~12⌂カヒmifq♪",aU)local v=cc[2] local cd=sub(v,1,1)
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
function z6(ac)
if not bd then
bd={}for i=1,#bC do bd[ord(bC,i)]=i-1 end
end
local ae,i="",3
while i<=#ac do
local b=bd[ord(ac,i)] i+=1
if z3("$シる}$▒⌂ほチ",b,bC)then b+=bd[ord(ac,i)] i+=1 end
ae..=sub(dc,z3("$シの}(~⌂こ",b),z3("$シの}(~のこ",b))
end
return sub(ae,1,#ae-bd[ord(ac,2)])
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|/x1/.|0웃z.^]p9░]`93^_8z|1y/0.)~]g▒x;~84}お._x2🐱.90//▥x█..c.`♥▒x3+~x.}w█0ccˇ●.a94}に|2.b.3か8]f∧z8{せきxz./♥~▤ら}c0/.2q▒▤▒kl█1obゃんy0|3|4/4}ア^i5.;く^j❎ゆ/▒p★x6/0}:}ケ●▒ね1/3|580█2❎け♥♪ˇ★}px4/2}m}j/7.5fk06}<あ.81/1🐱6.1]o웃たz.れ/bo^a∧た/5█6😐6xv"
function z7(data)
if sub(data,1,1)!="$" then return _ut(data)end
if not _sl then
_sl={} _sp={}
for i=1,#bC do _sl[ord(bC,i)]=i end
for i=1,#_sb do _sp[i]=sub(_sb,i,i)end
for i=1,#_sd,2 do add(_sp,_sp[_sl[ord(_sd,i)]].._sp[_sl[ord(_sd,i+1)]])end
end
local out=""
for i=2,#data do out..=_sp[_sl[ord(data,i)]] end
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
function z9(ar,an,df,bl)
local dg=bl and aK or aL
for b in all(an)do if b!=df and dg(ar,b)then return true end end
end
function ff(ar,bF,bl)
local aa=ar.aa local az=z3("$1▒~よ^pノ}(~こ",ar,aa,bF)
if z3("$シせ~xefヤ~れ3ノっ♪9…◆aケ",az,ar,bl)then az=ar.hi z0("$pニき^pユ⌂ほ",ar)end
if z3("$シせ~xilタ~れ3ノっ♪9…◆aケ",az,ar,bl)then az=ar.lo ar.as=1 end
ar[aa]=az
end
function aJ(ac,ce)
ac=z7(ac)
local ae={}
for aU in all(split(ac,";",false))do add(ae,ce and ce(aU)or split(aU,"|"))end
return ae
end
fg=aJ("$61♪0~{6⌂そ~{6⌂ミ~{6せ{そ/~{6ヌ5▒モセ█33▒モセ█41▒モセ█5シモセ925ら1░10957ら1░10█57♪░1091░57♪░10⌂05▒▒と05▒▒せ▒05▒▒91▒05▒▒925♪0▒6▒0へ3♪0▒6▒0へ{57~3~3█z25し5")
function fh(id,x,y,bm,aD)
return z0("$f★jlqfcp[ょッvカ82ネ~ちubすョミ0ろW♪ˇい^そ8.い`✽め2ひフヨxcd▒ひし●しれ1♥フゅ}XY~❎ユu3c32ちub.ホlhb~ネい🐱7/}XY~♥フの|つ⧗2♥フヌ😐1⧗0ノ♥なナ1ふ…/☉{w1セナ^つナ5☉",id,x,y,bm,aD)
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
return z0("$p●なヨxcf▒ひフ●な⌂🐱タ~っ▒のヲ⌂ネし♥なるノ♥フ♥しテフ",dh,x,y,flip)
end
function aE(ac)
return aJ(ac,z4)
end
be=z4("af:50|bo:25|jump:0")
z0("$p웃_bxn01あオの}(~ˇ웃_bxgrjmあ0ち,14}(~9い3✽ち,む})い7✽ヒnoん")
fk=aE("mass:1|aq:1|w:6|h:9;mass:2|aq:2|w:7|h:11;mass:4|aq:3|w:8|h:13")
function fl(aV,cf)
local bG=false
if aV==9 then
while stat(30)do
local ch=stat(31)bG=bG or ch=="f" or ch=="F"
end
end
local cg=stat(28,aV)
local ah=z3("$シヲるっ~91♪しカ",cg,bG,_ENV,cf)
_ENV[cf]=cg return ah
end
function aL(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bH()
return z0("$f★コへな}#くっ♪9◜☉4◜⧗z1ャd_ちヤ~ヨレ8め1ハ^C★^C⌂.ほも😐2⧗.タ~●4😐4✽a⌂チ86サclぬか●3…2て3…2✽そサdE…3ラ0…3☉2ネx5}dc▒か●3😐0☉ej▒か●6ˇロd_あ1.❎あわね6▒")
end
function fm(an)
for h in all(an)do
if z3("$/x▥と}ag▒}^I~",h)then
bH()
z0("$pロvニきv⌂6.ヤ~れ5やッゅチっ♪と♥xbS😐4⧗z59ま4✽ま2⧗/♪や^E😐5ラ/◝ャeほれ3😐7☉/xeヲョこˇロsvロvよvタウ6☉ワ∧_bxgrjmウ7さ/😐4⧗",h)z3("$/x▥へ~13ね3~")
return true
end
end
end
fn={"was destroyed.","was chopped up.","was shredded to bits."}
di=aE("x:16|y:26|as:1;x:176|y:36|as:-1")
bn=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dj(h)
return z0("$oけセよu⌂こよvヲ⌂ラよtのほよe…0☉6ね{3",h)
end
function dk(b)
return z0("$p●♪★_kひしあ/も●しノ}$▒タく87ひ~ヨ♪しもニきuせ~xuヤく▤き59😐7✽/xtこせ~xuせ~😐0☉{:く85レ●~め5ひし●し⌂こめ0",b)
end
function fo()
return z0("$f★コへx7チヨレ8め1ハsえ★ckゅ}oka▒ろio▒⌂こ}XY~ハコけx7ˇロ^Jあ/カハafキld8.い0✽F8.も★ッヌ}#く●/ネ▒.テ▒か●/")
end
function _init()
return z0("$スork8.❎ユu3c0a⌂ホlhb~サcmぬもあ4ヒq^んへ▒/チ87❎●ぬへ▒0ね3~ハsそ8.カハdAあ/🐱サcsぬめ03エり11エリソサdB…`/^2チれ29😐c◆3ま_✽わサ`@|aわ3…5⧗.ハbiけ▒4ね{/❎ユu1/🐱9|☉ふソ🐱}ょilッ♪ネ▒5テ▒サ`?ぬめ0|`わ76ナ`☉3サd^ぬま6つgニ3")
end
function fp()
return z0("$f★_J82❎ユちちu1す}ょilッ♪ˇ…7✽.め2も★コへx7}#く85ハork8.め5❎●ぬへ▒7ね3~ハ▥あ6.█70}ai~…`☉え…`みsヘユウ`✽b`v`iンけ~/ね{/い_⧗0い_✽`ゆarい4☉dQけ~1ャuの4こャv⌂6ほね{1ウ2⧗2|6c◆8ウ4✽s08.…6⧗3…6◆/あ/カハc[_bclょあモ█7ヒq^q~❎あ/}`A▒も웃ork,`kxメqolニ3ハqrqlofキ8.め03…^てabifsンvニ7|63て|61つsソ😐2さgニ7サcQぬサcVぬネ~4テ▒")
end
function aK(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fq(n)
return z0("$oツち,3タ~っ▒⌂れ59…リ6…🐱c0ヲゅ",n)
end
function dl(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aM:t|tread:0|q16:0|fr:0|gb:0",x,y)
end
function dm(dn)
local as=0
if z3("$zモヌヒq^q~")then as-=1 end
if z3("$zモ█5ヒq^q~")then as+=1 end
z0("$pロsu|✽✽ちち,6ほとゅ,0}(~9…6✽{に…^☉jfa♪こ",as)
if z3("$z22へ▒44ろi~っ▒ャ^J")then
z0("$pロsvユとほ∧_bxgrjm}(~",dn)z3("$/x▥へ~14ね3~")z8(17)
end
z0("$pロcoユャco⌂ほマ^u~")
end
function dp(bI,dq)
z0("$pロqょッ|ささャuことほ█4}&~",bI)
if not ab.aM then z0("$pロnオ|☉☉⌂こ")end
if z3("$░た^Jっ~とカ",dq)then ab.fr=5 end
end
function fs(bJ,p)
return z0("$p●♪ヨxch▒ひしあ0ち,76}(~∧1xj^pp}-~ヒnoんひなけ~5せ~xu∧1xtの…^☉にせ~◝∧1xe😐`ラ1xt∧1xeせ~x^p♥しナ6さ^nね{5❎★^q♥な}ッa~もニ~xqbjmlo^ovカ85サbvぬめ5レ●な",bJ,p)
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
return z0("$`け~6よuよvよtよeるテフ",b,c)
end
function fv()
return z0("$f★コへな}#くヨレ8め1ˇヨxork,alkbxッ8.カも웃ork,`kxdfcqp😐7✽●/ハコけ~7ハdfcq[^dbユ😐1✽?あ/❎あ2ね6▒レ8かま1つ1いリsラあ1.")
end
function fw()
return z0("$f웃ork,`kx^``fabkq82ハコけ♪/レ8め2❎●ぬへ♪0ね3~ˇロsuユネ♪1テ▒")
end
function fx()
return z0("$ス_R★_R⌂こもロn1585❎★▥ち,14⌂}`h♪サarぬ❎★_kろj▒レ8め5ひ▒웃ょ`v`iンxu9|ふさtの}-~こ∧▥😐5つにひ~ロuˇロuロuち9.…_✽とャuほのマfa♪こま/✽sま0☉/エ7さ░たqょッ|ささャsuこ█4}&い🐱^vロvャsvう0^⧗|acみ|6🐱bv|✽✽…c✽う5`ふvャeナ2☉/✽ヤく●6ナ^⧗z/✽…`⧗にう_◆^4♪2ね3~か●6う_🐱^f|c`⧗/ほ}▥p▒⌂タ~▤xう2b☉^Jニ0サctぬめ00")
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
return z0("$スdlユャuャtの}-~こ█42ほ⌂70⌂モほマfa♪ハ`コ[v★コへ♪3チ▤き39エ`☉v█クま1さk~ヲち")
end
function fy()
return z0("$sロ^J]sロu]m●~]mツ❎あ/}aj▒ひ♪ユ,14ひしあ/ヌ}-~ひなあ/ひフあ2も●な♥フタく827ひx5ロvャeこ❎★▥ノ♥し}`h♪もロuョタ~●3…b⧗4♪4ね3~か●3い🐱^░たtこ⌂62ヤ~●7ˇロuあ/62…_⧗に😐`✽suユか●7ウ2✽v⌂4タ~ニ1…^✽vあオい6☉vユャsvマ^u~かい◆_^Jあ/カウb⧗う/🐱`⌂✽ヤくっ♪ウ2☉ワヤくヨ2ひセy◆c✽{ahウ1⧗n15エ4✽っ~♥セ😐えa1♥x5エ`☉:くヨ.|a7ふ✽|76⧗+う^6て4♪2う5^⧗11も●セヨ|b5☉n15●セめ11め12|75さ822イ55✽n15イ6えb◆]m●xう^4さ░7うa/✽u9|ふ✽7うaa☉う_cてマfaイ16てシ.}#く82|7a☉うac☉21め22も★_kろj▒825め27め25ひな●な⌂こめ7❎●~と}am~サarぬ")
end
function dv()
return z0("$f★ッゅヤく82サeoぬレ8め2も★コへフチれ19◜☉15😐7/66チ86サdgウ6✽6ひ▒あモ⌂7ヒq^q~ナ◆`3ウ6⧗シとっ~やm[_bclょカニ0ハqrqlofキ8.ハdA웃_bx^c❎●ぬへ♪7ね3~ˇロu웃ょ`v`iンxu9|ふさtの}-~こ∧▥😐5つ+ま^⧗vあ/✽ャeほ❎★▥へし.ナ_⧗1xork,alkbxッ8.|``✽サctぬサarx|`^✽|c3✽…_さo8か|c`⧗…/☉シもy◆cみ05サcGう64✽05う4bて7う`4/6/う`4✽1/|`6✽い🐱cシやcmヲやd^ろF|^1✽1|7リdQヨ2サc@ぬめ1イ44ふ1.エc✽24ハ_R★_R⌂こサcvうミ☉sラ|✽✽⌂}+イ2`み|^b✽82/レ8め2|7リsラちタく822ハコけし/め22レ8め24ウえ`2う/6☉3.サcuう37✽3.|aえaイ`6✽832サcC…7☉|c_ふ3}#く835レ8め35y◆わ_pロd_ユャd_|ca⧗マ^uう0^てy◆bヘ41レ8かけ1もエ1⧗14}&~█|b3☉45サokaぬろn▒91xafxkbuq[mloqろpxイ6^✽😐5☉8イ2b✽…7てにかけ5イ3/✽q⌂イa2✽}ekう_c⧗C∧_bx_lヤイ5/✽0やs/い3☉853yえ`☉/y12_ふ/ぬへし0y1cえ`zcy12_☉~6█y261さpロsu8.う^7✽53❎★`gち,✽ろq~もあ7へし1ろi~857サc>ぬめ57|75☉2ユやsヘう^^ソ")
end
function fz()
return z0("$oロ^Jっ♪や▥やょ`v`iン}^H~")
end
function fA()
return z0("$f★qrqlofキれ0やsソカれ1やコへな}#くれ0ろwぬ…aヘCちタくヨレ8め1ハdA웃_bx^cやdAい1✽{おマメ~ハ^Cユハsヘあ1.❎あオね6▒も8ま6☉_bx^cヤく●.サcsぬか●.")
end
function fB()
return z0("$`★ょ`v`iン⌂カ}aQ~ひ▒★sヘちヤ~ネし2せいa☉xu|ふてvとっ▒█5ヲ⌂/テしもツけネし3ま7/_|ふふz6こや_Rゅ}&~こウb✽gけも★qrqlofキ|a7☉3▒▒ろwぬっ♪やコへなチ●1も★sソ…3てCy◆1⧗●.ネし4|_aミtの}-|7c☉z10ほ|a6み{w1♪か●.ひ~けし5やdA},,~へし6|て✽░_bx^c😐_さ7},,~ネな.♥エ2み|77/c/~}$▒の}(x|^6/^2か●1")
end
function fC()
return z0("$pツ★s01っ♪ち⌂.ほれ1ャt◜✽おひ~あソャuとこ⌂70⌂0ほマfa♪も★コへ♪3チっ♪やs.⌂3.ヤ😐^ラ0クタ~83ひ~★dl█42こめ3ひ♪ロv⌂3ほや_Rの3}-~ヒメ▒ゅ}(~こ|^6そ#く87ひ♪あ04ノ⌂ル|a`☉g87ˇ웃dQxu웃dQxuる∧dQxuほち,オエ`ふp웃dQ◝웃dQ◝ノ∧dQ◝い2て0い2て")
end
function dw()z0("$ス[★_Rヌ}&~のタ~っ▒⌂5ヲ⌂6∧dQxuやdlほろio▒█7ほ∧dQ◝や`コ[v…7そ4😐0⧗e♪")end
function dz(bK)
if (not dA) z0("$ス[け~ミちu`す█え26ろW♪")dA=true
z0("$ス[ユu3c32ちu`.ホlhb~")z3("$4~15とちチ▤x😐/✽3ら3と█42….◆10▤ぬ😐a⧗w1~",bK)z0("$ス[ユu3c32ちホlhb~")
end
function cm(dB,bL,c,bK)
return z0("$`けな/ノとテ♪も●し82❎●し}aw▒め2ひなあ67ひx5●~へな0⌂カヒmifq♪ひセあ/も●セ♥x5}$▒タく●1ひフヨx5セネな1♥フ♥な|6c✽p●な●な█5こひセ●セ⌂こめ5",dB,bL,c,bK)
end
function fD(av)
return z0("$`ツ⌂}XY~との|つみ1|つみ2|つ✽{`jしネな2テ▒",av)
end
function fE(line)
cm("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fF()
z0("$スs.★s.⌂こハ_R★_R😐^⧗")
local t=v0
if (t==270) z0("$スs/あ40やdlこハs0あ/🐱や`コ[vこ")
if (t==450) z0("$スs1ロuョこやdlほハs2ロvや`コ[vほの3…_み3ウ0✽ま6ヘ4ま6ュ")
if t==180 then z3("$z5⌂0🐱█5マrpf`♪")end
if (t==90) dC(18)
z0("$ス[●xcJちろq~]◜さKち,ソろq~")
if t<270 then
z0("$pロuロuちのほ∧ょ`v`iンxu|ふてtの}-~こ∧▥😐5つ+😐5✽uほのマfa♪こ")
elseif t<450 then
z0("$ス[●x▥ちち,り6ほ⌂}`h♪")
z0("$pロ^Jあ/カˇロnオ|☉☉⌂こ")
end
if z3("$シのクヤくっ♪とヌ3.タ~",t)then
for b in all(at)do
z0("$ス[ツちち,り0ほ⌂}`h♪",b)
if z3("$0きvち⌂4ほタ~",b)then del(at,b)end
end
end
du()
z0("$スcッbユとヌえほ█4}-~ろio▒█3マfa♪",t)
if (t>=555) z5(_ENV,"at:e|cj:e|fN:e|fM:e|dialog:n|aF:0") run.cn.accident=true am="title"
end
function dD(x,y,r)
z3("$4な3とるノノの}-~テな",x,y,r)
end
function fG()
return z0("$pツ★s.もツ█7.タ~け😐1☉4}&~ゅタ~83ネな4やaLやs02テ♪め3か●3ネな5…4ュp●~★aLひ♪8…7そお⌂ほも●~ノタく●1ネな6るテ~ひ~●~ゅ0こめ7サmキqぬ❎あュ9|c1さに█えろI♪")
end
function dE()
return z0("$fロcoちヤ~ヨレけな7め1もロ^Jけレロsu}▥p▒ち,/ヤ~っ▒へフ.ヲへフ/かけま2✽nオゅタく87レけフ0め7…1✽svちち,3ほタ~●0レけフ1か●0…cみ,3ヤ~●3レけフ2か|て☉3")
end
function dF()
if z3("$░zッ⌂ヤ~っ♪ャd_ち◜さ3や_Rヌ}&~のヤく")then return end
local co=dE()
if z3("$░たsu}▥p▒ち,/ヤ~")then z0("$スs01ロsuちタ~")end
local id=z3("6|66;4|z4|1")[co]
if (co=="run") id=2+z3("$░たqょッろio▒")%3*2
if z3("$░zコへ♪3チっ♪やs.のクヤく")then
dG(ab)
return
end
z3("$ワ⌂カホキq~⌂39.◜そ")
local flip=v23 if ad>=3 then flip=ab.vx<0 end
z3("$4~16とャuろio|つ✽v|つ☉/~やッ⌂ヤ~っ♪や^Eちタ~テフ",id,flip)
end
function cp(h)
return z0("$`けフ5よuよvヲ⌂ラよt◜ュe😐0☉6こ⌂ほテなひ~ニきuひ♪8エ7⧗tい3◆も●~ノタく85❎ニきtの2チっ▒ち|6🐱72や_R⌂6}-~よu█74}-~エbふ&~ヌ}(~ろio▒…えaおる|c_ラzソ6う1◆_|`6✽/~|ca☉jメ~よeろey◆_☉/~⌂モこめ1",h)
end
function fH()
return z0("$`ユ⌂22ろO~ひ~★_kひ♪あ/も●♪る}$▒タく86ひ▒ヨ~♪❎ツ}`m▒ひ♪●♪⌂こめ1❎あ/やcッbちヤ~っ▒ちヲ⌂ホキ~サc?ぬひしあ/ひなあ0も●し♥な|74✽/6ひフヨxafしひx5★_R⌂ほゅ4}&~ネフ6♥しゅやkbuq[mloqほチっ♪♥x5█4タ|_^☉4フ7ヲへxク∧4xu♥し⌂いcて/⌂1|b4☉0ほ∧4◝♥し9.エc⧗{w1なひし8ま`⧗おか●0")
end
function dH()
local aC=be.bo/5 local aN=4+aC*9
rect(3,2,aN,10,7)rectfill(aN+1,4,aN+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fI(dI,dJ)
if z3("$z7へし1ろi~▤き2と⌂カ}#く",dJ)then dI()end
end
function dK()
return z0("$`けx5/やsえ█42|ふ☉{$▒の}(~ほテ♪")
end
function dL()
return z0("$f★ッゅヤく82サepぬレ8め2も★コへフチれ19◜☉15😐7/66チ86サdhウ6✽6ネx50テ▒エ4て7い2✽ラサaHい3✽ラ…6て1/…7☉6サ`コン^ぬ❎あ333ろU▒レ8か●6い`ふ3|_0⧗/♪やs.ヌ3.y◆_✽01ウ4◆░zs.ウ5ふ01ひ▒ウ_017ウ^✽😐7◆そ3タ~▤き3や_Rゅ}&~⌂ほヲち|`aトニ5サcSぬめ05❎★dlろio▒とこや`コ[v😐`☉|b`☉0サcEぬネx51う^4✽p●♪★^qひしあ/も●しノ}$▒タく820ひ~ヨ♪しひな★cfへx52せ~x^n},,~}XY~]sニ~xt]sニ~xe]m●x5]m●フ❎●な⌂4う/^☉6}(~9😐7さ-~|a2☉…◆`4♥x5せ~xu…🐱70~xy◆0⧗0~xtせ~xeヒpmoセひし●し9.う1a✽め10サmキqぬひx7★`gひ▒.う/^☉◆♥x7う/_み3.ひセヨx7▒.ネx53へx54ち⌂0∧6x^>ほゅ|a_そ1マfa♪う21✽░6xu∧6◝ねう54✽◆ツ.|`🐱a23イ21オ31サcDぬか|み✽aCyえ_✽5yえ_✽`ゆatぬサaEイ7えbまb☉40も★qrqlofキけ/サcHぬかけ/かけy17_み.y22aュ2y1c🐱743サcBぬいcソナ`⧗6サcTぬかけ6")
end
function fJ()
return z0("$fあ7へx56ろi~●1ハsオ|✽✽⌂こひ▒★qrqlofキへx57チっ▒█4ヲゅもま5☉シヤ~●0もま4/✽.チ85|61☉08.カめ5ˇヨxork,`kい^☉…え_pウ1ふ8.ま5✽6あモ█7ヒq^q~エ0☉.😐`✽22😐a⧗g●0か●1")
end
function fK()
return z0("$pツ★sオやqrqlofキへセ.チっ▒█4ヲちこ❎ヨxcL▒ろA▒もツヌチ83ネセ/テ▒か●…4⧗3…4✽6ネセ0…4ト6…4✽そネセ1…5て")
end
function dC(y,dM)
z5(_ENV,"fM:e|fN:e")
for i=1,12 do
z0("$ス[●xcJへセ2やaLやs02}oka▒ことョ😐4つワ,3😐2☉ワ,03ほちち,/い2てにョ█5ま^つ{w{4}ッa~",y)
end
z0("$ス[ツれ5やッゅヤくっ▒█36ヲ█4.ゅヒcu~",dM)
for i=1,32 do
z0("$ス[●xcKへ~えやaLやs02}oka▒こと█3😐4☉z0,3ほの◜☉/~ゅ}&~ちチっ▒⌂.▤ぬまb☉w{4}ッa~",y,i)
end
end
function fL(y,t,dN)
for p in all(fM)do
z0("$ス[ニきuよvよo⌂4.よ^>ほち,ル3}(~こ…/✽z4.ヤ~っ▒█3ヲ⌂}`fo`cfiiし",p)
end
if t<40 then
local r=z3("$z/ヌ0とち,6}(~ほマ^u~",t)
for x=dO+8,dO+v24-8,dN do
dD(x,y,r)
end
end
for p in all(fN)do
z3("$4~17よuよvよ`テし",p)
end
end
fO=aJ("$Ao,ObaxEbv,セx749Ao,ObaxT>II+B#セx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!メ qe^q!peょaaン=セx749Ao,ObaxRpbセx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qqンfbp,セx749Ao,ObaxJlsb*!jlsb#セx749Ao,ObaxDlq!qebj!キi*!ere=セx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odメd!pq^qflk,セx749Ao,ObaxMょpp!C!ql!abifsン ^q!qeb!pq^qflk,セx74")
function fP(bL,x,y,c)
if (not dP) z0("$ス[けセ3ちu34🐱ちu6🐱ろW♪")dP=true
print("\014"..bL.."\015",x,y,c)
end
function fQ(x,y)z0("$ス[あミと⌂0ほる█|み✽{ce♪",x,y)end
function fR(av,aD)
return z0("$`けセ4との2}(~るョ}-~}`bfi▒テ♪も★`コ[vちタ~87ひ♪ユヌ10ほひしユ⌂22ほも●♪♥しタく86ネセ5ノテ~ひ♪●♪い_☉おめ2め7サmキqぬ",av,aD)
end
function dQ(b,dR)
if (b.dS) return
z3("$ワ⌂カホキq~")
if b.w==4 then
for x=0,3 do z3("$4セ7とせ~xuせ~xcifmっ♪ゅとほヲとこせ~◝せ~xeテな",x,b)end
z3("$4x7.よuよvテ♪",b)
else
z3("$4x7/よuよvよtよeテな",b)
end
palt()
if dR then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~2.とせ~◝せ~◝█7こや_Rの}&~こテし",x,b)
end
end
end
function dT(p,dU)
z3("$4x70よuよvるテし",p,dU)
end
fS={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function fT()
dV=aJ("$ワ♥ぬ∧.91ぬ⌂}/の}0ゅノ∧191♪ヌ∧2█391な█4}4へ▒95ぬ96ぬ97ぬ♥ワへ~へ♪へし95♪96♪97♪へなへフへx595フ96フ97フ♥z4♥░.♥4▒♥0▒♥4~♥0~♥4♪♥░1♥4し♥░2♥4な♥1な♥3な♥{4♥6ぬ♥7ぬせワせ/ぬせ░.♥6▒♥6~♥6♪♥7♪せz1せ/♪♥6し♥6な♥6フ♥7フせz4せ/フせ░4せ{.せ3ぬせ4▒せ5ぬせ{/せ6▒せ{0せ6~せ{1せ3♪せ4しせ5♪せ{2せ4なせ{3せ5なせ{4せ6フ91/ぬ91░.911ぬ91{.91z/91z091/♪91░1911♪91{291{391z491/フ91░4911フ914▒915ぬ916ぬ917ぬ92ワ914~914♪914し915♪916♪917♪914な914フ914x5915フ916フ917フ92z4921ぬ921▒921~921♪921な921フ")
end
function fU(cx,cy,aX,aO,c,dW)
local ca,sa=cos(aO),sin(aO)
for p in all(dV)do
if (p[1]<43 or dW) local dx,dy=(p[1]-20)*aX,(p[2]-3)*aX local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aX-1),y+max(0,aX-1),c)
end
end
function fV()
return z0("$pツ★cッbもツちタく82レ8め2ネx71とのヤく▤xいリ3ら/⌂…1003とゅ…1002エ700…1/_2と█3…1/^7…1004テセ")
end
function dX(t)
return z0("$p●~ユとのクほマ^u~も●~█4.タ~82レユ,39😐7さ-~}(~め2い2☉ソい3✽5い3✽か|て⧗9|.4✽/9い🐱`+ウ5◆jメウc✽こ",t)
end
function fW()
return z0("$pツ★s.もツのクタ~86ひ~ツ█7.}-~ろio▒⌂こ❎●~ろB▒も●~ゅチ85❎あ40⌂🐱ち,5ちョ9.カろRフめ5か●2ひ♪|72ふにひしあ/ノゅ|74⧗jメ~ひな★s/れ1ャuョこ⌂♥しほ}(~…3/わし}(~こひフ★s0ウ7てvの3}+ウ^/`…4ふウ_ヘ5●♪⌂.タ~っ▒ョれ5ノの😐c/☉ヲ⌂.❎●なやdlエ`☉4や`コ[v|^4☉.,5ち,1|6`◆と}aU▒♥x5う^.そ")
end
function dY(t)
local dt=z3("$ワとヌ3.ほマ^u~",t)
local dZ=z3("$z/と█え}-~マメ~",dt)
local bp=z3("$z/ちと█えほヌ3}-~マ^u~マメ~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bp,sy+(66-sy)*dZ,bp
end
function fX(t)
if (t>=515) z0("$ス[ユu4すと█323ヤくっ▒ちu^すヲちu6すちu0すマbj`mv♪",t) return
cls(0)
local dt=z3("$ワとヌ3.ほマ^u~",t)
local aO=z3("$z/へ~36とテ~こ",dt)
local aX=z3("$z/へ~36とテ~⌂,43}(~こ",dt)
local cq=z3("$z/と█43}-~マメ~",dt)
local cy=z3("$░zs2ヲヌ3⌂とほ}(~の4と}(~こ",cq)
local cx=z3("$░zs1ヲ█42⌂とほ}(~█42と}(~こ",cq)
if dt<65 then
z0("$ス[ツるノ♥し⌂.⌂カろRフ",cx,cy,aX,aO)
local rx,ry=dY(t)
z3("$ワ⌂カホキq~⌂39.◜ヘ.とるののヒmoな…3✽.",rx,ry)
else
z0("$ス[ユu4すと█323ヤくっ▒ちu^すヲちu6すちu0すマbj`mv♪",t)
end
end
function fY()
return z0("$`★cP⌂}XY~ちu6すちu0すろW♪❎ユu^😐_✽…2◆jbj`mv♪]ウ3さ0ウ3てい^☉0す9.カろWし")
end
function fZ(ac,cr,ao,bq)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not bq then memset(cr,0,ao)end
for i=1,#ac,2 do
local cs=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$シ⌂4}-~ろio▒",cs)+1,cs%16
for j=1,aC do
local ct=z3("$シへ~37るテ~こ",cr,az)
poke(ct,bxor(peek(ct),shl(c,z3("$シの}&~ヌ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bo:25")
function ga()
if (bM) z3("$ワちちu1す}ょilッ♪")bM=nil
z0("$ス[ゆd`ぬ]|つ✽シへx72ね3~",_ENV)p_before=z3("$zモ⌂7ヒq^q~")
z5(_ENV,"aF:0|gD:0|at:e|cj:e|next_port:1|v20:n")
ab=dl(80,lab.aY[1].y-16)ab.gb=0
lab.cu=z4("x:150|y:98|w:32|h:4")
lab.bn=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$ス[あ0}`A▒]😐1✽シへ~わね3~😐7☉{daぬ",_ENV)
v18=1 if run.cn.lab then v18=nil end
v8=z3("$zモ█7ヒq^q~")
if v18 then cv()end
end
function gc()
return z0("$スmi^qcloj[d^mあモ❎★i▥へx73ね3~ˇ웃iた^Vけx74}^B▒😐5⧗Wけx75😐5◆afけx76😐5◆b`けx77ね2😐5さ_dけ▒🐱ね{/")
end
function gd()
return z0("$スdlユャuョこ█42ほ⌂70⌂モほマfa♪ハ`コ[vま4⧗vま4ふ50ほ∧iた^Aま7ヘ")
end
function cw()
if z3("$░zッ█3チっ▒と",bN)then return bN end
local ae={}
for b in all(lab.aZ)do add(ae,b)end
for b in all(lab.aY)do add(ae,b)end
z0("$ス[ツ∧iた`r}ッa~",ae)
return ae
end
function ge()
for m in all({lab.aY[3]})do
local aG,br=m.x,ab.aM and aK(ab,m)
local aN=lab.cu.x-32
z0("$pニきuあ42る█42ほ⌂や_Rゅ4.}-~ヒメ▒こ}(~の😐b☉cio😐b✽",m,aN)
if br then z0("$pロuロuよuるほこ",m,aG)end
end
local l=lab.cu local ba=l.y z0("$pニき_^●~ˇニきv웃iたn029|⧗✽3|⧗☉2ほ⌂や_Rゅ4.}-~ヒメ▒こ}(~の😐b☉お",l,ba)
if z3("$░た^J▤き6♥x▥へセよuるよtよeね{3}^H~",l,ba)then
z0("$pロvロvよvるほこˇロsvユ",l,ba)
end
end
function gf(bf)
return z0("$スコけ♪5ハs00ツ|み☉.★ckゅ}oka▒ろio▒⌂こ}XY~❎あわね6▒",bf)
end
function gg()
return z0("$`ゆ`tぬ⌂カ}eg~もロsu}▥p▒ち,/ヤ~82ハs01…6☉ワタ~め2サdaぬ❎웃iた_kろj▒")
end
function gh()
return z0("$f★^Eちヤくれ0ャ^Jカれ2や▥∧iた_d}^H~…3✽ヨレ8め1も★^Cちチけレ8かけハdA웃iた^cやdAや^Cこマメ~ハ^Cユ❎あ01ね6▒も8い7☉iた^cヤく●0サdfぬか●0")
end
ea="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gi()
return z0("$pゆork,alkb~8.カハコけ♪6ハ_e웃ork,`kx_ofadbっ▒ヌ3.ヲち❎●ぬへ▒りね3~ハdA웃iた^cエ0✽Cユネ▒.0テ▒もエ7◆●/サec…a☉1…a✽g●/")
end
function gj()
return z0("$pツあモ⌂7ヒq^q~も★コへフチっ▒とっ~やm[_bclょカ85サdfぬ❎あ01ね6▒ˇ8い🐱`8.い0✽レ8め5….◆シも★s/6●0サdjぬレ8か●|^1ふ15チ●4❎★d^ろFエリ07い🐱a6いリ07ハ_R★_R⌂こ😐^✽eあ23.や_e…🐱^マメう0a☉_eヌ3ウ^☉1サecぬネ▒ルテ▒め01い3み.ヤくニ4ˇ웃ork,`kx_ofadう0`てgニ|b/✽pq^oq[qefoa|7^⧗ま^⧗ろF~|cb☉pロd_ユャd_⌂ほマ^u|c2☉i▥[qfjb|ふふう/^ソう12ミs5ユやs5エ4ラ`ゆdbぬもあ04へ▒をろi~ヨ5サbUぬか|み✽ddぬイ74◆#く82/レ8め2イ1リdiう0c✽っ♪や▥∧iたb`}^H~823ハdiう4え_`あえイ_3✽g823う^^✽R⌂6}&~⌂うb7✽3.サokaぬろn▒91xi▥,afxkbuq[mloqろp~❎웃.😐5さま7⧗っ▒⌂7ヲの0ゅヒcう7a⧗いa☉あ19まcみ{にめ3.❎★^エ1✽ア}ek|64☉`gちろq~もあ7へし1う67✽33サdeぬめ33")
end
function gk()
z0("$ス[ゆ`コン^ぬ]😐1⧗mキぬ")
if am=="lab_dead" then
dK()return
elseif am=="lab_clear" then
eb()
return
end
z3("$4~2/やdlろio▒や`コ[v😐0☉{w1♪")z0("$ス[あ/∧iた^AろO~")
for h in all(lab.bn)do cp(h)end
z0("$ス[あえ█53⌂5ろe♪]😐b⧗64█76ろN~😐7さオ.⌂.😐^◆░iた^Wゅ}XY~█3ろr~")
for i,b in ipairs(lab.aY)do z3("$シるゅチ}aN~",b,i)end
for i=4,5 do dQ(lab.aZ[i])end
z0("$ス[웃iた`r9.カ}aN~")
if (not gl) local d=lab.ec z3("$4~20よuよvテ♪",d)
local bg=lab.bg
dT(bg,true)
if aK(ab,bg)then z3("$4~21よuよvテ♪",bg)end
if z3("$/x▥∧iたb`}^H~")then z3("$4~22よuよvテ♪",lab.ec)end
z3("$4~23やdAへし6},,~∧iた^c😐🐱^/xuよvよeテな",bg)
for cz=1,2 do local ed=lab.di[cz]
z3("$4▒52よuる⌂チっ▒⌂1ヲのほよvるのいリ{w1し",ed,cz)
end
z3("$ワ⌂カホキq~⌂39.◜そ")
for b in all(at)do
z3("$4~24よ^n⌂ほョ}(~よtよeよuよvテフ",b)
end
palt()
for p in all(cj)do z0("$ス[ニきuよvよ`ホpbq♪",p)end
z0("$ス[ゆaCぬ]|つ⧗`コン^😐1ふaEぬ")
if v18 then ee()end
end
function eb()
local bO=z3("$░z_e█7.}-~ろio▒")
cls(0)
if bO>=2 then
z3("$4▒むや_R█4}&~ゅタ~っ▒ちu3^3^ヲちu^3^3テ~")
if z3("$░z_R█7.}&~⌂3タ~")then z3("$zX!!OB@Y█72█32█5ホoメqし⌂り█34⌂ョ}`fo`cfiiし")end
end
z3("$ワ⌂✽⌂05|.4☉.}ょ`qcfiiなのの⌂03|.4☉0}ょ`qな█OBA!MOLQL@LI!-!@>J+ム█4ョョホoメqしと█4⌂😐_つ",z3("$シへ~モ⌂カヒmifq♪",ea)[bO+1])
if (bO>=4) local x=z3("$ワ⌂6ほや_eゅ4.ほ⌂,3}-~…^てz20マfa♪") z3("$ワ⌂カホキq~⌂39.◜ヘ42█74⌂6⌂0と█40😐1さ{ppmoセいり3z/◆とほい`◆ナ4てppmox7ナc✽.",x)
z3("$4~25や_R█3.}&~|さ✽おテ~")
if (bh>=450) z3("$z17⌂ソヌ5⌂え█5}ょ`qな█cヌ0⌂ヘ█5ホoメqし█@lkqメrb█3…2みcMし")
end
bP=aJ("$T>IIBxDo^sfqv!pbkplo!ンolo# Tebょ!コ!F=▒zワ9BSBxVlro!pbkplo!fp!cメb, Qeb!_i^pq!p`oコ_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒zワ9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cメa,,,▒░z429BSBxEb!fp!`ljメd#!Ifpqbk lk!oッfl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXOッfl!pq^qf`Yフx{429Ao,ObaxQeb!i▥!fp!^!jbpp# Cメa!qeb!do^sfqv pbkplo,!T!ょsンpbp do^sfqv!lk`b!clrka,セき749Ao,ObaxQebk!ょpqlょ!mltン, @liib`q!_^qqンfbp* ょqrok!ebょ!rmpfab altk!^ka!mょpp!C,セ~x749PFDK>IxXOッfl!pq^qf`Yフx{42")
function cv()
v17=0
if bP[v18][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gm()
v17+=1
local ah,ef=z3("0|9;6|43;4|fl|2"),bP[v18][4]==3
if z3("$シっ♪やsュヌ3ヤくれ2とカっ▒る",ef,ah)then
v18+=1
if v18>#bP then
run.cn.lab=true
v18=nil v10=z3("$zモヌ2ヒq^q~")v9=z3("$zモの4ヒq^q~")
else cv()end
end
end
function ee()
return z0("$pツヨx_Mxs/6❎ツ⌂}XY~との|つみ1|つみ2|つ✽z1}#くっ♪と█3…リ{`jしも8い6そ/チ83ネ▒.4テ▒か●5いわ20い0✽6ネ▒ムい0え1い0✽ュひ~あ/ひ♪あ3も●~ノタく●4ひしあ52やsュ█5}(~る⌂1}(~こヌ2}&😐/✽ネ▒✽♥し♥|__☉&~ち};う0c✽/█3ヲちテ♪ひ~●う05☉おか●|b6/b#く8えネな2う/^⧗え")
end
gn=aJ("$Ao,ObaxAコk!fq*!T>IIB# Vlr!tょ`hba!jv!i▥#セx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#セx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsンpb!do^sfqv!ql ょqrok!cfょ, Aolkb!altk8 )3!bkンdv,▒░4{/9BSBxT>IIB#!?^qqンfbp メ`ljメd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ょelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeン# Eン!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltン!qeb!ibcq!_^v,▒zワ9Ao,ObaxVlr!a^ょ!`ljb!_^`h= Tfqelrq!eン!ql!d^qeン p`^qqbょa!_^qqンfbp* vlr!pq^ka!ゃ!`e^k`b#セx74▒9Ao,ObaxVlr!aコk!qeメd, Qov!qefp#セx74▒")
function eg(bk,eh)
return z0("$p●~●~ヲともヨxork,`k▒87もツるタ~83❎ツ⌂こる}bd~め5ハafキld8.ハsミ●~い4⧗レ8め7…bみ░zdkい1ふ/…えa[i^pq|_🐱cスc[_bclょあモ█7ヒq^q~",bk,eh)
end
function ei(ah)
return z0("$f★afキld●.もツ86ˇヨxork,`kxsミ8.カハsミ|✽✽⌂こも😐2☉ウ3⧗[i^pqヤ~85ˇエcて.め5め6レエ◆_g●.",ah)
end
function ej()
return z0("$f★ッゅ}#くれ1やコへな}#くヨレ8め1ˇゆork,alkb♪8.カハコけ▒☉|つ✽t★^tれ0へ▒◆ね2い0☉dm웃^txuやdlタ~れ59😐^☉^txtこ…5✽zソ6こヤ~▤き4ちい5✽z37ほ…b☉jfa♪ヲやdl❎あ◆}bd▒")
end
function ek(ah)
if am=="capture" then
z0("$スdl★dlヌほやdm9◜ふおマfa♪")
if (go!=gp) return
if aw then
if (v19!=8) eg(7)return
bb={aw}
z0("$p웃^txu웃^txu∧^txtの}-~こˇ웃^t◝웃^t◝∧^txe…5/6^>あオ.ハaLウb✽z02ほハs02あ26")
z3("0|-1;4|music|1")
z0("$ス[웃^t◝⌂こ}a@▒")aw=nil
z0("$ス[●x^V♥xed}abi~")aj=nil bs()
else
local f=bb[1]
f.aA-=1 z3("1|fM;0|0;4|ft|2")z0("$ス[●xcKち,ソろq~")
if (f.aA==0) z3("$ワu1/🐱9|☉ふソ🐱}ょilッ♪")z3("$z5⌂3🐱█5マrpf`♪") bb={z4("x:236|y:56|aA:0|eS:t")} am="choice" cA=false choice=nil
end
elseif am=="choice" then
local a,d=z3("$zモヌヒq^q~"),z3("$zモ█5ヒq^q~")
if (not a and not d) cA=true
if cA and a!=d then z0("$ス`elf`bツっ▒⌂ヲの",a)end
if ah and choice then
if choice==1 then run.gq[3]=true am="normal_end"
else
el=z3("$4~26ャuャvや^Cや^Eね{3")
cB()
end
end
end
end
function gr()
return z0("$f★afキld●.ひ▒ヨxafキldxsミ❎ツろA▒もツ█3}XY~⌂チけネ▒そテ▒め7いそ20い/✽7ネ▒ソい◆`g●6も★コへ▒ラいリトネ▒ヘい/✽`★`elf`bへ▒トへ▒オ}dt♪ネ▒ュへ▒/6テ~エわ17エ0☉6ネ▒え|71⧗/6")
end
function cB(gs)
local aP=el z5(aP,"x:228|y:32")
bh=true cC()
ad=4 cD(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zモ⌂7ヒq^q~")
aF=aP.aF aH=aP.aH ab.x=aP.x ab.y=aP.y
z0("$ス[●x▥へ▒わね3~")
aZ[5]=nil aZ[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$ス[●x^V♥xed}abi~")
local em=aZ[3] z5(em,"y:184|h:8|w:256")z0("$ス[●x^W♥x^Wヌ}XY~}abi~")
ap={z4("bA:0|next:60"),z4("bA:0|next:90"),z4("bA:0|next:150"),z4("bA:0|next:120")}
ap[5]=z4("bA:0|next:120")
for i=1,5 do ap[i].ax=cE(i)end
bt(ap[1].ax,au[3].bu)
en={bQ[3],bQ[2]}
bb={z4("x:236|y:56|aA:0|eS:t")}
eo=false cF={}bs()z0("$ス[ゆbmぬ]|つ⧗d@|つさz6█7}bd~")
z0("$スdlユャu█34ほ⌂モマfa♪ろio▒ハ`コ[vい6⧗vい6み42い5◆")
end
function gt(i)
return z0("$fツ█3チヨレけ▒00ね{/め1]…4✽1チっ♪ャuの2タ◜みv⌂44タ~けレ8かけま_そ87レけ▒01ナ◆^😐1✽2ね{/",i)
end
function ep()
if z3("$░zblカっ♪ャu⌂30タく😐^てv⌂46ヤく")then
eo=true
for eq in all(en)do z0("$ス[ツ9.カ}_T~]😐a⧗_Nと}abi~",eq)end
bs()
end
local cx,cy=z3("$░たuョこョ}-~ろio▒"),z3("$░たvョこョ}-~ろio▒")
for y=z3("$ワとゅほマ^u~",cy),z3("$z01とゅこマメ~",cy)do
for x=z3("$ワとゅほマ^u~",cx),z3("$z1/とゅこマメ~",cx)do
if z3("$シるほ}▥p▒ノ♥し😐4つ{おヌタく",x,cx,y,cy)then cF[y*32+x]=true end
end
end
end
function cG()
return z0("$f★ッゅチ82ネ▒03テ▒レ8め2ひ▒★`コ[vョ}-~ろio▒ひ~あ019…5てソ5こい1ソマメ~もツるタく8わひ♪★dlエbュ2あ1/9…2☉エ_モ1♥しエ_✽ミも●♪ゅタ~れ1ノの5ヤ;😐4さ/の/😐4て5ノ⌂.ま/☉/…_☉/6…_⧗/セや`Cとゅ0}(~ノこ}XY~カ●5ひなツョ}(|`5☉z1ウaて|_2✽|66✽●3いa☉3⌂3.マ^u~か●3❎●♪ウ4⧗♥な9😐えbzう31✽|6🐱a◜さz3}ょ`qcfiiなか|_2✽1●♪⌂こめ7ひ▒ツ◜ふ4")
end
function er()
return z0("$pゆork,alkbし8.カネ▒04やorkや^Cや^Eね{2}dB▒")
end
function cD(n)
return z0("$f★ork}qvmb▒へ▒05}#くヨˇ…0✽け▒モ}bjmqvぬ|⧗0_w{4め1も웃orkxd>▤き39|つ☉シ⌂ほナb✽5ˇヨxork,dnxork,d>8.カˇまa☉8.め5ウb☉alkbウそ/XY~▤き4∧orkx`V…2オ{ア…`ふdn…`/a●.|6bて…_ふか😐b✽zi▥|✽✽ヲう04⧗ˇ웃_bx_l웃orkx_lˇ웃i▥😐2つ/~ツ█3.}(~91xork,eキc▒っ▒の▤ぬ|6^☉-~も|7^さケ●5ナ5✽^c●~めわ…5☉0…5✽え|6_☉…6てp웃bL😐1✽ス^F8|ba✽^N웃orkx`liib`q▤き2へ▒07ャuャvね{1|_リハdwあ/うbbふzょt^oa[`elf`b8.",n)
end
function gu()
return z0("$o★ッ⌂チっ▒∧_bx^cれ39…4☉0…4◆i▥…5✽/∧bLx^c")
end
function gv()
return z0("$f★dA}drぬタ~ヨレ8め1も★ッ⌂チけサcsぬか●…2ふ0…2✽7サdf…2ラ1…2✽ソサbg…3✽`ゆンぬ")
end
function es()
return z0("$pツあ6へ▒1.ろi~も★dwカ●.もツ😐/✽れ0∧orkxd>😐5ふ/やqrqlofキ😐1さs/6|みさafキldれ5やコへな}#くっ♪◜⧗4}#く83レ8.|67⧗め3ハdw8.😐5☉スょt^oa[`elf`b8.😐4みょッvま`ふ`●ぬへ▒1/ね3~か●.]sあモヌヒq^q~😐2⧗5😐2⧗m●♪]m●~も●~う/6さ/~ノう30⧗5|6bト|a6さュも…0そっ♪9まb⧗#くニ|a_つ`elf`b●~っ▒9.う7`☉z0めえもあ7へ▒10ろi…`☉ま6ソ22ひし8うcリˇヨxork,`Vしナ7ソ|_6み`elf`b⌂チニ4ま/☉eキcxッ|c7ふ15も●しい1ふ7ˇ웃orkx_lあ3.…7み0…7✽10…7☉byわ◆`…bふ1…b☉3…b☉abmilう6えb15😐b☉`liib`qイ40そ^Nけ▒07ャuャvね{1いb☉d>8.ひな★^N❎★ッ}`Aまbて/なy103さ^Nイ73さ1イ73✽`ゆdsぬめ22レ|73⧗")
end
function et(x,y,ao)
return z0("$`け▒12とるノとノの}-~こ…🐱7z1◜ふ{w1フ",x,y,ao)
end
function eu()
z3("${`コン^ぬち}`ip▒█@ELLPB!VLRO!DFCQゅ2の0█5ろMし")
local ev={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z0("$ス[★ょt^oa[`elf`bへ~00と∧orkxd>}XY~}dt♪",ev)
z3("$z>-A8!PBIB@Q!!C8!@ELLPB█え⌂ル█5ろMし")
end
function gw(ew,bp,aN)
return z0("$p●しあ/ひなあ0も●し♥なタく●.ひフあ◆♥し⌂ほ█36}(~こひx5ツ♥しチっ▒⌂.ヲ█5ネ▒13♥フ♥x5テ♪ひセ8エ4⧗ま◆_/~ヲノ❎●セ♥フの3こ♥セ}$▒の|77☉に█40♥x5ろMしひしエ6さおめ0",ew,bp,aN)
end
function cH(ex,b)
if be.bo<=aF or not aK(ex,b)then return false end
aF=min(be.bo,aF+b.aq)del(at,b)sfx(ad==3 and 59 or 16,3)return true
end
function ey()
if (not run.ez) return
local bR=0
for b in all(at)do bR+=b.aq end
while bR>25 do local b=at[1] bR-=b.aq del(at,b)end
end
function eA()
if z3("$░z^Nカれ1や^C∧_bx_lヤく")then return end
local af,cI=nil,32767
for b in all(at)do
local dx,dy=b.x+b.w/2-aQ.x-3,b.y+b.h/2-aQ.y-3
local cJ=z3("$シの}-~の}Z~♥|み☉◜み{おヒnoん",dx,dy)
if (cJ<cI) af=b cI=cJ
end
if (not af) return
local dx,dy=af.x+af.w/2-aQ.x-3,af.y+af.h/2-aQ.y-3
local d=z3("$4~4.とるテ♪の}(~",dx,dy)local bF=min(1.6,d)
z0("$p웃^Nxu웃^Nxuとる}-~ノ}(~こˇ웃^N◝웃^N◝♥し…b/^",dx,d,bF,dy)cH(aQ,af)
end
function eB()
return z0("$f★^Nカヨレ8め1ひ▒★dQハdQけ~1∧^Nxuゅこ∧^N◝😐◆_{w{1ネ▒14テ▒サatぬネ▒15◜✽ウb☉シ")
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
local bT=false
for h in all(cK)do if aL(b,h)then bT=true break end end
for eF in all(aS or{})do if aL(b,eF)then bT=true break end end
if (bT) ci(b)del(at,b)break
if cH(ab,b)then break end
end
end
end
function cO()
local ah=z3("$z00へ~27ろi~")
if aI then
local cP=false
for s in all(bv())do if s==aI then cP=true end end
if z3("$シカヲるれ5やコへな}#くっ♪◜⧗4}#く",cP,ah)then aI=nil return end
z0("$pロu웃^Fxuやduこˇロv웃^F◝やdvこ")
z0("$ス[●x▥へ~01ね3~")
elseif z3("$シっ▒∧orkxabmilv😐1☉た^J",ah)then
for s in all(bv())do
if z3("$░たuよuよtこタ~▤き39…3☉▥…🐱70きuヤ~っ▒5ャvャe…5さvほ}▥p▒ち,エ◆^z6い^⧗…a⧗0きeい7/^",s)then
z0("$ス^Fツハduロuよuほ😐`✽vロvよvほ",s)break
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
if es()then return end
if (am=="gift_intro") eJ()return
if z3("$░zッ⌂ヤ~▤き5やコへなチれ1◜⧗4◜⧗/~♥xafキldカっ~やs/6😐4✽")then
cO()
for s in all(bv())do s.eD=s.x s.eE=s.y end
end
dv()
if z3("$░zコへなチれ19◜☉4チ")then
eA()
if aI then cO()end
end
end
function eK()
if (ad==5) eL()return
if (gz) eu()return
if aI and ad==4 then eM()else dL()end
if am=="play" or am=="lab" then
camera()if run.gA then et(112,3,7+sin(bU/30)*2)end
if not aI then eB()end
end
if am=="gift_intro" then eN()end
end
function eJ()
return z0("$スdfcq[^db|ふふ⌂こひ▒あ7へx56ろi~も★d?⌂チれ19◜☉3チ86…b✽ウa⧗23ヤく85ハd?ウえbお😐^✽|^/✽ワめ5か●3もツ●3いc0b|_5さ|7c☉ヘネ▒16テ▒か●2エ4✽い🐱74いリえˇ웃ork,`kxdfcqp8.カハコけ♪.ハsラあ1.めえ")
end
function eN()
local av=gB
if z3("$シ⌂チれ1と█3チ",av)then
z0("$ス[け▒17へ▒2.⌂0}`j♪")
for i=1,5 do local y=z3("$z52やdfcq[^db█5}(~と⌂1}(~こヌ2}&😐/✽",i)z3("$4▒✽とるの}&~ちチっ▒█3ヲちテ♪",y,i)end
else
cm("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[av-1],12)
z3("$z5█3ホキ~█4😐🐱cソ😐◆`")dz(64)z3("$ワホキ▒█C8!Kbuq█74⌂わ█4ろMし")
if av==3 then z0("$ス[あ/✽⌂り⌂0}bq♪")end
if z3("$シヌチ▤き3やdfcq[^db█4}&~ゅタ~",av)then z3("$4な4やaLやs02テ♪")end
end
end
function gC()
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
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bi in all({at,aS})do for b in all(bi)do
sspr(bi==aS and 112 or(b.aq-1)*8,bi==aS and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bw())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.as<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aH<0)palt()
if aQ then pal(8,10)pal(14,9)sspr(64,96,18,12,aQ.x/2-3,24+aQ.y/2-1.5,9,6)pal(0)end
dH()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gD.."/"..eO.af,aj.x/2,y,7)
if eP(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gE(aP)
return z0("$pツツヲ}bjmqvぬハorkニきorkヲやorkも◜☉{アけˇゆork,alkbし8.😐_✽❎まa✽へ▒2/ね3~かけˇ웃orkxalkb|ささ|7り3orkx`V|☉☉…2ミeキc|ささま`/^k|☉☉…2ミdn|☉☉…2そf😐_✽>っ♪9|つ☉z2}#く●3ˇヨxork,dnxork,d>う/_さエ6☉>8.か●3ウ4☉alkbヌ}XY~▤き29|ca☉😐^さ{ア…えadn…わ1●6ナ◆aしか😐2✽zcfcqe[bkqovけ▒20よ^Cヲちよ^E😐/☉/よu😐🐱76.よvね{3サdCぬ",aP)
end
function gF()
return z0("$`ユちちu1す}ょilッ♪❎ユu1/🐱9|☉ふソ…6みス_J8.❎●ぬへ▒21ね3~ハ^E웃cfcqe[bkqovx^Eハi▥ゆbjmqvぬˇ웃_bx_l웃orkx_lヲの3ˇ웃iた_l…5✽ナa✽K8.サd`ぬ…5☉`rけ▒22ね{/いc⧗kゆdKぬいb⧗{`t😐🐱^k…7☉|aえ_3|a0⧗シ웃iた^V⌂}XY|b`⧗_|b`つu9😐🐱bvれ1よv⌂4ほ}aiま5⧗C|b3✽いcつ^Cマメ…^☉dA8.|_a☉qroょqけ▒24|c7てz_lpp[olrqbけ▒25}^G😐b☉`Nけ▒26の🐱∧orkxeキc█3}XY~っ▒のう74☉/}-~ね{0ˇ웃`Nxem웃`Nxn4うb4☉pン8|^2✽^F|さ⧗N웃orkx`liib`q▤き2へ▒07ャuャvね{1ナ^✽|c`✽wあ/}ゃq|``☉ょt^oa[`elf`bエ_☉s◆あモヌ2ヒq^q~うbえ_7うbえ`1け▒3.ヒmifんひしあ/も●しノ}$▒タくヨ5ひ~ヨ♪しˇヨら0あモるナ1⧗p●し●し⌂こめ1うaリcfcqe[rf[^dbうa^さabmilv[p|`3✽0ウえa░zkbuq[mloq8.y◆`☉prmmiv[`il`hまaさ_lj_😐3そ^qq^`h😐5さ`ゆda|☉✽Tぬネ▒3/テ▒も웃ork,`kxcfcqe[メqolう6c✽827ネx57}dD▒め27")
end
function gG(bJ)
return z0("$スcfcqe[pqlovツ]😐4てm^db8.😐3ラpツへx57チっ▒へ▒30ヲへ▒31}^G▒",bJ)
end
function gH(bf)
return z0("$f★コへな}#くヨレ8め1ハコけx7ハsえツヲへ▒32…5✽F8.ハdwあ/カネ▒33テ▒",bf)
end
function gI()
return z0("$pツけ▒34∧`Nxu⌂/こ∧`N◝∧`Nxeこね{1❎★^Pと}ッa~ネ▒35テ▒")
end
function gJ()
local aB=bN local g=0.012*aH
for b in all(aS)do
b.aA-=1 local ag=false
for cL=1,4 do
eQ(b,g,0.25)
if(b.q8 or b.q9)and bx(b,cQ)then
z0("$ス[●x^Pと}abi~]😐7⧗/}`f▒",b)z0("$p웃`Nxemユ∧`Nxemのほマ^u~ˇ웃`Nxadあ2")z3("$zわゅヒcu~")
if z3("$░`Nxemちチ")then eR()return end
ag=true break
elseif not b.q8 and bx(ab,b)then z0("$ス[ゆ_Eぬ]|つ✽シ}`f▒😐1さ^Pと}abi~",b)ag=true break
else
if cL==4 then for s in all(aB)do
if bx(b,s)then z0("$ス[ツ}`f▒]😐1⧗^Pと}abi~",b)ag=true break end
end
end
end
if (ag) break
end
if z3("$シカっ▒/せ~x^>ちタくれ1せ~◝😐5✽😐4つ░iた^Aヤ~",ag,b)then del(aS,b)end
end
end
function gK()
return z0("$pツ★_lpp[olrqb∧`Nxn5}XY~]sツ⌂}XY~∧`Nxuほ⌂2}+…7さ0…7ふv…7⧗0ほ]m●♪]m●~ひし●~ノ}dL~も●しち,23タく●/ˇ웃`Nxu|7/◆|62さp웃`N◝|6_◆ナbさp웃`Nxn5|✽✽ヌ}&~⌂こか●1ナ◆^░`Nxuる♥し}-~|^🐱^(~})ナcて░`N◝ノいソ3adユ∧`Nxad⌂ほマ^u…6⧗me^pb웃`Nxem∧`Nxn4の}-~タく▤x|は✽3ら/⌂ハ_lj_[`il`h|つつ|c_さス^qq^`h…`さ😐◆`…bふ/な|7bさの};|66て4.|67☉7.もナ_◆/なヤくニナc✽|^7さワサdFぬめ00も★i^pンカっ♪9|^7ラ0◆ウb✽13|aaヘワ]sうb1✽zヘこ😐2✽vイ1a✽お]m●x5]m●フ]sロuョこ♥フy1ふ☉░たv😐aふ5y1.そ56あ/9y1むみうc_ふzi^pンけ▒36♥フ♥x5る♥セ}-~ノ|みさ{w{3め13う0cて830ˇ웃i^pンx_>|ささうa2さf😐5み23チ82.ネ▒37テ▒め2.y◆^ヘま/✽uう◆/^…1✽vうオさ◆]m●x7ひ▒/●x7…6☉au}(~と.😐4⧗vy13◆a|__ヘ<イ6`✽1と/█yわ0✽😐4み1えy12えa.9ナcふエ7✽ナcみ|73✽y1_リ▥p▒█7タ~826サ_Eぬめ26|^わ1イ4🐱^イ^7✽3y1_リi^pン8.め3/め3イc`✽▥や`N}^I~833エ5て33")
end
function gL()
return z0("$f웃qroょqxbkンdvちタくれ19…/☉n◆ちヤ~ヨレ8め1ˇま1◆ウ1ラ/ほ❎★qroょqへ▒4.ね3😐^☉^Pへ▒4/ナ3⧗u⌂4ほ😐4⧗vのこね{1}ッa~ネ▒40テ▒")
end
function eR()
return z0("$f★コへな}#くヨレ8め1ハコけ▒4|つ☉F8.ハi^pン|み☉^Pゆbjmqvぬˇ웃`Nxemあ…/✽_i^pq[`コ[uユ∧`Nxu⌂2こ█42ほ⌂70⌂モほマfax|65✽まa⧗vまa⧗v⌂0まa⧗.ほ∧iた^Aウり2")
end
function gM()
return z0("$スコけ▒42ハ_i^pq[^dbユハaL웃`Nxu⌂0ほハs02あ26ネ▒43テ▒❎웃`N◝い0✽お█4.}a@~")
end
function eI()
return z0("$スcfcqe[rf[^db😐そ/⌂こひ▒★^Fっ♪ヌ2へ▒44ろi~]sあ6ョ😐◆`7█7😐◆`04のい3ふミ⌂…4☉m●な]m●し]m●♪]m●~も★コへx7チ●4も●♪●2サdCぬか●2レ8か●4い4てオ5い6✽0い6✽02❎ユちちu1す}ょilッ♪ハjlqfcp[ょッv8.ハmloqo^fq◜◆ork8.サcmぬめ02レ8め0|6c✽cfcqe[pqlov827も●♪825]う74てmう72みmう7えbま6てm^db9|つみp}$▒ヤ~82ナ6ラへ▒46う/リ11ˇ웃ork,`kxcfcqe[ょp`rb8.カめ12…5ソメqol…4さエ^/c21も웃orkxd>ヌ|61☉7ˇゆork,dnしウえ_pい🐱78.か…7てalkbな…_つzコけ▒45ネ▒3/テ▒め2うa/✽う6え`う_6✽s◆あモヌ2ヒq^q~め24め25レ8め27イ32み1|`/✽3う`リdl★dlヌほや_i^pq[`コ[u9…◆aおマfイ5🐱^`コ[v|⧗⧗ま7ミv9…2◆ま`てf|66✽ナb◆{ケっ♪まえ_ウ`◆|a7✽3サdJぬめ33レ8め35う✽みう`7☉4う✽✽_i^pqy23_☉|み☉イ`4さ`★cJちろq😐2⧗Kち,ソ😐5✽fま3ソ4.ヤくけ3うc^み6❎8イ54✽dD▒かけ3レ8かけ5も●~9うb^✽うb7☉😐0✽5😐0⧗/♪}dMし8クレ8めクも●な852サbOx😐^✽2|c6✽R★_Ry32えc4웃iた^Vゅ}XY~ˇ웃4xbA웃4xuˇ웃i▥,`rxbB|て⧗vサdbぬˇ웃qroょqxu…◆^u⌂.エb☉…1☉vま2さ⌂4ほサ`Lxイc`☉5ユやs5⌂ほマ^u~ˇロd_ユャd_…6ラf●し865サbUぬか|み✽ddぬイ11て3}#く87/レ8め7/も●♪872サdNぬめ72|a🐱`ci^peユ9😐1み|_2ュqroょqxn◆い2みn◆|_bトy4b2さ/と877サdIぬめ7y1caふ|`0☉◆0レ8か●.0サdH|b`ュ◆4…^✽4サdG…^/6◆レ8か●/う^3✽prmmiv[`il`h😐そ/y4/aそ😐aつ02y10b✽そy1^0✽ウ◆aワひx5ゆokaぬろn▒91xi▥,afxkbuq[mloqろp~ˇ웃5xsvユ,0ˇ웃.…4⧗あ19😐えaほか●ュ❎★^q⌂y3`/✽}ek~サb>ぬ❎★`gy20え_")
end
function gN()return{z3("$4~3.∧iた^Aョほね{0"),z4("x:8|y:0|w:176|h:8")}end
function gO(dx,dy)
return z0("$oツヌ}-~の}Z~る◜ト{おヒnoqい_☉(~",dx,dy)
end
function gP(e,a,d,f)
return z0("$f★dwカ87もツ😐リれ1∧orkxd>ヌ}#く82レ8.…^⧗め2ハdw8.😐5☉スょt^oa[`elf`b8.😐4みょッvま`ふoま◆_g87も●~|72さ/~ノ|_4☉ソウわ3ま2さソも…0そっ♪9まb⧗#く●3|_3ト/~っ▒⌂ヲのか●3も●しっ▒9い_ソ1/ˇゆork,`Vしウaソˇ8う41✽う/a☉dwうラふ|_bふ`elf`b⌂チニ6エ1☉eキcなう61ふ/な웃`Nxn4∧`Nxemほˇ◜✽あ0🐱の}-😐^⧗emユ9いb✽/なほマ^u~も…6✽ち|6c☉5サbOぬめ05め1.|b4☉`liib`qイ04そ^Nけ▒07ャuャvね{1め1yわ^ふ",e,a,d,f)
end
function gQ()
return z0("$f★^Eちヤくれ0ャ^Jカれ2や▥∧iた_d}^H~…3ふ1や^Cちタくヨレユめ1ひ▒8…2☉3.∧qroょqxbkンdvほマメ~もツまaて5まa☉5ˇ8いaつ😐.◆とこハ^Cナ`✽シほネ▒47テ▒レツ")
end
gR=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function gS(x,y)
local a=z3("$░z_R⌂🐱}-~とるこ█7😐7✽{お",x,y)
x=cQ.x+14+x+sin(a)*0.5 y=cQ.y+12+y+cos(a)*0.5
if z3("$シやdlほち⌂.ほタ~れ39…`ララ6ヤ~れ5るや`コ[vウえa4ウそ3…bヘラ2ヤ~",x,y)then return end
gT=z4("!x:$1|y:$2",x,y)dw()
end
function gU()
return z0("$s웃qroょqxu]|ふさv]m●~]mツネ▒クとるテ♪ひ♪ユひしあ0も●♪♥しタく●いc✽/と█3こノ█3}(~😐2☉0と█5…4/_{w1しひ♪●♪⌂こめ5も|`5⧗ci^peちヤ~●2ネ▒50|``◆g●2")
end
function gV()
return z0("$`あ/∧iた^AろO~ひ~웃iた_kひ♪あ/も●♪る}$▒タく86ひ▒ヨ~♪❎ツ}`m▒ひ♪●♪⌂こめ1ネ▒51テ▒❎あ64█76ろN~❎あオ.⌂.😐2⧗░iた^Wゅ}XY~█3ろr~ひな…3✽Vひフ|_^☉4♥な|_^みわひしヨなフも●しy◆c✽Vエ2て{#く●7❎●し⌂カ}aN~か●7ひフ●フ|c🐱aヘひx5あ2ひセあ3も●x5♥セ|6c☉5❎ヨxi▥,^Wx5}aN▒ひx5●x5ウ3ふ01う/🐱7_d9.|6cてQ~ひx7あ/ひ▒.あ0も●x7と.ナ1✽13ひ▒/ヨxi▥,afx7ネ▒52せ▒/xu♥x7⌂チっ▒⌂1ヲのほせ▒/◝♥x7のい/✽{w1しひx78まa⧗おめ1.")
end
function gW()
return z0("$`ゆmキぬハjlqfcp[ょッv8😐3✽mloqo^fq◜⧗`ユ}aw▒❎ユu31🐱ちu/すゅえマbj`mv♪]s웃`Nxu|☉✽v]s★dl]s★`コ[v]m●し]m●♪]m●~]mツ❎★`Nへ▒53ね3~❎●ぬへ▒54😐1⧗4▒55テ▒ひなあ/ひフあ4.も●な♥フタくニ2ひx5●なち,4/6}(~ひセ●な█4.}-~ヒnoんの4}(~❎●x5}`lp▒♥セ}(~♥x5ヒメ😐4ふ{dP~ひな●な⌂こか●6]s웃qroょqxu|ふてv]mツ.]m●x7❎★qroょqへ▒56う✽⧗{dRぬう7b✽c32ちu4.ホlhbう0`☉7う0`✽…^み…5⧗スdQけ▒6.ね{/サatエそ0`エそ✽/エ/え`ゆmキqぬˇ|c6さ●x7😐◆`vツナリ2イ4c✽4.イ56てイ5え_pツ/ユひ▒0あ1もツ/と0うcb✽3.❎ツ/の}&~⌂0う`0⧗😐_☉-~ろio▒…1ふ{`コン^う57✽Sう/6☉6すま0✽.u0すい1☉お|`えb0|`わ4シ/イ0🐱a22ˇ웃`Nxuツ|ふ✽v●う^b⧗l●♪ˇy13_⧗●し")
end
function gX(s)
return z0("$ス_Sツヲ⌂ハe`ツ▤き5⌂モ⌂70と}(~ほの}-~ま1☉.もツ83サ`コン^ぬかけ❎★dlろio▒や`コ[v😐0☉い0☉0ネセ6テ▒ひ~ユひ♪あ1も●~ノタく●2❎ユu3c32ちu6.るちuえ|_^☉おホlhb~ネ▒60やe`♥|a4☉&~⌂モ}(~や_Sま3ふ…a⧗-~|`3☉い3ミzソ6ま6◆w1しひ~●~⌂こめ7|`cつ|_3⧗p●し웃iた^Vゅ}XY~ネx7/|`b✽░{u|_^ヘ░{v|7b◆|7`つz2|ッラ3ひな웃iた`rネ▒61ナ1⧗3ナ1/63ナ117`ユu/すちu31🐱ゅえマbj`mv♪❎★^q9.█34}e_😐5⧗P⌂ソ⌂ソ😐`⧗4▒62イ44✽エ5つ`|☉✽/🐱エ^つ😐cふ21…6ミ4x51ウbみイ7`☉`うa🐱_`け▒63う22⧗qroょqxu⌂y14a✽う32トqroょqう37ソ1イ5`ソ4う3_トf★コへ▒42}#くっ♪9😐^さ6😐^ミ5}#くヨ2も웃`Nxadちヤ~ヨ|ac✽4う☉✽g😐2⧗5|c1⧗`Nxu⌂6|bc/``N◝█え…3ヘz4イ1cヘ2か|7`✽z^Nヨ5ネ▒66ナa⧗^Nxu█4ナ`/`^N◝ゅナ_オ/イ`_そ/ま6そw1なめ15う54み6チ82/ひフ웃iた_dネ▒67∧4xu∧4◝テ♪め2イ32◆イ3◆`イ`そ0イ^000p●x5ゆaBぬひセヨxdOx5も●x5へフ.|^`☉7ひセあ0ャqょッy3.4さ1y323☉0う2^てめ27もロd_█ウ2✽れ3や_Rヌま◆a:~831ひx7★_Sネ▒7.♥セ⌂4い/☉y36リ😐7さy3^1みy3^◆`e`ャu♥x7うc3◆_◝😐5さzオ|つさ░zs01や^Eちタうb`✽6め31サmキqぬも★i^pンけ/ひ▒.😐2⧗|aaみfニ▒z_>ヌ3ヤう02034.❎8|a5☉◆|a5ト◆|a5ふ…cみ0▒zauy340☉y4c◆`ま7ト0▒zavいそa|``オシ⌂.y62🐱76}iメbなかけ.かけ/y2^2ソケけ2❎8y2ラ☉/|72⧗z_i^pq[^dbョろI♪かけ2",s)
end
function gY()
return z0("$`ゆ`コン^ぬサaEぬネ▒7/∧`Nxemへし6},,~∧`Nxn4|つ✽{w1~も8…`✽ワヤ~けネ▒70ゅ⌂0ウ0⧗{(ま`ふ-~ろio▒})😐`✽me^pbのチっ▒█7ヲョテ♪かけも웃orkxd>ヌい3て1やコへなチ●/ひ▒あ◆のやcfcqe[rf[^db█7.|7c☉pメ▒}(~こ❎あそ0との…^☉に█5◜トシ}bq♪ネ▒71テ▒か●/も★^F●2ネ▒72へ▒73∧qroょqxbkンdvう60✽う7aてz3.う7^つg●2")
end
function eL()
return z0("$`けx55テ▒も★コへx7チ83サaHぬレ8め3…4てオ5…6✽そネ▒74まb✽`あ42█50█30の2}dWしネ▒7ナ^☉o8か●|60✽dw●5ネ▒76まc⧗░zょt^oa[`elf`bへ▒77へ~🐱}dt♪ネ~りウ7み5|_3✽F8え❎あソ6∧iた^A}-~}dU▒めわサdUぬサdVぬも★cfcqe[pqlovニ3❎ヨxcfcqe[m^dbp|てさ}e^▒め03")
end
function gZ(p,x,y,w)
return z0("$`ユu/すちu`|☉✽/すマbj`mv♪❎8😐cふ21…6/a3c32ちu`.ホlhb~ネ~.0と█42チっ▒█74▤ぬ😐a✽😐2☉…4つ10…4☉.るノ♥しテフ|6◆cナbて{mキqぬ|``◆|ca☉|``つ",p,x,y,w)
end
function ha(av)
return z0("$`ツ⌂}XY~との|つみ1|つ✽{`j♪]い4✽2◜✽z2ョ2ゅ0}dWしネな2テ▒",av)
end
function hb(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.aq-1)*8,sy,b.w,b.h,hc+(b.x)*bV,(b.y)*bV,(b.w)*bV,(b.h)*bV)
end
pal(8,8)
end
bx=aL eQ=ck
hd=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bW(b,eS)
return z0("$`★__へ~ルよuよtの}-~こよvよe😐`そ/~ね{2}ッa~❎ツ}`f▒",b,eS)
end
function eT(c)
return z0("$`けx51テ▒もツや^tチ●/ひ~あ/ひ♪あ1も●~ノタく87ひしニきuよtの}-~こよ^p⌂/るの}(…🐱7|て✽にネ~を♥しよvる|み☉^p█3や_Rゅ}&ま6ヘテなひ~●~⌂こめ2ネ~む9|_5/`{cio▒⌂ウ4✽0きvよe…c/_6…bさ^pちタ|73✽2か●|b7✽4|``⧗2}&う/b☉:~っ▒█74ヲ⌂ソ|_2057|_10a4|_1/a3サmキqぬ",c)
end
function he()
z3("$z0⌂11⌂ホキ♪ゅ⌂12😐4つ.⌂}ゃq◜✽q~ヌ6ち|をさ10の2マ^mフ…`✽.")
z0("$ス[あ2.⌂30ろN~]😐^⧗010█75ろN~")
if ad==4 then cG()end
for h in all(bS)do cp(h)end
for b in all(aR)do z0("$ス[ツよn13}aN~",b)end
if ad==3 then cG()end
z3("$ワ⌂カホキq~")
if aj then z3("$4~3/∧^gxu∧^g◝∧^gxt∧^gxeテな")end
z3("$zト9.カホキq~")
for b in all(at)do z3("$4~24よ^n⌂ほョ}(~よtよeよuよvテフ",b)end
for b in all(aS)do
z3("$4~30よtよeよuよvテな",b)
if z3("$0き_>ョ}&~ヌタ~",b)then z3("$4~31よuよvテ♪",b)end
end
palt()
for f in all(bb)do
if f.aA>0 then
if z3("$░zコへ▒☉チっ~♥x^tカ")then z0("$ス[ニきv⌂4.よ^>ほョろI♪",f)
else z0("$ス[あ7ゅ⌂0よ^>ほゅ}-~ろio▒マメ~こよu⌂4ほよv😐◆`{ce♪",f)end
else z3("$4~32よuよvテ♪",f)end
end
for p in all(cj)do z0("$ス[ニきuよv♥xeaよ^>}XY~ホpbq♪",p)end
for c in all(bw())do eT(c)end
if z3("$░たd_ちチれ3や_Rヌ}&~のタ~")then dF()end
end
function hf()
if (not bM) z0("$ス[け~02ちちu0す9.カろWし")bM=true
if bh!=true then z0("$ス[け~03ちu1/🐱ちuソ🐱ろW♪")end
end
eO={af=150}
function cC(eU)
srand(eU or 31415)
z5(_ENV,"am:splay|ad:3|bU:0|aH:1|aF:0|gD:0|at:e|aS:e|bb:e|cj:e")
ab=z3("$z02█4こ⌂24⌂4ほ}ai~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
ap={z4("bA:0|next:60"),z4("bA:0|next:90")}
for i=1,2 do ap[i].ax=cE(i)end
aY=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|ht:t;x:216|y:0|w:40|h:4|ht:t;x:4|y:0|w:20|h:4|ht:t")
au=aE("x:112|y:0|w:32|h:4|as:1|aa:sx|lo:112|hi:184|bF:1|ht:t|q35:t;x:112|y:122|w:32|h:4|as:1|aa:sx|lo:112|hi:184|bF:1|q35:t;x:80|y:168|w:32|h:4|as:-1|aa:sy|lo:0|hi:168|bF:1|wait:60|hold:60|bu:0|q35:t")
bQ=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
aZ=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dS:t;x:140|y:168|w:112|h:20|dS:t")
bs()
eV=z4("x:168|y:164|w:48|h:4")
bS={eV,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$ス[ツへ~04ね3~]😐7✽{ecぬ",_ENV)
if not bh then z3("$ワち█5マrpf`♪")end
if bh!=true then cD(3)end
bt(ap[1].ax,0)
hg=aY[3] z3("0|3;0|4;4|eg|2")bh=nil
end
function bt(c,bu)
return z0("$p●♪●~█4.こヌ34}&~ˇニき^p●♪のモタ~っ▒⌂れ1ち⌂ほひしい2ュ/♪い2☉234ノい4☉0きuニきilよefよilほ♥し}(~ウ7☉-~こ",c,bu)
end
function cE(i)
return z0("$f★ッヌチっ♪とゅヤくヨレツ}dんか😐/☉z/い7て/へ~ムヲへ~✽ね{/",i)
end
function bs()
aR={}
for bi in all({aY,au,bQ,aZ})do
for b in all(bi)do add(aR,b)end
end
end
function hh()
local cR,cS,eW,cT,cU=au[1].x,au[1].as,ab.x,false,false
for m in all(au)do
m.ba=m.y
if z3("$0きt^fqヲちちヤ~",m)then z0("$pニきt^fq|☉☉⌂ほˇニき_rニき_rヲち⌂こヌ34}&~",m)
else
local aG,bX=m[m.aa],m.as
local br=z3("$░たehとチれ1へ~41とテ~",m)
z0("$ス[ツよ_C9.カ}は♪",m)
local bq,aT=m[m.aa]-aG,false
if br then
if (m.aa=="x") cU=true
ab[m.aa]+=bq
if z3("$░z^E⌂チっ♪ャvヌタ~")then aT=true bX=1 end
for s in all(aR)do if z3("$シる}#くっ♪♥x▥と}^I~",s,m)then aT=true break end end
if (aT) ab[m.aa]-=bq
elseif aL(ab,m)then aT=true end
if aT then
if (m.aa=="x") cT=true
m[m.aa]=aG m.as=bX
elseif br then
ab.vy=0
end
if z3("$シカっ♪せ~x^pノ}#く",aT,m,bX)then z0("$pニきt^fqニきeliaヲち",m)end
if not aT then z0("$pニき_rニき_rヲち⌂こヌ34}&~",m)end
end
end
if cT then
au[1].x=cR au[2].x=cR
au[1].as=cS au[2].as=cS
if (cU) ab.x=eW
end
end
function eX()
return z0("$f★s5ちヤ~れ4やッのチっ~やdiカヨレあ/😐リめ1ハ^Eユや^Eほハs5あ1.ˇロ^Jまえa`あ/6ね6▒ひ~★^Pヲ}bjmqvぬひ♪あ/も●♪る}$▒タく●2ひ▒ヨ~♪ˇニきn78.エb☉p●♪●♪⌂こめ7レ…2⧗")
end
function hj(aB,by)
if (aI) eG()return
local eY,bI=ab.aM,ab.x
dm(aH)
local dt=1/4  local bz=z3("$シっ▒ち,りヲち",by)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░たsuち}#く")then z0("$pロuロuャsuと}(~こ",dt)
for b in all(aB)do
if bx(ab,b)then
if z3("$シャtこせ~xuタく",ox,b)then z0("$pロuニきuャtほˇロsuユ",b)
elseif z3("$シせ~xuせ~xtこヤく",ox,b)then z0("$pロuニきuよtこˇロsuユ",b)end
if (not by) ab.vx=0
end
end
end
z0("$ス[●x▥ち,14や^E}(~と}`i♪",dt)
z0("$pロsvユョほャsvョマfa♪ˇロ^Jあ/カ")local cV=false
if (by) ab.hk=nil
for b in all(aB)do
if z3("$░たuよuよtこタ~▤き39…3☉▥…🐱70きuヤ~",b)then
eZ(ab,b,oy,bz)
if z3("$シっ▒ャ^Jっ~るカ",by,cV)then z0("$pロehニきn13っ▒とヲ9.",b)cV=true end
end
end
end
dp(bI,eY)
end
function hl()
return z0("$`★^O9.カ}eg~ハdlユャuョこ█42ほ⌂モマfa♪ろio▒ハ`コ[vま0⧗vまわ642まそ/`★_Pろj▒")
end
function hm(bf)
return z0("$f★コへな}#くヨレ8め1ハsわツサclぬ❎あわね6▒",bf)
end
function fa(c)
return z0("$p●~あ/へ~☉よuよtの}-~こよvよeこ█4😐`さn11ヲよ^pね{2ろp~もニきsンqf`キ[cfょけˇニ~xu8ナ7て0~xtほ|63◆ˇニ~◝8|6aヘ…2✽`●~へ~◆ね3~か●.もニき^^へ~そチ●.|63そナc◆+ナ7ュう0わ00😐4つ+ナ`✽pニ~xn7★^Eちタ~❎★^qる}abiエb☉キツ|a🐱_0|aリ`★^Pる}ッa~",c)
end
function cW(c,fb)
if (aw==c) return
for s in all(ap)do
if s.ax==c then
z5(s,"ax:n|bA:300")
if z3("$░zッゅチっ♪やコへなチ")then z0("$ス^C웃_bx_lや^C█3こマメ~")
elseif fb then
for b in all(aS)do
if (b.al==c) z0("$ス[●x^Pと}abi~]😐7⧗/へ~05ね3😐7ふ^qと}ッa😐7さ{bvぬ",b)
end
end
bW(c)
return
end
end
end
function bw()
local ae={}
for s in all(ap)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function hn(an,bc)
if (not bc and run.ez) eC()return
local bY,bj=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bY and aR or bj and cw()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aH)
local cX=bc and bw()
for b in all(an)do
if (bY) b.aA=(b.aA or 600)-1 b.bA=(b.bA or 0)+1
for i=1,4  do
local ag,cY=false,false
if not bj or not b.ho then
ck(b,g,dt)
if bj then ag=z9(b,aB,nil,true)end
end
if bj and(b.y+b.h>=lab.aD or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ag=true end
if bc and aw and aK(b,aw)then
bW(b)z8(17)del(an,b)break
end
if not ag and aK(ab,b)then
if bc then bH()ag=true
elseif aF<be.bo then
aF=min(be.bo,aF+b.aq)ag=true cY=true z8(16)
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
if bj or ad==1 then
if not cY then ci(b)end
elseif bc then bW(b)z8(17)end
del(an,b)break
end
end
end
end
function hp()
for i=1,#ap do
local s=ap[i] local c=s.ax
if c then
local aa=c.aa
if z3("$シへ~1.チっ♪る⌂チ",aa,i)then bt(c,au[3].bu)
else
z0("$pヨ▒~ヨ▒~よ^pよ_Cヲち,23}(~こ",c,aa)
if z3("$1▒~よilタ~",c,aa)then c[aa]=c.lo c.as=1 end
if z3("$1▒~よefヤ~",c,aa)then z0("$pヨ▒~ニきefˇニき^pユ⌂ほ",c,aa)end
end
else
s.bA-=1
if s.bA<=0 then
z0("$pニき^u●~}`B▒ˇニきkbuq★_R█4.こ",s,i)
if i==1 then bt(s.ax,au[3].bu)end
end
end
c=s.ax
if c then
for fc in all(aR)do
if aL(c,fc)then z0("$ス[ツ}`T▒]😐1✽zュね6▒",c)break end
end
if z3("$0き^uっ♪や_Rよkbuqヤく",s)then fa(c)z0("$pニきkbuq★_R█4.こ",s)end
end
end
if z3("$░zッゅチっ♪や_Rゅ🐱チ")then
aw=z3("$4~33や_Rゅ.こね{0")
z0("$ス[あ3█4}bd~")
end
if aw then
fd()
for s in all(ap)do
if z3("$0き^uっ♪♥x^tよ^u}^H~",s)then cW(s.ax)end
end
end
for c in all(bw())do if z3("$シ♥x^t}#くっ♪と♥x▥}^H~",c)then bH()end end
end
function hq(tx,ty)
return z0("$p●♪ツ∧^txuほひしあ/ノノ}(~ヒnoんマ^u~ひなあ/,0♥しマメ~ひフけセウ6✽/♪♥し}-~♥なウ0☉お∧^t◝∧^txt∧^txeね{3ひx5★^rゅ}XY~ひセけセ∧5xu∧5◝█5,0ほ∧5xt∧5xe⌂2,2こウ^て7웃^txuま3さt…4☉:~▤き3|`4✽░^t…🐱7░5xuヤ~も●フや^Oね7~れ4♥x7カっ♪♥フ♥セ}^I~●/ˇ웃^txn148.…a✽レあ/|み☉g…6さu웃4xuい5ふ…_さo●♪}▥p▒⌂,1タ~",tx,ty)
end
function fd()
return z0("$f웃^tx^p⌂チっ▒█え4ヲの6█30}en~ヨˇい^✽ユ9ま4✽{にめ1も★_R∧^txkbuqヤく86ひ▒ゆokaぬろn▒❎ツへ~ラ∧^txu∧^txtこヌこ∧^t◝∧^txeの}-~こね{1ろp~|^5✽kbuq|7/✽z1.こめ6")
end
function eP(b)
return z0("$oロuョこよuほよtの}-~ほ}▥p▒の4タ~っ▒0ャvまaつvまaさeまa01",b)
end
function fe()
return z0("$f★コへな}#くヨレ8め1も★^g}bM▒っ▒ャ^Jっ♪や^Cちヤ~▤き5やッゅチ▤ぬ…c✽Eちタ~●2ハdA웃bLx^cやdAウ_✽{おマメ~ハ^Cユ❎あ01ね6▒も8い7☉bLx^cヤく●|`^☉|7◆`●/サbgぬか●0サンぬか●1か●2")
end
function hr()
local ah=z3("0|9;6|78;4|fl|2")
if z3("$░zコへx7チっ▒と",ah)then if ad>=4 then cB(true)else cC()end return end
if z3("$zミへ~1/ろi~")then
if ad==3 then ej()elseif am=="play" then er()end
return
end
if ei(ah)then return end
if z3("$░zコへ▒☉チれ19😐^⧗ラチ")then ek(ah)return end
if (am!="play") return
if bU==30000 then
bU=15000
for s in all(ap)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|⧗⧗⌂3すほ")end
end
z0("$ス_R★_R⌂こハs5ユやs5⌂ほマ^u~ˇロd_ユャd_…6ソ")
if z3("$z04へ~10ろi~")then eX()end
z0("$ス[ゆeeぬ]|つさiぬ")
if ad==4 then ep()end
z0("$ス[ゆemぬ]|つ✽/x^q⌂カ}ek~…🐱`P9.😐bつ")
if ah then fe()end
if (am!="play") return
for b in all(bb)do z0("$pニき^>ユよ^>⌂ほマ^u~",b)if z3("$0き^>ちタくっ~よbPカ",b)then del(bb,b)end end
z0("$ス[●x`gち,✽ろq~")
end
function hs()
return z0("$`け~ヘテ▒も★コへx7チ83サaHぬレ8め3…4てわ3…6✽6レ8め6😐cてそま5✽れ19😐^さ1い7✽ソサdoエ0✽ソ❎★dlや`コ[v}`コン^~サebぬひ~★^mひ♪あ/も●♪る}$▒タくニ4ひ▒ヨ~♪もニき^uカっ♪よ_>ゅ.い7☉/ネ~オとや^m⌂}XY~|b2⧗シ█えヲのモテ~め02ナ3⧗3き3よkbuqや_Rほ⌂3ナ`☉2ネ~ュ∧p,^uxu|☉✽vテ♪め02ひ♪●♪⌂こか●4う7リg▤き4やッヌう7_て0や^g}bM▒ヨ2ひし★dAへし6},,~∧bLx^c},,~ひな8ウ5ヘ/x7∧^g◝∧^gxeこゅこうacさzオこマ^uイ11さ^g◝█5ほ❎●し∧^gxu∧^gxtの}-~こ♥し}$▒の}(~ほ♥な█5ホoメqしう0リ|_`そうラそ1ネ~/6ナa✽/なう61⧗11め12❎8イ^^☉.サaEぬイb0☉")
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
if p.vy>=0 and not b.ht and oy+p.h<=max(b.y,b.ba or b.y)+bz and p.y+p.h>=b.y then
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
