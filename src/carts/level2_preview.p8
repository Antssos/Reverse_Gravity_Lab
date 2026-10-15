pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
cb={}
function z0(ac,...)
local ak=cb[ac]
if not ak then
ak={}
for aV in all(z3("$サね5▒へ~34⌂エハmifq♪",ac))do
local p=z3("$サへ~12⌂エハmifq♪",aV)local op=p[1]
if op=="j" then z0("$pゆ/~チの}XY~}qlkrj▒⌂こ",p)
elseif op=="p" then p[2]=z3("$サの}XY~へ~メハmifq~",p)
elseif op=="s" then p[2]=z3("$サの}XY~へ~メハmifq~",p)p[3]=z1(p[3])
else p[2]=z1(p[2])if op=="i" then z0("$pゆ/♪チっ}XY~}qlkrj▒⌂こ",p)end end
add(ak,p)
end
cb[ac]=ak
end
local ai={...}ai[0]=_ENV local i=1 local bC={}local n=0
while i<=#ak do
local p=ak[i] local op=p[1]
if op=="j" then i=p[2]
elseif op=="i" then if z2(p[2],ai)then i+=1 else i=p[3] end
elseif op=="v" then n+=1 bC[n]=z2(p[2],ai)i+=1
elseif z3("$サへ~07タれ1とへ~11タ",op)then
local af=p[2] local aq=bC[n]
if op=="s" then aq=z2(p[3],ai)end
if (op=="p") bC[n]=nil n-=1
if z3("$サ⌂}XY~⌂タ",af)then ai[af[2]]=aq
else
local al=z3("$サるの}XY|ミˇ3ら3ネ…り4",ai,af,_ENV)
if not al then al=_ENV for aW in all(z3("$サの}XY~へ~35⌂エハmifq♪",af))do al=al[aW] end end
al[af[1]==3 and(z3("$サるっ}XY~|ミ✽3ら3ネ…り4",ai,af,_ENV))or af[3]]=aq
end
i+=1
elseif op=="r" then return z2(p[2],ai)
else z2(p[2],ai)i+=1 end
end
end
da={"$░そ^Kを~ッetエ▤き3ッuよuよtこソ~…3◆▥…🐱70きuモ~を~/も^F⌂};;いc☉4~4/とツ~つ,/カ0☉z/い`し.⌂まほ4ス0ほ4◝","$は0c67c|.◆a0c176リ😐4ふ`cユcすユは6c5😐`☉5cユcわり7は2c_ョ☉2c☉c✽🐱7は/はョ☉/c☉cˇ🐱7はc7ユは2c17はは3cユcてり7`は717はち77い2✽`.4^`🐱7^は737bc`7はは☉7.0^400^7🐱77は757`cb7はac☉6り^`ろ^6🐱76c772^77^は7☉は_c☉6🐱^cう0ˇ6🐱74c675^677は7ユは^c☉5り^c00ろ^5🐱73c57^^575c473^47は7c☉4🐱^^0☉^0ˇ4🐱72c57_^575c375^37は6c☉5…4し5🐱71c57`^475c277^37は5c☉4🐱▥0☉_0ˇ4🐱71c47a^474c377^37は4c☉4🐱^`0☉`0ˇ4🐱70…4し^^2…4/_1^13/^む0…bた3🐱ン0☉a0ˇ3…b◝◜0ˇ3🐱▥02し…bしa|`bふ3え/^☉4.え/^✽/え/^たほ`✽^メˇほ`☉え44✽☉/^174…^ふ70^☉…^し7^577c07む17/^☉ˇテ17/^は3いろ11c673^777c07むˇ27ˇ☉い0◆1037^む71い4☉c757_c/い2☉07テ☉/c.カ6◝2は747_cむ17む07む1703は5…`ラ3は727_cˇテち03ユむ27ち/い🐱_え0🐱`4は707`cˇちむˇ03ユむユ/cむは^え56ラ5は7☉は/c034cテ0cむえ`6ウ7ca7は1cテ6cむˇは7yろ`ラ_c77y2ウ✽イ46スy226て😐b/`1イcり1はは4c0🐱5|わ◆◆は5y126ラはは4c🐱テ04.|わちは6y1^り11cミbcミは0cテ0◆|わふたテy1_0✽y1c`て1cウ2cメ2cウ5cメ5cむ.4ミろ|わみ.◆4むは7y24り1ウ/cみ16/cウ6cみ164cテ04り|わてウテは^y2`🐱c7c.4.0✽す5🐱✽.う47c😐うb3cテ/|a🐱c0た3は_y30^ち_c.0✽0ロ.メcウ|みˇウ1cテ.|a4ち0◆5ほ6✽y36^✽_cスメス3cミウ/cスメ/ろcウ.キえ7ろ7`y3b4☉ac204c.42c202c.4ははは3y40🐱_ち00bc00はははay43う_|.◆^3y46🐱_|.◆^6y4^bしy4`2てy4a6スy5🐱ス2イ6り3|わ46◆/え1`◝|わ46/y1ウラ|わ46たテ/y13^◝|わ46.◆4む/y17^ラ|わ46ウテ/y1``テ|わ46テ/y2.4◝|わ46テy1✽61y2✽5_う/c🐱|c`56む04🐱イ626う3.4イ645`y2ˇ✽y2✽5404.◆4テy37メろ3y37ミ`テy1て62y6ウはy6ウはy6ウはy6ウはy6ウはy6ウはy6ウはy6ウはy1て/`はははは7c4|て☉ははは6😐ろ1☉2^☉😐4み^cリす1😐4み`cす1カ🐱^ははは_cす1😐^ヘほ4✽ほ^ス^い2ユ7😐^し😐bˇ`c47ははは2ょ2しょ6ˇ^c77は3c131ちc3ほ2テ7c_7は0c63🐱は2…2ち…6ˇ6c27/^37は/c33ユテト4スト^ˇ5c173^17はち2337テは0ょ`ユ5c174^07.4は23ユ/^07テウbいろ1い4ˇ4c075^17は13ユ1^ユ13b|7ろ1|74ˇいろ5カ2/a174^17|76ˇ13aいろ5い4ˇ3|cb☉/c133|76/_|7`ˇ3c271^27は/c23172|7^ユ|7bて_7は2c^…`/aい🐱`77は6c43c|7り_え`4て57は_c13は.カ003^c07ははは/いりcイb2◆え0ろ`y10bウ|りメ3cむちテy130◆03ˇ😐4◆2c/^3c/^3い🐱cac/^4cˇ.い🐱cy64ろ6ョ/6い^てy3◆◝y614/^いbふy5a6ヘy^52/6|``てy57ろ^.4.y5_り_.4|c`てy53ろ4y4b^✽😐^ウいbみy4^4/6ョヘト6ちy44り5😐^/6え522^yabbウy3^6◆y^cろ2…2み|b4うは7ya2ろ5りえ66みは7y`b4ラ/え4bふは7yろ4ろは7y`0b◝|76た|b.ろ|.た✽c","$ワ⌂エホオq~⌂39.ョ/ろ▒るネ♥さ♥な♥ヒネ♥x5ハpmoセい0✽.","$サるネ♥さ♥さ♥なハmoヒホオqに","play","lab","walle destroyed","!x:$1|y:$2|w:$3|h:$4","dead","$z+/っ🐱マrpf`~","cinematic","$qrqlofオ8kxsス8q","level5","level3","level4","aF:0|aI:1","$z5つ█5マrpf`♪","level2","ad:1|aI:1","$^q8bx`h8bx^CあdMあs68cxm[_bclゃ8cxs◆8c","$u86{v86ztナ{eナ6","$_Sあkbuq[mloq●xdwあ`コ[vあcN8c","!x:$1|y:$2","$コ8pmi^vxsう8kxafオld8kxs.あaM82{cU●.{cV8bxcT8bxcンb8.","$qrqlofオ8pムqolxsウ●xsス8c","$ワっ🐱█5マrpf`♪","$#u8%/xv8%░t8%1xe8%{su8%3xsvあ^n8%4","$サる█+/とこネ})😐7ˇ0😐7☉2|ˇ☉3}ゃ`qcfiiな","gift_intro","v13","title","$コ8p^``fabkqxs.あ`h8b","$z+/⌂0🐱マrpf`~","vy:0|aN:t","accident","x:8|vx:0","lab_dead","lab_clear","aF:0|dialog:n","vy:0|aN:t|q37:n","approach","$qrqlofオ8pabifsャvxsウ●","v8","$z4とこニる|み☉◝😐aふ3😐aし/♪}ゃ`qcfiiな█う…bふ1…bたmpbq♪","$z4とこュる|み☉◝😐aし/♪⌂/}iムbな","$zMゃpp!C8!Abifsャと█+テるこ⌂/}d^さ","[","/","]","$サる█+6ネこ█4}d^さ","$ワ█50⌂05|.4☉.}ゃ`qcfiiな9…4テサ}ゃ`qなるニ/█56と}d^さ","\n","$サニ/る█5}d^さ","$zC8!Kbuq█74⌂ろ█4}d^さ","$サるネ█7}`fo`cfiiさ9😐aˇ2⌂.😐bふ","$サ⌂3█+/とこるこ😐b✽◆}iムbな","$サつ█+/とこるこ█うつ}ゃ`qcfiiなつ⌂エホオq~⌂39.ョた","$zユ4と⌂0ニのハmoな","land","run","idle","launch","rise","fall","apex","$faibあi^ka86xi^rk`e●zofpb●░cオi●{^mbuヨ0","$サる█+/とこネ|ˇ☉2⌂}ゃ`qcfiiな","$サる█+6ネこ♥さフpさ","emitter_fire","emitter_idle","${`コャ^につ}`ip▒█T>II+B█30っ3ュ}d^さとる█32ョてzC8!Obpq^oqニ2█55█5}d^さ","$z0⌂11⌂ホオ♪っ⌂12😐4て","$ワ⌂エホオq~⌂39.ョた","battery_","$サ█+2るこ|ち✽1こフp♪","spark","${`コャ^にホオにの⌂11⌂ホオ♪っ⌂12😐4て","f_before","intro","delivery","$z41█72█50⌂リ█3}ゃ`qcfiiな9…4◝4}ゃ`qな█42⌂.0█5/|し☉.}iムbな█>█44█74█5}d^さュ3ょb✽72◜2/^…4テ◜2ふ64ト7☉71◜2ウAュ6◜2ラ41⌂.4…ロた3え☉ユ…5たy◆^ラヘュ5|し☉◜4ふPM>@By◆b✽/✽◜_みGrjm|b4ˇ7😐aし","$ワ⌂エホオq~⌂39.ョヘ6█34█5⌂/⌂た⌂わ😐3ˇ{ppmoセい7✽.","$ワ⌂エホオq~つ█74の2の6█75⌂わ⌂0⌂2ハpmoセい^✽.","$#u8%/xv8%░su8%1xsv8%{^>●4zo8%3","$わす2す4c.|.01b^🐱0す0す00🐱04🐱3す3`🐱3すキ|✽し4🐱5す1す4すキい🐱^2す0す/す34🐱1…6し3す54🐱0す/`…6ˇ|わ✽04🐱0🐱|a2☉2ょ6し0カ6✽す36😐🐱_b🐱0す/^🐱5c.0🐱04◜4ˇ|わ✽ウ|`0ˇ|わ✽54🐱1…6ち54🐱5す2す5す/😐2ち4😐`✽え/b✽.😐`ˇ24い2し…6し|ab✽え20☉ょ🐱_|わ☉|^🐱_…6◆カ2ふ6🐱00🐱0^🐱00|a`ˇえ54て0す26🐱50🐱56😐2しy◆`ち2す40え54ˇ|aロ/す4|7り1えc4✽3す1|^2し4え`4ち44…🐱^え4`てえ/`✽1え36ち😐2て/ょ🐱cい`✽え4`て◜`てえ_`ヘ😐2て1い`し|72☉え72しえ7`☉4🐱5カ🐱`イ_bし|`6て34イ`^ˇょ6☉え0`ち|`6✽え32て1え32ち◜`て|cロえ72✽ょロ|`6てy16b☉|わし4😐2ちy164て😐2てえ2🐱`|72☉イ`り1イ76てイ2`✽y102✽え0`て14イ32ˇ|わ✽24y1/`ˇy270☉y◆2✽cわy1c6ˇ2by2てしえ6bちえウ✽16yう4み44ょ4し|cb✽6|`bˇえ3b✽4y2メちメい🐱_す2カ`ラ34y12^ˇえ4^✽20🐱2え10✽4イ6^ˇい2てy21^◆46🐱1イ2う`6イ1bち|_🐱_3す0…🐱_1す/|^`◆y◆2ち…ロ1イ04し|b`ふす46イ0うc😐🐱c0😐🐱_5😐🐱_ほロ3…🐱_◜2✽yろう`y1bb✽うえ🐱ˇえb4✽イ^b◆…🐱7いロ6y334しy4^`2.|.0`メ.","$ワ}`ip▒つ⌂エホオq~♥😐a☉|わ✽02るマ^mヒ","$ワ9|わ✽サの2⌂6マ^mヒ","$ワ⌂エホオq~","$zウ⌂4とこ⌂⌂るネ⌂♥さハpmoセ","$サるっとこる█4}iムbな","$zウ⌂4ュニとるネ♥さハpmoセ","$ワ⌂エホオq~つ█74の2の6とる😐う_い^て/♪ハpmo▒.ほ6✽.","$z3とホオ~⌂1る😐◆_4ネ…◆`つ😐🐱_0😐🐱c2♥さ😐🐱_1…🐱c7♥なょ🐱`.♥ヒ😐◆_5♥x5😐ロ","$コ8piそqrqlofオ8kxン웃_Sあi▥[qfjbあ^F●xdt8cxs5あs78cxs◆8cxs68c","$^Aナ03xifcq[qlm87░ifcq[_んqlj●0zn02け{n03●10","$u85zv8う{t83░e829u●zv●54xt82ze829uけ{v●26xtヨ…6✽74xvけ2…5て6xvあt83ze869u836xv870…2て/zv●う😐2ふ14xvあt826xe86","$uあvあt86xeナ039u●62😐2た5zvナ✽xt83░e●5😐3ˇ{tゆe8ろ9u●/6😐3ちxcifm8q","$u●{v8う{^p●9u●56😐◆^+/","$u87{vヨ3xt86xe●.","$u●zv86xtナ{eナ6","bV:0|aG:n","$z+/⌂3🐱マrpf`~","$ワ⌂3🐱█5マrpf`♪","v9","$z/のホオ~つ⌂エホオq~ニ6⌂.ニ█3.⌂3█5マ^mヒニ⌂🐱⌂01⌂ミ█3}ゃ`qcfiiな…5テ.█4}iムbな⌂39.◜4ヘ.っ2█56ののハmoな…5✽.っ/█53█31█73ュ}ゃ`q◜1☉26◜0☉3/つ|^6みサフfiim▒い1◝ょ2✽cfiiな…c☉.","$z/✽⌂わ⌂テ|.4ˇ0}ゃ`qcfiiな⌂☉⌂む⌂ヘ|.4☉5}ゃ`qな█t⌂◆9ょ7✽.ホoムqさ","$ワ⌂エホオq~つ█74の2の6⌂.0⌂わ⌂0⌂2ハpmoセい_✽.","$z0と⌂03とる}iムbな","capture","$u●.zv83░t●zeけx^p●","$ワ⌂エホオq~⌂39.ョヘ42█74⌂6⌂0█7.😐2✽14の2ハpmoセ⌂ス|.4☉4█7⌂/6⌂◆😐2☉い/☉{mオqに","$zた0⌂◆⌂✽ハmo♪","choice","$zVLRO!@ELF@B!=っ6の2█5}d^さ","GET OUT","RETURN","$zMゃppの⌂リ█5}d^さの1⌂りの7⌂☉█5}ゃ`qな█>の3いaヘ1/いa☉15いaウAっ1いa/ろ▒っ7ょ5ヘ6.ょ5☉64ょ5ウCュ|aた3ql!`ellpbュ6…0た","to select,","normal_end","${`コャ^につ}`ip▒█klojオ!bkaニ2█33█5ホoムqさ█qeb!qorqe!ib^sbp!qeb!t^ゃelrpb█5█47█4い6ˇ","$suあsvあ^K8cxet8k","$#uナ1zv83{t●░eけx^^8pvxil83{ef●44x^p●x_D8.,1xsャqf`オ[cfゃ8q","$#u85xv●44xt●░eけx^^8pvxilゆef●44x^p8+/x_D8.,1xsャqf`オ[cfゃ8q","$#u●.{v87{t●░eけx^^8puxil874xef8う{^p●x_D8.,23","$z2ニの1⌂65█3}ゃ`qcfiiなのユ█30の3/…6/_2⌂27█53…5/^ヘ.⌂46ょ_☉…7ヘ","!run:$1|aF:$2|aI:$3","table","$#alkb8%/x`W8%░d@8%1xeオc8%{`l8%3x_mナ3","$#u8%/xv8%░tけxeけ","reward_e","v8:t|f_before:t","reward_f","f_before:t|v8:t","$サるつとこネ})ョ☉0ョラ7}ゃ`qcfiiな9ほ71^5}ゃ`qな♥さる♥さいた_6}iムbト4☉3ト4ユ/ない◆a","$サニ4█3.とこュ0る}ゃ`qな⌂…🐱a25ニ7い2み/い2ふ","$z6⌂.ホオ~⌂2█7😐/✽","$z6ュホオ~⌂2⌂2😐0✽","0|4;0|3;4|sfx|2","CHANNEL 42","SIGNAL INTERFERENCE","bp:50|eB:t|deploy:t","!aF:$1|aI:$2|x:$3|y:$4","$ン83xコ8pmi^vx_S8.","$u●3zv87░tヨ░e82","aT:e|at:e|ck:e|fW:e|fY:e","$u●4zv854xtナ{e●4xbkャdvあn◆あci^pe8.","$◆3♪7へ░61♥✽▒ス♥3z60","$#u87/xvナ5xn5웃tナ6xeナ{n48%/xme^pb●xae8.","v7:0|fQ:f|v20:n","4,7,8,9,19,22,26,44","$z5⌂0🐱█5マrpf`♪","$Ao,Obax>d^ム= Tfqe!qe^q!grkh=セx749T>IIBxBSB,!F'j!ebゃ, F'ii!pqlm!efj,▒ワ9PVPQBJxC8!`e^odb!qlm+ibcq P8!abmilv, PM>@B8!cfゃ, B8!dfcq,▒/に","$BSBxVlr!`コb!_^`h# Vlr!ゃオiv😐4ˇ,▒░429T>IIBxTb!ib^sb!qldbqeャ, Kl!jlゃ!nrん^p,▒ワ","was destroyed.","$zろっハcu~","$#u8%/xv8%░tけxe87xsuあsvあ^>ナ2zn78c","$zユっハcu~","$#u8%/xv8%░au8%1xav8%{_?8.","$zうっハcu~","q10:12|flash:3","$#u8%/xv8%░tけxe87xsu8+/,4xsvあ^>ナ2zn68q","$z00っハcu~","boss_pan","boss_blast","0|-1;4|music|1","v10","true_end","rescue","$z01っハcu~","$z0とこ⌂/る|ち☉01😐bみ3😐bふ3}ゃ`qcfiiな9ほ`0c😐bみ4}iムbな█3…^ふ0ほ5み/ほ5/`|71たほ_1^4}ゃ`qな█4…^ふ1ほ5み.😐aふえ02み7|7/◆◝…bふ6…bふ1つ}`fo`cfiiさい002/い1✽…c005ホpbq♪█+/|_^み2…_ふヘほ6/_え46たほ`0a😐aみ5えc_てほ6◆ト5み|72/a.ほ6みイ6aみえ_1み+7😐aふ7えc7テ|a`しほ`み|_cみ😐b◆|73/6","$サ⌂1るこネ⌂3😐1しz◆}iムbな","$z+ヘとこ█4る|み☉1⌂.}`fo`cfiiさ","$z76ニ.の1つ}`fo`cfiiさ9….た7}`fo`😐`ちウのい`/^ウ⌂ょa✽さュ5😐a☉☉|し✽7}iムbないc✽07|ˇ✽3/…◆a","$zbjfqqャ[faibと█+6るこネフpさ","x:18|y:20","gz:0|cam_y:0","${`コャ^に⌂3}`ip▒","x:92|y:4","$ワ⌂エホオq~⌂39.ョヘ6.ニっ4⌂4█74っ0|む✽ウハpmoセ","x:111|y:56","$ワ⌂エホオq~⌂39.ョヘ.つっ0|む✽42😐1ち{ppmoセ😐1✽…cみ74…c/^ほ_たz42|ちふい🐱_","$ワつ⌂メ⌂メとるネネハpmoセ","$zウ⌂4ュニとるネ♥さハpmoセつ⌂エホオq~⌂39.ョた","0|8;0|8;4|pal|2","$z74っ0|む✽ウとるネ♥さハpmoセ","$z6⌂.ホオ~","$ワつ█42█42とるネネハpmoセュュホオ~","$z6⌂.ホオ~⌂2█7😐◆`.0█3.⌂6⌂0とるネ♥さハpmoセュュほc◆ヘ😐0✽","$z74つっ0|む✽+0とこの3る|ちˇ2の2ハpmoセ","$サる⌂4⌂4ネ♥さ♥な♥な♥ヒ♥x5ハpmo▒.","$zAO,OBAのの/ュホoムqさと█7/😐`✽5😐`しz0⌂3⌂03⌂6█3}ゃ`qな","$z1⌂4と⌂5る}ゃ`qcfiiな","$zb⌂ろ█3█5ホoムqさ","$サの⌂ス⌂/ホoムqさ█pm^`b8!cfゃ!!!p8!bufqい/✽ろ█5い🐱^","shells ","$ワ}`ip▒█QORB!BKAニ6っ0⌂/}d^さつ⌂エホオq~⌂39.ョヘ.っ3█34ののハmoな","${mオqに█Tb!ib^sb!qldbqeャ,っ.ュ6█5}d^さ█C8!Mi^v!^d^ムっ6⌂✽█4}d^さ","$ワ}`ip▒█VLRO!CFK>I!DFCQっ2█う█5}d^さ","HALF BOSS HP","COLLECTOR","$z>-A8!PBIB@Q!!C8!@ELLPB█う⌂リ█5}d^さ","$ワ⌂エホオq~⌂39.ョ/ろ▒るっ0っ0ネ♥さ♥な♥なハpmoセ","$#u8%/xv8%░^>●░bR8%1","$サつるこネ|ˇ☉2😐`ユzス}iムbな","$z74█74の2⌂4とる😐うa1ハpmox7","$z42と⌂6⌂0るネ😐うa2ハpmox7","$uナ6xv86zt●░eけx^p●x^^8puxilナ6xef8う2","$u●4{vあt●░eけx^p●x^^8pvxilあef●3{n118+/","!x:$1|y:$2|as:$3|temporary:t","vy:0|vx:0","y","aA:360|bB:0","!x:$1|y:$2|as:1","${`コャ^にホオに9😐1ラワ}`ip▒","fourth_end","$z#と█うュホoムqさ","$z#と█+4るこ⌂.ホoムqさ","$zc8!abifsャと█5るこ█5ホoムqさ","$ははcちち3c3はははは_🐱43キ4_🐱3cふ🐱3はは_cユa^ユ/c6🐱4_キ46🐱3🐱46cむ…2た4🐱4cキ44ほ2ふ1c53ユaり7/c3🐱4c5/キ43…2ユ2🐱4c51キ42…2ラ◆/^3り^◆ユ/c1🐱4357むキ41…bろ0🐱415cリキ40…b03◝cり4◆/い003/🐱4◝c.うテ🐱/キ4/🐱3🐱755☉キい^☉1リ3え12✽/🐱4ミ2.0`キ0`2🐱キ4/🐱3◆53う26◆53/い^/_1🐱`05て3🐱`05て1ほうaロ6ほ🐱^7c1り2◆aい`☉2`3わい2し2🐱41ロ5b/61🐱41い^ユト4/63🐱4◆`6/🐱42イ00ˇいbし◝1.0`キ0`1え02☉4🐱4🐱`6す4イ36しり2◆aえ6^☉1え66☉5み64え6^ˇ2a73えabた5り61.041り…`たイ16◆5り6うウミウ0い🐱aヘた12/^◆131リ71イ^🐱c5り6う2い4ろy1/`てい2ユリ2a^ヘ1c7🐱47キ47🐱36ロ1.041ロ5…bテ3🐱5ウす47キ4🐱ウミ3🐱36ていう_5…b/c7ˇ66…b◝/🐱45キ4/…b☉^✽67🐱3はは/c1リ3◆a7◆いろa3いろ`0🐱43キ40いう_テ✽3い4しテ1リ312キ13◆/い^ユy1^6ˇい2ス`🐱41キ4`…6みり3◆テ◆333リ31りca🐱4/キ4a…^ろcち🐱3cむ.46y1b6✽/c◆33/☉c33/…2し|7^し….たy370✽","$#u8%/xv8%░su8%1xsv8%{^>●/z`8%3","$cN8cxafオld8kxafオld[nrbrb8bxec8k","HALF TARGET","vx:0|vy:0|aN:t","$c.|.0はちちちり3◆たヘ.う3.うキ0010う5ラ.キ10005/🐱322リス21わリ.031わ🐱4/ほ2✽すほ4/aミ0ろ1ヘ.4ほ6ラ7ほ6ˇ/🐱3す◆2.◆2ミ🐱◝/ろ10501.キ1.005ラヘむ22ラ.021わス31わり✽3ほ6/60🐱/う5/う100ほ^✽ミ/ろ5◆ほ`スた/6ろ✽え00ˇす3ほbて0う5101ほ^て1わリす2ろ01.021むリ.0411/✽り✽.|7b☉0🐱3わ/◆2.0🐱1う50ほ`052/✽/ほ6☉1リ/す32🐱3🐱2◆3りす3◆1/🐱4/🐱1/🐱た🐱4◝|`bち12む🐱23す322す2む🐱テ12む42む42む621た2c.ょ`ˇ0◆3/🐱3す31り3す3うろ|✽◝0|✽ちいロ|✽ふ◆1/cち🐱🐱え0^☉カbˇ🐱☉む☉む0🐱30🐱3☉🐱☉カ2✽り✽.◆ョス3てい6✽03…🐱a7むう|✽し🐱3◆/え^0☉り☉ろ✽む2◆3☉す3す`0🐱30🐱`0ロ/カ4✽6/◆😐2/☉0🐱`4😐4て`う0|✽て3/🐱え`^☉✽🐱1◆`✽ろ✽☉むす3す3ユす3🐱ユむ0🐱た6😐ロ|_b✽😐2ふ0い2✽/う_え10✽/`😐4☉3.|てた🐱☉✽ろcちりえ50✽え64ˇ.◜`し🐱7す`むす33🐱7む☉◆た/えc2✽7む☉/🐱ろ|b2✽7.う_.えcb✽😐4ˇ/✽り13てむ✽り☉む☉🐱1◜6ふたえ32✽|わ✽0🐱`0🐱34🐱`0ト^て🐱`0ト6☉0🐱_/ト2ふ0ロ/◆413てたす`イ52✽メ☉/6て26ユ/`☉て07て07て☉🐱11☉て07✽☉✽☉て07メ☉てユ_😐🐱70`ユメ3`/6☉てユ16cち🐱1わ11ミ21/ろキう5/う51う50う5わミ2🐱ろ1む1🐱た2y1c^ˇラわ31.う500010うキう1わリむ🐱03ミラむうたヘc🐱4リウリウ.キ4リウ11cミえ10☉テy3b^ˇ0^む0🐱_むリウ15c✽り30🐱…2し🐱ˇちテ◆/_y2ス✽cて🐱3🐱y2`0ˇc🐱c0🐱3ˇ/_テ◆13…2テ.03🐱02テ◆/◆2りc☉.03す2…6ふ30🐱30た3◆1/c☉🐱3◆/…2み.0y3a0ˇ|76☉7🐱3◆0…6ふむうほ`◆…うa3🐱35む🐱35c🐱y3abˇ3た🐱1◆3りc🐱/🐱1😐2し1/うテろす/🐱3ス🐱35/cミ3🐱33c.0イ^6ˇ2す2む12す/c🐱キ41キ1/キ4ミわ/◆3り15ウラ05わ🐱ろ1504リ05わ1/cり31り3ヘ2🐱3y4``☉3y3ウ✽2/す/c🐱32🐱2す/◆ょ4✽わ0y4c4☉0🐱2🐱0◆3う0◆2り◆カロス15わ.た50う5cリ🐱3す2/🐱21カりaえ`^✽わ0🐱3り🐱/カろ3.うキ005わ0◆キう◆2c.◆03.◆3わす3/y244✽/c🐱2🐱1`✽/`カbてす`/a✽ふ✽て/ト0ˇ2.た`0a✽てりす2ろcすテy5a6✽0◆2ト6ˇ|b🐱_3|b🐱^す`0🐱2す`🐱16ト2☉aす2/◆2て🐱☉メイ5^☉`🐱0◆2てり16りc🐱🐱2.◆20た2り22.◆2c🐱3.|b^ˇ^てト2☉🐱2✽ト2ˇ✽0y63^ˇ`ト4し/✽0🐱/🐱|7ロ0◜b☉🐱/_ˇしc🐱2.た20た5ト6✽|b6✽す◆2/◆_え4🐱73.◆aわすaトb/^て.◜🐱7すa.◜2ˇ`た😐b☉ロ.◆_ˇし.4c🐱2り22◝0たえ🐱✽イ02✽◆2りイ32✽36て✽5り2ふ🐱1◆`わ☉うたヘふ🐱11てわてわラ/ろ2✽わ😐2ˇ1cわ13🐱テり43わり22.たカ2☉ト4✽2トう_✽わ1ト4み1ト4テロ🐱ラ/yうbˇ😐4☉1_わ1◆27◆2たヘろす3/◆2/◆2cり34ト🐱^`2カbし0`/cてわ☉メた😐う_り6ユ/う2🐱1`/cて🐱16/◆22◆2た32.◆2/え2ロ🐱3.😐0☉ト🐱c22◆3わ5り2りうライ7ロ1/😐0ˇヘ🐱1032|て☉3わ33す/🐱16す3イ`ロわy2`2✽0◆2c.033カ`ˇ.カ`て1🐱カ`ち1り1わリミ10…ろう53うキ0すcテち.キう22た2す3🐱1トり02む1ト020_🐱1cミしわ4◆3🐱2y1^0☉_2|a6☉🐱◝🐱2す302◝え54✽1/😐2✽05う13…ろ3む3す0え2`✽52す332cり3_y2`6✽30◆2むり5🐱◆3🐱0た🐱◆3🐱3◆3🐱ろ70😐^☉う|^^✽え14✽5ち/`ち.キ0cちミむ055c01う3◆テ🐱/う3◆テcすテ◆0た3う/◆2ミテふ✽/`y554✽🐱`5すキ12🐱5す3ちむ.ろ3ふ.う3ち13ふテちむ/🐱3ふ…2✽カ0✽ミむ◆0◆3ミ0ろ1わミ03🐱0カ0☉ミ_0す533ミ/🐱/す5/🐱3.00🐱53.|_6☉/ょ4ふう3y3bロょ^☉1y53^✽y6ス✽すう5`ミ5/🐱_16む00メ20y^^^☉3た|てˇc🐱5/う3ヘ/◆3ょ2◆0ょ0ˇ3.0`🐱う500す5◆/◆4スすスう33カ🐱_1◆3🐱たc🐱5ス|_0☉ょbたたy7ス✽ミむ.0053🐱00カ4◝7カろ500カ🐱^りy^てˇカうc/す30◆5🐱ラり🐱ラす1.◆21た1ya/b☉_/◆a🐱0y4/b✽😐4ˇ73トり🐱ラわリテ/🐱/🐱たcち🐱/◆0◆う5た1カ2☉0◆1た🐱5イ_`✽み/c🐱5000◆2む🐱yba^✽y77`✽5🐱5/ろ50🐱3た01わ.う3わむ/◆1.キ15り5/ろ1り🐱130イ22✽り3/🐱5🐱◝11151135ヘ5む5わ45す1ょ`✽ミむ◆03り01わ.0◆0◆1むり5り5ス01ミむ◆テえ34✽y74b☉2す2🐱◝11わ0511わ25ヘ5🐱225むミ31わリcミり1.う3.キうカ`ˇ1030◆キ15🐱キうキ001.キろ3す3リわリ03/🐱2.◆2|`bテ3.0カ4ˇリ.◆3/う5🐱03たラわリりす◆3.え10☉カbて0う50🐱5030🐱3す0カ4◆2キう3え14しス1.う5🐱テ02イ`b☉え72ふカ0✽1115/う2リ.4リ040y`60✽|✽ˇ^リ.4ˇウしミ5🐱4ちウˇウち3キ1ミcミ🐱1/◆1.うキろ30◆2リわリり◆|a^み/う511わ/う5/う3リˇちˇ◆/◆_ˇちˇ🐱0|て◆3ちウˇ.キ4し5🐱4リˇウˇリむ0_🐱/◆3しc.キ01.たう5◆1た|c`☉yろ0ˇ6り3🐱12🐱03🐱テ.0ˇち0🐱た_/^◆た/_ˇち◆た/_む🐱03ヘむ5🐱3🐱13す3/_🐱0◆cしc.キ11/🐱5/🐱◆2た/えa2◝/う511◝0う5スˇむう0_ˇ0🐱ス_ˇむ/🐱ス_テうた7🐱えc0✽3しり🐱/◆_ちし45わ3🐱キ14キ16わ3す3🐱c333す3🐱23す3◆/|わ/cむ☉/`☉c.41わミy`c^☉り1わ2キ1ミ5◆24◆2cテ◆24◆2.た2/|わ/_む.た2りょ`ˇ42ラ4キ13◆2り62cテ/62.た23|わし1/い^✽17c.|b4ˇ3キ1ミ53🐱4|b4☉43す3◆3|わちむ0🐱3cむ2リわし◝し◝ち.キ4ちウち.4リしむ42む🐱0305テ30b/ロ52う3ミ🐱◝20す53む1わ.キ◆2た🐱/う5c.メ0う3✽わし.キ4し.キ1し.4リˇリ.4ち.4◆1/🐱たす3う00カ4✽5うカ6し🐱10す53リ1.◆カbラ/c13ち✽ヘむ02す2む🐱/y`02✽3🐱ヘ/◆2む.た🐱31✽3b/イ🐱ˇむ🐱33◝すキ0◆ス🐱45ラた/カbラ✽10メわり🐱0◆3.◆ycウˇ3.たカbち◆/キ|a`☉.ろ5/ろキう53う5🐱◝007.た1カ`ラ|.0は|.0ˇc5c17132^.001b^1`😐^✽1しc☉36☉1c☉むユ1◆^5c041c14😐2✽0◆2い0✽ちミ4c☉46🐱16☉ち171◆^ち453c.41キ40c1い2ちウ1c☉0c26た36リう13ˇ5c04/c.4ミ◆0キ4/cむう03い6☉.0cウちユ1c/6た56.う42🐱3ˇ1c24◝ち.4ミ/🐱`🐱0キ4ちむうト`て2cす3ちミす5ちむり76.うキ41🐱3ˇ/c1425ウ0🐱`ミ🐱◝ウむ0🐱/すほ^し1c☉✽むち05✽.05cメ.ろキ40🐱3ˇて0445むミ0🐱`◆0キ4むうた🐱ほ4ˇ0c☉/6テメス^c.00キ4/🐱3.う`ウ55むミ3い`たキ1_◝テほ0ˇち207c17/bリ03ˇて.46いbし4cˇcミ🐱_ミ/_ラたcちりc☉/60c00`cて🐱☉み.4.キ◆3ˇてたキ|`0✽2🐱テ6ちˇc.キ1ほ2ふ✽2c015c01ち17.4ミ/◆^/cラ3う5ウメわちすキろ12^/◜b✽500|`6✽/c☉✽1cリメリ3cリメリむ0🐱う1テˇ/c/^11/ろ5みち/6わ✽/c.う13ょうb|7^ふ1c213c21むう|7^✽2c☉/cウみた✽☉/bユちみ1c☉1ほ^しリ.0ほ`み|7b/ろ4/◆^3c☉/c25み1cみ◝/c☉2|72ふy_52✽/c☉/61え1🐱7む/🐱キ4ミす◆^4c☉.4/b151b05ち☉3ほ6◆えc6しは/cむ🐱05りす◆^1cミ04b54cˇイ44て16は16☉0cˇ5c◝1c07ˇ0c/…^ふ1c☉367c36☉1cˇ5c◝0cユ✽07/…`ち2c☉c616☉2…^☉07ウ/🐱…^ち4c☉0c`6☉4ょ2て1ウ/🐱3…`たb/6みち66☉7cˇ6cミ1c☉リ.4✽/🐱3ミ5いう_3cむみ.4.キ4ちむ56☉ちユ✽3cˇ6c35ふ16ふい4み1cウむみ.4す4ちむた3い^ふ7c25ふ✽た✽ふ6い`しちミウ/cむわみ/6わむ/6た🐱/6☉/ほ0☉^c251b7い^み41c✽ヘ/う226りい0◆4^🐱ˇい2て3c✽☉わ/うc☉36☉0い🐱_/^ミ3い.たユ0…`たはa…4し`c☉16☉`😐^たac☉/6☉a😐^たははˇは3c4キョラ…`◆c^c^","$/6☉🐱ˇす1わしす`😐🐱_a🐱…🐱abす`すcす1わす/☉🐱/◆1わ.う◆`|み☉1😐`ˇヘ.◆`✽む.◆1わ.◆2.う2リ0|ては|ては|て764.◆bすう◆b🐱イc6☉^す`す4y1ヘ☉ロ0🐱2c.|.0ˇ4🐱/🐱✽0🐱`☉ふ🐱ユふす4☉し🐱✽ユす2ユす0☉ミ/🐱7ミすb✽むす`✽む🐱ˇ✽リ🐱/6リ/ロりカ4ˇ0🐱/す`1🐱_☉すaˇミ🐱/^む🐱✽ˇい2スcみ🐱/す3😐2てcちわ🐱0…^みcちむ😐4251🐱b.う4すb.う2すキう4すキう2🐱☉.う4🐱ˇ|✽し2.い600ほり6`い6しほ🐱`ほ6/6い6◆`◜り5|`.メ◆1◜🐱^0y◆4✽_☉.4むし☉.0すc✽.4むち✽😐り3いり2…6◆い.う…🐱_ユ.4むユ.0すa✽.4むふ✽😐り2…`た…2◆…`/`😐`☉|c^☉6.◆`し1ロ☉.4し1ロむˇし😐bユ😐2ˇ…6ヘょわ_イ^4ふえb40`イ^43.😐ロ…ロイ^44.|`🐱aえ^`☉5☉.4むミ☉.0🐱し✽.4むしイ44☉😐🐱bいり2…6◆い.う….0`◜リcイ^b0ろbわ.|.4ラミみ.4す`|✽し2🐱/b.4いり3◆c.4…🐱bい`◆ほ2ろいり5ょ`ヘい6ふ3ち.4す1…6ˇ|b.うトろ4カろ6い^/^い002…`ヘ|a2み|み✽.◆c😐b☉|✽て|b0✽3ちわy24^7`✽む✽し😐🐱a4し/|_2✽3|aう_え5うcイ52☉キ😐🐱^|✽ヘえ3🐱aえ1`◆/イ_6み^|✽しイ5`12yろ^ふカ`◝イ6🐱cリえ^4ヘ✽☉わしえ1b✽😐🐱_え0^✽😐ロい.う….◆ほ.う◜ミaえc^☉1えcろ0y176メえ6402y1_402y1c4/`y162ろy172/61ちy43う_1ちわyう2✽イbリ4y2メヘ|b`ヘイa`◆イb2/^y33^うy25604y3400by42ろ6y34`0`y3441^ト4☉えa424y1`2b^y3_b/_y`c0◆|.0は|.0は|.0341🐱`ˇちむて☉ちり☉すb.◆0すb.◆`✽ふ🐱/6ふす4✽ふす2✽ふす1✽しす4✽しす/✽しョ✽/ロ☉す0✽☉|み☉2|み☉5す/✽ミ|み✽/|て✽3す0✽む|み☉4|みˇ/ロリす2✽リ◆|.4ウむ🐱✽り0🐱72🐱2み✽むしみ✽むすc✽むミち✽むえ/6み/🐱02🐱2り✽.◆^.◆4りすう2y17^◆3🐱12🐱`✽ˇ.◆1☉ˇ.◆^☉てた/^り✽ˇ.4い6みa🐱12ロふ✽す1ふ.4🐱/`わょbみ4ロ2ロふˇす`ふˇすcふˇす2み✽いうb0🐱32.","gz:0|cam_y:64","aq:3|w:8|h:13","|","s","x","p_before","flip_before","p",":","hw:n|aN:f|q37:n","aN:f|q16:0","$ワ⌂エホオq~⌂39.ョ/ろ▒つっ0|む✽2ュ2😐1し{ppmoセい5✽.","$サるネのの♥さ♥なハmox5ホオqに","$サるっとこニるこネ}ゃ`qcfiiな","$z+/とこニる|み☉😐`み3😐`ふ3}ゃ`qcfiiなと█4…1しサネ⌂0}iムb…6テz5ホpbq♪","$z0⌂11⌂ホオ♪っ⌂12😐4ふサる}`コャ^~","$ワ⌂エホオq~⌂うニ6ュ⌂.とる😐◆^{ppmoセい5✽.","$zc8!rkilンと⌂0るこ⌂/ホoムqさ","$zt8!ゃsャpb█+スとこ█+6る|ち☉5ホoムqさ","$サるニネこ♥さこ⌂.ホoムqさ","$サ█34るネ♥さ♥な😐🐱7{ppmoセ","$z2と⌂01とュ}iムbな","!x:$1|y:$2|aF:$3|aI:$4","deploy_s","!x:8|y:$1|w:176|h:8","$ワ█74の2の6とるネ♥さハpmoセ","$zた0⌂スとるネ♥さ😐🐱7{ppmoセ","$z0とこニる|み☉6ホpbq♪","$ワ⌂エホオq~⌂39.ョテ74█+ウとこ█+6る|ち☉2のハmoないb✽.","$#uナ6xv83░t●zeけx^p●xkbuq8%/","`",".","$z/と█43}-~マム~","$サの}-~フio▒","$ワ,🐱/との}-~の}Z~♥|み☉ョみ{おハnoq▒マ^u~","$░そvッeこよvま}▥p▒","$░そvよvまよeま}▥p▒","$░そ^Kを~ッetエ▤き3ッuよuよtこソ~…3◆▥…🐱70きuモ~を~/も^F⌂};;いc☉4~4/とツ~つ,/カ0☉z/い`し.⌂まほ4ス0ほ4◝"}
cc={}
db={["empty"]=function()return{}end,["[]"]=function(a,b)return a[b] end,["+"]=function(a,b)return a+b end,[".."]=function(a,b)return a..b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}
function z1(ak)
local ae=aK(ak)
for s in all(ae)do
if s[1]==6 then
s[1]=0 s[2]=z7(da[s[2]])
elseif s[1]==4 then s[2]=db[s[2]] or _ENV[s[2]]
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
if not al then al=_ENV for aW in all(split(a,".",false))do al=al[aW] end end
n+=1 st[n]=al[op==2 and b or ai[b] or _ENV[b]]
elseif op==4 then
local bl=n-b+1
local aq=a(unpack(st,bl,n))n=bl st[n]=aq
elseif(not st[n])==(a==1)then i+=b
else st[n]=nil n-=1 end
i+=1
end
return st[n]
end
function z3(ac,...)
local pr=cc[ac]
if (not pr) pr=z1(z7(ac))cc[ac]=pr
return z2(pr,{...})
end
function z4(aX,...)
return z5({},aX,...)
end
function z5(ae,aX,...)
local dc={...}
if sub(aX,1,1)=="!" then aX=sub(aX,2)end
for aV in all(z3("$サへ~メ⌂エハmifq♪",aX))do
local cd=z3("$サへ~12⌂エハmifq♪",aV)local v=cd[2] local ce=sub(v,1,1)
if ce=="$" then v=dc[tonum(sub(v,2))]
elseif ce=="s" then v=sub(v,2)
elseif v=="t" then v=true
elseif v=="f" then v=false
elseif v=="e" then v={}
else v=tonum(v)end
ae[cd[1]]=v
end
return ae
end
bD=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
dd="00~00110022008058040500409a060f0070d060a70903003110f0cff0~150ba1~1c0e012215117818~5~16220e521~411d912~1314719f9~323~1f~2183192b0b~c11961a~1a4af14~5ad0243a3f6~c~5fa225~3282a3582e1~426429aaff253566a~51c546274757f7~9394de292c347284f44476c2ca1e38464f689798a3a5d1d~~85558a6b1d3f~23272f6c6faaade~f5333e47597396a83957666e8595bfc3daf9fa2e49888f99d4f31b3643484c63647778f6fd2d375e7a869ca4a7acb2b6bac6cfd23c697b838c9db3c8e2eaf7fc~7~c454d5c5d6d7987899bb7c5d5d9dcdfe3f865677c7e8a9ea9b5dde4e6e8fe~62b3b4e7d8db9beced6d8fb~9~a8b8ebcc4ccd7e5edef~f4b5babaeb4b8bdc7c9ecee~d"
function z6(ac)
if not be then
be={}for i=1,#bD do be[ord(bD,i)]=i-1 end
end
local ae,i="",3
while i<=#ac do
local b=be[ord(ac,i)] i+=1
if z3("$サる}$▒⌂まタ",b,bD)then b+=be[ord(ac,i)] i+=1 end
ae..=sub(dd,z3("$サの}(~⌂こ",b),z3("$サの}(~のこ",b))
end
return sub(ae,1,#ae-be[ord(ac,2)])
end
_sb="\n !#$%'*+,-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd=".x2xy.9{x09zx/..0x.68/9/.78░█/|/x1/.|0웃z]p.^9░]`93^_8z|10.y/)~]g▒x;~84}おx2._🐱.90▥x//.c█..`♥▒x3x.+~}w█0cc⧗●.a94|2}ぬ.b.3か8∧z]f8{せきxz./♥~▤ら0/.2▤▒lq█1obkん|3ゅ▒y0/4}ア^i|45.❎ゆ;く^j/▒p★/0x6}:}ケ●▒ね1/3|580█2❎け♥♪⧗★}px4}c/2}m}j.5fk06}<あ./781/1.1]o웃そ🐱6z.れ/^a∧そbo█6😐6|6/5"
function z7(data)
if sub(data,1,1)!="$" then return _ut(data)end
if not _sl then
_sl={} _sp={}
for i=1,#bD do _sl[ord(bD,i)]=i end
for i=1,#_sb do _sp[i]=sub(_sb,i,i)end
for i=1,#_sd,2 do add(_sp,_sp[_sl[ord(_sd,i)]].._sp[_sl[ord(_sd,i+1)]])end
end
local out=""
for i=2,#data do out..=_sp[_sl[ord(data,i)]] end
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
function z9(ar,an,dg,bm)
local dh=bm and aL or aM
for b in all(an)do if b!=dg and dh(ar,b)then return true end end
end
function fh(ar,bG,bm)
local aa=ar.aa local az=z3("$1▒~よ^pネ}(~こ",ar,aa,bG)
if z3("$サせ~xefモ~れ3ネを♪9…◆aケ",az,ar,bm)then az=ar.hi z0("$pナき^pヤ⌂ま",ar)end
if z3("$サせ~xilソ~れ3ネを♪9…◆aケ",az,ar,bm)then az=ar.lo ar.as=1 end
ar[aa]=az
end
function aK(ac,cf)
ac=z7(ac)
local ae={}
for aV in all(split(ac,";",false))do add(ae,cf and cf(aV)or split(aV,"|"))end
return ae
end
fi=aK("$61♪0~{6⌂た~{6⌂ユ~{6せ{た/~{6ニ5▒メセ█33▒メセ█41▒メセ█5サメセ925ら1░10957ら1░10█57♪░1091░57♪░10⌂05▒▒と05▒▒せ▒05▒▒91▒05▒▒925♪0▒6▒0へ3♪0▒6▒0へ{57~3~3█z25さ5")
function fj(id,x,y,bn,aD)
return z0("$f★jんfcp[ゃンvエ82ヌ~つubすュユ0}dh♪⧗い^た8.い`✽め2ひヒヨxcf▒ひさ●され1♥ヒっ}XY~❎ヤu3c32つub.ホlhb~ヌい🐱7/}XY~♥ヒの|ちˇ2♥ヒニ😐1ˇ0ネ♥なト1ふ…/☉{w1セト^ちト5☉",id,x,y,bn,aD)
end
fk={
emitter_idle=88,
emitter_fire=92,
fl=112,
fm=113,
fn=114,
fo=119,
fp=120,
fq=121,
fr=122,
}
function fs(di,x,y,flip)
return z0("$p●なヨxch▒ひヒ●な⌂🐱ソ~を▒のヲ⌂ヌさ♥なるネ♥ヒ♥さツヒ",di,x,y,flip)
end
function aE(ac)
return aK(ac,z4)
end
bf=z4("af:50|bp:25|jump:0")
z0("$p웃_cxn01あウの}(~⧗웃_cxgrjmあ0つ,14}(~9い3✽つ,む})い7✽ハnoq▒")
ft=aE("mass:1|aq:1|w:6|h:9;mass:2|aq:2|w:7|h:11;mass:4|aq:3|w:8|h:13")
function fu(aW,cg)
local bH=false
if aW==9 then
while stat(30)do
local ch=stat(31)bH=bH or ch=="f" or ch=="F"
end
end
local ci=stat(28,aW)
local ah=z3("$サヲるを~91♪さエ",ci,bH,_ENV,cg)
_ENV[cg]=ci return ah
end
function aM(a,b)
return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function bI()
return z0("$f★コへな}#くを♪9ョ☉4ョˇz1ッdjつモ~ヨル8め1ノ^C★^C⌂.まや😐2ˇ.ソ~●4😐4✽a⌂タ86クcuにか●3…2て3…2✽たクdQ…3ラ0…3☉2ヌx5}dn▒か●3😐0☉ev▒か●6⧗レdjあ1.❎あろね6▒")
end
function fv(an)
for h in all(an)do
if z3("$/x▥と}ah▒}^J~",h)then
bI()
z0("$pレvナきv⌂6.モ~れ5もンっタを♪と♥xbU😐4ˇz59ほ4✽ほ2ˇ/♪も^F😐5ラ/xvッeまれ3😐7☉/xeヲュこ⧗レsvレvよvソょ6☉ワ∧_cxgrjmょ7し/😐4ˇ",h)z3("$/x▥へ~13ね3~")
return true
end
end
end
fw={"was destroyed.","was chopped up.","was shredded to bits."}
dj=aE("x:16|y:26|as:1;x:176|y:36|as:-1")
bo=aE("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")
function dk(h)
return z0("$oけセよu⌂こよvヲ⌂ラよtのまよe…0☉6ね{3",h)
end
function dl(b)
return z0("$p●♪★_lひさあ/や●さネ}$▒ソく87ひ~ヨ♪さやナきuせ~xuモく▤き59😐7✽/xtこせ~xuせ~😐0☉{:く85ル●~め5ひさ●さ⌂こめ0",b)
end
function fx()
return z0("$f★コへx7タヨル8め1ノsう★ctっ}oka▒フio▒⌂こ}XY~ノコけx7⧗レ^Kあ/エノafオld8.い0✽G8.や★ンニ}#く●/ヌ▒.ツ▒か●/")
end
function _init()
return z0("$シork8.❎ヤu3c0a⌂ホlhb~クcvにやあ4ハq^q▒へ▒/タ87❎●にへ▒0ね3~ノsた8.エノdMあ/🐱クcBにめ03カり11カロスクdN…`/^2タれ29😐c◆3ほ_✽ろク`A|aろ3…5ˇ.ノbkけ▒4ね{/❎ヤu1/🐱9|☉ふス🐱}ゃilン♪ヌ▒5ツ▒ク`@にめ0|`ろ76ト`☉3クdiにほ6ちgナ3")
end
function fy()
return z0("$f★_K82❎ヤつつu1す}ゃilン♪⧗…7✽.め2や★コへx7}#く85ノork8.め5❎●にへ▒7ね3~ノ▥あ6.█70}aj~…`☉う…`みsヘヤょ`✽b`v`iャけ~/ね{/い_ˇ0い_✽`ゆasい4☉ecけ~1ッuの4こッv⌂6まね{1ょ2ˇ2◜c◆8ょ4✽s08.…6ˇ3…6◆/あ/エノc[_bclゃあメ█7ハq^q~❎あ/}`B▒や웃ork,`lxムqolナ3ノqrqlofオ8.め03…^てabifsャvナ7◜3て◜1ちsス😐2しgナ7クdbにクdgにヌ~4ツ▒")
end
function aL(a,b)
return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fz(n)
return z0("$oチつ,3ソ~を▒⌂れ59…ロ6…🐱c0ヲっ",n)
end
function dm(x,y)
return z4("!x:$1|y:$2|w:16|h:16|vx:0|vy:0|aN:t|tread:0|q16:0|fA:0|gm:0",x,y)
end
function dn(dp)
local as=0
if z3("$zメニハq^q~")then as-=1 end
if z3("$zメ█5ハq^q~")then as+=1 end
z0("$pレsu|✽✽つつ,6まとっ,0}(~9…6✽{ぬ…^☉jfa♪こ",as)
if z3("$z22へ▒44フr~を▒ッ^K")then
z0("$pレsvヤとま∧_cxgrjm}(~",dp)z3("$/x▥へ~14ね3~")z8(17)
end
z0("$pレc>ヤッc>⌂まマ^u~")
end
function dq(bJ,dr)
z0("$pレqゃン|ししッuことま█4}&~",bJ)
if not ab.aN then z0("$pレnウ|☉☉⌂こ")end
if z3("$░そ^Kを~とエ",dr)then ab.fA=5 end
end
function fB(bK,p)
return z0("$p●♪ヨxcq▒ひさあ0つ,76}(~∧1xj^pp}-~ハno…c✽3け~5せ~xu∧1xtの…^☉ぬせ~xv∧1xe😐`ラ1xt∧1xeせ~x^p♥さト6し^nね{5❎★^q♥な}ンa~やナ~xqbjmlo^ovエ85クb>にめ5ル●な",bK,p)
end
function cj(b)
b.ds=b.x+b.w/2 b.du=b.y+b.h/2
for i=1,6 do
add(ck,{x=b.ds,y=b.du,
vx=rnd(2)-1,vy=-rnd(2),aA=12,c=10})
end
end
function fC(an,g)
for p in all(an)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.aA-=1
if p.aA<=0 then del(an,p)end
end
end
function fD(b,c)
return z0("$`け~6よuよvよtよeるツヒ",b,c)
end
function fE()
return z0("$f★コへな}#くヨル8め1⧗ヨxork,alkbxン8.エや웃ork,`lxdfcqp😐7✽●/ノコけ~7ノdfcq[^dbヤ😐1✽Kあ/❎あ2ね6▒ル8かほ1ち1いロsラあ1.")
end
function fF()
return z0("$f웃ork,`lx^``fabkq82ノコけ♪/ル8め2❎●にへ♪0ね3~⧗レsuヤヌ♪1ツ▒")
end
function fG()
return z0("$シ_S★_S⌂こやレn1585❎★▥つ,14⌂}`i♪クasに❎★_lフs▒ル8め5ひ▒웃ゃ`v`iャxu9|ふしtの}-~こ∧▥😐5ちぬひ~レu⧗レuレuつ9.…_✽とッuまのマfa♪こほ/✽sほ0☉/カ7し░そqゃン|ししッsuこ█4}&い🐱^vレvッsvえ0^ˇ|acみ◜🐱bv|✽✽…c✽え5`ふvッeト2☉/✽モく●6ト^ˇz/✽…`ˇぬえ_◆^4♪2ね3~か●6え_🐱^f|c`ˇ/ま}▥p▒⌂ソ~▤xえ2b☉^Kナ0クcCにめ00")
end
function cl(b,ay,dt)
b.x+=b.vx*dt
cm(b,ay,dt)
end
function cm(b,ay,dt)
b.y+=b.vy*dt+ay*dt*dt/2
b.vy+=ay*dt
end
function dv()
return z0("$シdwヤッuッtの}-~こ█42ま⌂70⌂メまマfa♪ノ`コ[v★コへ♪3タ▤き39カ`☉v█キほ1しk~ヲつ")
end
function fH()
return z0("$sレ^K]sレu]m●~]mチ❎あ/}ak▒ひ♪ヤ,14ひさあ/ニ}-~ひなあ/ひヒあ2や●な♥ヒソく827ひx5レvッeこ❎★▥ネ♥さ}`i♪やレuュソ~●3…bˇ4♪4ね3~か●3い🐱^░そtこ⌂62モ~●7⧗レuあ/62…_ˇぬ😐`✽suヤか●7ょ2✽v⌂4ソ~ナ1…^✽vあウい6☉vヤッsvマ^u~かい◆_^Kあ/エょbˇえ/🐱`⌂✽モくを♪ょ2☉ワモくヨ2ひセy◆c✽{aiょ1ˇn15カ4✽を~♥セ😐うa1♥x5カ`☉:くヨ.|a7ふ✽|76ˇ+え^6て4♪2え5^ˇ11や●セヨ|b5☉n15●セめ11め12|75し822イ55✽n15イ6うb◆]m●xえ^4し░7えa/✽u9|ふ✽7えaa☉え_cてマfaイ16てサ.}#く82|7a☉えac☉21め22や★_lフs▒825め27め25ひな●な⌂こめ7❎●~と}an~クasに")
end
function dw()
return z0("$f★ンっモく82クeAにル8め2や★コへヒタれ19ョ☉15😐7/66タ86クdrょ6✽6ひ▒あメ⌂7ハq^q~ト◆`3ょ6ˇサとを~もm[_bclゃエナ0ノqrqlofオ8.ノdM웃_cx^c❎●にへ♪7ね3~⧗レu웃ゃ`v`iャxu9|ふしtの}-~こ∧▥😐5ち+ほ^ˇvあ/✽ッeま❎★▥へさ.ト_ˇ1xork,alkbxン8.|``✽クcCにクasx|`^✽|c3✽…_しo8か|c`ˇ…/☉サやy◆cみ05クcQえ64✽05え4bて7え`4/6/え`4✽1/|`6✽い🐱cサもcvヲもdiフP|^1✽1|7ロecヨ2クcIにめ1イ44ふ1.カc✽24ノ_S★_S⌂こクcEえユ☉sラ|✽✽⌂}+イ2`み|^b✽82/ル8め2|7ロsラつソく822ノコけさ/め22ル8め24ょう`2え/6☉3.クcDえ37✽3.|aうaイ`6✽832クcL…7☉|c_ふ3}#く835ル8め35y◆ろ_pレdjヤッdj|caˇマ^uえ0^てy◆bヘ41ル8かけ1やカ1ˇ14}&~█|b3☉45クokaにフw▒91xagxkbuq[mloqフ?xイ6^✽😐5☉8イ2b✽…7てぬかけ5イ3/✽q⌂イa2✽}ewえ_cˇC∧_cx_mモイ5/✽0もs/い3☉853yう`☉/y12_ふ/にへさ0y1cう`zcy12_☉~6█y261しpレsu8.え^7✽53❎★`hつ,✽フ@~やあ7へさ1フr~857クcGにめ57|75☉2ヤもsヘえ^^ス")
end
function fI()
return z0("$oレ^Kを♪も▥もゃ`v`iャ}^I~")
end
function fJ()
return z0("$f★qrqlofオれ0もsスエれ1もコへな}#くれ0フFに…aヘCつソくヨル8め1ノdM웃_cx^cもdMい1✽{おマム~ノ^Cヤノsヘあ1.❎あウね6▒や8ほ6☉_cx^cモく●.クcBにか●.")
end
function fK()
return z0("$`★ゃ`v`iャ⌂エ}aR~ひ▒★sヘつモ~ヌさ2せいa☉xu|ふてvとを▒█5ヲ⌂/ツさやチけヌさ3ほ7/_|ふふz6こも_Sっ}&~こょb✽gけや★qrqlofオ|a7☉3▒▒フFにを♪もコへなタ●1や★sス…3てCy◆1ˇ●.ヌさ4|_aユtの}-|7c☉z10ま|a6み{w1♪か●.ひ~けさ5もdM},,~へさ6|て✽░_cx^c😐_し7},,~ヌな.♥カ2み|77/c/~}$▒の}(x|^6/^2か●1")
end
function fL()
return z0("$pチ★cNを♪つ⌂.まれ1ッtョ✽おひ~あスッuとこ⌂70⌂0まマfa♪や★コへ♪3タを♪もs.⌂3.モ😐^ラ0キソ~83ひ~★dw█42こめ3ひ♪レv⌂3まも_Sの3}-~ハム▒っ}(~こ|^6た#く87ひ♪あ04ネ⌂リ|a`☉g87⧗웃ecxu웃ecxuる∧ecxuまつ,ウカ`ふp웃ecxv웃ecxvネ∧ecxvい2て0い2て")
end
function dz()z0("$シ[★_Sニ}&~のソ~を▒⌂5ヲ⌂6∧ecxuもdwまフio▒█7ま∧ecxvも`コ[v…7た4😐0ˇg♪")end
function dA(bL)
if (not dB) z0("$シ[け~ユつu`す█う26}dh♪")dB=true
z0("$シ[ヤu3c32つu`.ホlhb~")z3("$4~15とつタ▤x😐/✽3ら3と█42….◆10▤に😐aˇw1~",bL)z0("$シ[ヤu3c32つホlhb~")
end
function cn(dC,bM,c,bL)
return z0("$`けな/ネとツ♪や●さ82❎●さ}a>▒め2ひなあ67ひx5●~へな0⌂エハmifq♪ひセあ/や●セ♥x5}$▒ソく●1ひヒヨx5セヌな1♥ヒ♥な◜c✽p●な●な█5こひセ●セ⌂こめ5",dC,bM,c,bL)
end
function fM(av)
return z0("$`チ⌂}XY~との|ちみ1|ちみ2|ち✽{`kさヌな2ツ▒",av)
end
function fN(line)
cn("Dr.Red",({"God, there's a\nfucking bomb here--","Oh no!\nThe Gravity Lab!",""})[line or 1],8,96)
end
function fO()
z0("$シs.★s.⌂こノ_S★_S😐^ˇ")
local t=v0
if (t==270) z0("$シs/あ40もdwこノs0あ/🐱も`コ[vこ")
if (t==450) z0("$シs1レuュこもdwまノs2レvも`コ[vまの3…_み3ょ0✽ほ6ヘ4ほ6◝")
if t==180 then z3("$z5⌂0🐱█5マrpf`♪")end
if (t==90) dD(18)
z0("$シ[●xcTつフ@~]ョしVつ,スフ@~")
if t<270 then
z0("$pレuレuつのま∧ゃ`v`iャxu|ふてtの}-~こ∧▥😐5ち+😐5✽uまのマfa♪こ")
elseif t<450 then
z0("$シ[●x▥つつ,り6ま⌂}`i♪")
z0("$pレ^Kあ/エ⧗レnウ|☉☉⌂こ")
end
if z3("$サのキモくを♪とニ3.ソ~",t)then
for b in all(at)do
z0("$シ[チつつ,り0ま⌂}`i♪",b)
if z3("$0きvつ⌂4まソ~",b)then del(at,b)end
end
end
dv()
z0("$シcンbヤとニうま█4}-~フio▒█3マfa♪",t)
if (t>=555) z5(_ENV,"at:e|ck:e|fY:e|fW:e|dialog:n|aF:0") run.co.accident=true am="title"
end
function dE(x,y,r)
z3("$4な3とるネネの}-~ツな",x,y,r)
end
function fP()
return z0("$pチ★s.やチ█7.ソ~け😐1☉4}&~っソ~83ヌな4もaMもcUツ♪め3か●3ヌな5…3ウp●~★aMひ♪8…6◆お⌂まや●~ネソく●1ヌな6るツ~ひ~●~っ0こめ7クmオqに❎あ◝9|c🐱_ぬ█うフS♪")
end
function dF()
return z0("$fレc>つモ~ヨルけな7め1やレ^Kけルレsu}▥p▒つ,/モ~を▒へヒ.ヲへヒ/かけほ2✽nウっソく87ルけヒ0め7…1✽svつつ,3まソ~●0ルけヒ1か●0…cみ,3モ~●3ルけヒ2か|て☉3")
end
function dG()
if z3("$░zン⌂モ~を♪ッdjつョし3も_Sニ}&~のモく")then return end
local cp=dF()
if z3("$░そsu}▥p▒つ,/モ~")then z0("$シcNレsuつソ~")end
local id=z3("6|66;4|z4|1")[cp]
if (cp=="run") id=2+z3("$░そqゃンフio▒")%3*2
if z3("$░zコへ♪3タを♪もs.のキモく")then
dH(ab)
return
end
z3("$ワ⌂エホオq~⌂39.ョた")
local flip=fQ if ad>=3 then flip=ab.vx<0 end
z3("$4~16とッuフio|ち✽v|ち☉/~もン⌂モ~を♪も^Fつソ~ツヒ",id,flip)
end
function cq(h)
return z0("$`けヒ5よuよvヲ⌂ラよtョ◝e😐0☉6こ⌂まツなひ~ナきuひ♪8カ7ˇtい3◆や●~ネソく85❎ナきtの2タを▒つ◜🐱72も_S⌂6}-~よu█74}-~カbふ&~ニ}(~フio▒…うaおる|c_ラzス6え1◆_|`6✽/~|ca☉jム~よeフgy◆_☉/~⌂メこめ1",h)
end
function fR()
return z0("$`ヤ⌂22}d`~ひ~★_lひ♪あ/や●♪る}$▒ソく86ひ▒ヨ~♪❎チ}`n▒ひ♪●♪⌂こめ1❎あ/もcンbつモ~を▒つヲ⌂ホオ~クcHにひさあ/ひなあ0や●さ♥な|74✽/6ひヒヨxagさひx5★_S⌂まっ4}&~ヌヒ6♥さっもkbuq[mloqまタを♪♥x5█4ソ|_^☉4ヒ7ヲへxキ∧4xu♥さ⌂いcて/⌂1|b4☉0ま∧4xv♥さ9.カcˇ{w1なひさ8ほ`ˇおか●0")
end
function dI()
local aC=bf.bp/5 local aO=4+aC*9
rect(3,2,aO,10,7)rectfill(aO+1,4,aO+2,8,7)
for i=1,aC do
local x=5+(i-1)*9
rectfill(x,4,x+6,8,i<=aF/5 and 11 or 5)
end
end
function fS(dJ,dK)
if z3("$z7へさ1フr~▤き2と⌂エ}#く",dK)then dJ()end
end
function dL()
return z0("$`けx5/もsう█42|ふ☉{$▒の}(~まツ♪")
end
function dM()
return z0("$f★ンっモく82クeBにル8め2や★コへヒタれ19ョ☉15😐7/66タ86クdsょ6✽6ヌx50ツ▒カ4て7い2✽ラクaIい3✽ラ…6て1/…7☉6ク`コャ^に❎あ333}df▒ル8か●6い`ふ3|_0ˇ/♪もs.ニ3.y◆_✽01ょ4◆░zs.ょ5ふ01ひ▒ょ_017ょ^✽😐7◆た3ソ~▤き3も_Sっ}&~⌂まヲつ|`aテナ5クddにめ05❎★dwフio▒とこも`コ[v😐`☉|b`☉0クcOにヌx51え^4✽p●♪★^qひさあ/や●さネ}$▒ソく820ひ~ヨ♪さひな★chへx52せ~x^n},,~}XY~]sナ~xt]sナ~xe]m●x5]m●ヒ❎●な⌂4え/^☉6}(~9😐7し-~|a2☉…◆`4♥x5せ~xu…🐱70~xy◆0ˇ0~xtせ~xeハpmoセひさ●さ9.え1a✽め10クmオqにひx7★`hひ▒.え/^☉◆♥x7え/_み3.ひセヨx7▒.ヌx53へx54つ⌂0∧6x^>まっ|a_た1マfa♪え21✽░6xu∧6xvねえ54✽◆チ.|`🐱a23イ21ウ31クcMにか|み✽aDyう_✽5yう_✽`ゆawにクaFイ7うbほb☉40や★qrqlofオけ/クcRにかけ/かけy17_み.y22a◝2y1c🐱743クcKにいcスト`ˇ6クdeにかけ6")
end
function fT()
return z0("$fあ7へx56フr~●1ノsウ|✽✽⌂こひ▒★qrqlofオへx57タを▒█4ヲっやほ5☉サモ~●0やほ4/✽.タ85◜1☉08.エめ5⧗ヨxork,`lい^☉…う_pょ1ふ8.ほ5✽6あメ█7ハq^q~カ0☉.😐`✽22😐aˇg●0か●1")
end
function fU()
return z0("$pチ★sウもqrqlofオへセ.タを▒█4ヲつこ❎ヨxcW▒フJ▒やチニタ83ヌセ/ツ▒か●…4ˇ3…4✽6ヌセ0…4テ6…4✽たヌセ1…5て")
end
function dD(y,dN)
z5(_ENV,"fW:e|fY:e")
for i=1,12 do
z0("$シ[●xcTへセ2もaMもcU}oka▒ことュ😐4ちワ,3😐2☉ワ,03まつつ,/い2てぬュ█5ほ^ち{w{4}ンa~",y)
end
z0("$シ[チれ5もンっモくを▒█36ヲ█4.っハcu~",dN)
for i=1,32 do
z0("$シ[●xcVへ~うもaMもcU}oka▒こと█3😐4☉z0,3まのョ☉/~っ}&~つタを▒⌂.▤にほb☉w{4}ンa~",y,i)
end
end
function fV(y,t,dO)
for p in all(fW)do
z0("$シ[ナきuよvよo⌂4.よ^>まつ,リ3}(~こ…/✽z4.モ~を▒█3ヲ⌂}`fo`cfiiさ",p)
end
if t<40 then
local r=z3("$z/ニ0とつ,6}(~まマ^u~",t)
for x=dP+8,dP+fX-8,dO do
dE(x,y,r)
end
end
for p in all(fY)do
z3("$4~17よuよvよ`ツさ",p)
end
end
fZ=aK("$Ao,ObaxEbv,セx749Ao,ObaxT>II+B#セx749Ao,ObaxJlsb!fq,!Lo!al!vlr t^kq!ql!bka!rm!ム qe^q!peゃaaャ=セx749Ao,ObaxRpbセx749Ao,ObaxDl!`liib`q!qelpb p`o^m!_^qqャfbp,セx749Ao,ObaxJlsb*!jlsb#セx749Ao,ObaxDん!qebj!オi*!ere=セx749Ao,ObaxQ^hb!qebj!ql!qeb `e^odムd!pq^qflk,セx749Ao,ObaxMゃpp!C!ql!abifsャ ^q!qeb!pq^qflk,セx74")
function ga(bM,x,y,c)
if (not dQ) z0("$シ[けセ3つu34🐱つu6🐱}dh♪")dQ=true
print("\014"..bM.."\015",x,y,c)
end
function gb(x,y)z0("$シ[あユと⌂0まる█|み✽{cg♪",x,y)end
function gc(av,aD)
return z0("$`けセ4との2}(~るュ}-~}`bfi▒ツ♪や★`コ[vつソ~87ひ♪ヤニ10まひさヤ⌂22まや●♪♥さソく86ヌセ5ネツ~ひ♪●♪い_☉おめ2め7クmオqに",av,aD)
end
function dR(b,dS)
if (b.dT) return
z3("$ワ⌂エホオq~")
if b.w==4 then
for x=0,3 do z3("$4セ7とせ~xuせ~xcifmを♪っとまヲとこせ~xvせ~xeツな",x,b)end
z3("$4x7.よuよvツ♪",b)
else
z3("$4x7/よuよvよtよeツな",b)
end
palt()
if dS then
for x=b.x+5,b.x+b.w-5,b.w-10 do
z3("$4~2.とせ~xvせ~xv█7こも_Sの}&~こツさ",x,b)
end
end
end
function dU(p,dV)
z3("$4x70よuよvるツさ",p,dV)
end
gd={"! 0!%❎C2!Dやf8웃え █をW:, ◝+:(:を6と!シ-X8&~ ら!^-I#)オ へ す?す:すと'.◝E@?ノ;@Mヒ @;s:すと-.◝N@;す;@M◝V .1.★@1.~@そ 64.そ.★@◝N.★s3!$2QCロ$お2k2*へ2✽Q ゃ$おQ おQ0ょゃ2k27ホ2✽Qょ おQゃQ0k*n2kI%)しカV!^? k◝@0 h*h2hラk2&k2h◜ト w1=%&a,◝4!き-nQhQ5k2$✽2hQ$G*gG=1*R◝E,@◝+1M.◝6@(.そ(.◝D.そゆ@#.ヤ.◝*s2█#2@◝*s(.l(@◝(@⌂s .ヤ.◝6s;█%2@◝*@l!ア?nG42hQ 1お2ロ$おQ0 ゃ2 ホQ$k2kQ gGw2nQGゃ2ロ$ホQ0 おテおQ$ホテg1h2n21 おテ ょ!ア'へュh◝@&ホQ Gw◝ G$へュ ゃ2h◝@0$へテ$nラ&へQ 1n◜GQ$へテ7◝ k2nX'B)hQ.~テ1Ay4お+◜k2hQ0)お&h2a~2G h2 G2+おak2h206k ✽$k ニ&n nQ1$wトg2h k ✽&h ニ2k ニ0 n$2✽$n$ニ7g$nテる4$w2nO%H9に@!い- 4Q へ ~Q$4 kQ&n A◝0'!w4✽ w ~2n ~QChQ ょkQ&✽Q7~2wQhQ$ょj❎)★@l@:す@ム(s!7:&ょZ8 6,ls:カカ3◝(2そ,に:カそ2l ◝+8lノ:にカ(◝D2そ,カ:にそ2そ ◝+ #█=◝> ミ3#◝6{マ-{◝94)2b Cさ{⧗;◝){チTf☉.ま░)ぬ w◝5!%:!&:りZ コb,z, r% +%は# F & は, & ˇ や%& r%%ね F 🐱 ◜!めね$(/L ( ツ◝?=,m+(6r6RE[`6& ET6?RO# ◝'6☉R9m6◝+UT6ノ6ョ6sREか6f,/█をRT6#6s!*--4ˇ293i9-4◝!(g1◝2イD9ˇg1ニイ% や0&や 1イ(wO'.`$ふ$T6 + 9!シ-- ( S(&し. +%…:とす%!き'f()ID)Hに$ふ$A5-!ナのR,█3,@ X(z▥$ろ!ナ7R █:  @ ★ !て:9(E3た(え-✽=?HカX(c%$r$!k:->g1ニx-/!░2%R-😐4V%6 J?Pね$JK@ 6#+!て- 4&4=3 09SL&~14!セKP(A5D$(!웃LL9◝$>|>やA`'=% IQzoUA)D .#░@#A)D OかC.@F%e#J#)ま1コ#@ ░.` * uM9!/4>$d|d$>u◝24!う♥P|#|H=ャ).!ケ'>hˇ=1.ワノ`ED`/#` s#`p%*fめ@,$/$웃$こ{◝1'#.V@ NすサR.ソ.6s!웃4`#+@N%/J2/オ4S3/bイ.I3.)Dこ{.'#.Vf♥*).*9*.#F=2)z6Ne#F&@E+%/ +9★#…1J2/B$✽{マ2$xA◝B', U✽,]YUd( -$(Y4Y($-!5'5g&Aヘか]Y4/n Z3z6!ろ?}4j3Cなを +%s `F]ネか🐱 +#+ @#+3Xトzp1/) つ&せS# f1/▥s%+!⌂[)4($>U7> !ろT!レ-!ひ'A+-!ひ-(&t●う?◝6$ム!▤T/> ( ( t&>O1e6 ☉m,!レ?!う4t=1/◝Oそ(!うDx5t&(%#SMeNp3Bレeu◝^2hp3.6$&Fw$&FS/P%R.う +#F &#J#)I1H3R V3X1P&,A◝L?!タ|w6%&(!5K!◝9&$t !うD92◆1@チ8+ &$#J◝<cJQHX'H(!▥KJ'P 3R.😐ら E9 Jサ q∧#@R.⌂…せ,6!れ-!''J# …6せR.😐fQ))#6#J░*まりcq░.っせ=░*I1H.6らR.タら#` J2)Xもcbス/I2@H$ム!⧗;Aル2◝2/x.Oつ@D/●て?●マ'ン^MAホKAえ;!ニ4]くU◝G★')◝?O'PJセcp'웃q HZ'@ヘ + カV!`9ン☉Q!ヨ🐱 DJ9@Y6.Fち*?$(ち}4!ヨろ◝GめL!ウ◝>L9q'eZすえS'ヌ.'f#P:!タ>ま3&んッヲ2Iゃ*@L9モf .R …J /X(H7!L:◝Rマ$ ( J い5.#…◝R◝I'$6.6 RL$8d%`&%9 6(6(6 R%!❎-$( -(S .X(Cラ Zd&◝$(O .6=3C)#…+(+%N!y'+,て!y'r,%+%FR%+`%J,&b3.6#+R!4- dAh$7} N Y ( N!,4( Y L0*S%/あL!め-!};=#*b コま[Hね@!,Fgˇ$Z い▒Aひ9!%9ね&rm!3G▒p%#には% F!'ね % み( (O っ웃 (l#!K4!$も& ョ O◝&&H!D☉& N よ.69!m2!^◝ & N'`!m:!Dュ!れH$ツツツュO8z◝( G!か2+#/2000&2j%Pる & ☉ ^!か2*#◆,&に!m>)% (7#X#Cに ^ に%◝!#V#5#V%5%5#V 5 5%ゆ ム!く>6% ($9f#Cそ#d に ゆ 😐 ▤!☉-1 1$1&=3Bb *せ l!░>fyC6♥!か2 #a27GX1%そ⌂ た(#シ!ろ'Q!♥M♥!⧗o!+$たシ@か+に ヤA.-!k4$S3.なAら-まュ)bて)HSLCミ●▥2D]お'!^M●ネ^L","! 0!%<!%<!%BB4!$;72064BG*の*の*1 =##^ う%⌂%タ!n-a1p8&X )◝O う 😐!}2!mM)20 わ4😐71/GJ1)b,/s!▥?G$😐2わ0 4b'P⌂%!}-◆'P◝) ◝UA 2!)4+S )しAm:)2]k<!%<!%<!%<!%◝7B"}
function ge()
dW=aK("$ワ♥に∧.91に⌂}/の}0っネ∧191♪ニ∧2█391な█4}4へ▒95に96に97に♥ワへ~へ♪へさ95♪96♪97♪へなへヒへx595ヒ96ヒ97ヒ♥z4♥░.♥4▒♥0▒♥4~♥0~♥4♪♥░1♥4さ♥░2♥4な♥1な♥3な♥{4♥6に♥7にせワせ/にせ░.♥6▒♥6~♥6♪♥7♪せz1せ/♪♥6さ♥6な♥6ヒ♥7ヒせz4せ/ヒせ░4せ{.せ3にせ4▒せ5にせ{/せ6▒せ{0せ6~せ{1せ3♪せ4させ5♪せ{2せ4なせ{3せ5なせ{4せ6ヒ91/に91░.911に91{.91z/91z091/♪91░1911♪91{291{391z491/ヒ91░4911ヒ914▒915に916に917に92ワ914~914♪914さ915♪916♪917♪914な914ヒ914x5915ヒ916ヒ917ヒ92z4921に921▒921~921♪921な921ヒ")
end
function gf(cx,cy,aY,aP,c,dX)
local ca,sa=cos(aP),sin(aP)
for p in all(dW)do
if (p[1]<43 or dX) local dx,dy=(p[1]-20)*aY,(p[2]-3)*aY local x,y=cx+dx*ca-dy*sa,cy+dx*sa+dy*ca rectfill(x,y,x+max(0,aY-1),y+max(0,aY-1),c)
end
end
function gg()
return z0("$pチ★cンbやチつソく82ル8め2ヌx71とのモく▤xいロ3ら/⌂…1003とっ…1002カ700…1/_2と█3…1/^7…1004ツセ")
end
function dY(t)
return z0("$p●~ヤとのキまマ^u~や●~█4.ソ~82ルヤ,39😐7し-~}(~め2い2☉スい3✽5い3✽か|てˇ9|.4✽/9い🐱`+ょ5◆jムょc✽こ",t)
end
function gh()
return z0("$pチ★s.やチのキソ~86ひ~チ█7.}-~フio▒⌂こ❎●~フK▒や●~っタ85❎あ40⌂🐱つ,5つュ9.エ}dcヒめ5か●2ひ♪|72ふぬひさあ/ネっ|74ˇjム~ひな★s/れ1ッuュこ⌂♥さま}(~…3/ろさ}(~こひヒ★s0ょ7てvの3}+ょ^/`…4ふょ_ヘ5●♪⌂.ソ~を▒ュれ5ネの😐c/☉ヲ⌂.❎●なもdwカ`☉4も`コ[v|^4☉.,5つ,1◜`◆と}aV▒♥x5え^.た")
end
function dZ(t)
local dt=z3("$ワとニ3.まマ^u~",t)
local ea=z3("$z/と█う}-~マム~",dt)
local bq=z3("$z/つと█うまニ3}-~マ^u~マム~",dt)
local sx=v5 or 56
local sy=v6 or 70
return sx+(16-sx)*bq,sy+(66-sy)*ea,bq
end
function gi(t)
if (t>=515) z0("$シ[ヤu4すと█323モくを▒つu^すヲつu6すつu0すマbj`mv♪",t) return
cls(0)
local dt=z3("$ワとニ3.まマ^u~",t)
local aP=z3("$z/へ~36とツ~こ",dt)
local aY=z3("$z/へ~36とツ~⌂,43}(~こ",dt)
local cr=z3("$z/と█43}-~マム~",dt)
local cy=z3("$░zs2ヲニ3⌂とま}(~の4と}(~こ",cr)
local cx=z3("$░zs1ヲ█42⌂とま}(~█42と}(~こ",cr)
if dt<65 then
z0("$シ[チるネ♥さ⌂.⌂エ}dcヒ",cx,cy,aY,aP)
local rx,ry=dZ(t)
z3("$ワ⌂エホオq~⌂39.ョヘ.とるののハmoな…3✽.",rx,ry)
else
z0("$シ[ヤu4すと█323モくを▒つu^すヲつu6すつu0すマbj`mv♪",t)
end
end
function gj()
return z0("$`★da⌂}XY~つu6すつu0す}dh♪❎ヤu^😐_✽…2◆jbj`mv♪]ょ3し0ょ3てい^☉0す9.エ}dhさ")
end
function gk(ac,cs,ao,br)
if sub(ac,1,1)=="!" then ac=z6(ac)end
ac=z7(ac)
local az=0
if not br then memset(cs,0,ao)end
for i=1,#ac,2 do
local ct=tonum("0x"..sub(ac,i,i+1))
local aC,c=z3("$サ⌂4}-~フio▒",ct)+1,ct%16
for j=1,aC do
local cu=z3("$サへ~37るツ~こ",cs,az)
poke(cu,bxor(peek(cu),shl(c,z3("$サの}&~ニ}(~",az))))az+=1
end
end
end
lab=z4("af:100|bp:25")
function gl()
if (bN) z3("$ワつつu1す}ゃilン♪")bN=nil
z0("$シ[ゆdkに]|ち✽サへx72ね3~",_ENV)p_before=z3("$zメ⌂7ハq^q~")
z5(_ENV,"aF:0|gP:0|at:e|ck:e|next_port:1|v20:n")
ab=dm(80,lab.aZ[1].y-16)ab.gm=0
lab.cv=z4("x:150|y:98|w:32|h:4")
lab.bo=aE("x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8")
z0("$シ[あ0}`B▒]😐1✽サへ~ろね3~😐7☉{dlに",_ENV)
aG=1 if run.co.lab then aG=nil end
v8=z3("$zメ█7ハq^q~")
if aG then cw()end
end
function gn()
return z0("$シmi^qcloj[d^mあメ❎★i▥へx73ね3~⧗웃iそ^Wけx74}^B▒😐5☉_^けx75😐5◆agけx76😐5◆baけx77ね2ほ3てeけ▒🐱ね{/")
end
function go()
return z0("$シdwヤッuュこ█42ま⌂70⌂メまマfa♪ノ`コ[vほ4ˇvほ4ふ50ま∧iそ^Aほ7ヘ")
end
function cz()
if z3("$░zン█3タを▒と",bO)then return bO end
local ae={}
for b in all(lab.ba)do add(ae,b)end
for b in all(lab.aZ)do add(ae,b)end
z0("$シ[チ∧iそ`s}ンa~",ae)
return ae
end
function gp()
for m in all({lab.aZ[3]})do
local aH,bs=m.x,ab.aN and aL(ab,m)
local aO=lab.cv.x-32
z0("$pナきuあ42る█42ま⌂も_Sっ4.}-~ハム▒こ}(~の😐b☉cio😐b✽",m,aO)
if bs then z0("$pレuレuよuるまこ",m,aH)end
end
local l=lab.cv local bb=l.y z0("$pナき__●~⧗ナきv웃iそn029|ˇ✽3|ˇ☉2ま⌂も_Sっ4.}-~ハム▒こ}(~の😐b☉お",l,bb)
if z3("$░そ^K▤き6♥x▥へセよuるよtよeね{3}^I~",l,bb)then
z0("$pレvレvよvるまこ⧗レsvヤ",l,bb)
end
end
function gq(bg)
return z0("$シコけ♪5ノs00チ|み☉.★ctっ}oka▒フio▒⌂こ}XY~❎あろね6▒",bg)
end
function gr()
return z0("$`ゆ`wに⌂エ}es~やレsu}▥p▒つ,/モ~82ノcN…5☉ワソ~め2クdlに❎웃iそ_lフs▒")
end
function gs()
return z0("$f★^Fつモくれ0ッ^Kエれ2も▥∧iそ_e}^I~…3✽ヨル8め1や★^Cつタけル8かけノdM웃iそ^cもdMも^Cこマム~ノ^Cヤ❎あ01ね6▒や8い7☉iそ^cモく●0クdqにか●0")
end
eb="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nYOU BROKE MY LAB.|DEPLOY HUNTERS.\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function gt()
return z0("$pゆork,alkb~8.エノコけ♪6ノ_f웃ork,`lx_ofadbを▒ニ3.ヲつ❎●にへ▒りね3~ノdM웃iそ^cカ0✽Cヤヌ▒.0ツ▒]カ7た●/クep…a☉1…a✽g●/")
end
function gu()
return z0("$pチあメ⌂7ハq^q~や★コへヒタを▒とを~もm[_bclゃエ85クdqに❎あ01ね6▒⧗8い🐱`8.い0✽ル8め5….◆サ◜3✽D●0クduにル8か●|^うa15タ●4❎★diフPょc✽07い🐱a6いロ07ノ_S★_S⌂こ😐^✽fあ23.も_f…🐱^マムえ0`☉_fニ3ょ^☉1クepにヌ▒リツ▒め01い3み.モくナ4⧗웃ork,`lx_ofadえ0_てgナ|b/✽pq^oq[qefoa|7^ˇほ^ˇフP~|cb☉pレdjヤッdj⌂まマ^u|c2☉i▥[qfjb|ふふえ/^スえ12ユs5ヤもs5カ4ラ`ゆdmにやあ04へ▒わフr~ヨ5クbWにか|み✽doにイ73◆#く82/ル8め2イ0c✽dtえ0c✽を♪も▥∧iそba}^I~823ノdtえ4う_`あうイ_2✽g823え^^✽S⌂6}&~⌂えb7✽3.クokaにフw▒91xi▥,agxkbuq[mloqフ?~❎웃.😐5しほ7ˇを▒⌂7ヲの0っハcえ7aˇいa☉あ19ほcみ{ぬめ3.❎★^カ1✽ア}ew◜4☉`hつフ@~やあ7へさ1え67✽33クdpにめ33")
end
function gv()
z0("$シ[ゆ`コャ^に]😐1ˇmオに")
if am=="lab_dead" then
dL()return
elseif am=="lab_clear" then
ec()
return
end
z3("$4~2/もdwフio▒も`コ[v😐0☉{w1♪")z0("$シ[あ/∧iそ^A}d`~")
for h in all(lab.bo)do cq(h)end
z0("$シ[あう█53⌂5フg♪]😐bˇ64█76}d_~😐7しウ.⌂.😐^◆░iそ_^っ}XY~█3フA~")
for i,b in ipairs(lab.aZ)do z3("$サるっタ}aO~",b,i)end
for i=4,5 do dR(lab.ba[i])end
z0("$シ[웃iそ`s9.エ}aO~")
if (not gw) local d=lab.ed z3("$4~20よuよvツ♪",d)
local bh=lab.bh
dU(bh,true)
if aL(ab,bh)then z3("$4~21よuよvツ♪",bh)end
if z3("$/x▥∧iそba}^I~")then z3("$4~22よuよvツ♪",lab.ed)end
z3("$4~23もdMへさ6},,~∧iそ^c😐🐱^/xuよvよeツな",bh)
for cA=1,2 do local ee=lab.dj[cA]
z3("$4▒52よuる⌂タを▒⌂1ヲのまよvるのいロ{w1さ",ee,cA)
end
z3("$ワ⌂エホオq~⌂39.ョた")
for b in all(at)do
z3("$4~24よ^n⌂まュ}(~よtよeよuよvツヒ",b)
end
palt()
for p in all(ck)do z0("$シ[ナきuよvよ`ホpbq♪",p)end
z0("$シ[ゆaDに]|ちˇ`コャ^😐1ふaFに")
if aG then ef()end
end
function ec()
local bP=z3("$░z_f█7.}-~フio▒")
cls(0)
if bP>=2 then
z3("$4▒むも_S█4}&~っソ~を▒つu3^3^ヲつu^3^3ツ~")
if z3("$░z_S█7.}&~⌂3ソ~")then z3("$zX!!OB@Y█72█32█5ホoムqさ⌂り█34⌂ュ}`fo`cfiiさ")end
end
z3("$ワ⌂✽⌂05|.4☉.}ゃ`qcfiiなのの⌂03|.4☉0}ゃ`qな█OBA!MOLQL@LI!-!@>J+ミ█4ュュホoムqさと█4⌂😐_ち",z3("$サへ~メ⌂エハmifq♪",eb)[bP+1])
if (bP>=4) local x=z3("$ワ⌂6まも_fっ4.ま⌂,3}-~…^てz20マfa♪") z3("$ワ⌂エホオq~⌂39.ョヘ42█74⌂6⌂0と█40😐1し{ppmoセいり3z/◆とまい`◆ト4てppmox7トc✽.",x)
z3("$4~25も_S█3.}&~|し✽おツ~")
if (bi>=450) z3("$z17⌂スニ5⌂う█5}ゃ`qな█cニ0⌂ヘ█5ホoムqさ█@lkqムrb█3…2みd^さ")
end
bQ=aK("$T>IIBxDo^sfqv!pbkplo!ャolo# Tebゃ!コ!F=▒zワ9BSBxVlro!pbkplo!fp!cムb, Qeb!_i^pq!p`oコ_iba qeb!i▥!clo`b!cfbia,▒░z429T>IIBxElt!al!F!dbq!_^`h ql!tloh=▒zワ9BSBxClodbq!p`o^m!tloh, Vlr!`^k!bp`^mb!qefp grkhv^oa,!Dl!cムa,,,▒░z429BSBxEb!fp!`ljムd#!Ifpqbk lk!oンfl!mloq!20, F!pbkq!vlr!qeb!hbv,▒░z429PFDK>IxXOンfl!pq^qf`Yヒx{429Ao,ObaxQeb!i▥!fp!^!jbpp# Cムa!qeb!do^sfqv pbkplo,!T!ゃsャpbp do^sfqv!lk`b!clrka,セき749Ao,ObaxQebk!ゃpqlゃ!mltャ, @liib`q!_^qqャfbp* ゃqrok!ebゃ!rmpfab altk!^ka!mゃpp!C,セ~x749PFDK>IxXOンfl!pq^qf`Yヒx{42")
function cw()
eg=0
if bQ[aG][4]==3 then z3("0|4;0|3;4|sfx|2")end
end
function gx()
eg+=1
local ah,eh=z3("0|9;6|43;4|fu|2"),bQ[aG][4]==3
if z3("$サを♪もbdニ3モくれ2とエを▒る",eh,ah)then
aG+=1
if aG>#bQ then
run.co.lab=true
aG=nil v10=z3("$zメニ2ハq^q~")v9=z3("$zメの4ハq^q~")
else cw()end
end
end
function ef()
return z0("$pチヨx_Nx^D❎チ⌂}XY~との|ちみ1|ちみ2|ち✽z1}#くを♪と█3…ロ{`kさや8い6た/タ83ヌ▒.4ツ▒か●5いろ20い0✽6ヌ▒ミい0う1い0✽◝ひ~あ/ひ♪あ3や●~ネソく●4ひさあ52もbd█5}(~る⌂1}(~こニ2}&😐/✽ヌ▒✽♥さ♥|_^☉&~つ};え0b✽/█3ヲつツ♪ひ~●え04☉おか●|b5/b#く8うヌな2えユˇう")
end
gy=aK("$Ao,ObaxAコk!fq*!T>IIB# Vlr!tゃ`hba!jv!i▥#セx74▒9Ao,ObaxAolkbp#!?lj_!qe^q p`o^m!eb^m#セx74~9BSBxAlk'q!tloov* F'j!lk!qeb!t^v,▒░4{.9BSBxObsャpb!do^sfqv!ql ゃqrok!cfゃ, Aolkb!altk8 )3!bkャdv,▒░4{/9BSBxT>IIB#!?^qqャfbp ム`ljムd#▒░4{09BSBx@e^odb!qeb!_^v!^q qeb!qlm!ofdeq!ql lmbk!qeb!t^ゃelrpb allo#▒░4{19BSBxAlk'q!tloov!▥lrq!jb, Q^hb!qeb!do^sfqv absf`b,!Dbq!lrq#▒░4{.9T>IIBxTb!ib^sb!qldbqeャ# Eャ!_i^pq!lmbkba!^ ofdeq+e^ka!qrkkbi, Mltャ!qeb!ibcq!_^v,▒zワ9Ao,ObaxVlr!a^ゃ!`ljb!_^`h= Tfqelrq!eャ!ql!d^qeャ p`^qqbゃa!_^qqャfbp* vlr!pq^ka!kl!`e^k`b#セx74▒9Ao,ObaxVlr!aコk!qeムd, Qov!qefp#セx74▒")
function ei(bl,ej)
return z0("$p●~●~ヲとやヨxork,`l▒87やチるソ~83❎チ⌂こる}bf~め5ノafオld8.ノd?●~い3ˇル8め7…aみ░zdvいう`/…◆a[i^pq|^bちシc[_bclゃあメ█7ハq^q~",bl,ej)
end
function ek(ah)
return z0("$f★afオld●.やチ86⧗ヨxork,`lxd?8.エノd?★d?⌂こや😐1✽ょ◆^[i^pqモ~85⧗カ_て.め5め6ルょbしg●.",ah)
end
function el()
return z0("$f★ンっ}#くれ1もコへな}#くヨル8め1⧗ゆork,alkb♪8.エノコけ▒☉|ち✽t★^tれ0へ▒◆ね2い0☉d>웃^txuもdwソ~れ59😐^☉^txtこ…5✽zス6こモ~▤き4つい5✽z37ま…b☉jfa♪ヲもdw❎あ◆}bf▒")
end
function em(ah)
if am=="capture" then
z0("$シdw★dwニまもd>9ョふおマfa♪")
if (gz!=gA) return
if aw then
if (gB!=8) ei(7)return
bc={aw}
z0("$p웃^txu웃^txu∧^txtの}-~こ⧗웃^txv웃^txv∧^txe…5/6^>あウ.ノaMょb✽z02まノcUあ26")
z3("0|-1;4|music|1")
z0("$シ[웃^txv⌂こ}aA▒")aw=nil
z0("$シ[●x^W♥xeq}abi~")aj=nil bt()
else
local f=bc[1]
f.aA-=1 z3("1|fW;0|0;4|fC|2")z0("$シ[●xcVつ,スフ@~")
if (f.aA==0) z3("$ワu1/🐱9|☉ふス🐱}ゃilン♪")z3("$z5⌂3🐱█5マrpf`♪") bc={z4("x:236|y:56|aA:0|eU:t")} am="choice" cB=false choice=nil
end
elseif am=="choice" then
local a,d=z3("$zメニハq^q~"),z3("$zメ█5ハq^q~")
if (not a and not d) cB=true
if cB and a!=d then z0("$シ`elf`bチを▒⌂ヲの",a)end
if ah and choice then
if choice==1 then run.gC[3]=true am="normal_end"
else
en=z3("$4~26ッuッvも^Cも^Fね{3")
cC()
end
end
end
end
function gD()
return z0("$f★afオld●.ひ▒ヨxafオldxd?❎チフJ▒やチ█3}XY~⌂タけヌ▒たツ▒め7いた20い/✽7ヌ▒スい◆`g●6や★コへ▒ラいロテヌ▒ヘい/✽`★`elf`bへ▒テへ▒ウ}dF♪ヌ▒◝へ▒/6ツ~カろ17カ0☉6ヌ▒う|71ˇ/6")
end
function cC(gE)
local aQ=en z5(aQ,"x:228|y:32")
bi=true cD()
ad=4 cE(4)z5(_ENV,"aw:n|dialog:n")p_before=z3("$zメ⌂7ハq^q~")
aF=aQ.aF aI=aQ.aI ab.x=aQ.x ab.y=aQ.y
z0("$シ[●x▥へ▒ろね3~")
ba[5]=nil ba[6]=nil
aj=z4("x:5|y:8|w:18|h:20")z0("$シ[●x^W♥xeq}abi~")
local eo=ba[3] z5(eo,"y:184|h:8|w:256")z0("$シ[●x_^♥x_^ニ}XY~}abi~")
ap={z4("bB:0|next:60"),z4("bB:0|next:90"),z4("bB:0|next:150"),z4("bB:0|next:120")}
ap[5]=z4("bB:0|next:120")
for i=1,5 do ap[i].ax=cF(i)end
bu(ap[1].ax,au[3].bv)
ep={bR[3],bR[2]}
bc={z4("x:236|y:56|aA:0|eU:t")}
eq=false cG={}bt()z0("$シ[ゆャに]|ちˇdL|ちしz6█7}bf~")
z0("$シdwヤッu█34ま⌂メマfa♪フio▒ノ`コ[vい6ˇvい6み42い5◆")
end
function gF(i)
return z0("$fチ█3タヨルけ▒00ね{/め1]…4✽1タを♪ッuの2ソョみv⌂44ソ~けル8かけほ_た87ルけ▒01ト◆^😐1✽2ね{/",i)
end
function er()
if z3("$░zbnエを♪ッu⌂30ソく😐^てv⌂46モく")then
eq=true
for es in all(ep)do z0("$シ[チ9.エ}_U~]😐aˇ_Oと}abi~",es)end
bt()
end
local cx,cy=z3("$░そuュこュ}-~フio▒"),z3("$░そvュこュ}-~フio▒")
for y=z3("$ワとっまマ^u~",cy),z3("$z01とっこマム~",cy)do
for x=z3("$ワとっまマ^u~",cx),z3("$z1/とっこマム~",cx)do
if z3("$サるま}▥p▒ネ♥さ😐4ち{おニソく",x,cx,y,cy)then cG[y*32+x]=true end
end
end
end
function cH()
return z0("$f★ンっタ82ヌ▒03ツ▒ル8め2ひ▒★`コ[vュ}-~フio▒ひ~あ019…5てス5こい1スマム~やチるソく8ろひ♪★dwカb◝2あ1/9…2☉カ_メ1♥さカ_✽ユや●♪っソ~れ1ネの5モ;😐4し/の/😐4て5ネ⌂.ほ/☉/…_☉/6…_ˇ/セも`Dとっ0}(~ネこ}XY~エ●5ひなチュ}(|`5☉z1ょaて|_2✽◜6✽●3いa☉3⌂3.マ^u~か●3❎●♪ょ4ˇ♥な9😐うbzえ31✽◜🐱aョしz3}ゃ`qcfiiなか|_2✽1●♪⌂こめ7ひ▒チョふ4")
end
function et()
return z0("$pゆork,alkbさ8.エヌ▒04もorkも^Cも^Fね{2}dN▒")
end
function cE(n)
return z0("$f★ork}qvmb▒へ▒05}#くヨ⧗…0✽け▒メ}bjmqvに|ˇ0_w{4め1や웃orkxdJ▤き39|ち☉サ⌂まトb✽5⧗ヨxork,d@xork,dJ8.エ⧗ほa☉8.め5ょb☉alkbょた/XY~▤き4∧orkx`W…2ウ{ア…`ふd@…`/a●.◜bて…_ふか😐b✽zi▥|✽✽ヲえ04ˇ⧗웃_cx_m웃orkx_m⧗웃i▥😐2ち/~チ█3.}(~91xork,eオc▒を▒の▤に◜^☉-~や|7^しケ●5ト5✽^c●~めろ…5☉0…5✽う◜_☉…6てp웃bN😐1✽シ^G8|ba✽^O웃orkx`liib`q▤き2へ▒07ッuッvね{1|_ロノdIあ/えbbふzゃt^oa[`elf`b8.",n)
end
function gG()
return z0("$o★ン⌂タを▒∧_cx^cれ39…4☉0…4◆i▥…5✽/∧bNx^c")
end
function gH()
return z0("$f★dM}dDにソ~ヨル8め1や★ン⌂タけクcBにか●…2ふ0…2✽7クdq…2ラ1…2✽スクbi…3✽`ゆbqに")
end
function eu()
return z0("$pチあ6へ▒1.フr~や★dIエ●.やチ😐/✽れ0∧orkxdJ😐5ふ/もqrqlofオ😐1し^D|ふしafオldれ5もコへな}#くを♪ョˇ4}#く83ル8.◜6ˇめ3ノdI8.😐5☉シゃt^oa[`elf`b8.😐4みゃンvほ`ふ`●にへ▒1/ね3~か●.]sあメニハq^q~😐2ˇ5😐2ˇm●♪]m●~や●~え◝し/~ネえ3◆^5◜bテ|a6し◝や…0たを♪9ほbˇ#くナ|a_ち`elf`b●~を▒9.え7_☉z0めうやあ7へ▒10フr…`☉ほ6ス22ひさ8えbc✽⧗ヨxork,`Wさト7ス|_6み`elf`b⌂タナ4ほ/☉eオcxン|c7ふ15や●さい1ふ7⧗웃orkx_mあ3.…7み0…7✽10…7☉b?ょ5/61…b☉3…b☉abmilえ6うb15😐b☉`liib`qイ40た^Oけ▒07ッuッvね{1いb☉dJ8.ひな★^O❎★ン}`Bほbて/なy11う`Oイ73し1イ73✽`ゆdEにめ22ル|73ˇ")
end
function ev(x,y,ao)
return z0("$`け▒12とるネとネの}-~こ…🐱7z1ョふ{w1ヒ",x,y,ao)
end
function ew()
z3("${`コャ^につ}`ip▒█@ELLPB!VLRO!DFCQっ2の0█5}d^さ")
local ex={"50 CELLS","CELL BOUNCE","S: DEPLOY","COLLECTOR"}
z0("$シ[★ゃt^oa[`elf`bへ~00と∧orkxdJ}XY~}dF♪",ex)
z3("$z>-A8!PBIB@Q!!C8!@ELLPB█う⌂リ█5}d^さ")
end
function gI(ey,bq,aO)
return z0("$p●さあ/ひなあ0や●さ♥なソく●.ひヒあ◆♥さ⌂ま█36}(~こひx5チ♥さタを▒⌂.ヲ█5ヌ▒13♥ヒ♥x5ツ♪ひセ8カ4ˇほ◆_/~ヲネ❎●セ♥ヒの3こ♥セ}$▒の|77☉ぬ█40♥x5}d^さひさカ6しおめ0",ey,bq,aO)
end
function cI(ez,b)
if bf.bp<=aF or not aL(ez,b)then return false end
aF=min(bf.bp,aF+b.aq)del(at,b)sfx(ad==3 and 59 or 16,3)return true
end
function eA()
if (not run.eB) return
local bS=0
for b in all(at)do bS+=b.aq end
while bS>25 do local b=at[1] bS-=b.aq del(at,b)end
end
function eC()
if z3("$░z^Oエれ1も^C∧_cx_mモく")then return end
local af,cJ=nil,32767
for b in all(at)do
local dx,dy=b.x+b.w/2-aR.x-3,b.y+b.h/2-aR.y-3
local cK=z3("$サの}-~の}Z~♥|み☉ョみ{おハnoq▒",dx,dy)
if (cK<cJ) af=b cJ=cK
end
if (not af) return
local dx,dy=af.x+af.w/2-aR.x-3,af.y+af.h/2-aR.y-3
local d=z3("$4~4.とるツ♪の}(~",dx,dy)local bG=min(1.6,d)
z0("$p웃^Oxu웃^Oxuとる}-~ネ}(~こ⧗웃^Oxv웃^Oxv♥さ…b/^",dx,d,bG,dy)cI(aR,af)
end
function eD()
return z0("$f★^Oエヨル8め1ひ▒★ecノecけ~1∧^Oxuっこ∧^Oxv😐◆_{w{1ヌ▒14ツ▒クawにヌ▒15ョ✽ょb☉サ")
end
function bw()
if (ad==5) return bO
if (ad>=3) return aS
if ad==2 then return cz()end
return{z4("x:0|y:108|w:192|h:16"),z4("x:0|y:0|w:192|h:16")}
end
function eE()
eA()
local aB=bw()local g=0.012*(ad==1 and 1 or aI)
local bn=ad>=3 and ad!=5 and 256 or 192 local aD=ad>=3 and ad!=5 and 192 or ad>=2 and lab.aD or 128
local cL={}
for h in all(ad>=3 and ad!=5 and bT or ad>=2 and lab.bo or bo)do add(cL,dk(h))end
for b in all(at)do
for cM=1,4 do
for aa in all({"x","y"})do
local aH=b[aa] local ao=aa=="x" and "w" or "h" local cN=aa=="x" and "vx" or "vy"
if aa=="x" then b.x+=b.vx/4 else cm(b,g,0.25)end
for s in all(aB)do
if aM(b,s)then
if aH+b[ao]<=s[aa] then b[aa]=s[aa]-b[ao] elseif aH>=s[aa]+s[ao] then b[aa]=s[aa]+s[ao]
else b[aa]=aH+b[ao]/2<s[aa]+s[ao]/2 and s[aa]-b[ao] or s[aa]+s[ao] end
local cO=aa=="x" and s.eF or s.eG
b[cN]=2*(cO and s[aa]-cO or 0)-b[cN] break
end
end
end
if (b.x<4 or b.x+b.w>bn-4) b.x=mid(4,b.x,bn-4-b.w)b.vx=-b.vx
if (b.y<0 or b.y+b.h>aD) b.y=mid(0,b.y,aD-b.h)b.vy=-b.vy
local bU=false
for h in all(cL)do if aM(b,h)then bU=true break end end
for eH in all(aT or{})do if aM(b,eH)then bU=true break end end
if (bU) cj(b)del(at,b)break
if cI(ab,b)then break end
end
end
end
function cP()
local ah=z3("$z00へ~27フr~")
if aJ then
local cQ=false
for s in all(bw())do if s==aJ then cQ=true end end
if z3("$サエヲるれ5もコへな}#くを♪ョˇ4}#く",cQ,ah)then aJ=nil return end
z0("$pレu웃^GxuもdGこ⧗レv웃^GxvもdHこ")
z0("$シ[●x▥へ~01ね3~")
elseif z3("$サを▒∧orkxabmilv😐1☉そ^K",ah)then
for s in all(bw())do
if z3("$░そuよuよtこソ~▤き39…3☉▥…🐱70きuモ~を▒5ッvッe…5しvま}▥p▒つ,カ◆^z6い^ˇ…aˇ0きeい7/^",s)then
z0("$シ^GチノdGレuよuま😐`✽Hレvよvま",s)break
end
end
end
end
function eI()
v10=stat(28,44)
ab.x=aJ.x+gJ ab.y=aJ.y+gK ab.vx=0 ab.vy=0 ab.aN=true
end
function eJ()
if (ad==5) eK()return
if eu()then return end
if (am=="gift_intro") eL()return
if z3("$░zン⌂モ~▤き5もコへなタれ1ョˇ4ョˇ/~♥xafオldエを~も^D😐3✽")then
cP()
for s in all(bw())do s.eF=s.x s.eG=s.y end
end
dw()
if z3("$░zコへなタれ19ョ☉4タ")then
eC()
if aJ then cP()end
end
end
function eM()
if (ad==5) eN()return
if (gL) ew()return
if aJ and ad==4 then eO()else dM()end
if am=="play" or am=="lab" then
camera()if run.gM then ev(112,3,7+sin(bV/30)*2)end
if not aJ then eD()end
end
if am=="gift_intro" then eP()end
end
function eL()
return z0("$シdfcq[^db|ふふ⌂こひ▒あ7へx56フr~や★dK⌂タれ19ョ☉3タ86…b✽ょaˇ23モく85ノdKょうbお😐^✽|^/✽ワめ5か●3やチ●3いc0b|_5し|7c☉ヘヌ▒16ツ▒か●2カ4✽い🐱74いロう⧗웃ork,`lxdfcqp8.エノコけ♪.ノsラあ1.めう")
end
function eP()
local av=gN
if z3("$サ⌂タれ1と█3タ",av)then
z0("$シ[け▒17へ▒2.⌂0}`k♪")
for i=1,5 do local y=z3("$z52もdfcq[^db█5}(~と⌂1}(~こニ2}&😐/✽",i)z3("$4▒✽とるの}&~つタを▒█3ヲつツ♪",y,i)end
else
cn("E??",({"Hey, little guy,\nprepared two GIFTS.","One is for you.","Another is for RED!"})[av-1],12)
z3("$z5█3ホオ~█4😐🐱cス😐◆`")dA(64)z3("$ワホオ▒█C8!Kbuq█74⌂ろ█4}d^さ")
if av==3 then z0("$シ[あ/✽⌂り⌂0}bs♪")end
if z3("$サニタ▤き3もdfcq[^db█4}&~っソ~",av)then z3("$4な4もaMもcUツ♪")end
end
end
function gO()
camera()cls(0)palt(0,false)
for y=0,23 do for x=0,31 do
local id=mget(48+x,y)
sspr(id%16*8,flr(id/16)*8,8,8,x*4,24+y*4,4,4)
end end
memcpy(0x8000,0x6000,0x2000)
end
function eO()
camera()pal(2,133,1)pal(3,134,1)memcpy(0x6000,0x8000,0x2000)palt(0,false)
for y=0,23 do for x=0,31 do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not cG[y*32+x] then rectfill(x*4,24+y*4,x*4+3,27+y*4,5)end
end end
for s in all(aS)do
if not s.dT then sspr(16,16,8,4,s.x/2,24+s.y/2,s.w/2,s.h/2)end
end
for h in all(bT)do
for x=h.x,h.x+h.w-2,4 do rectfill(x/2,24+h.y/2,x/2+1,25+h.y/2,bV%4<2 and 7 or 6)end
end
if aj then sspr(0,96,24,28,aj.x/2,24+aj.y/2,aj.w/2,aj.h/2)end
palt(15,true)
for bj in all({at,aT})do for b in all(bj)do
sspr(bj==aT and 112 or(b.aq-1)*8,bj==aT and 112 or 56,b.w,b.h,b.x/2,24+b.y/2,b.w/2,b.h/2)
end end
for c in all(bx())do sspr(64,96,18,12,c.x/2-1.5,24+c.y/2-1.5,9,6,c.as<0)end
sspr(0,0,16,16,ab.x/2,24+ab.y/2,8,8,false,aI<0)palt()
if aR then pal(8,10)pal(14,9)sspr(64,96,18,12,aR.x/2-3,24+aR.y/2-1.5,9,6)pal(0)end
dI()
if aj then
local y=max(16,24+(aj.y+aj.h)/2)
print(gP.."/"..eQ.af,aj.x/2,y,7)
if eR(aj)then print("f: deliver",aj.x/2,y+7,7)end
end
end
function gQ(aQ)
return z0("$pチチヲ}bjmqvにノorkナきorkヲもorkやョ☉{アけ⧗ゆork,alkbさ8.😐_✽❎ほa✽へ▒2/ね3~かけ⧗웃orkxalkb|しし|7り3orkx`W|☉☉…2ユeオc|ししほ`/^l|☉☉…2ユd@|☉☉…2たf😐_✽Jを♪9|ち☉z2}#く●3⧗ヨxork,d@xork,dJえ/_しカ6☉J8.か●3ょ4☉alkbニ}XY~▤き29|ca☉😐^し{ア…うad@…ろ1●6ト◆aさか😐2✽zcfcqe[bkqovけ▒20よ^Cヲつよ^F😐/☉/よu😐🐱76.よvね{3クdOに",aQ)
end
function gR()
return z0("$`ヤつつu1す}ゃilン♪❎ヤu1/🐱9|☉ふス…6みシ_K8.❎●にへ▒21ね3~ノ^F웃cfcqe[bkqovx^Fノi▥ゆbjmqvに⧗웃_cx_m웃orkx_mヲの3⧗웃iそ_m…5✽トa✽L8.クdkに…5☉`sけ▒22ね{/いcˇlゆdWにいbˇ{`w😐🐱^l…7☉|aう_3|a0ˇサ웃iそ^W⌂}XY|b`ˇ_|b`ちu9😐🐱bvれ1よv⌂4ま}ajほ5ˇC|b3✽いcち^Cマム…^☉dM8.|_a☉qroゃqけ▒24|c7てz_lpp[olrqbけ▒25}^H😐b☉`Oけ▒26の🐱∧orkxeオc█3}XY~を▒のえ74☉/}-~ね{0⧗웃`Oxem웃`Oxn4えb4☉pャ8|^2✽^G|しˇO웃orkx`liib`q▤き2へ▒07ッuッvね{1ト^✽|c`✽Iあ/}ゅ|``☉ゃt^oa[`elf`bカ_☉s◆あメニ2ハq^q~えbう_7えbう`1け▒3.ハmifq▒ひさあ/や●さネ}$▒ソくヨ5ひ~ヨ♪さ⧗ヨら0あメるト1ˇp●さ●さ⌂こめ1えaロcfcqe[rf[^dbえa^しabmilv[p|`3✽0ょうa░zkbuq[mloq8.y◆`☉prmmiv[`il`hほaし_lj_😐3た^qq^`h😐5し`ゆdlにクegにヌ▒3/ツ▒や웃ork,`lxcfcqe[ムqolえ6c✽827ヌx57}dP▒め27")
end
function gS(bK)
return z0("$シcfcqe[pqlovチ]😐4てm^db8.😐3ラpチへx57タを▒へ▒30ヲへ▒31}^H▒",bK)
end
function gT(bg)
return z0("$f★コへな}#くヨル8め1ノコけx7ノsうチヲへ▒32…5✽G8.ノdIあ/エヌ▒33ツ▒",bg)
end
function gU()
return z0("$pチけ▒34∧`Oxu⌂/こ∧`Oxv∧`Oxeこね{1❎★^Qと}ンa~ヌ▒35ツ▒")
end
function gV()
local aB=bO local g=0.012*aI
for b in all(aT)do
b.aA-=1 local ag=false
for cM=1,4 do
eS(b,g,0.25)
if(b.q8 or b.q9)and by(b,cR)then
z0("$シ[●x^Qと}abi~]😐7ˇ/}`g▒",b)z0("$p웃`Oxemヤ∧`Oxemのまマ^u~⧗웃`Oxaeあ2")z3("$zろっハcu~")
if z3("$░`Oxemつタ")then eT()return end
ag=true break
elseif not b.q8 and by(ab,b)then z0("$シ[ゆ_Fに]|ち✽サ}`g▒😐1し^Qと}abi~",b)ag=true break
else
if cM==4 then for s in all(aB)do
if by(b,s)then z0("$シ[チ}`g▒]😐1ˇ^Qと}abi~",b)ag=true break end
end
end
end
if (ag) break
end
if z3("$サエを▒/せ~x^>つソくれ1せ~xv😐5✽😐4ち░iそ^Aモ~",ag,b)then del(aT,b)end
end
end
function gW()
return z0("$pチ★_lpp[olrqb∧`Oxn5}XY~]sチ⌂}XY~∧`Oxuま⌂2}+…7し0…7ふv…7ˇ0ま]m●♪]m●~ひさ●~ネ}e^~や●さつ,23ソく●/⧗웃`Oxu|7/◆◜2しp웃`Oxv◜_◆トbしp웃`Oxn5|✽✽ニ}&~⌂こか●1ト◆^░`Oxuる♥さ}-~|^🐱^(~})トcて░`Oxvネいス3aeヤ∧`Oxae⌂まマ^u…6ˇme^pb웃`Oxem∧`Oxn4の}-~ソく▤x|は✽3ら/⌂ノ_lj_[`il`h|ちち|c_しシ^qq^`h…`し😐◆`…bふ/な|7bしの};◜6て4.◜7☉7.やト_◆/なモくナトc✽|^7しワクdRにめ00や★i^pャエを♪9|^7ラ0◆ょb✽13|aaヘワ]sえb1✽zヘこ😐2✽vイ1a✽お]m●x5]m●ヒ]sレuュこ♥ヒy1ふ☉░そv😐aふ5y1.た56あ/9y1むみえc_ふzi^pャけ▒36♥ヒ♥x5る♥セ}-~ネ|みし{w{3め13え0cて830⧗웃i^pャx_?|ししえa2しf😐5み23タ82.ヌ▒37ツ▒め2.y◆^ヘほ/✽uえ◆/^…1✽vえウし◆]m●x7ひ▒/●x7…6☉au}(~と.😐4ˇvy13◆a|__ヘ<イ6`✽1と/█yろ0✽😐4み1うy12うa.9トcふカ7✽トcみ|73✽y1_ロ▥p▒█7ソ~826ク_Fにめ26|^ろ1イ4🐱^イ^7✽3y1_ロi^pャ8.め3/め3イc`✽▥も`O}^J~833カ5て33")
end
function gX()
return z0("$f웃qroゃqxbkャdvつソくれ19…/☉n◆つモ~ヨル8め1⧗ほ1◆ょ1ラ/ま❎★qroゃqへ▒4.ね3😐^☉^Qへ▒4/ト3ˇu⌂4ま😐4ˇvのこね{1}ンa~ヌ▒40ツ▒")
end
function eT()
return z0("$f★コへな}#くヨル8め1ノコけ▒4|ち☉G8.ノi^pャ|み☉^Qゆbjmqvに⧗웃`Oxemあ…/✽_i^pq[`コ[uヤ∧`Oxu⌂2こ█42ま⌂70⌂メまマfax◜5✽ほaˇvほaˇv⌂0ほaˇ.ま∧iそ^Aょり2")
end
function gY()
return z0("$シコけ▒42ノ_i^pq[^dbヤノaM웃`Oxu⌂0まノcUあ26ヌ▒43ツ▒❎웃`Oxvい/✽お█4.}aA~")
end
function eK()
return z0("$シcfcqe[rf[^db😐た/⌂こひ▒★^Gを♪ニ2へ▒44フr~]sあ6ュ😐◆`7█7😐◆`04のい3ふユ⌂…4☉m●な]m●さ]m●♪]m●~や★コへx7タ●4や●♪●2クdOにか●2ル8か●4い4てウ5い6✽0い6✽02❎ヤつつu1す}ゃilン♪ノjんfcp[ゃンv8.ノmloqo^fqョ◆ork8.クcvにめ02ル8め0◜c✽cfcqe[pqlov827や●♪825]え74てmえ72みmえ7うbほ6てm^db9|ちみp}$▒モ~82ト6ラへ▒46え/ロ11⧗웃ork,`lxcfcqe[ゃp`rb8.エめ12…5スムqol…4しカ^/c21や웃orkxdJニ◜1☉7⧗ゆork,d@さょう_pい🐱78.か…7てalkbな…_ちzコけ▒45ヌ▒3/ツ▒め2えa/✽え6う`え_6✽s◆あメニ2ハq^q~め24め25ル8め27イ32み1|`/✽3え`ロdw★dwニまも_i^pq[`コ[u9…◆aおマfイ5🐱^`コ[v|ˇˇほ7ユv9…2◆ほ`てf◜6✽トb◆{ケを♪ほう_ょ`◆|a7✽3クdVにめ33ル8め35え✽みえ`7☉4え✽✽_i^pqy23_☉|み☉イ`4し`★cTつフ@😐2ˇVつ,ス😐5✽fほ3ス4.モくけ3えc^み6❎8イ54✽dP▒かけ3ル8かけ5や●~9えb^✽えb7☉😐0✽5😐0ˇ/♪}e_さ8キル8めキや●な852クbQx😐^✽2|c6✽S★_Sy32うc4웃iそ^Wっ}XY~⧗웃4xbC웃4xu⧗웃i▥,`sxbD|てˇvクdmに⧗웃qroゃqxu…◆^u⌂.カb☉…1☉vほ2し⌂4まク`Mxイc`☉5ヤもs5⌂まマ^u~⧗レdjヤッdj…6ラf●さ865クbWにか|み✽doにイ11て3}#く87/ル8め7/や●♪872クe`にめ72|a🐱`ci^peヤ9😐1み|_2◝qroゃqxn◆い2みn◆|_bテy4b2し/と877クdUにめ7y1caふ|`0☉◆0ル8か●.0クdT|b`◝◆4…^✽4クdS…^/6◆ル8か●/え^3✽prmmiv[`il`h😐た/y4/aた😐aち02y10b✽たy1^0✽ょ◆aワひx5ゆokaにフw▒91xi▥,agxkbuq[mloqフ?~⧗웃5xsvヤ,0⧗웃.…4ˇあ19😐うaまか●◝❎★^q⌂y3`/✽}ew~クb@に❎★`hy20う_")
end
function gZ()return{z3("$4~3.∧iそ^Aュまね{0"),z4("x:8|y:0|w:176|h:8")}end
function ha(dx,dy)
return z0("$oチニ}-~の}Z~るョテ{おハnoqい_☉(~",dx,dy)
end
function hb(e,a,d,f)
return z0("$f★dIエ87やチ😐ロれ1∧orkxdJニ}#く82ル8.…^ˇめ2ノdI8.😐5☉シゃt^oa[`elf`b8.😐4みゃンvほ`ふoほ◆_g87や●~|72し/~ネ|_4☉スょろ3ほ2しスや…0たを♪9ほbˇ#く●3|_3テ/~を▒⌂ヲのか●3や●さを▒9い_ス1/⧗ゆork,`Wさょaス⧗8え41✽え/a☉dIえラふ|_bふ`elf`b⌂タナ6カ1☉eオcなえ61ふ/な웃`Oxn4∧`Oxemま⧗ョ✽あ0🐱の}-😐^ˇemヤ9いb✽/なまマ^u~や…6✽つ◜c☉5クbQにめ05め1.|b4☉`liib`qイ04た^Oけ▒07ッuッvね{1め1yろ^ふ",e,a,d,f)
end
function hc()
return z0("$f★^Fつモくれ0ッ^Kエれ2も▥∧iそ_e}^I~…3ふ1も^Cつソくヨルヤめ1ひ▒8…2☉3.∧qroゃqxbkャdvまマム~やチほaて5ほa☉5⧗8いaち😐.◆とこノ^Cト`✽サまヌ▒47ツ▒ルチ")
end
hd=z4("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")
function he(x,y)
local a=z3("$░z_S⌂🐱}-~とるこ█7😐7✽{お",x,y)
x=cR.x+14+x+sin(a)*0.5 y=cR.y+12+y+cos(a)*0.5
if z3("$サもdwまつ⌂.まソ~れ39…`ララ6モ~れ5るも`コ[vょうa4ょた3…bヘラ2モ~",x,y)then return end
hf=z4("!x:$1|y:$2",x,y)dz()
end
function hg()
return z0("$s웃qroゃqxu]|ふしv]m●~]mチヌ▒キとるツ♪ひ♪ヤひさあ0や●♪♥さソく●いc✽/と█3こネ█3}(~😐2☉0と█5…4/_{w1さひ♪●♪⌂こめ5や|`5ˇci^peつモ~●2ヌ▒50|``◆g●2")
end
function hh()
return z0("$`あ/∧iそ^A}d`~ひ~웃iそ_lひ♪あ/や●♪る}$▒ソく86ひ▒ヨ~♪❎チ}`n▒ひ♪●♪⌂こめ1ヌ▒51ツ▒❎あ64█76}d_~❎あウ.⌂.😐2ˇ░iそ_^っ}XY~█3フA~ひな웃iそ^Wひヒ|_^☉4♥な|_^みろひさヨなヒや●さy◆c✽Wカ2て{#く●7❎●さ⌂エ}aO~か●7ひヒ●ヒ|c🐱aヘひx5あ2ひセあ3や●x5♥セ◜c☉5❎ヨxi▥,_^x5}aO▒ひx5●x5ょ3ふ01え/🐱^e9.◜cてR~ひx7あ/ひ▒.あ0や●x7と.ト1✽13ひ▒/ヨxi▥,agx7ヌ▒52せ▒/xu♥x7⌂タを▒⌂1ヲのませ▒/xv♥x7のい/✽{w1さひx78ほaˇおめ1.")
end
function hj()
return z0("$`ゆmオにノjんfcp[ゃンv8😐3✽mloqo^fqョˇ`ヤ}a>▒❎ヤu31🐱つu/すっうマbj`mv♪]s웃`Oxu|☉✽v]s★dw]s★`コ[v]m●さ]m●♪]m●~]mチ❎★`Oへ▒53ね3~❎●にへ▒54😐1ˇ4▒55ツ▒ひなあ/ひヒあ4.や●な♥ヒソくナ2ひx5●なつ,4/6}(~ひセ●な█4.}-~ハnoq▒の4}(~❎●x5}`lp▒♥セ}(~♥x5ハム😐4ふ{eb~ひな●な⌂こか●6]s웃qroゃqxu|ふてv]mチ.]m●x7❎★qroゃqへ▒56え✽ˇ{edにえ7b✽c32つu4.ホlhbえ0`☉7え0`✽…^み…5ˇシecけ▒6.ね{/クawカた0`カた✽/カ/う`ゆmオqに⧗|c6し●x7😐◆`vチトロ2イ4c✽4.イ56てイ5う_pチ/ヤひ▒0あ1やチ/と0えcb✽3.❎チ/の}&~⌂0え`0ˇ😐_☉-~フio▒…1ふ{`コャ^え57✽eえ/6☉6すほ0✽.u0すい1☉お|`うb0|`ろ4サ/イ0🐱a22⧗웃`Oxuチ|ふ✽v●え^b☉dw●♪⧗y13_ˇ●さ")
end
function hk(s)
return z0("$シ_Tチヲ⌂ノemチ▤き5⌂メ⌂70と}(~まの}-~ほ1☉.やチ83ク`コャ^にかけ❎★dwフio▒も`コ[v😐0☉い0☉0ヌセ6ツ▒ひ~ヤひ♪あ1や●~ネソく●2❎ヤu3c32つu6.るつuう|_^☉おホlhb~ヌ▒60もem♥|a4☉&~⌂メ}(~も_Tほ3ふ…aˇ-~|`3☉い3ユzス6ほ6◆w1さひ~●~⌂こめ7|`cち|_3ˇp●さ웃iそ^Wっ}XY~ヌx7/|`b✽░{u|_^ヘ░{v|7b◆|7`ちz2|ンラ3ひな웃iそ`sヌ▒61ト1ˇ3ト1/63ト117`ヤu/すつu31🐱っうマbj`mv♪❎★^q9.█34}el😐5ˇQ⌂ス⌂ス😐`ˇ4▒62イ44✽カ5ち`|☉✽/🐱カ^ち😐cふ21…6ユ4x51ょbみイ7`☉`えa🐱_`け▒63え22ˇqroゃqxu⌂y14a✽え32テqroゃqえ37ス1イ5`ス4え3_テf★コへ▒42}#くを♪9😐^し6😐^ユ5}#くヨ2や웃`Oxaeつモ~ヨ|ac✽4え☉✽g😐2ˇ5|c1ˇ`Oxu⌂6|bc/``Oxv█う…3ヘz4イ1cヘ2か|7`✽z^Oヨ5ヌ▒66トaˇ^Oxu█4ト`/`^Oxvっト_ウ/イ`_た/ほ6たw1なめ15え54み6タ82/ひヒ웃iそ_eヌ▒67∧4xu∧4xvツ♪め2イ32◆イ3◆`イ`た0イ^000p●x5ゆaCにひセヨxeax5や●x5へヒ.|^`☉7ひセあ0ッqゃンy3.4し1y323☉0え2^てめ27やレdj█ょ2✽れ3も_Sニほ◆a:~831ひx7★_Tヌ▒7.♥セ⌂4い/☉y36ロ😐7しy3^1みy3^◆`emッu♥x7えc3◆_xv😐5しzウ|ちし░zcNも^Fつソえb_✽6め31クmオqにや★i^pャけ/ひ▒.😐2ˇ|a`みfナ▒z_?ニ3モえ01034.❎8|a4☉◆|a4テ◆|a4ふ…cみ0▒zauy34/☉y4c🐱`ほ7テ0▒zavいたa|``ウサ⌂.y61c☉6}iムbなかけ.かけ/y2^1スケけ2❎8y2ス☉/|72ˇz_i^pq[^dbュフS♪かけ2",s)
end
function hl()
return z0("$`ゆ`コャ^にクaFにヌ▒7/∧`Oxemへさ6},,~∧`Oxn4|ち✽{w1~や8…`✽ワモ~けヌ▒70っ⌂0ょ0ˇ{(ほ`ふ-~フio▒})😐`✽me^pbのタを▒█7ヲュツ♪かけや웃orkxdJニい3て1もコへなタ●/ひ▒あ◆のもcfcqe[rf[^db█7.|7c☉pム▒}(~こ❎あた0との…^☉ぬ█5ョテサ}bs♪ヌ▒71ツ▒か●/や★^G●2ヌ▒72へ▒73∧qroゃqxbkャdvえ60✽え7aてz3.え7^ちg●2")
end
function eN()
return z0("$`けx55ツ▒や★コへx7タ83クaIにル8め3…4てウ5…6✽たヌ▒74ほb✽`あ42█50█30の2}ejさヌ▒7ト^☉o8か●◜0✽dI●5ヌ▒76ほcˇ░zゃt^oa[`elf`bへ▒77へ~🐱}dF♪ヌ~りょ7み5|_3✽G8う❎あス6∧iそ^A}-~}eh▒めろクehにクeiにや★cfcqe[pqlovナ3❎ヨxcfcqe[m^dbp|てし}ek▒め03")
end
function hm(p,x,y,w)
return z0("$`ヤu/すつu`|☉✽/すマbj`mv♪❎8😐cふ21…6/a3c32つu`.ホlhb~ヌ~.0と█42タを▒█74▤に😐a✽😐2☉…4ち10…4☉.るネ♥さツヒ◜◆cトbて{mオqに|``◆|ca☉|``ち",p,x,y,w)
end
function hn(av)
return z0("$`チ⌂}XY~との|ちみ1|ち✽{`k♪]い4✽2ョ✽z2ュ2っ0}ejさヌな2ツ▒",av)
end
function ho(an,sx,sy)
for b in all(an)do
pal(8,b.q8 and 10 or 8)
sspr(sx or(b.aq-1)*8,sy,b.w,b.h,hp+(b.x)*bW,(b.y)*bW,(b.w)*bW,(b.h)*bW)
end
pal(8,8)
end
by=aM eS=cl
hq=split("9,9,9,9,10,10,10,10,7,7,7,7")
function bX(b,eU)
return z0("$`★_`へ~リよuよtの}-~こよvよe😐`た/~ね{2}ンa~❎チ}`g▒",b,eU)
end
function eV(c)
return z0("$`けx51ツ▒やチも^tタ●/ひ~あ/ひ♪あ1や●~ネソく87ひさナきuよtの}-~こよ^p⌂/るの}(…🐱7|て✽ぬヌ~わ♥さよvる|み☉^p█3も_Sっ}&ほ6ヘツなひ~●~⌂こめ2ヌ~む9|_5/`{cio▒⌂ょ4✽0きvよe…c/_6…bし^pつソ|73✽2か●|b7✽4|``ˇ2}&え/b☉:~を▒█74ヲ⌂ス|_2057|_10a4|_1/a3クmオqに",c)
end
function hr()
z3("$z0⌂11⌂ホオ♪っ⌂12😐4ち.⌂}ゅョ✽q~ニ6つ|わし10の2マ^mヒ…`✽.")
z0("$シ[あ2.⌂30}d_~]😐^ˇ010█75}d_~")
if ad==4 then cH()end
for h in all(bT)do cq(h)end
for b in all(aS)do z0("$シ[チよn13}aO~",b)end
if ad==3 then cH()end
z3("$ワ⌂エホオq~")
if aj then z3("$4~3/∧^gxu∧^gxv∧^gxt∧^gxeツな")end
z3("$zテ9.エホオq~")
for b in all(at)do z3("$4~24よ^n⌂まュ}(~よtよeよuよvツヒ",b)end
for b in all(aT)do
z3("$4~30よtよeよuよvツな",b)
if z3("$0き_?ュ}&~ニソ~",b)then z3("$4~31よuよvツ♪",b)end
end
palt()
for f in all(bc)do
if f.aA>0 then
if z3("$░zコへ▒☉タを~♥x^tエ")then z0("$シ[ナきv⌂4.よ^>まュフS♪",f)
else z0("$シ[あ7っ⌂0よ^>まっ}-~フio▒マム~こよu⌂4まよv😐◆`{cg♪",f)end
else z3("$4~32よuよvツ♪",f)end
end
for p in all(ck)do z0("$シ[ナきuよv♥xenよ^>}XY~ホpbq♪",p)end
for c in all(bx())do eV(c)end
if z3("$░そdjつタれ3も_Sニ}&~のソ~")then dG()end
end
function hs()
if (not bN) z0("$シ[け~02つつu0す9.エ}dhさ")bN=true
if bi!=true then z0("$シ[け~03つu1/🐱つuス🐱}dh♪")end
end
eQ={af=150}
function cD(eW)
srand(eW or 31415)
z5(_ENV,"am:splay|ad:3|bV:0|aI:1|aF:0|gP:0|at:e|aT:e|bc:e|ck:e")
ab=z3("$z02█4こ⌂24⌂4ま}aj~")
z5(_ENV,"v10:f|flip_before:f|f_before:t|p_before:f|v7:0|dialog:n|aw:n")
ap={z4("bB:0|next:60"),z4("bB:0|next:90")}
for i=1,2 do ap[i].ax=cF(i)end
aZ=aE("x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|hF:t;x:216|y:0|w:40|h:4|hF:t;x:4|y:0|w:20|h:4|hF:t")
au=aE("x:112|y:0|w:32|h:4|as:1|aa:sx|lo:112|hi:184|bG:1|hF:t|q35:t;x:112|y:122|w:32|h:4|as:1|aa:sx|lo:112|hi:184|bG:1|q35:t;x:80|y:168|w:32|h:4|as:-1|aa:sy|lo:0|hi:168|bG:1|wait:60|hold:60|bv:0|q35:t")
bR=aE("x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120")
ba=aE("x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|dT:t;x:140|y:168|w:112|h:20|dT:t")
bt()
eX=z4("x:168|y:164|w:48|h:4")
bT={eX,z4("x:4|y:0|w:248|h:4"),z4("x:4|y:188|w:248|h:4")}
aj=z4("x:228|y:28|w:16|h:20")
z0("$シ[チへ~04ね3~]😐7✽{epに",_ENV)
if not bi then z3("$ワつ█5マrpf`♪")end
if bi!=true then cE(3)end
bu(ap[1].ax,0)
ht=aZ[3] z3("0|3;0|4;4|ei|2")bi=nil
end
function bu(c,bv)
return z0("$p●♪●~█4.こニ34}&~⧗ナき^p●♪のメソ~を▒⌂れ1つ⌂まひさい2◝/♪い2☉234ネい4☉0きuナきilよefよilま♥さ}(~ょ7☉-~こ",c,bv)
end
function cF(i)
return z0("$f★ンニタを♪とっモくヨルチ}dC▒か😐/☉z/い7て/へ~ミヲへ~✽ね{/",i)
end
function bt()
aS={}
for bj in all({aZ,au,bR,ba})do
for b in all(bj)do add(aS,b)end
end
end
function hu()
local cS,cT,eY,cU,cV=au[1].x,au[1].as,ab.x,false,false
for m in all(au)do
m.bb=m.y
if z3("$0きt^fqヲつつモ~",m)then z0("$pナきt^fq|☉☉⌂ま⧗ナき_sナき_sヲつ⌂こニ34}&~",m)
else
local aH,bY=m[m.aa],m.as
local bs=z3("$░そetとタれ1へ~41とツ~",m)
z0("$シ[チよ_D9.エフe♪",m)
local br,aU=m[m.aa]-aH,false
if bs then
if (m.aa=="x") cV=true
ab[m.aa]+=br
if z3("$░z^F⌂タを♪ッvニソ~")then aU=true bY=1 end
for s in all(aS)do if z3("$サる}#くを♪♥x▥と}^J~",s,m)then aU=true break end end
if (aU) ab[m.aa]-=br
elseif aM(ab,m)then aU=true end
if aU then
if (m.aa=="x") cU=true
m[m.aa]=aH m.as=bY
elseif bs then
ab.vy=0
end
if z3("$サエを♪せ~x^pネ}#く",aU,m,bY)then z0("$pナきt^fqナきeliaヲつ",m)end
if not aU then z0("$pナき_sナき_sヲつ⌂こニ34}&~",m)end
end
end
if cU then
au[1].x=cS au[2].x=cS
au[1].as=cT au[2].as=cT
if (cV) ab.x=eY
end
end
function eZ()
return z0("$f★s5つモ~れ4もンのタを~もdtエヨルあ/😐ロめ1ノ^Fヤも^Fまノs5あ1.⧗レ^Kほうa`あ/6ね6▒ひ~★^Qヲ}bjmqvにひ♪あ/や●♪る}$▒ソく●2ひ▒ヨ~♪⧗ナきn78.カb☉p●♪●♪⌂こめ7ル…2ˇ")
end
function hv(aB,bz)
if (aJ) eI()return
local fa,bJ=ab.aN,ab.x
dn(aI)
local dt=1/4  local bA=z3("$サを▒つ,りヲつ",bz)
for i=1,4  do
local ox,oy=ab.x,ab.y
if z3("$░そsuつ}#く")then z0("$pレuレuッsuと}(~こ",dt)
for b in all(aB)do
if by(ab,b)then
if z3("$サッtこせ~xuソく",ox,b)then z0("$pレuナきuッtま⧗レsuヤ",b)
elseif z3("$サせ~xuせ~xtこモく",ox,b)then z0("$pレuナきuよtこ⧗レsuヤ",b)end
if (not bz) ab.vx=0
end
end
end
z0("$シ[●x▥つ,14も^F}(~と}`j♪",dt)
z0("$pレsvヤュまッsvュマfa♪⧗レ^Kあ/エ")local cW=false
if (bz) ab.hw=nil
for b in all(aB)do
if z3("$░そuよuよtこソ~▤き39…3☉▥…🐱70きuモ~",b)then
fb(ab,b,oy,bA)
if z3("$サを▒ッ^Kを~るエ",bz,cW)then z0("$pレetナきn13を▒とヲ9.",b)cW=true end
end
end
end
dq(bJ,fa)
end
function hx()
return z0("$`★^P9.エ}es~ノdwヤッuュこ█42ま⌂メマfa♪フio▒ノ`コ[vほ0ˇvほろ642ほた/`★_Qフs▒")
end
function hy(bg)
return z0("$f★コへな}#くヨル8め1ノsろチクcuに❎あろね6▒",bg)
end
function fc(c)
return z0("$p●~あ/へ~☉よuよtの}-~こよvよeこ█4😐`しn11ヲよ^pね{2フ?~やナきsャqf`オ[cfゃけ⧗ナ~xu8ト7て0~xtま◜3◆⧗ナ~xv8◜aヘ…2✽`●~へ~◆ね3~か●.やナき^^へ~たタ●.◜3たトc◆+ト7◝え0ろ00😐4ち+ト`✽pナ~xn7★^Fつソ~❎★^qる}abiカb☉オチ|a🐱_0|aロ`★^Qる}ンa~",c)
end
function cX(c,fd)
if (aw==c) return
for s in all(ap)do
if s.ax==c then
z5(s,"ax:n|bB:300")
if z3("$░zンっタを♪もコへなタ")then z0("$シ^C웃_cx_mも^C█3こマム~")
elseif fd then
for b in all(aT)do
if (b.al==c) z0("$シ[●x^Qと}abi~]😐7ˇ/へ~05ね3😐7ふ^qと}ンa😐7し{b>に",b)
end
end
bX(c)
return
end
end
end
function bx()
local ae={}
for s in all(ap)do if s.ax then add(ae,s.ax)end end
if aw then add(ae,aw)end
return ae
end
function hz(an,bd)
if (not bd and run.eB) eE()return
local bZ,bk=ad>=3 and ad!=5,ad==2 or ad==5
local aB=bZ and aS or bk and cz()or{}
local dt,g=1/4,0.012*(ad==1 and 1 or aI)
local cY=bd and bx()
for b in all(an)do
if (bZ) b.aA=(b.aA or 600)-1 b.bB=(b.bB or 0)+1
for i=1,4  do
local ag,cZ=false,false
if not bk or not b.hA then
cl(b,g,dt)
if bk then ag=z9(b,aB,nil,true)end
end
if bk and(b.y+b.h>=lab.aD or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then ag=true end
if bd and aw and aL(b,aw)then
bX(b)z8(17)del(an,b)break
end
if not ag and aL(ab,b)then
if bd then bI()ag=true
elseif aF<bf.bp then
aF=min(bf.bp,aF+b.aq)ag=true cZ=true z8(16)
end
end
if bd then
for c in all(cY)do
if(c!=b.al or b.bB>6)and aL(b,c)then cX(c,b.q9)del(cY,c)ag=true break end
end
end
if bZ then
if (z9(b,aB)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.aA<=0) ag=true
elseif ad==1 and not ag then
ag=(b.y+b.h>=108  and not dl(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if ag then
if bk or ad==1 then
if not cZ then cj(b)end
elseif bd then bX(b)z8(17)end
del(an,b)break
end
end
end
end
function hB()
for i=1,#ap do
local s=ap[i] local c=s.ax
if c then
local aa=c.aa
if z3("$サへ~1.タを♪る⌂タ",aa,i)then bu(c,au[3].bv)
else
z0("$pヨ▒~ヨ▒~よ^pよ_Dヲつ,23}(~こ",c,aa)
if z3("$1▒~よilソ~",c,aa)then c[aa]=c.lo c.as=1 end
if z3("$1▒~よefモ~",c,aa)then z0("$pヨ▒~ナきef⧗ナき^pヤ⌂ま",c,aa)end
end
else
s.bB-=1
if s.bB<=0 then
z0("$pナき^u●~}`C▒⧗ナきkbuq★_S█4.こ",s,i)
if i==1 then bu(s.ax,au[3].bv)end
end
end
c=s.ax
if c then
for fe in all(aS)do
if aM(c,fe)then z0("$シ[チ}`U▒]😐1✽z◝ね6▒",c)break end
end
if z3("$0き^uを♪も_Sよkbuqモく",s)then fc(c)z0("$pナきkbuq★_S█4.こ",s)end
end
end
if z3("$░zンっタを♪も_Sっ🐱タ")then
aw=z3("$4~33も_Sっ.こね{0")
z0("$シ[あ3█4}bf~")
end
if aw then
ff()
for s in all(ap)do
if z3("$0き^uを♪♥x^tよ^u}^I~",s)then cX(s.ax)end
end
end
for c in all(bx())do if z3("$サ♥x^t}#くを♪と♥x▥}^I~",c)then bI()end end
end
function hC(tx,ty)
return z0("$p●♪チ∧^txuまひさあ/ネネ}(~ハnoq▒マ^u~ひなあ/,0♥さマム~ひヒけセょ6✽/♪♥さ}-~♥なょ0☉お∧^txv∧^txt∧^txeね{3ひx5★^rっ}XY~ひセけセ∧5xu∧5xv█5,0ま∧5xt∧5xe⌂2,2こょ^て7웃^txuほ3しt…4☉:~▤き3|`4✽░^t…🐱7░5xuモ~や●ヒも^Pね7~れ4♥x7エを♪♥ヒ♥セ}^J~●/⧗웃^txn148.…a✽ルあ/|み☉g…6しu웃4xuい5ふ…_しo●♪}▥p▒⌂,1ソ~",tx,ty)
end
function ff()
return z0("$f웃^tx^p⌂タを▒█う4ヲの6█30}e@~ヨ⧗い^✽ヤ9ほ4✽{ぬめ1や★_S∧^txkbuqモく86ひ▒ゆokaにフw▒❎チへ~ラ∧^txu∧^txtこニこ∧^txv∧^txeの}-~こね{1フ?~|^5✽kbuq|7/✽z1.こめ6")
end
function eR(b)
return z0("$oレuュこよuまよtの}-~ま}▥p▒の4ソ~を▒0ッvほaちvほaしeほa01",b)
end
function fg()
return z0("$f★コへな}#くヨル8め1や★^g}bO▒を▒ッ^Kを♪も^Cつモ~▤き5もンっタ▤に…c✽Fつソ~●2ノdM웃bNx^cもdMょ_✽{おマム~ノ^Cヤ❎あ01ね6▒や8い7☉bNx^cモく●|`^☉|7◆`●/クbiにか●0クbqにか●1か●2")
end
function hD()
local ah=z3("0|9;6|78;4|fu|2")
if z3("$░zコへx7タを▒と",ah)then if ad>=4 then cC(true)else cD()end return end
if z3("$zユへ~1/フr~")then
if ad==3 then el()elseif am=="play" then et()end
return
end
if ek(ah)then return end
if z3("$░zコへ▒☉タれ19😐^ˇラタ")then em(ah)return end
if (am!="play") return
if bV==30000 then
bV=15000
for s in all(ap)do s.next-=15000 end
if aw then z0("$p웃^txkbuq|ˇˇ⌂3すま")end
end
z0("$シ_S★_S⌂こノs5ヤもs5⌂まマ^u~⧗レdjヤッdj…6ス")
if z3("$z04へ~10フr~")then eZ()end
z0("$シ[ゆerに]|ちしuに")
if ad==4 then er()end
z0("$シ[ゆe?に]|ち✽/x^q⌂エ}ew~…🐱`Q9.😐bち")
if ah then fg()end
if (am!="play") return
for b in all(bc)do z0("$pナき^>ヤよ^>⌂まマ^u~",b)if z3("$0き^>つソくを~よbRエ",b)then del(bc,b)end end
z0("$シ[●x`hつ,✽フ@~")
end
function hE()
return z0("$`け~ヘツ▒や★コへx7タ83クaIにル8め3…4てろ3…6✽6ル8め6😐cてたほ5✽れ19😐^し1い7✽スクdAカ0✽ス❎★dwも`コ[v}`コャ^~クeoにひ~★^mひ♪あ/や●♪る}$▒ソくナ4ひ▒ヨ~♪やナき^uエを♪よ_?っ.い7☉/ヌ~ウとも^m⌂}XY~|b2ˇサ█うヲのメツ~め02ト3ˇ3き3よkbuqも_Sま⌂3ト`☉2ヌ~◝∧p,^uxu|☉✽vツ♪め02ひ♪●♪⌂こか●4え7ロg▤き4もンニえ7_て0も^g}bO▒ヨ2ひさ★dMへさ6},,~∧bNx^c},,~ひな8ょ5ヘ/x7∧^gxv∧^gxeこっこえacしzウこマ^uイ11し^gxv█5ま❎●さ∧^gxu∧^gxtの}-~こ♥さ}$▒の}(~ま♥な█5ホoムqさえ0ロ|_`たえラた1ヌ~/6トa✽/なえ61ˇ11め12❎8イ^^☉.クaFにイb0☉")
end
function _update()eJ()end
function _draw()eM()end
function dH(p)
local aP=dY(v0)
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
function fb(p,b,oy,bA)
if p.vy>=0 and not b.hF and oy+p.h<=max(b.y,b.bb or b.y)+bA and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.aN=p.aN or aI==1
elseif p.vy<=0 and oy>=min(b.y,b.bb or b.y)+b.h-bA and p.y<=b.y+b.h then
p.y=b.y+b.h p.vy=0 p.aN=p.aN or aI==-1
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
