pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
local E=all local I=true local K=false local T=flr local X=sub _a=split local _b=_ENV _c=rectfill _d=sspr _e=palt
function _ut(J,hN)local eq=_a(J,hN or"~",K)J=eq[1]for i=2,#eq do
if ax and stat(1)>.35 then yield()end
local p=eq[i]local bj=tonum("0x"..X(p,4,5))local er=X(J,-tonum("0x"..X(p,1,3)))while bj>0 do J..=X(er,1,bj)bj-=#er end
J..=X(p,6)end
return J
end
for d in E({[=[dn	D	!x:$1|y:$2|w:16|h:16|vx:0|vy:0|U:t|fx:0|hu:0|ev:0|aV:0
jA	e	$0✽3-⌂eコハ@スりx=yい✽3.x={xYkkYry
gZ	$[}⧗よオ,3まいy3-オ0,ぬみxK⧗●}⧗よいy0-まいy3.あぬ🐱-웃みxK⧗なy3/ぬみへ✽
jK	$[∧y1*ヒ2め*ヒ,め◆Zf✽
jZ	$[∧y1-ミ●らq/_/.ウihd^yな✽*.ミひI🐱せよこゅ∧はdZすヤ/ひIほせよこゅ43はd[すヤ/ひIアせよこゅ},はd^すヤ/●らq0め*ヒY,.*ヒ+][◆f^f[ir✽●らq1][*たヒ,.◆f^fl^m✽クやta[tI❎yとx#{ほチス웃❎✽ふメこI🐱りか,チ웃ぬかラyりっ1ぬりxfb]✽な✽*/みぬあへ⧗❎⧗♪0こI🐱りか,チ웃な✽*0シへyひゅト/な✽*1ミ●ふい✽*25ゃこIイせよオ0.ま5-ta[tIユH⧗●らxタ{ヤ/な{,3オ0,🐱っ◆K⧗なy3-オ0,メっ◆K⧗なy0-オ0,🐱3っ◆K⧗なy3.いろ0か2っ◆K⧗なろいろ3ス2っ◆K⧗
eI	$[∧{-,オ--っxZl✽❎yふ❎✽♪/れyみム42❎⧗♪1.あヌチぬ🐱-チ웃ほ.x$y웃な{-.シぬかx$yウえよアまウ^✽❎y}yキニ
dj	$[∧{たヒ,め◆Zf✽なyヒ,め*ヒ+め◆Zf✽
kb	$[∧✽+.x]O{●ら🐱0っ2ス2ユebi⧗●░ZEウ[Yf^kYyク░ZE🐱0ラき_ek{🐱0チ❎y░ZEっ2웃れ{ぬム43な✽+/あへyクと🐱0웃▥/❎✽ら❎⧗ふ❎お░Y=x#{れ⧗█おムや.❎ねやハ=⧗❎ソ░Y=█ねちエエれソト/れねヌエテせうお█ねスエいy*+せト*❎✽}ソ🐱エな✽+0ヒ/Y/Y█ソ🐱エ█ソかエ█ねかエ█ね🐱エへねヤ.れねかエ█ソかエせト-な✽+1█ソ🐱エ█ねかエ█ね🐱エへ⧗ヤ.な✽+2█ソ🐱エ█ソかエ█ね🐱エ█ねかエへおヤ/れねヌエかせト2な✽+3ヒ/Y/Y█ね🐱エ█ねかエへ⧗ヤ2れねヌエ🐱+せうお█ねテエほをyや,❎ろ░Y=こY=x#{エな✽+2█ね🐱エ█ねかエ█ろ🐱エ█ろかエへおニ,❎⧗}⧗キケ,な✽,*ヒ/Y/YこY=スエ🐱エみへ⧗❎セふク*░Y=x#{れセあ*ム410❎ねやハ=セXo}ね🐱エXo}ねかエXiと,Xiと+ク-}ねヌエれ{+か.웃こZEx8😐うソあ+か.りこZEっ2웃ム41.ク.}ねメエク/░YP█セせうyこZ`ゆよヌし-あ.よっまアク0と-メx$yウえよか*し/あ-🐱+せよっま🐱+ク1と0🐱+せよイまっれ{-かせし-あ-アせ∧.ク2ら🐱-りク3ふ-れ{2あ3ム∧,❎y*ふ*あ2xコl{りれ{/ヌせ4/1な✽,+あ+ぬ*あ,あ2へお▥/1れy*ウ8😐∧*な✽,,あ+ぬ*あ,あ2あ/へね▥0*ク2と2キ▥/,な✽,-あ+あ,█ね🐱+エへ⧗▥1+な✽,.あ+あ0あ,あ1あ/█ね🐱+エへソれ{-🐱+せよあ.∧2●}ねテエあ+スりあ,ヌりxa^✽▥02れ{/ヌせ41+な✽,/あ+あ0あ,あ1へお▥1+❎y+と.ゆよい✽,0ま,あ-ウえうろい✽,1█ねイエかかんnZ✽x((yし/あ-🐱+せよオ0,し.█ねアエxmhlmk{な✽,2ぬ+あ+ぬ+x#{かチりあ,あ/へお▥1.❎セ}セキニ1は[Yf^kYすは[ebiすな✽,3こZEこ[sラyっ2チこZEっ2웃こ[sラyっ2チ🐱りへ✽❎ねやハ=ハPな✽-*ミ●}ねメエネ█ねイエまい✽,0█ねメエうね█ねイエx#{か3x8yよメ1ま🐱+*メか3ウ[Qお●░Z`x_b{
kc	$[∧✽-+x]O{クふ❎yふ,れ{ぬム}.❎✽ふ*あ🐱りほx$yか1チ웃❎⧗ふ2あ🐱りほラき_ek{か3チ웃❎おとこYbせうyこZ`ゆよメまアな✽-,みシ█おへ⧗れ{イをyうyあx_a{}+●とみア웃シア웃xa^✽ケ,な✽--みシ█おへ⧗クとキニ❎ね░YbイをyうyこYbx_a{な✽-.█ねよ5-tdbハbまい✽,0█ねよい✽-/まい✽-0へ✽●░Z`x_b{
fi	$[∧✽..あよヌまっへyれ{4.な✽./ミ▥.な✽.0あよヌまっへy
kf	$[∧✽.1x]O{な✽.2ミク∧✽.3い✽.*🐱ゆんiebm✽❎yや{tZP❎✽♪0🐱+3イ🐱+0ユak⧗な✽/*みぬx((yイ.ぬx#{ほチりみあこZPち웃エx((き^⧗
fV	$[∧✽0ょqょrょpょaぬへね
kD	$[∧✽2*ミひ:オ-せ4/は]nすツ▥/ひ:いy*/せ42ツ▥2●░JこYgユYf^kYyはa_す❎y░YM❎✽ふれ✽ぬx#{ムト-クやy✽❎⧗4に[kY_mれ⧗ゆネょSち*ム}2な✽2+あこYM🐱エせよか*まか,2へyヤ+れ⧗うおょg^qmこAり🐱/ムト+な✽2,⌂wq⌂wrへ✽ヤ+❎✽}✽キケ,ひYaうねこ;ほせし,こYaへ[{ト1❎お~Yatrスり●~Yatq⌂Yatpかラy웃█おこY;⌂]QtEこYaへ[{よマNネこGウ8yうソこ;ちせし-こLウ6yこJ5ゃx__ソヤ1は[Yf^kYすは[@すひYAや-❎ねやハAto+3●}ねへ<{ニ0ひ:オ-3せや0●░[ahb[^ユH{ニ0
bs	$[∧お-みあへ✽れ⧗4.●}⧗へs{▥.❎お♪23❎ソ}yいお.🐱ゆんiebm✽❎ろふれろ█ソx#{ム}-❎ねやソろなお/█ね█おへ✽❎お}おヌ웃❎ろ}ろキ▥1
fZ	$[∧ね,あぬみみかラき^お
ga	$[∧ね-こ[Aあこo,.こAイx$yちをyよメまスへお
km	$[∧ろ,ミれ{こ?せ}+❎yふ❎✽♪-れyみム43❎⧗4にqょpかラy웃ょP🐱+ぬかチ웃チりな✽0*シょrぬシょPアこAちx$y웃チりへお❎y}yキ▥.な✽0+ょqょpかラき&き_ek{っりょrょaかラき&き_ek{スりょPウ6き^⧗ケ,な✽0,こAほx$yかをyよテ0ま🐱+,ょqょpかラき&き_ek{テりょrょaかラき&き_ek{イりょPウ6き^おはタmす
jl	$[∧ろ-ミひ:オ-せ4/は]nすツ▥/●░Oネっ2⌂eコハ@ラき`J{は`KすひYF}*●やta=t^dx`M{ケ*ひZ[}-は`pすケ-
ip	$[∧ろ.ミは`oすなろ/ミなろ0ほ-ア0x`S✽なろ1いろ2ほ,ヌ◆K⧗なろいろ3ほ.ス0xK⧗
eG	$[∧セ,あか.チぬスラき[^be{へ✽ひYgウ6y43❎✽らほ-,り❎⧗ら🐱..りれ✽シム42なセ-みへy❎✽}✽🐱..웃▥.▥3はタmす
eH	$[∧セ.ょqょrぬへ⧗
ds	$[∧ソ-ょqょrま🐱+-ょpょrま🐱+-ょaまス웃🐱りへお❎y4にq❎✽4にqょp웃🐱りれyみム41●4にpか.せよたまほこA🐱2ラyょqテ0ラy웃🐱x$yほチx_ek{웃キぬょrま🐱+-っ2ょqょp웃ぬりxfフyょaユ<お❎y}yっ2웃ニ
du	$[∧ソ1こo,*イ.こo,◆#{かチりへ✽なろいソ2ほ.ヌ/xK⧗
ig	$[░YD🐱ゆへAyク░o+.ウ8yなお+⌂YDtq⌂YDtrあよヌま🐱+へ⧗れ{∧なお,⌂YDtq⌂YDtr⌂YDtrス웃こAちx$y웃へ⧗▥0ひ:いセせ43●~YDtq⌂YDtpかラy웃⌂YDtrスりこY;⌂RtEこYiゆよへrすよこo+,ネこGウ8yこJ5ゃx__ソ▥3
gi	$[░d@🐱エヒ2め*ヒ,め◆Zf✽●らqYめ*ヒ2め*ヒ,め◆f^f[ir✽●░d@かエヒYめ*ヒ,め*5ゃxZf⧗
iD	$[░o*イ◆6yよちまほx_R{
gn	$[そ[Cす🐱ゆxaey★~もoqxコl{た(+x8y4.ˇo,-~もoqウ6y▥.は]sす●~eコハRへ▤
gT	$[そ[Yf^kYす●と🐱エあかエあちエxZl✽●とほエほス.ち,x`L⧗なろいお0テ0🐱+2xK⧗
iI	$[そ[Yf^kYすはタすひ:オ+.せ}+なソ3ミ●らq0め*ヒ2め*ヒ,め◆f^f[ir✽な{+2こ`O🐱.エへy●♪1🐱-オ+3x`Q✽な{,*ミなろオ,+ほ0🐱+2xK⧗ツケ+ひ:オ*2せト*●らユel{ひ[kかム}1な{,,こ[k🐱せよオ,-まオ,.っイ.xZl⧗なろいお0テ0🐱+2xK⧗ケ2●░[ahb[^ユH{ツヤ*ひ:オ*1せト.は]nすツヤ2ひ:オ+◆えト2はbCすツヤ2な{,/こJx_ek{こYgx_ek{へ✽●ふ⌂eコハ@へ@y❎y~eコハR❎✽ふれ✽ぬx#{ムや1クやy✽●とx]l{❎✽}✽キニ,●モ*ヌ/🐱1ユ<✽●♪20テ2ユ_y●ふ0*メユ_y●~eコtZZちエアx_Oy❎⧗ふ❎お~eコハ:x#{れ⧗█おム4.1●やteコ(Y:⧗シちせユ`y❎⧗}⧗キ▥.-❎ね♪.❎ソ♪/れね█ソム4/-●やteコ(ZZねユ`{❎ね}ねキ▥.3●~eコtZn5ゃユ`yひ^`ゆ4/2❎ろ~eコt^_な{,0⌂2tq⌂2trへ✽▥/2❎セ~eコt[j●}セ5ゃへAy●~3tq⌂3tpかラy웃⌂3tr⌂3ta웃ほ웃こY;⌂eコtEマNネこLウ6yネこd█セxYlyネこGウ8yこJx__ねク*ふク+モれ{*あ+ム∧2ク,やteコ(Z={*な{,1⌂+|qあ*🐱せよ🐱-まかり⌂+|rあ*かせへ⧗ク*と*キ▥0-なろ,ミは_[すはタmすは_]すは]kすは[Yf^kYすは[@すひ^`よ*マqほ웃⌂eコt^_オ,2エりxコl{ち,ムよ*マrち웃⌂eコt^_いセ1エりxコl{ち,ム412な{,3オ-*ち,🐱+2xK⧗▥12ひo+242+はbEす▥2+
cO	$[そ[Yf^kYすれ✽ゆ4.はタす▥.は`oすな{0-ミ❎お}⧗オ0.せよイ.まア+れおイ.せ}+な{0/オ00か2ア-xK⧗な{01ミケ0な{02ミれ⧗}/な{03ミケ0な{1*ミれyト1❎ね}⧗まオ,,な{1+█ね█お█ねx#{かチりへ✽れおイ.x!😐ト,●}yア,ヌ🐱.█おユQおヤ,れ⧗ネ█おイ.x!😐ネこIちx8yト/●とオ1,オ1-x]C✽ヤ0な{1.█おへy▥.+ひ:オ*2せや,な{1/ミな{10ア,ヌ🐱.ア+ユQお●とオ11オ12x]C✽▥.+ひ:オ-3せや0な{13ミ●とオ2*オ2+x]C✽▥.+な{2,ミ❎ソ∧{2-いお2🐱ゆんiebm✽❎ね}ソ⌂nハ`エ●}ねほ3ヌ🐱0ア+ユQお●とオ11オ12x]C✽れきけ4./な{2.🐱0メ.x`S✽なろいろ3ヌ-メ.xK⧗▥./
jL	$[そ[eすˇDノˇ^g]フ`とˇ:∧y1+ˇOノˇZ[ふゆヘAノヘFノˇa?∧y1,x={なy1-ミ●らq/_/.ウihd^yはcDす●らq0め*ヒ2め*ヒ,め◆f^f[ir✽●ふ,🐱-x`Qy●らq2め*ヒ0め*ヒ,め◆f^f[ir✽なy1.ミ
jG	$[そタすˇ_mノˇ^;ノ●らへs{●らq/-めヒ+め*ち,◆f^f[ir✽Xo~<tqXo~<trXo░JXo░YgXi}⧗Xi}✽Xi}yXiと●░<いy.◆@y●}すいy.+x@yなy.,ミ❎おふ❎ね♪0*れお█ねムト.❎ソ}おた(0+2チ❎ろ}おイ◆)きljk▤か0チ●}ソユhl{█ろチ█ソんフ{█ろチxc=y❎お}おキケ2Xo~MtqXo~MtrXiと*Xi}セ●░Mいy.-x@yはc>す●らq/_/.ヒ0◆ihd^yなy..ミ●らq/_/.ウihd^yヘB∧y./x={は]jす●らq/_/.ヒ[◆ihd^yなy.0ミ●らq/_/.ウihd^yなy.1ミカMtq}セカMtrと*●らq.-めヒ0め*ヒ+め◆f^f[ir✽ク+らク,♪-れ{+あ,ム4/*●と+かx$yっ2チあ+かラき_ek{っ2チユYf^kYyはc?す●らq2め*あ+ヒ,め*チ웃ヒ0め*ヒ,め◆f^f[ir✽ク+と+キ▥..カ<tqとカ<tr}yˇJ}✽ヘg}⧗
eC	$[と🐱エあかエあちエあほエxZl⧗なろいお0テ0🐱+2xK⧗
jF	$[ふ⌂eコハ@へ@y❎y~eコハR❎✽ふれ✽ぬx#{ム42クやy✽●とx]l{❎✽}✽キニなy-3ミ●♪20テ2ユ_y●ふ0*メユ_y●~eコtZZちエアx_Oy❎お~eコハ:❎ねふれね█おx#{ムト+❎⧗やおねれ⧗⌂eコハ:ちエx!😐}3●}⧗🐱ゆユ`yケ3❎ね}ねキケ.❎ソ♪.❎ろ♪/れソ█ろムト1●やteコ(ZZソユ`{❎ソ}ソキヤ-●~eコt[j5ゃへAy❎セふク*モれセあ*ムや/ク+やteコ(Z=セな{,1⌂++tq█セ🐱せよ🐱-まかり⌂++tr█セかせへ⧗❎セ}セキニ*
jX	$[ふゆ🐱x]NyˇZBふゆは[RすˇZBホクら❎y♪2れ{ぬム}*●とウYLyクとキ▥0●らメ-xYLy●ふ🐱xYLy●♪/🐱xYLy●♪-+ウYLy●♪-,ウYLyˇ]Pそ^fimrすˇ[pノˇIふヘeホは[gすˇ][ホ
gS	$[らq+め*ヒ[め*ヒ+め◆f^f[ir✽●らq[め*ヒ.-めヒ+め◆f^f[ir✽●らq/_/.ヒ[◆ihd^yなy00あイ.せよテ0まイ.あテ0せよち,またぬみシへねれお}2なy/-ミ❎ねふ❎ソふ*れね█ソム}0❎ろ♪22█ねイチりなy01█ろへyれね⌂MtZOアラyム}.なy02█ろへyケ.❎ね}ねキ▥2なy/+ミケ2●らq/_/.ウihd^yはタmす●らq[め*ヒ+め*ヒ+め◆f^f[ir✽
dE	$[らq-+めヒ-+めヒ+,めxナehY]✽❎y░_o●}yオ.,x@yヘCホは[Sすˇ;♪.●♪.x]B{●}すオ.-x@yˇdAモ2🐱3んmYヨˇG~|GˇL~|Lカもq~|qカもr~|r●░dオ..x@y▒そZZおノ▒そZZねノヘa∧{./x={●░Y:こapx]^ey❎✽░ZZちエ●}✽オ.0x@y●░ZZこZZほエx]^eyヘM∧{.1x={オ.2x={オ.3x={オ/◆={xYkkYr⧗❎⧗ふ❎お♪.れ⧗█おムト2XpやハM⧗∧{/+}⧗x_f{❎⧗}⧗キヤ.●░YM🐱エオ/+エこZ]ちエオ/,エx]RyˇbL░]@ちエこ]@かエxYkkYryˇZ@∧{-2x={xYkkYr{ˇ`kふゆˇ^Eそ^fimrすは]Aすは`jすはchす●ふ0🐱2ユayˇJらマqア0りっ2xfb]✽x_ek{ヘgらマrア0りイ.xfb]✽x_ek{
gh	$[らq0め*ヒYめ*ヒ,め◆f^f[ir✽
jV	$[らq2め*こZD🐱エユも,●らqYめ*こZDかエユも,●らq-+めこZDちエユも,ˇZDノヘq░a@ˇIノなy31こdIへyˇ_WZ^_hナモ2テんmYヨˇo2░_WZ^_hナˇナpYk]W_░_WZ^_hナˇ^a░_WZ^_hナ▒そv3░_WZ^_hナˇo+*モ2ほ.んmYヨˇ_ebiWZ^_hナモ2か0んmYヨˇo3░_ebiWZ^_hナ▒そv,0░_ebiWZ^_hナ
iJ	$[らユel{なお3オ-+ステ0xZl⧗ひYCア.◆8😐うyこYqゆ4/なろいろ+ほ,🐱+2xK⧗▥/
gd	$[ら🐱..へ@y❎y░YR❎✽ふれ✽ぬx#{ム42クやy✽●とx]l{❎✽}✽キニ●ふこe]ウ8yよたま🐱xタyはb`す❎⧗ふ❎おモれ⧗█おム}2❎ねやtZ=⧗❎ソ░A🐱りち0x$yなソ.シちこZ^りせネ█ソイをyよいソ/まいソ0⌂0tqシ🐱せよ🐱-まかり⌂0trシかせへお❎⧗}⧗キケ,
jv	$b~<tiaYl^ちx8😐ま⌂<tdFし-こ:いセx!😐やツニカ<tZ_ら⌂<tZ_ありxfYqyカ<ハI♪.なy,3ミ★~<tZ_ウ8y43ツ▥3カ<tdFホ●~<tiaYl^キx]I{
kx	$b~?tP🐱せよか*0まか2ア,xdryやカ?tPら⌂?tPりニひA⌂?tg^qmx8😐42クそkg]すx]f{●とい✽13⌂?tq⌂?tp웃ほ웃⌂?tr⌂?taかラy웃🐱ユG{x=⧗ユ>yカ?tg^qm░Aち*웃▥2
jz	$b~MtZO⌂Y_tdGをyし-⌂Mt_<ウ8yやツニカMtZO~MtZO⌂Y_tdGりカMt_<~Y_teeカMt_=♪-●░Yfいy-,⌂Mtq🐱0り⌂Mtrか웃x=✽xY]]yなy--ミ
ia	$b~ntQい⧗*エ4.ˇ:∧⧗+ツ▥.●}すい⧗,x@yカもoqらな⧗-ミ
eS	$b~nハ`ほせ4.▒そn(Zo⧗ホカnハ`ノ▥.ク∧yめ❎yふ❎✽♪.れyみム}-★やtn(YNきけま5-tn(Zoy}+ク∧y*+ケ+❎y}yキ▥1ると
gb	$b~も^oウ8yやツ0ね/ニ★~もN∧ツ|もoqxコl{た(+x8yよいね0まいね1▥0★~もanちム43ツ0ね2▥3★~もorたた(/りをy},ツ0ね3ケ,★~もorた(/x8y}/ツ0ソ*ケ/ツ0ソ+
gR	$b░:いセx!😐まこYFやツニは[Yf^kYすひDゆ41は[@す▥1ク∧y/1んieb▤❎yと⌂<tiaYl^エひO},なy/2ミケ,●♪30ほ🐱.メこOx`Lおなy/3ミ★~<tZ_ウ8y}1なy0*🐱2メ/⌂<tZ_チ⌂<t[oラy웃ぬへ✽ケ1❎✽~<tZ_xmhlmk{なy0+みヌ+みx#{かチりへ✽ひOト0は`Bすなろオ0,アテ,xK⧗なy0,ミなy0-オ0,ア🐱+◆K⧗なy0.ミヤ3★~nt]FよマNうyこDゆト3なy0-いy0/か🐱+2xK⧗ヤ3
js	$b░:いセx!😐やツニˇ:∧{-ˇo,*とまいy,2ˇOノˇZ[ふゆなy,3ミ
kt	$b░:いセx!😐やツニˇo,+とは_Lす●モ+xY?{
iU	$b░:いセx!😐やツニ▒そn(Z<⧗ホな{++ユM{
fW	$b░:いセx!😐やツニ▒やtn(Z<t;ホ★~ntQい✽1エゆ}+ˇ:∧✽2ヘ<らヘEふは[Fすツケ+ˇ:∧✽3ˇo+-♪3*
kB	$b░:いセx!😐やツニひYaへ[{よマNネこGウ8yうソこ;ちせし-こLウ6y}.ヘ;~]QtEこY;こG웃xfフyˇGら●モ-xY?{ひY;⌂]QtEx8😐}-ひ;ちせ}+はbHすケ,はbNすケ-ケ.
cb	$b░:いセx!😐ネこ:オ◆!😐し-マYOウ8yやツニˇG░GメりひGウ6y}0ひ;🐱せ42は_Lすケ/ひ;アせ}+はclすケ/ひ;かせ}.な{+xb>{ケ/な{+xd▤ケ2カもYO♪-*●モ+xY?{
iH	$b░:オ+.せ∧★♪3いお◆Yも,4.は[Rす▥.ツ▥0ひ:オ*2せ4./ク♪3いお◆Yも,ひ[kかム}.れ{},ˇ[k░[kキケ,ツケ.Xoモ2ほんmYヨXoモ2ヌんmYヨXi}✽Xi}yれきけうyみゆト+ˇ[lホヤ+ひ[lネぬみx!😐ト.ˇ[ahb[^}yよ🐱まかヤ.れ{よこ[ahb[^4.-ひ[ahb[^🐱せト2はb@す▥.,●♪/x_c{❎⧗░nˇZBふゆは]eすˇn}⧗ˇZBホヘiノな{+/ミは`]すは]kすは[Yf^kYす●らq2め*ヒ0め*ヒ,め◆f^f[ir✽●}すオ+0x@yな{*3ミ▥.-ツ▥./ひo+24.3はbDすツ▥.3ひ:オ*1せ4/-●░]pへ?{ツ▥10ひ:オ+◆え410ˇA░AキヘC♪/.*こYCイ◆&きfフyひYCイ◆え4/3ヘq░_eユh[ナYm^{▥/3ひYq∧/●░Yqユhナlnf^{xYll^k▤ひYqユhlmYmnl{オ-せ∧.ヘqノ▥0.▥0/ひYC🐱2◆え∧3●ら🐱りxY?{な{+-ミ▥03ひYCア.◆8😐うyこYqゆ41-ヘC♪/.*Xp~ntQ∧{++ホ▥1-●░[SこYCア.◆8😐うyこYqゆへ?yツ▥10カもYOらマYO🐱りxfYqyˇdC░dCキˇA░Aキˇo1らこo1🐱りxfYqyは`fす★モ0オ+1xYも,42.は_hす▥2.は`gすひ:オ◆!😐422ツ▥22ひ^`ゆネこd⌂eコt^_xYly43,ˇ^`ホ●モ◆Y?{▥3,ひA🐱2x$y🐱せ431はkg]すx]f{5-teコ(Z=tZ^ユ>y●░Z^🐱せよ🐱3まか,ちん_qyˇZ^♪-こZ^り▥31●░Yn🐱ゆx]Yy●░[?ウ[^y★♪3いお◆Yも,}*,はb?すケ*,
iP	$b░:オ-/せや0ˇJ░JほりこaoこJほ웃xfb]✽ひJこaox!😐4/ツ▥/ひ?ト-ひo+3🐱0x!😐}*●ふ.🐱/ユayツケ*ˇZ@░?xYkkYr{カ?tq~?tq⌂?tpかラy웃カ?tr~?tr⌂?taかラy웃カ?ハYふ0*ˇ[A~?tqか.りˇo,.♪.2な{*3ミ●~?trキxbk{ˇ?ノ●░Y:こapx]^eyヘaノは]Aすニ/❎y░Z@🐱エカ|YY~|YY🐱り●░`_ウ[^y●░``た(+,ユ^y★~|YYウえや/●らq-+めヒ-+めヒ+,めxナehY]✽な{-1ミˇZ@∧{-2x={xYkkYr{ˇ:∧{-3ˇ[lふゆˇ[ahb[^ノニ/▥/0ひ:オ-3せ4/0Xoモ2ほんmYヨXoモ2ヌんmYヨXi}⧗Xi}✽れ✽ゆうyシゆ4..ˇ[lホ▥..ひ[lネみシx!😐4.1ˇ[ahb[^}✽よ🐱まか▥.1れ{よこ[ahb[^4//ひ[ahb[^🐱せ4/,▒そn(Zo✽ホな{.◆]H{▥/.ˇ_o∧{.+マqマrこGこLx=おは]>す▥//▥/0
jW	$b░:オ-せやるふ🐱x]`^▤xfYqyニひ^g]フ`∧る░^g]フ`オ.◆えよち+し/こ^g]フ`いyめせよち,まち-▥0ひZ[43る░;かせよスし/こ;ちせよ🐱.し/こ;ほせよか+まか0▥3ひ;🐱せ},る░Yiい✽+せよかし/こYiい✽-せよほし/こ:いセx!😐よイし-こo++よアまちケ,ひ;かせ}/る░:オ+◆えよっし/こ:オ*2せよメし-こo+2よヌまテケ/ひ;ちせ}2る░:オ-3せよ🐱2し/こ:オ-/せよ🐱0し3こYAうソこo+3イムよ🐱-ま🐱0し/こAちめx8😐よ🐱1ま🐱/ケ2ひ;ほせト+る░Dよか-し-こYAよか*まか,ヤ+ツ|<tiaYl^ちせうソへLすいyめせよか3まち*し-こYFよか/し/⌂<tiaYl^かせよか2まか1
fS	$b░:オ-せやツニˇo,*░_Iちxkg]{x_ek{キエˇ:∧{-カもNふゆヘAノˇOノひ;ほx!😐}+な{.ミケ+
iO	$b░;ちx!😐し-こ:いセx!😐やツニ▒そn(Z<✽ホˇ:∧{-/ˇ?░?し,オ-0x={ˇao~?tqこJをyし1⌂?tq⌂?tp웃こJっ2웃x8yうねた⌂?tqア3りっ2xfb]✽まこJ●ふ+🐱-ユay
ic	$b░;ちx8😐4.はd<すツ▥.ひ:🐱ちんnZ✽オ◆え42はbAすツ▥2ひ:オ-せし-こ:い⧗+せ},●░:オ-せよこ]eまこ]pへ?{ツケ,ひYiト/★♪3い⧗0xYも,ト-ˇo+0░o+0キク░Yiい✽-せよアまほひo+0あx8yト,ひYiい✽+せト*ˇ[iホヤ*は`^すヤ,ヤ-ツヤ/ひ[iや,★♪3い⧗0xYも,や*ˇ[iノXp~ntQ∧✽,ホニ*ツニ,ひYBや/はbaすニ/ひ:い✽3せ4.0ˇA░Aキˇo+-░o+-🐱りひ:オ-せ4.+ツ▥.+ひo+-たム4..ˇ:∧⧗1▥..ツ▥.0ひ:い⧗1せ4/.カもq~YDtq⌂YDtpかラy웃マpかラyりカもrふ*2マaり●░dい⧗2x@yは^qすはbYすツ▥/.ひ:い⧗◆え4/2はbcすツ▥/2ひ:いセx!😐∧+ツ▥0+ˇA░AキカもYOらマYO🐱りxfYqyはbZすひ:オ-せ∧1ツ▥01ひAち0x$y🐱せ41+はkg]すx]f{5-tZ=tZ^ユ>yˇZ^♪-こZ^り▥1+●░Yn🐱ゆx]YyひG⌂RハZx8😐うyこo++ゆ413ˇo++ホ●}すい⧗3x@yˇ_WZ^_hナモ2テんmYヨカもoqらツ▥13●░[?た(*2ユ^y★♪3いお◆Yも,42-はb^す▥2-ˇo+.らこo+.🐱りxfYqy
io	$b░;ちx8😐4.はd=すツ▥.ひ:🐱ちんnZ✽オ◆え42はbBすツ▥2なソ3ミひ:オ-せ}-は]nすツケ-ひ:い⧗+せト*は[Yf^kYす●♪///x`a{なろ*ミなろいろ+ほ,🐱+2xK⧗ツヤ*ひ:い⧗◆えネこo*ほ/◆8😐ト/は[Yf^kYす●░o◆`a{ツヤ/ク░:い⧗◆えネこo*🐱2◆8😐ネこo*か*/をyうおこAちx$y🐱りまたひ:い⧗◆えト3はb;すヤ3●░Jx_ek{サこYgx_ek{ユYf^kYyは`]すなろ,ミは_[すはタmすは_]すひ:い⧗◆えや2はbも*ニ2は]kすなろ-ミは]jすは[@すひ:いセせ4.1ひYi4.0はbjす▥.0▥/.ひ:い✽3せし-こ:い⧗1せ4/+●░Jx`Y{は_Rす▥/.ひ:い⧗◆え4/.はb=す▥/.ひ[i4/1はbiす▥/1
fm	$b░;ほせネあちx8😐やるとxbK{ニると🐱せよい✽1.まい✽1/x={
cR	$b░;アせやる░[Dニひ;ちx8😐∧る░Z;▥0ひ;かせ43ツw[Cす▥3ツ0{3+x={オ3,x={xYkkYry
cY	$b░Iゆ}0は[eすˇZDそ^fimrす▒そZD{らq2め◆[も+▒そZDyらqYめ◆[も+▒そZD✽らq-+めユも+ˇa@░YqヘqノˇdI♪/1んmY▤うyア.んmY▤し-た🐱りなy30ミひ;かx8yし-こ:オ+◆えまこ^g]フ`}-は`bすケ-●らq-+めヒ-+めヒ+,めxナehY]✽ˇaAホケ0ˇ]^ノˇIふヘeふゆˇZ`ふゆˇ][ホ★♪-◆lmY▤ト.ク♪-+んmY▤ヤ+ˇ^fそ^fimrす▒そ^fセふ▒そ^f{3ふヘbふは[gす
iF	$b░Lウ8😐し,マNゆし.こd⌂eコt[jxYlきけやツニひGウえ∧ツ▥0ヘ;~eコtEこY;こG웃xfフyˇGら●モ-xY?{ひY;⌂eコtEx8😐}1ˇ:∧{*2ˇ[kふˇ[ahb[^ノˇ[lふゆˇo2ホな{*3ミケ1
jB	$b░Lウ8😐し,マNゆし.こd⌂eコt[jxYlきけし-こGたムやるらニク░G⌂Y_tdH⌂MtZOりxfフyれ{たム41るら▥1カMtZO~MtZOサˇG░Gありなy-/ミると
dD	$b░YA}*れ{42▒やtn(Qto+3ホˇo+3░o+3キひo+3こdDx8y41ヘAノ▥1▥2ツゃケ*
ja	$b░Y^ゆやツニク░YBヘB∧y2⌂Y^tqち웃⌂Y^trち웃x=✽な{23ミは]jすな{3*ミヘBと
ge	$b░Yiい✽-せやˇo+,ホニひYi∧▒やtn(Qハiホ▥0ヘiノˇo2モ2テんmYヨˇo+*モ2ほ.んmYヨ
ie	$b░Yiし,こo+,ゆし-こ:いセx!😐し,へrすゆし-こGたムやツニヘ;~RtEこY;こG웃xfフyˇGらˇo+.♪-*●ふ0xY?{ひY;⌂RtEx8😐}*は_Pすケ*
cl	$b░ZBゆまこIやツニクそcPす❎y∧y32んieb▤❎✽ふゆ❎お}y❎ねふれね█おx#{ム}/❎⧗やおねれ{シせ}-❎✽ホケ-❎ね}ねキ▥2れ✽ゆ}2クらx]`^▤メ-せう⧗🐱🐱x]`^▤xfYqyま🐱ケ2★らx]`^▤メ-せう⧗🐱x]`^▤あせト+ツヤ+XoらXoらXi}ろXi}ソ❎セふク*♪.れセあ*ムや0★やtn(YNセや+❎ソ}ソか█セ🐱りxVy웃ニ+★やtn(Zoセや.❎ろ}ろか█セ🐱りxVy웃ニ.❎セ}セキヤ1ク+らク,ふク-♪0れ{,あ-ム4./★~ntQ5-taZ{,エ4.-ク+と+かあ,🐱りxVy웃▥.-ク,と,キニ3ク.♪/x]`^▤★らx]`^▤ウえ4.3ク.と▥/-★らx]`^▤メ-をy4/-ク/∧y33んieb▤ク.と/こ;あ.xfYqyエ▥/-ク.とあ.xfYqyク0と█ソ█ろ⌂nハ`またあ.たあ+🐱xYkkYrろク1ふク2♪2れ{1あ2ム∧-れ{1イx!😐う⧗あ1x]`^▤5-{0{1x!😐∧+●と15-{0{1xYLy▥0+ク1と1キ▥/1★らx]`^▤メ-x!😐∧0●らメ-xYLy▥00
dw	$b░ZK4.は]cすˇZKノ▥.は`eす●}すいセ/x@yˇdAモ2🐱3んmYヨ●}すいセ0x@yˇd♪2*⌂eコハ:🐱エいセ1エ🐱0りx]gyカもYOらカeコtZn∧セ2x={ˇ]:ノは[CすカeコハR∧セ3xZe{●モx]B{●}すオめx@yは]sすˇo+2ふ★~ntQオ*エト+ˇo+2ノヤ+ˇo2モ2テんmYヨひo+2ト/は`hすヤ/
gu	$b░Z[ゆ∧★~nハ`ゆまこDまこYiし/こ;かせよこo+2まこYAまこYFし1こ:いセx!😐ネこ:オ◆!😐し/こ;🐱せよへrすま+こ;かせし-こ;アせネこd⌂eコt[jxYlyま*こ;ちせし-こ;ほせうyこYaへ[{4/ˇナpYk]W_モ2テんmYヨるふゆ▥/▥0ク♪3オ/3xYも,ひZ[ゆ}1れ{ゆ}+るふゆケ+ˇZ[ホˇZMノˇ_;ふゆˇ]]ふゆˇ[mふ▥1*ひ]]ト/ˇ[n░[nキひ[nか,/をyト,ツゃヤ,ˇ]]ふゆˇZMふ▥..ひ[mかムや+れ{ト3ˇ[m░[mキヤ3ツゃニ+Xoモ2ほんmYヨXoモ2ヌんmYヨXi}✽Xi}yれきけうyみゆや2ˇ_;ホニ2ひ_;ネぬみx!😐4.+ˇZM}yよ🐱まか▥.+れ{ゆし,こZMゆ4..ツゃ▥..❎⧗~nハ`ひZMかせネシちせ4/+ˇ]]ホˇ[nらは[Fすツゃ▥/+カnハ`ノˇZ[ふゆひZMかせ4/0▒やtn(Zo⧗ホ▥1*▒やtn(YN⧗ホれ⧗🐱せ∧,カnハZ♪/*カRハZ♪/*カeコハZ♪/*▥1*れ⧗かせ∧/カnt]Dホ▥1*れ⧗ちせ∧2カnt]Fホ▥1*カnt_:ホヘ^∧{/1マqマrx=✽は[eす●}すオ0◆@y▒そv3ホツゃ
ka	$b░Z`4.ˇZ`とほx!😐ツ▥.❎y∧✽+*こYP🐱りほチサxhk]yア,りれyウえ42ˇZ`ホ▥3ヘP}y
kl	$b░[pゆやツニは[Yf^kYすは[ebiすな✽/1ミ★らq/_++xi^^も+っせ43な✽/2んieb▤xタ{▥3クやtdct[p❎yふ,/あx#{ほチりな✽/3ぬあへ✽
kk	$b░[pネxmbf^すこdJx8😐やˇ[pノニひ[pゆネこ]P🐱エ42ˇ[p░]P🐱x]^ebyˇdJそmbf^すア웃な✽/0ミ▥2
eT	$b░^g]フ`やツwcFすニひDゆ∧るふゆ▥0クモ2テんmYヨ❎yとうyこ^aゆˇ^aと❎✽░Dカ-tS~-tSキ★~-tZCト+れきけ}/ツゃケ/カ-t]M~-t]Mキカ-tZY~-tZC⌂-t]Mエ★~-tZYト*ツゃヤ*ヤ.★~-tSか◆6yト.ツゃヤ.★~-tZ>オ++せト1は`Cすニ/★~-tZ>いy*0せや-★~-tiaYl^ちせや+なy*2へLすユMyニ,は`Eすニ/▒そn(Z<おホ●~-t^g]フ`x]H{ツゃ
jk	$b░^g]フ`やツwcHすニひDゆ∧るふゆ▥0は[Yf^kYすはタすひ;アせ},は`Jすは`Kすケ/●░JこYgユYf^kYyはa_すは[Yf^kYす★~DtZYト+ひ;アせ}3●~DtZYx`M{ヤ*●~DtZYへ<{ヤ+ツゃ
jM	$b░^g]フ`ゆやるふゆニク░a?❎y♪3いy1/xYも,★4にS🐱/めをy42カ+tS4にSキ▥2★4にSた🐱/りせ},●らq-+めヒ-+めヒ+,めxナehY]✽なy10ミケ,★4にYpかx8😐ネょYpち,をy}/カ+ハp4にYpキケ/★4にSっめをy}2ツゃケ2れyや.★4にYpち,x8😐ト,は[Rすニ-★4にYp🐱せや*カ+ハpモ❎✽░^g]フ`オ.◆えよ🐱し/こ^g]フ`いyめせよかまち●♪-,ち,x]`^▤🐱み🐱りんaeきZhkきYLy★♪-,x]`^▤ヌせト3●♪.x_c{ヤ3ニ-★4にS🐱/めx8😐ネょYpウえや-カ+ハpふニ-ニ.ツゃ
jO	$b░^g]フ`ゆやるふゆニク░a?❎y4にSなy1-ミ●らq/_/.ウihd^y●らユel{❎✽ふ❎⧗ふ0れ✽シム}.なy12み5-t`O✽へ✽❎✽}✽キケ*れyウ8😐ト0●らq0め*ヒ2め*ヒ,め◆f^f[ir✽れyち◆6y}3●}き`R{ケ3れyテめをyト,●やt`Pt^g]フ`ぬちめラき_ek{キエメ2っち*イ.ユQおヤ/れyっめをyト/なy13ミヤ/ヤ0なy2*ミ★4にYp🐱0をyや*●ふ+.イぬ🐱/めx8😐ネょYpかをき^>✽ニ*●らxタ{★4にYp🐱0x8😐ネょYpち,をyや3❎おら❎ね♪1れお█ねムや2●ふ+-ょYp🐱/り🐱█おちx$y웃チ웃か█お웃ょYp█お웃んフ{かチ웃スxil^m✽❎お}おキニ.ニ3★4にYpち,x8😐4.,なろいy2+テ0🐱+2xK⧗▥.,★4にYp🐱せ4.1なy2,ミ●ふ5-t`Pt^g]フ`ほエ5ゃユH✽●らxタ{▥.1ツゃ
cC	$b░_mゆ4.な⧗ヒ^め*ス+3,xZf✽ˇ_mホ▥.❎ねやtaM{❎⧗}⧗し-█ねちエ●らq/_/.ヒ^◆ihd^yなお█ね🐱エ█ねかエシ█ねほエぬみ█おし-█ねほエへろ●らq/_/.ウihd^y
jY	$b░aA4.な✽*,ミˇaAノ▥.ˇaBそ^fimrす★♪-◆lmY▤}-ク♪-+んmY▤xhk]{れ{テ1をy}*クとち,웃ケ*クとテ-り▒やtaB{ホ▥/❎y♪.ユf{❎✽♪1ユf{❎⧗♪3ユf{❎おモ0ユf{❎ねモ,ユf{❎ソふ3ユf{れソよこゅうおこIちx$y🐱せや.ひ]^ネxmbf^すこ]^をyや,ˇ]^ノ★♪0x]`^▤イx!😐う⧗アx]`^▤かムト/●♪0イxYLyヤ1はcQすツ❎ろ░YPは[gすヘP}ろˇ][ホニ-ˇ]^そmbf^すた(-웃ニ.れyまみま█おま█ねや1ˇ]^ノニ1れyまみまシま█おま█ね4.*ˇ][ホ▥.*ひゅゆし-こIイせ4..❎y}yま█お❎✽}✽ま█ね▥..ひゅネこIアをy412ひI🐱せ4/*れyまみま█おま█ね4.3●}yよ🐱し-みよかし-█およちまほxdY{▥.3▥1*ひIほせうyこZ`ゆ∧1れお4/1ひYbほム4//ˇZ`ホ▥/0ヘb░Ybほり▥/1れねネこYbスム∧*ヘb░Ybほ웃▥0*れyうおこYbほx$y🐱x!😐∧-ヘb░Yb🐱り▥0-れ✽うおこYbほx$yウ!😐∧0ヘb░Ybキ▥00▥1*れね41*ˇZ`ふゆ▥1*ひZ`411れ⧗41/ヘeふゆˇZ`ふゆ▥1/ツ▥11▥12ひIアせよこゅ42,●}yみシ█お█ねxd]おツ▥2,ひIちx$y🐱せよこゅ}めれ⧗43/ひIほせ43+ひYbイをy43*ˇIふは[gすヘP∧✽*-こYbxhk]yち-り▥3*▥3.★やハ=ハPメエ43.はa]す▥3.▥3/ひI🐱せ432ˇZEら5-ハ=ハP🐱エイ.りこ[sっ2りxfb]✽▥32ツケめひゅ}*3れ⧗}*1ひIイせ}*/はcOすケ*0ヘeふゆケ*1ツケ,*れyみx!😐}+,ˇI░Iぬネたかりまた웃イx$yキケ,*れ⧗},*ヘeふヘbふˇZpふひI🐱せ}+3は[gすケ+3ケ,*
gw	$b░aqゆ4.ˇaq∧{2/xY>{ˇdE∧{20いお2🐱ゆんiebm✽▥.ひ]]}*ひ[nほ/をy42●░[nへB{▥3な{21こdEちこ[nほ/りイ◆)き_ek{キxfフyエっイ.xZl⧗ケ/ひ[mかム}.な{,,こaq⌂nハ`エこ[mエっイ.xZl⧗なろいお0テ0🐱+2xK⧗ケ/●░ZMユH{
dI	$b░nxmri^{オ//x!😐やˇn∧{/0へfimrすへfimrすへfimrすへfimrすx=おニ★~nハ`うお⌂nハ`あ🐱りx!😐41▒やtn(Zotn(Y`ホカnハ`ノ▥1★~ntZ<あ🐱りエうね⌂nハNあ🐱りエゆうね⌂ntZoあ🐱りエゆ}*カnハ`と🐱りケ*ˇeコ░eコまへfimrすカRハZ~nハZカeコハZ~nハZ❎yとキユG{れ{🐱せ}1カRtE}yヤ+れ{かせト*カeコtE}yヤ+カ]QtE}yˇOノヘ^~nt_:う⧗オ/1マqマrx=✽ま5*ˇZ[ふゆˇナpYk]W_モ2テんmYヨ
fo	$b░o1ウ8yし0こ;かせうyこ^`ゆやるふゆニˇLらこLりˇo1♪-*カもNふゆ●ふ2xY?{❎y░Yfまへfimrす❎✽ふれ✽ぬx#{ム}.クやy✽カ+ta>ホ❎✽}✽キ▥3ツゃ
kd	$b░ゅかせ}*れ✽42ˇZP░ZPキˇ_>そmbf^すひZPちx8y41ヘeふ▥1▥2ツケ*れ⧗█おx!😐}-ˇZpらこZpシネた🐱りまキスxfb]✽ケ-れ✽や+ひZpウえ}1ヘeふゆニ*ひZpスせト,ヘeモˇZPふˇ_>そmbf^すニ*ひZpヌせや*❎ねふ❎ソ♪0れね█ソムト3●モ.█ね웃ウYLy❎ね}ねキヤ/ニ*ニ+れ{ぬせや.ツニ.❎ろとネた🐱りま🐱ひZpウえし-こZpイx8yや2ツニ2❎ね░Zp❎セ}ねユG{れね🐱せし-█ねイせ4/-ク*∧✽-1んieb▤ク+モク,ふク-♪0れ{,あ-ム4/+★や{v+,█セせ4.3ク+と,▥.3ク,と,キ▥./❎セと*あ+█ろ웃🐱りアx$yキエ▥/.❎セモ/█セ█ろか/チ웃メめxfb]✽●モ.█ね웃█セxYLy
ke	$b░ゅかせ∧はd_すはmbf^すこ_>りち*チ5ゃx`Ryはd`すツ▥0な✽-2x]O{●░Zpウえx_b{ク∧✽-3い✽.*🐱ゆんiebm✽❎yふ❎✽♪2れyみムト/❎⧗モ*ぬ🐱りメチ웃❎お░Zpぬせな✽.+シ█およ🐱まウ^✽れお}2な✽.,シへyケ2●や{yテシ█およヌまイxH⧗れyイムト-❎ね}yユG{xmhlmk{ぬ🐱せし-ぬイせよオ,2まオ0,x((y●}ねっ*█ねx#{ほチりシ█およメま🐱-xH⧗ヤ-❎y}yキケ+な✽.-ミ
jh	$bそ^Mす4.ˇ[bホツ▥.ひ[bト*ˇ[bふゆˇ[Nらˇ]Jらˇ]Kふ❎y∧y,.んieb▤❎✽ふれ✽ぬx#{ム}0クやy✽▒やさ+モ2あんmYヨ❎✽}✽キケ+ˇナpYk]W_モ2テんmYヨˇo+*モ2ほ.んmYヨツヤ*ひ^bうyこYFゆネこ:いセせト.●~<tiaYl^x]I{ツヤ.★そ`nすト2▒そv3モ2テんmYヨツヤ2ˇ_p░_pキXo♪3テxYも,Xoモ0か0xYも,Xi}おXi}⧗ひ:オ-せや3れ⧗や1は^Oすニ1ツニ3ひYF4/+れ⧗4.3ˇ^d░^dキひ^dこa=x#{x8y4.2Xp~ntQ∧y,0ホヘFノˇo+*モ2ほ.んmYヨ●~<tiaYl^x]I{▥.2▥.3ツ▥/+ひ:いセx!😐し-⌂<tiaYl^ちx8😐4/.ツ▥/.ˇA░Aキ❎ね~eコハ:ちエカ0t`@~0tqXp~eコtZn∧y-.~eコtZnいセ1エは`fすカMtq~eコtZnオ,2エメ웃カMtr~eコtZnいセ1エ🐱0りは^Kすˇo1らこo1🐱りxfYqyカもYOらマYO🐱りxfYqyれお∧1は_hす▥01は`gすひ:いセx!😐41+ツ▥1+れ⧗うyこOゆ41.はc;す▥1.カMt_=ら⌂Mt_=🐱りxfYqyカMt_<ら⌂Mt_<🐱りxfYqyひOよシ413はcsす▥13ひ:いセx!😐42,ツ▥2,はcrすひ:いセx!😐420ツ▥20はcmすひ:いセx!😐43*ツ▥3*ひ[b43-ツ▥3-ˇ^c░^cキひ^c⌂Y_tefx8😐}*,ˇ^cら★やt]LtZ^ウえ}め❎ソそkg]すx]f{5-teコ(Z=tZ^ユ>yカ1torら(,ケめˇZ^♪-こZ^りケ*,❎ろふ❎セモれろ█セム}*2▒やt]Lろら5-t]Lろ🐱りxfYqy❎ろ}ろキケ*.●░Yn🐱ゆx]Yyは`sす●░[?ウ[^yは]sす
iR	$bとちせやツ0{/-x={ニツ0{/.x={
he	$bとほx8yや●らq2め*たっ2xf^f[ir✽▥.●やtda{ヒ2め*っ2xZf✽●らq/_/.ヒ2◆ihd^y❎⧗ら❎おふ/れ⧗█おム}+な✽//シスx$y🐱0チシスラき_ek{ぬみシへね❎⧗}⧗キ▥1●らq/_/.ウihd^y
jg	$bふ3いy22xYも,4.は[Rすツゃ▥.
ey	$k~もNネこdこYDxYly
ec	$k~もqス웃ょqりょpかラき'きコl{か0をyよ,マrス웃ょrりょaかラき'きコl{か0をy
fQ	$k∧{,ょqキょrま🐱+-ょpかりょaまスx=お
fh	$k♪0x]`^▤イせま1イx]`^▤た🐱りx!😐よ*ち+x]`^▤🐱あ🐱りんaeきZYg]yウ!😐
dm	$kとた(/をyよ🐱し1あた(2をyよかまち
gP	$kとほラyかxVyぬほラyかxVy웃んjk▤ほチ
gN	$l}y4にq⌂<tq🐱.웃ょqょp웃xfb]✽⌂<tqり🐱.り❎✽4にr⌂<trっ웃ょrょa웃xfb]✽⌂<trりっりツ+yぬチみみチ웃ち/ち/チム
dU	$l}y}yし0あうy🐱x]`^▤ま🐱❎✽とうyかx]`^▤また❎⧗とうyちx]`^▤また❎おとうyほx]`^▤また❎ねとうyヌx]`^▤また❎ソとう⧗ウ]`^▤メ-をyうyスx]`^▤ま🐱ˇZBふゆˇIノヘCノヘFノˇDノˇ^g]フ`ノヘqノˇa@ノˇZDノˇZKノˇ_mノˇegノˇ^;ノˇ:∧✽め●らq-+めヒ-+めヒ+,めxナehY]✽は]eす❎ろふ❎セ♪.れろ█セムや*▒やtn(Z<ろ}ろぬをy▒やtn(YNろ}✽か█ろ🐱りxVきZYg]yウ!😐▒やtn(Zoろ}⧗か█ろ🐱りxVきZYg]yウ!😐❎ろ}ろキヤ.ク*ふク+♪0れ{*あ+ムや1ク,やtaZ{*▒やtn(Q{,}ねかあ*🐱りxVきZYg]yウ!😐ク*と*キニ,カnハ`}おウ8yネ█おぬムよ█おま5*★~ntQい✽+エ4.,ヘiノˇ[i~ntQい✽,エゆ▥.,★~ntQい✽-エ4.0ˇo+,ホˇo++ホ▥.0カnハZ~nハN🐱エよア*まか/カRハZ~nハZカnt]D~nハNかエカnt]F~nハNちエカnt_:~nハNほエれyかせ4//は]pすなy,ミ▥1*れyちせし-ぬほせ∧-は[Sすれyほせ∧,ˇ_o∧y+x={は]>すなy,ミ▥0,▥1*れyアせ41*な✽*+こnx=き^N{カZNtiaYl^ふ█ソxfYqyれソかせ∧3は^Oす▥03▥1*ˇZBホˇ_WZ^_hナホˇナpYk]W_ホˇo2ホˇ^aホ
ch	$l}y}yまあ★やtn(Q{43れ{ぬをy4/●とキぬユay▥1ヘAノˇo+3}yキツ▥3ヘA░bFˇo+3とˇdD}yまあˇ_WZ^_hナモ2テんmYヨ
fY	$l}y∧お1いお2🐱ゆんiebm✽なお3ぬあま🐱エステ0xZl⧗
cZ	$l}y░:オ+◆えし.こYC5ゃせ●とまち+.+/んkYg]{●}すい✽0-x@yˇdモ.イ웃🐱.0🐱0りx]gy●}すい✽0.x@yヘM∧{.1x={オ.2x={xYkkYry❎✽ふ❎⧗モれ✽シム},XpやハM✽∧{/+}✽x_f{❎✽}✽キ▥2ヘ:∧✽0/xZe{ˇZ]∧✽00xZe{ˇ]@∧✽01xZe{ˇZZ∧✽02xZe{は]Aすˇam∧✽03x={ˇ]E░amい✽1◆={い✽1+x={xYkkYr✽ヘa∧✽1,x={●}すい✽1-x@yれきけト/は_eすな{+-ミヤ/ひYC5ゃx!😐ト2●♪-x]B{ヤ2●░YM🐱エオ/+エウ]Ryˇap░Y:ちエ●ふイユayヘCノ
gJ	$l}y░DXp~ntQ∧y*.ホˇDノカa:t^Pと●░a:へN{れ{42ˇD}y▥2
kE	$l}y♪2xkg]{x_ek{❎✽ふ❎⧗モれ✽シム43❎お}yスラyな✽2.ょqか웃ょrち(/り█おユhl{🐱(.チ█おんフ{🐱(.チx=おへG{❎y}yキヌxkg]{x_ek{웃スx$y❎✽}✽キニは`rす
dO	$l}yとオ.◆えよたし/あいyめせよ🐱まか●}yキx_c{●とxcE{
fj	$l}yふあ🐱りんaey★♪-+x]`^▤ぬxZYg]yウえ4/●♪-+ち+x]`^▤ぬxZhkきYLy●░]PあxY]]y▥/
ku	$l}yふい✽10ょqょpかラy웃ょrょa웃イ웃ょeiまょPx=⧗ユ>y★4にej∧カ|q4にqょp⌂|pりかラy웃カ|r4にrょa웃か웃●}yい✽11x@yケ*★4にFいセ1せ}*カ|q4にq⌂|pりかりカ|r4にrょaかラy웃⌂|aかラyりケ*カ|a>░Lウ6y●░Ynぬx]^eyカ|Ykと●}yい✽12x@y●░YfぬxY]]y
hd	$l}yやハ=ハP❎✽}yヌエ❎⧗}yスエれ✽🐱+せ},れ{42●ホぬほエx]Ny●}⧗x]H{ケ*ˇI♪.ヘb}yテエツケ,●ホぬほエx]Nyれ✽🐱-x$yウえ∧+れ⧗ウえト/ひ;ちせネみ🐱-せト-❎おふ❎ね♪-れお█ねムト,●ホx]={❎お}おキケ2ヤ-ツヤ/ひ;かせト2は`iす▥0*は`^すひ;🐱せや,ˇo++}⧗かせニ,ひ;🐱せネシかせや1ˇG~RハZˇo++ホˇo+,ホニ1ひ;ちせし-こ;ほせ4//❎ソふ❎ろ░;ちせよイまちれソ█ろム4..●ホx]={❎ソ}ソキ▥.*ひ;ちせネシかせ4/.ˇA♪-めは_lす❎セふク*♪.れセあ*ム4/-●ホx]={❎セ}セキ▥.3▥/.▥0*ひ;アせ∧*ヘFノˇ^bふゆXp~ntQ∧y,0ホ▥0*ケ,2れ✽🐱せ∧1●}すい✽++x@yヘ<らヘEふは[Fすケ,2れ✽かせ42,●}すい✽+,x@yヘFノカnハ`}⧗▒やtn(YN⧗ノ▒やtn(Zo⧗ノˇZ[ホˇZMノˇ_;ふゆˇ]]ふゆˇ[mふひ;アせ42+ˇ^bふゆ▥2+ケ,2れ✽ほせ420ˇA♪-めは_lすケ,2れ✽アせ}め●}すい✽+-x@yˇ[lふゆひ;かせ43/ˇ:∧{*2ˇ[kふヘ;~eコtEな{*3ミ▥33▒そn(Z<✽ホˇ:∧{-3●らq-+めヒ-+めヒ+,めxナehY]✽なy,ミケ,2れ✽イせ}*/Xp~ntQ∧y*.ノヘAノな{++5ゃユMyケ,2れ✽ヌせ}*2な✽+x`F{ケ,2れ✽スせし-みテせ},+ヘFノ●}✽スせよかまちx]I{れ✽テせ}+.なy*2シユMyケ,*れ⧗🐱せ}+2カ<tZ_~<t[oは`Eすケ,*カ<tZ_~<t[oはcjすケ,2れ✽っせ},1ヘi}⧗ˇo+0ふˇo++}⧗い✽-せˇG░o++よ⌂RハZまたケ,2●}⧗x]H{
iC	$l}yらあか1◆'きfYqyれyイ◆6y4.るら(/ぬイ◆)yチ▥.れyっ◆6y41るら(/▥1るら(/た(/🐱ぬっ*りイ◆)きfフyチ웃
cN	$l}yモ.サx]`^▤❎✽∧{/2んieb▤ツ+yウ8yよぬま5-✽{
cm	$l}yモ2あんmYヨ❎✽やt^f{❎⧗}yよ.みゆま+あテx!😐ネあ🐱3x!😐ネxmbf^すみx8😐▒やt^f{}yうソシネxmbf^すた(+/웃まみま5*ツ+⧗し.ぬゆよ5-taB{し,🐱ゆ
dY	$l}✽}yイ*웃ほ/0x$yカ+tP}✽か,2をyよ🐱し-た🐱り❎⧗}✽か,2をyよみし-ほ/0みりカ+tq4にZSょ[;ょZSりシチか,2ラy웃
fR	$l}✽░YR❎⧗ふれ⧗みx#{ム43❎yや✽⧗★4にq⌂|qx8😐うソょqょp웃⌂|q⌂|p웃ム41ツ+y▥1❎⧗}⧗キヤ
ky	$l}✽と⌂?tqり❎⧗ふみみチんjk▤xfYqy❎おふ(,シxfフy❎ね∧{,⌂?tqみシラy█おチ웃⌂?tr⌂?tp⌂?tax=お❎ソ░Z]ちエ❎ろ∧{,⌂1tq⌂1trヌ(,り⌂1tp⌂1ta🐱.(.웃x=お❎セ~?tq⌂1tq⌂1tp웃をyうお⌂?tq⌂?tp웃⌂1tqx8yれねこZ;へlyし0█セゆネ█ね█ろxZiy}+カ?tdKホるふゆケ+カ?tq~0tqカ?tdKふゆツ+✽xコl{🐱(-をy
ak	$l}✽ふゆれ{テせ41★♪-◆lmY▤∧❎⧗♪-+んmY▤❎✽}✽し-シいソせし-シいろせヤ▥1❎おモ2あんmYヨ❎ね}✽うy█おゆし.█おうy5-さ,ゆ▒やさ,}おツ+ね
cE	$l}✽やtaO{❎⧗モた(32チ⌂-teYラきljk▤❎お∧✽/⌂|q⌂-tpかラyり⌂|r⌂-taかラyり⌂-tp⌂-ta⌂|Pシチ⌂-ハH⌂|eZま🐱チx=ソ★~|e[∧●░Yn█おxY]]y▥2●}おへG{は`rすツ+お
gX	$l}⧗∧y2-いy2.いy2/いy20x=⧗❎✽}✽まこ^g]フ`❎お♪0.みx#{イチり❎ねふ❎ソ}✽x#{れね█ソムト1❎ろ}✽█ねxhk]yれろテ1x8😐}*❎ろ}ろち,りケ*❎セ}⧗█ろユak{エク*ふク+♪/れ{*あ+ムト/ク,らク-♪.れ{,あ-ムト-れセあ◆hk]yイ.りほあ,りんaky🐱xZYg]y🐱せト+ク.}お█ね🐱りっチ웃あ,かチ웃アあ*りかラき_ek{웃なy21あ.っあ*かチ웃🐱-あ*かチ웃ぬ🐱+あ*かチ웃あへソヤ+ク,と,キケ0ク*と*キケ-❎ね}ねキ▥/
dJ	$l}⧗ふ❎おモれ⧗█おム}*❎ねモ+シ🐱りち*チ웃❎ソとシせうおこIよメまっまアな{22█ね█ソへ✽❎ろ}⧗🐱せよぬまみ●}ろ█ね🐱/웃█ろx#{かチりス.こIよメまヌxH⧗❎⧗}⧗キヤ
R	$l}お}おまヌ❎ねとx#{ほチほ웃なy23みシ█ね█おあぬへソ
fO	$l}おやtaN{❎ね}おメ◆6yよかま🐱なね█おぬみ█ねシへね
cX	$l}ね∧{0,❎ソそ^fimrす❎セといお.🐱ゆんiebm✽ク*ふれ{*█セx#{ムト+❎ろやセ{*ク,}ろいy11🐱ゆんiebm✽ク-ふれ{-あ,x#{ム}1ク+や{て-れねx#{ウ8yうセ█ねx#{あ+x#{웃キシx8y}.●}ソ█ねxY]]y❎ね∧{0,ケ.❎ね}ね█ねx#{ウ8yよいy11まオ0,x((yあ+x((yク-と-キ▥2●}ソ█ねxY]]y❎ね∧{0,ク*と*キ▥.ク/}ソク0ふれ{0あ/x#{ムト3ク.や{/{0●と.ほ█おあ.x#{かチりxfYqyぬみxH⧗❎y}yヌ웃ク0と0キヤ-
ff	$l}ろ∧y3*みx((yいy3+x((yシx((yいy3,x((y●}ろあ█ろx#{かチりぬ🐱+xH⧗れお4/なろいy/0█ねキあか◆'きfYqyぬ█ソネたメりまヌ웃xK⧗▥/
dP	$l~ZNtiaYl^とかxfフyカ<tiaYl^とカ<t[oとちせよテ33し.⌂Y_tZ_イユG{チカ<tZ_~<t[o●░<いy-◆@yヘfそ^fimrすˇ[cそ^fimrすˇa;ノˇOノˇ^bふゆˇ[bホなy*0あユMy
iE	$l░:∧{*1ˇo,,とˇo,*░_Iちxkg]{x_ek{キエ●モ+xY?{
fs	$l░?∧✽2-こAち◆&き=y●♪1メユay
cT	$l░D∧y*,あx=yˇ^aモ2テんmYヨˇOノˇZ[ふゆヘAノれ{オ++せ}.ˇa:∧y*-こnこGx=✽★~ntQいy*.エ}+は`Cすツケ+ˇ:∧y*/カDtZC░ciヤ3れ{いy*0せト/カDtiaYl^}yカ<tiaYl^}yカ<tZ_~<t[oヘfそ^fimrすˇ[cそ^fimrすˇa;ノれyかせト.カDtZC∧y*1xY>{ヤ.ヤ3れ{いy*2せト3カDt^g]フ`}きmri^{いy*3せよぬまへLすカDtZC~Dt^g]フ`いy*+せよいy+*まいy++xY>{ヤ3ひDよ⌂DtZCや,カDtZY~DtZC🐱エニ,
gL	$l░Dノˇ:∧セˇo+*モ2ほ.んmYヨˇ_ebiWZ^_hナモ2か0んmYヨˇo2モ2テんmYヨˇ_WZ^_hナモ2テんmYヨˇナpYk]W_モ2テんmYヨ
eV	$l░Dノˇ^g]フ`ノは]cす●らq-+めヒ-+めヒ+,めxナehY]✽ˇZKノ●}すいy+0x@yˇL~ZNtLˇeコそ^fimrすカRハZ~nハZまか/カeコハZ~RハZˇ]:ノˇ[Dノは`eすカeコtZn∧y+1x={カeコハRそc:すˇ[Dそ[CすヘR~eコハR●}すいy+2x@y❎y~eコハ:🐱エˇd~ZNtq⌂ZNtrし-⌂|r🐱0りx]gyˇG~RハZ⌂ZNtGxfフyヘ;らˇM∧y+3x={ˇa<∧y,◆Y>{ˇ<∧y,+⌂Y_tZ_x=yカ<tiaYl^~ZNtiaYl^ま🐱カ<tZ_~<t[oˇa;ノˇ[cそ^fimrすˇOノヘFノˇ[bふゆˇ^bホˇ]L∧y,,んieb▤ˇ]Jらˇ]Kふヘ^~nt_:う⧗オ/1マqマrx=✽ま5*ˇZ[ふゆˇナpYk]W_モ2テんmYヨˇo+*モ2ほ.んmYヨ●}すいy,-x@y❎⧗∧y,.んieb▤❎おふれおシx#{ム4.2❎✽や⧗お▒やさ-モ2みんmYヨ❎お}おキ▥.-ˇ_pらˇ]^iehrWlモ2か,んmYヨˇZ^ふˇ^cらˇ[Nらは]sすはc@すれ{ゆ4/2なy,/ミ▥/2★~ntQいy,0エゆ∧+な✽+x`F{▥0+
dz	$l░Jらマqス웃イ.り🐱3,っ2りxfb]✽x_ek{ヘgらマrス웃ヌ,り⌂eコハ@っ2りxfb]✽x_ek{
ex	$l░Jらマqマpかラy웃イ.り🐱3,っ2りxfb]✽ヘg░:い⧗◆えうおたマrヌ◆'きfフyまた
ji	$l░Y<░Y<キˇA░AキひYEほx8😐4/ˇJ░Jたかり🐱3,かラyイ.りこJりかxfb]✽웃▥/ひYEほせネこY<ち◆え42な{3-ミ▥2ク♪3い⧗0xYも,ひYE🐱せし-こYEアせ}/ひY<ほ/x8😐}.ヘE░YEキヘ<らケ.ヤ,れ{うソこYEほx!😐し-こY<ほ/x8😐ト,ヘE░YEキヘ<らひYEアせト+は[Fすヤ+ヤ,ひYEイせや+ヘE♪0カもq~YDtq⌂YDtpかラy웃マpかラyり●░dオ3.x@yXp~ntQ∧✽1ホカnハ`ふˇ:∧✽3ˇo+-♪3*ニ+
cn	$l░Y=∧✽*3xY>{ク♪0x]`^▤イせよち.し,アx]`^▤ˇ[sふ,2❎yふ❎✽░Y=x#{れyみム}2❎⧗やハ=yˇ[s░[sシ🐱エか.웃xfYqyれ⧗ヌエウえうおシほエこ;せ}+ヘP}yケ+れ⧗イエウえ}.▒そw0}⧗アエケ.▒そw+*}⧗ヌエ🐱+x!😐ネぬあムま*シヌエ🐱+せう⧗シテエx_a{▒そw++}⧗メエよ🐱+まア❎y}yキ▥/★らx]`^▤メ-せト+ヘPふx]`^▤ヤ+ˇZEら5-ハ=ハP🐱エイ.りこ[sっ2りxfb]✽
gM	$l░YFとˇ^dふˇa=∧y,1xY>{
gQ	$l░Yhとま🐱ˇZAとよ/こOうおっ1🐱3,あチりし1っ2🐱3,あチりかラyまたれ{4/は[Yf^kYす▥0●░Jx_ek{こYgx_ek{ユYf^kYyなy.2ミ❎yら❎✽♪-れyみム}.●らq/_/.ヒ2*ぬヒ,*チ웃xihd^y●らたっ2っ2ぬかx$yっ2チぬかラき_ek{っ2チユOね❎y}yキ▥3●らq/_/.ウihd^y❎⧗~eコハ:ちエなy.3こZA⌂wqこYhチ웃⌂wrこYhチ⌂wpこYhチ⌂waこYhチへお❎お~eコtZnなy/*こZA⌂/tqこYhチ웃⌂/trこYhチ⌂/tpこYhチ⌂/taこYhチへお●らq+め*ヒ/-めち,◆f^f[ir✽●░Yn5*ア0x`N✽なy/+ミ●らq+め*ヒ[め*ヒ+め◆f^f[ir✽●らq[め*ヒ.-めヒ+め◆f^f[ir✽なろ,ミ●らq/_/.ヒ[◆ihd^y●░Yfっ*ほ2x`N✽なy/+ミ●♪30ち,ち,🐱0⌂Mtqっり⌂MtrユOねひDゆし-⌂Dt^Qいy/,x!😐や0★~<ハIウ8yや-なy/-ミニ-●らたイ.イ.⌂<tq🐱2り⌂<trか*りユOねなy/+ミニ0ひY^4.+な{23ミ●ふ*,ア*🐱2っ⌂Y^tqイり⌂Y^trちりユOねな{3*ミ▥.+●らq/_/.ウihd^y●らq[め*ヒ+め*ヒ+め◆f^f[ir✽なろ,ミ❎ねそ`Zす❎ソやtc<ねれねいね0せ4.3❎ソモマ_qx_ek{ちx$yかチ웃▥.3ひDネ⌂DtZ>いy*2せネ⌂Dt^g]フ`いy*+せネ⌂Dt^Qいy/.x!😐ゆよ+こDし-マYOウえし/こAほx$yかをy4/0❎ろ░YhひDよ⌂Dt_s4/.●░d⌂Dt_s█ろこZAへ=⧗▥//なy//█ソ🐱0x$yスチ█ソ🐱0ラき_ek{スチこZAマq█ろチ웃マr█ろチ🐱0█ろチこo,-こLウ6き^ろ▥/0はタmすク*░[cク+ふれ{+あ◆#{ム∧.❎セや{v++●}セxcB{ク+と+キ▥/3ひDゆうyこYFゆうyこOゆ41/ク,~eコt[jは[Yf^kYすク-~+|r⌂+|a웃こYhチほ웃あよたまこYgりれ{41+ク-♪-*あ-xfYqy▥1+★~もNネこLウ6yネこdあ,xYlyネこGウ8yネ⌂MtZO⌂Y_tdHをy41.なろいy/0🐱こZA⌂+|q⌂+|pかラy웃こYhチ웃こJりか◆'きfYqyあ-ヌ웃xK⧗▥1.▥1/
gl	$l░e^モ2●░eコオ*+x@yカeコハ:∧{*,xZe{カeコtZZ∧{*-xZe{カeコtZ=∧{*.xZe{カeコt^_∧{*/x={カeコt[j∧{*0x={
ij	$l░o*░o*キˇA░Aキひo*ち◆え4/なね*ミ▥/ひo*っ◆8😐}*●}すいね+x@yXp~ntQ∧⧗*ホˇ:∧⧗+ケ*
je	$l░o+*モ2ほ.んmYヨカもq~Otqこar웃カもr~Otrこas웃●░dい⧗2x@y
iK	$l░o+1░o+1キクやt]<to+2Xo♪3いお◆Yも,XoとほエちせXi}✽Xi}yれ✽ネこo+1ほ/x8😐し.みゆよぬ}-ˇo+2░o+2キひo+2こ]<x#{x8y}+は`iすケ,は`hすケ-
go	$l░o+1らクやt]<to+2れ{ほエちせ4/は[Fす▥/
iG	$lそn(Z<yホˇ:∧{+*ヘC~ntQオ++エよア.*また●}すオ+,x@yヘ;~eコtEˇGらな{*3ミ★~ntQオ++エ}+は_eすな{+-ミケ+
jq	$lと░D●といy+,x@yカ+tZC∧y+-xY>{カ+tZY4にZC🐱エ
jn	$lと░YEれ{🐱せし-あアせ4.●░Y<へB{ケ.❎y∧{3/いお2🐱ゆんiebm✽な{30ぬあ🐱りエっxZl✽な{31ミ●♪0.へs{●らxタ{なろいお0テ0🐱+2xK⧗れ{ちせし1あほせネこY<ち◆6y}.❎✽とちせよメ2し3メ2メ,🐱こY<ち◆)きfフyチりな{32みへyケ.れ{ほx8😐よ*こJ🐱3,かラyイ.りりxコl{🐱をy}1●░Jx`Y{ケ1❎⧗とアせし1あほせネこY<ち◆8😐●♪0シよ🐱+まイxタy●ふ+.イ🐱ゆへ>✽な{33ミれ{ほせネこY<ち◆8😐ネこY<ほ/をyト.●ふ+-イほ/こY<りかラき_S✽ヤ.
kg	$lと░ZP🐱せよい✽/+まい✽/,ひZPかせ4/❎y∧✽/-い✽.*🐱ゆんiebm✽ク}きmbf^すこ_>りx_ek{ぬx#{x$yキエ▥/な✽/.あイ.あx#{かチりへ✽
iq	$lと░o+0こYiい✽-せよほまた웃●やtbo{へ<{
ih	$lと░o,-ネたメりし-マpメ웃❎yふ,マqサ🐱3,っりxfb]✽ひ:い⧗◆えネこo*🐱/◆8😐ネこo*か1◆6y4/❎y░Jイ.웃▥/❎✽~もr🐱/りこAか/ラきlフ{ちチ웃ひ:い⧗◆!😐43❎✽モ0みメ-xfb]✽▥3カYBtq~YBtqぬ⌂YBtqりた(+0チ웃カYBtr~YBtrみ⌂YBtrりた(+,チ웃
ik	$lと♪/*こo*かラきfフyなね.マqあへ✽
gI	$lととし1こZA🐱3,こYhチかラy웃❎y}yまイ.❎✽∧y03はeフ^す❎⧗ふ❎おふ0れ⧗█おム}*●とみシxhk]y웃イ.りぬみシキxhk]yイ.りこLチ웃イxeフ^✽❎⧗}⧗か웃▥0
eU	$lととまへfimrすˇn4にnまこn★4にnゆ∧▒そn(Z<⧗ホ●░nいy+.x@y▥0★~nハ`ネ⌂nハ`ほx!😐}*▒やtn(Zotn(Y`ホカnハ`ノケ*★~ntZ<ほエう⧗⌂nハNほエゆう⧗⌂ntZoほエゆ}-カnハ`♪.ケ-ˇZN∧y+/ょGまたょLま🐱ょqまス*ょrx=お●4に^PへO{は[eす
eE	$lととスり❎y}yほり❎⧗}✽5◆えよ⌂nハ`まみ❎お}⧗うおxmbf^す🐱x$yた(/をyよ🐱+まイな{0+あぬ█おへ⧗れ⧗42なろオ0,あっ웃ぬxK⧗▥2
iL	$lとやt]<to+2れ{ほエちせ4/●░o+1へB{ツ▥/●と🐱エあかエあちエあアエxZl⧗なろいお0テ0🐱+2xK⧗
jx	$o4にYJXo4にYKXi}ソXi}ねXo}ねxコl{Xo}ソxコl{Xi}セXi}ろXo}⧗かラyXo}おかラyXiと+Xiと*Xo}yあ*웃ょqりXo}✽あ+웃ょrりXiと-Xiと,ク.と,█ねチあ-█ソチ웃ク/}ろあ*チ█セあ+チ웃ク0と,█ソチあ-█ねチりxコl{ク1}セあ*チ█ろあ+チ웃ク2~Y_tcCかラyると.あ/웃ウ8😐うおあ.あ/りち,*ムうおあ0あ2あ1웃ムよ0あ,🐱0*█ねチりxコl{あ*🐱0*█ろチ웃あ2█セチ웃ムよ0あ-🐱0*█ソチりxコl{あ+🐱0*█セチ웃あ2█ろチ웃ム
gO	$o~<tq🐱.웃Xo~<trっ웃Xi}✽Xi}yXo~もqマpかラy웃Xo~もrマaかラy웃Xi}おXi}⧗れ{}-❎ねやteコ(Z={❎⧗~0tq❎お~0trケ-Xo}⧗ぬりXo}おみりXi}ろXi}ソ❎セふ█ソ█ろx`IきfYqy●░[cいy-+ぬみ█ソ█セラy█ろ█セラyあx=ねxY]]y
jE	$o~MtqXo~MtrXi}yXiとなy-0あぬへ✽❎✽ら❎⧗モれ✽シム}+なy-1あア웃みアチ웃ぬあヌ웃みアチ웃へ⧗❎✽}✽キ▥1★~Mt_=ウ8y}.なy-2あぬへ✽ケ.
ib	$o~もNXo~もqXi}yXiと●ふx_M{❎✽ら(-0❎⧗ふほラy❎おふ❎ね♪.れお█ねム4.3❎ソ~もrマa웃●░dみシへp✽★~もqスをy}/●░dい⧗.x@yケ/★~もqマp웃🐱2.x8y}3カもqふ2.マpりカもoqらケ3★~もr🐱0をyト-カもrふ0カもorらマorxfYqyヤ-カもNふゆ★~もrマa웃メ2x8😐ネマorウ8😐や.❎ろ░dx_K{★~も_rゆうy█ろゆネ█ソメ2ムや*カもrふ*2マaり●░dい⧗/x@yニ-れろや-カも_r}ろニ-ニ.★~も_r4..Xo~も_rXo~もqXiと*Xi}セカもq~3tqマq⌂3tq⌂3tp웃マpりxfb]✽★~もqあ◆!😐4.-カもoqら▥.-▥..ひYRへ▤4.1▥.3▥.1❎お}おキ▥3●}yあx_Nyは^qす
gp	$p~ntQ∧{*ホˇo+2ノˇo+*モ2ほ.んmYヨˇo3モ2か0んmYヨ]=]})do
for r in E(_a(_ut(d,"\""),"\n",K))do
local p=_a(r,"\t",K)if(#p==2)p[3]=p[2]p[2]="q"
_b[p[1]]=function(...)return _b[p[2]](p[3],...)end
end
end
fG={}function q(J,...)local d=fG[J]if not d then
d={}for bX in E(e("$+{ユ:{い⧗+2🐱ゆんiebm✽",J))do
local p=e("$+{い✽🐱ゆんiebm✽",bX)local a=p[1]if a=="j"then q("$lそ+yとかエxmhgnf{キ",p)
elseif a=="w"then for j=2,4 do p[j]=df(p[j])end
elseif a=="p"then p[2]=e("$+{かエいお2んiebヨ",p)elseif a=="s"then p[2]=e("$+{かエいお2んiebヨ",p)p[3]=df(p[3])else p[2]=df(p[2])if a=="i"then q("$lそ+✽とちエxmhgnf{キ",p)end end
add(d,p)end
fG[J]=d
end
local b={...}local i=1 local h={}local n=0
while i<=#d do
local p=d[i]local a=p[1]if a=="j"then i=p[2]
elseif a=="i"then if bx(p[2],b)then i+=1 else i=p[3]end
elseif a=="w"then
local c=bx(p[2],b)local g=bx(p[3],b)c[g]=bx(p[4],b)i+=1
elseif a=="v"then n+=1 h[n]=bx(p[2],b)i+=1
elseif e("$+{い✽3+せし-あいy22せ",a)then
local L=p[2]local f=h[n]if a=="s"then f=bx(p[3],b)end
if(a=="p")h[n]=nil n-=1
if e("$+{🐱エ🐱せ",L)then b[L[2]]=f
else
local c=e("$+{ぬかエエし/みぬかエエ",b,L,_b)if not c then c=_b for g in E(e("$+{かエい⧗+3🐱ゆんiebm✽",L))do c=c[g]end end
c[L[1]==3 and(e("$+{ぬちエエし/みぬちエエ",b,L,_b))or L[3]]=f
end
i+=1
elseif a=="r"then return bx(p[2],b)else bx(p[2],b)i+=1 end
end
end
hJ=_a([[ROM:0:2840	ROM:5665:1233	:	ROM:9033:878	$v*🐱ゆxタヨ🐱/5ゃxタヨあぬみシ█お█ねみ█ソんlikろxタmす	$+{ぬみシシ█おんikねxタmす	f	F	play	lab	walle destroyed	!x:$1|y:$2|w:$3|h:$4	dead	$v'+ちめxfnlb[y	ants_reverse_v1	cinematic	ap:n|v12:t	level5	level3	level4	N:0|S:1	$v1たヌxfnlb[✽	level2	B:1|S:1	au:e|cF:e|N:0|aB:0|v8:f|kH:f|v10:f	x:84|y:80|w:24|h:28	H:0|be:1|Q:0|an:0|v23:f	!x:$1|y:$2	A:splay|v20:n|aH:n|v0:0|cH:44|v24:104|gg:e|gf:e|ld:0	ap:sintro|v16:1|v12:f	intro	controls	delivery	$v*ちめヌxfnlb[✽	!x:$1|y:$2|w:$3|h:$4|vx:$5|vy:0|aO:$6	$+{ぬz'+サみ웃z'+リシ웃█おxナ[m_beeお	gifts	gift_intro	v13	accident	title	A:saccident|v0:0|cF:e	$v'+っめxfnlb[y	x:8|vx:0	vy:0|U:t	f_before	approach	vx:0|vy:0|U:t	ap:sdelivery|v16:1	v8	$v0サほリ🐱1サアリみxナ[m_beeおか*サちリみxil^m✽	$v0サスリ🐱1サみ🐱+xeフ^お	$v*ヌ,っ1っ1ウナ[m_beeおたヌ,っ1っ1あxナ[mおぬほ+ヌ2あxH⧗	
	$+{ほ+ぬヌxH⧗	Next	What the hell is
that doing here?|I didn't authorize
any delivery---|Wait. That's a bomb!|My Gravity Lab---!	|	Dr.Red	$v0*ちん_qy	au:e|cF:e|gg:e|gf:e|aH:n|N:0	$+{ぬみテユbk[_bee⧗あぬシメユbk[_bee⧗	$v*サぬり🐱/z'+サみ웃ぬり🐱/シxeフ^お	$v2サか.ぬテユbk[_bee⧗スサか.ほリメユbk[⧗	land	u	idle	launch	rise	fall	apex	idle:0|land:8|launch:10|rise:12|fall:14|apex:32	$+{ぬz'+サみ웃シ🐱xナ[m_beeお	$+{ぬz'2み웃シx_H⧗	emitter_fire	emitter_idle	$w[Yf^kYすウ[el{zP:EE'>ア,ち/スxH⧗あぬア.スxH⧗	Restart	$v,🐱--🐱xタ✽ち🐱-.🐱xタ✽	$v-3🐱+/ス2っ1ウナ[m_beeおち3🐱+/ス2っ1メxナ[mお	Continue	$v*🐱ゆxタヨ🐱/5ゃxタヨ	$w[Yf^kYすxタすか🐱--🐱xタ✽ち🐱-.🐱xタ✽	$w[Yf^kYす🐱ウタyっメxタy	$v◆タ{zB ナf^fZ^k(((ち2ほ*ヌxH⧗	Move	SPACE	Jump	Confirm	!x:$1|y:$2|vx:$3|vy:$4|aa:160|r:$5	ROM:9911:494	$v◆[el{た🐱ゆxタヨあたたたか.ぬxfYiね	$v*たたあか.🐱2xfYiね	$v*🐱ゆxタヨたテ0か.か2あぬか.か2🐱ゆみんlik{◆タmす	A:slab|ap:n|B:2|H:0|kJ:0|S:1|eg:f|v7:0|v9:f|v10:f|v8:f	N:0|aB:0|au:e|cF:e|be:1|v20:n	y	x:150|y:98|w:32|h:4	x:8|y:217|w:176|h:8;x:8|y:0|w:176|h:8	v23:f|aH:n|dialog_queue:e|aI:n	aG:225|lift_top:92|lift_bottom:120|kI:64|lf:132	x:70|y:204|w:52|h:4;x:10|y:176|w:40|h:4;x:64|y:148|w:32|h:4;x:96|y:64|w:40|h:4;x:8|y:0|w:50|h:8;x:58|y:92|w:40|h:4;x:10|y:120|w:40|h:4;x:136|y:0|w:48|h:8	x:0|y:0|w:8|h:225;x:184|y:0|w:8|h:225;x:70|y:208|w:52|h:17;x:70|y:204|w:4|h:21;x:118|y:204|w:4|h:21|flip:t	x:14|y:204|W:1;x:178|y:204|W:-1	x:94|y:35|w:8|h:10	x:10|y:8|w:24|h:28	lab_dead	lab_invite	0|-1;4|music|1	lab_clear	bridge	H:0|v18:n	$v*たヌxfnlb[✽	lab_reject	$v-,か◆[Yf^kYy	B:2|A:slab_reject|v8:t	v9	$v*たっ1か3ウナ[m_beeおたメ*っ1っ1ウナ[m_beeお🐱-あ🐱xタ✽	Martis	$vGBG> MH ?BO>ほ*メ/ヌxH⧗	Return	EVE	WALLE, I found a
way out.	We could leave this
place. Together.	$v,🐱--🐱xタ✽ち🐱-.🐱xタ✽あぬユYf^kYy	$v*🐱ゆxタヨっ*ほ2スメあぬスメんlikろxタmす	$v^fbmm^kWb]e^あz'2リみx_H⧗	x	W	Reverse in any place	Hunters, deploy.
Bring him down.	CHANNEL 42	SIGNAL INTERFERENCE	$v,あっ/あぬxeフ^お	capture	x:100|y:52|w:10|h:6|W:1	$v1🐱/めヌxfnlb[✽	x:236|y:56|aa:0|fk:t	choice	Luna	!x:$1|y:$2|N:$3|S:$4	x:228|y:32	F:n|aH:n	vx:0|vy:0|U:f|fp:n	x:5|y:8|w:18|h:20	y:184|h:8|w:256	Z:0|next:60	Z:0|next:90	Z:0|next:150	Z:0|next:120	craft	clock	!x:7|y:166|w:12|h:6|M:sy|bZ:4|cB:166|W:-1|bq:0.3|lq:t	!x:104|y:94|w:12|h:6|M:sx|bZ:96|cB:204|W:1|bq:0.45	table	!bC:$1|aU:$2|bv:$3|X:$4|ab:25	!x:$1|y:$2|w:6|h:6	1,50,100,150,200,1	reward_f	v8:t|f_before:t	$v1サちリかみユbk[_bee⧗アサちリテサほリみxナ[m_beeおほサアリメサアリみxeフ^おヌサヌリみxil^m✽		$v,,ち/ち0ち/っxeフ^おか,ち1か2ち1ヌxeフ^おテ/テ+メ/テ+っxeフ^おメ+ス3メ/ス3ヌxeフ^お	NOTICE	P	is the only way	$vmh ZY[d f^gnほ,イ0ヌxH⧗	$v2-ほ,ス-ス0っxeフ^お	$v*🐱ゆxタヨ🐱/5ゃxタヨたた🐱0🐱0ス/ア,か,か,んlikろxタmす	$v21ア2メ.ス.ヌxhoゅ_beeおス/ほ/メ0イ-u*,0+/1ほ3u*.[*3/3たu*,0+*3*ア,テ-ア/っxナ[mu*,0*Y2u*,0*2+*+u*,1+Y2/イ.ス2ヌ1イu*1,+*+*.u*,0*2+*1u*,1*2u*Z_*^	$+{ぬほ,ヌxH⧗	CONFIRM	BACK	$v',,サス0か+サテ.っxナ[mおz<HG?BKFz'+.サス2ヌxH⧗	$v:G BGOBM:MBHGか/ち2っxH⧗	Will you come with me?	ACCEPT	REJECT	$vRHNK <AHB<>9か,ほ,ヌxH⧗	GET OUT	RETURN	$v@B?M K><>BO>=か/ち3ヌxH⧗	ION BATTERY UPGRADE KIT|COMPOSITE ELASTIC BATTERY CASING|DEPLOYMENT MODE MECH|MICRO-INTEGRATED DRONE	Select	I found this in the
factory. It could
help us both.|I need it too, WALLE.
If you take it, I'll
have to find another
way.;I was counting on
this one, too.|But it's your
choice, WALLE.;I need this one too,
WALLE.|But you'll need it
to reach me. Please,
take it.;I thought this might
be my way out.|If you take it, I'll
have to find another.	WALLE... I'm hurt.
I can't keep this
channel open.|You need that mech
to reach me.|Please. Take it. Now.	EVE: TIMED MESSAGE	$+{ヌ2か3サテ-ぬxナ[mお	$v2メxタy🐱.テxタy	$v2スxタy🐱.🐱.xタy	x:0|y:108|w:192|h:16	x:0|y:0|w:192|h:16	$v+0ちん_qy	vx:0|vy:0	Hey, little guy.
Still on the clock?|I've got something
for you.|And something for
Red, too.	E??	$v1アxタyイアxタyっアxタy	$v++*あ🐱+0アサテxナ[m_beeおメ3z',サ🐱+1あスxナ[m_beeお🐱+-z',サ🐱+-アサメxeフ^お🐱++z'-サ🐱メユbk[⧗🐱+/z'-サ🐱メユbk[⧗	0|6;0|6;4|pal|2	Terra	Sol	!bE:$1|Z:0|dT:1	!u:$1|N:$2|S:1	fourth_bridge	fourth_end	phase	Dr.Red|But you're still
in check, WALLE.|8|96	finale	string	Dr.Red|No moves left,
WALLE.|8|96;EVE|WALLE, get out!|12|64;WALLE|EVE. Keep going.|10|0	EVE|WALLE, move!|12|64;WALLE|EVE, no!|10|0;EVE|Now it's my turn.|12|64	eX:sspeech|dT:1	Dr.Red|Not bad. You've
taken a piece.|8|96;Dr.Red|But you're still
in check, WALLE.|8|96	ab:50|dK:t|dM:t	!N:$1|S:$2|x:$3|y:$4	B:5|A:splay|H:0	x:150|y:92|w:32|h:4	am:e|au:e|cF:e|gf:e|gg:e	x:160|y:76|w:24|h:16|bV:0|fC:0|fD:0	98|34;69|40;48|55;40|76;48|97;69|112;98|118	!x:84|y:22|el:2|cc:1|w:28|h:24|cv:$1|phase:1|aP:0	0,0	v7:0|v23:f|v20:n	4,7,9,19,22,26,44	$v1っめヌxfnlb[✽	fifth_intro	Dr.Red|Back in my lab?
You brought a
scrap heap to war.|8|96;WALLE|EVE. I'm here. I'll
get you out.|10|0;Dr.Red|All this for one
little drone?|8|96;WALLE|Her name is EVE.|10|0;Dr.Red|Names don't matter.
Pieces do.|8|96;WALLE|She's not a piece.|10|0;Dr.Red|Then make your move.|8|96	was destroyed.	$v,+ちん_qy	x:84|y:28|el:1|cc:1|aP:0|kM:f	!x:$1|y:$2|aQ:$3|aR:$4|Z:-1|fa:$5	!x:$1|y:$2|w:6|h:9|vx:-0.8|vy:0|aa:240|eY:t	$v,,ちん_qy	q14	$v,-ちたほん_q⧗	$v,サ🐱+リか-サ🐱/リアxナ[m_beeおかサ🐱+リか-サ🐱+リイxeフ^おアサかリか+サ🐱+リアxナ[m_beeおアサかリか+サ🐱+リイxナ[mおイサちリか*サアリテxナ[m_beeお🐱1サスリちウ[bk[_bee⧗🐱1サスリちメユbk[⧗🐱1サスリヌxil^m✽z'+*サほリ🐱.サスリアxナ[m_beeおz'+*サほリ🐱.サほリヌxeフ^おz'+*サスリ🐱.サスリウeフ^おz'+,サちリz'3サテリイxナ[m_beeおz'+,サほリz'+,サスリウeフ^お	$+{🐱-リみ🐱/リメxeフ^お	$v'+.サイリちメユbk[_bee⧗	$v32ほ*か-ウ[bk[_bee⧗テ2ほ*か-テユbk[⧗テ2ほ*🐱0かユbk[_bee⧗テ2ほ*🐱0メユbk[⧗ス1ほ*メ3ほ*テxeフ^おテ2か3テ2ア+テxeフ^お	x:18|y:20	Q:0|an:0	$w[Yf^kYす🐱/ユel{	x:92|y:4	$v*🐱ゆxタヨ🐱/5ゃxタヨス*ほち0🐱0テ0ち,ち,🐱0んlikろ	x:111|y:56	$v*🐱ゆxタヨ🐱/5ゃxタヨたたち,ち,イ.たち,ち,んlikろち,たち,ち,テ0たち,ち,んlikろイ.たち,ち,イ.ち,ち,ち,んlikろ	$wタmすっ-ア-かスユbk[_bee⧗っ,ほ2っ-ア+テxeフ^お	$v◆[el{た🐱ゆxタヨ	$v+0🐱0スほあぬみシんlikろ	$v+0🐱0スほあぬみシんlikろた🐱ゆxタヨ🐱/5ゃxタヨ	0|8;0|8;4|pal|2	blast	$v2メxタy	speech	$+{ぬ🐱0🐱0みシ█お█お█ね█ソんlik{*	Deliver	11,13,8	$v*か1🐱/っ1ウナ[m_beeおちか2🐱.ス3メxナ[mお	$v-🐱-🐱.か.スxナ[mお🐱1🐱-っ/か.アxナ[m_beeお	$v+3🐱/あか,ぬxナ[m_beeお	$+{ぬ🐱1ヌxikフm⧗	$v?bナ🐱メ,ヌxH⧗	S	$v>qbm🐱っ*ヌxH⧗	Deploy	$v*🐱ゆxタヨ🐱/5ゃxタヨあぬち,ち,みシ█お█おんlikろ	$v/かサっアサアxナ[m_beeお	$v+,*ほ2イテアかサスほんlikろ	<2D2DCLC@O4C<C<2	ROM:6898:1216	ending	Z:-60|aw:0	$w[Yf^kYすxタすxタmすx_beeiす	$v'+アめxfnlb[y	ending_f	$v+3アめヌxfnlb[✽	 	$v'+サぬ🐱xタ✽	$vZr :gmlア*メ2っxH⧗	$v1っxタyアメxタy🐱+🐱.xタyイスxタy	Menu	$v1っxタyっ🐱xタy🐱🐱/xタyイスxタyテイxタyスヌxタy	!M:sQ_UQQ|I:s_DDD_|L:sPPPP_|U:sQQQQN|N:sQYUSQ|A:sNQ_QQ|T:s_DDDD|E:$1|R:$2|S:$3|O:sNQQQN	_P^P_	^Q^TR	OPNA^	$v+サぬかサみシxナ[m_beeおあ█お🐱サぬ█ねxナ[m_beeお	p	$+{ぬz'+サみ웃ヌリアxナ[m_beeおあぬz'+サみ웃ヌリシxナ[mお█おかサかリシxH⧗█ねほサみ웃かリシxH⧗	[	/	]	A	D	$v)テサかリヌxH⧗	$v'+xfnlb[{z'+ちん_qy	$+{たヌxfnlb[✽	4,6,10,16,18,23,28,29,30	6,10,18,23,30	menu	!u:$1|N:0	$v1アめヌxfnlb[✽	ABCD,	$v,🐱--🐱xタ✽ちち🐱xタ✽🐱/🐱-/🐱xタ✽	$+{ス3z'+サリテ1ウナ[m_beeおあス3z'+サリテ1メxナ[mおみほサテ+メxH⧗	$+{メ/スサメ2ちxナ[m_beeお🐱サメ/ヌサメ/🐱+xeフ^お	$v+ウタyっメxタyヌメxタy	IN DEVELOPMENT	24|60|0|1|1|L10 : MODERN TIMES|0|0;70|60|1|1|D11|D11 : CLOCK IN|12|intro;112|60|2|1|M11|M11 : THE DAILY GRIND|13|1;154|60|3|1|D12|D12 : NEXT IN LINE|12|delivery;196|60|4|1|M12|M12 : DELIVERY CIRCUIT|13|2;238|60|5|1|D13|D13 : A FAULT IN THE LINE|1|0;288|60|6|2|2|L20 : NEWTON'S ERROR|0|1;318|88|7|2|G10|G10 : ENTANGLEMENT|2|1;338|60|7|2|M21|M21 : ZERO-POTENTIAL POINT|13|1;388|60|9|2|D21|D21 : AN INVITATION|5|0;388|32|10|2||A05 : NINE TO FIVE|11|0|5;438|60|10|3|3|L30 : THE WILD HUNT|0|0;488|60|12|3|D31|D31 : A VOICE IN THE STATIC|13|0;513|88|13|3|G20|G20 : A NARROWER PATH|2|2;538|60|13|3|M31|M31 : THE PREY TURNS|13|1;580|60|15|3|D32|D32 : THE WHITE STAG|4|0;622|60|16|3|M32|M32 : THE GATE UNSEALED|13|2;664|60|17|3|C31|C31 : THE LAST CROSSROADS|5|0;714|60|18|4|4|L40 : INTO THE ABYSS|0|0;764|60|19|4|D41|D41 : A VOW AGAINST THE WORLD|13|0;789|88|20|4|G30|G30 : THE UNBEARABLE WEIGHT OF BEING|2|3;814|60|20|4|M41|M41 : FORTUNE'S WHEEL|13|1;856|60|22|4|D42|D42 : A VOICE FROM THE ABYSS|6|0;906|60|23|5|5|L50 : THE RED KING'S ENDGAME|0|0;956|60|24|5|D51|D51 : WHITE TO MOVE|7|0;981|88|25|5|G40|G40 : THE LAST GAMBIT|2|4;1006|60|25|5|M51|M51 : THE OPENING|13|1;1048|60|27|5|M52|M52 : NO SAFE SQUARE|8|1;1090|60|28|5|D53|D53 : CASTLING|9|Terra;1090|88|28|5|D54|D54 : FIREFLY|9|Sol;664|32|18|3||A01 : MARE TRANQUILLITATIS|11|Luna|1;1132|60|29|5||A02 : TERRA INCOGNITA|11|Terra|2;1132|88|30|5||A03 : THE SUN ALSO RAISE|11|Sol|3;1188|60|32|5||A04 : THE UNDELIVERED|11|Letter|4	U6455746684779488:499;4::<4<;==<<>?<=??>>@4>?A?@@B4BACABBD4BCE4DDFSEESSFSHSGGI4IHJHIIK4IJL4KKM4LLN4NMOMNNP4NOQ4RPT4RVUQRFG4FQV4UR5TUTR4U	ap:n|A:sgift_intro	aH:n|v18:n	aH:n|choice:n	SELECT LEVEL	$+{🐱0あメ,🐱xeフ^お	$+{x_beei{ぬみぬメ,アxeフ^おぬシ█おシアxeフ^おx_beeiす	$+{z'+リみ🐱リアxナ[m_beeお	$+{ぬみぬアxeフ^おみぬみシアxeフ^お	$+{x_beei{ぬメみ웃ぬメ,アxeフ^おx_beeiす	$+{x_beei{ぬメ,みメ,アxeフ^おx_beeiす	$v'-サぬりたみ웃シ웃メxil^m✽ちサリたみ웃シ웃メxil^m✽	$v,サぬりかみ웃シ웃かサリかみ웃シ웃🐱xeフ^おたサぬりたみ웃シ웃たサリたみ웃シ웃ウeフ^おたサぬりたみ웃シ웃█おxil^m✽たサリたみ웃シ웃█おxil^m✽	$v'.サz'.リz'+サz'1リみxeフ^お	$v,サぬりかみ웃シりかサリかみ웃シ웃🐱xナ[m_beeおたサぬりたみ웃シりたサリたみ웃シ웃ウナ[m_beeおたサぬりたみ웃シりたサリたみ웃シ웃█おxナ[mおかサぬりかみ웃シりイサぬりかみ웃シり█ねxeフ^お	$v'-サぬりz'-み웃シりちサリちみ웃シ웃メxナ[mお	?	LEVEL 	$+{ぬz',み웃シxH⧗	$+{メ/ぬメ0アxナ[m_beeお	$v+メ1っ0🐱+2🐱xナ[m_beeお	ACHIEVEMENTS	$+{ぬか/サか/リみxナ[mお🐱サ🐱リか.サか.リみxナ[mおちサちリか,サか,リみxナ[mお	$v9🐱+サメリみxH⧗	$v.メ0っ-🐱+2🐱xナ[m_beeおほメ0ほ🐱+2メxeフ^おあイメ2メxH⧗ぬイ🐱+.🐱-xH⧗	RECORDED	NOT RECORDED	0.5,1,2,4,10	SYSTEM CONFIG	EVE CELLS,LEVEL 1 GOAL,LEVEL 2 GOAL,LEVEL 3 GOAL,LEVEL 4 GOAL,BOSS HP,RESET DEFAULTS,LEARN MORE	,	$v.z',サっ-イサぬxナ[m_beeお	$v.z',サほイサメxeフ^お	$v.メ+っ-メ+アxeフ^おz:NMH L:O>=イメ0っxH⧗	$v+*.アっ0🐱-🐱xナ[m_beeおメ,ちっ.🐱+たu*,0,-+u*.[*3お	$v+め🐱っ0🐱-メxナ[mお	$v;Y[dメ0アあxH⧗	LEARN MORE	$v) :GMLメ*アっxH⧗ほち+っ-テ.🐱xナ[m_beeおほち+ほテ.メxeフ^お	2026 rhynic,thanks all,all designed,gamejam,testers,by ants	$+{ぬほ-メxikフm⧗みち0イ+u*+]*_	welcome to play	wscazsos@gmail.com	A Program Duck,Rhynic Studio,1ul1aby,Sagittarius. X,kimiraikkeon,Maggie,yyf	$+{ぬス-ヌxH⧗	$+{ぬ🐱0🐱みたシ웃█お웃んlikね	$v,-ちス🐱0ん_q⧗	$v◆タ{x_beeiす	15,2,14,4,5,6,12,8,6,6,14,1	$v'-サ🐱+1っ1っ1🐱xナ[m_beeおぬあっ*ヌxH⧗ウタ{	$+{たリみ웃シたリみ웃っxeフ^お	$v30テ0か.🐱0あぬか.🐱0みんlikセ	$v0.あ🐱2っぬみ🐱2っシんlikセ	A:splay|B:3|H:0|S:1|N:0|aB:0|au:e|am:e|bG:e|cF:e	v10:f|flip_before:f|f_before:t|kH:f|v7:0|aH:n|F:n	x:24|y:146|w:56|h:4;x:136|y:164|w:32|h:4;x:216|y:48|w:40|h:4;x:24|y:0|w:56|h:4|kZ:t;x:216|y:0|w:40|h:4|kZ:t;x:4|y:0|w:20|h:4|kZ:t	x:112|y:0|w:32|h:4|W:1|M:sx|bZ:112|cB:184|bq:1|kZ:t|ks:t;x:112|y:122|w:32|h:4|W:1|M:sx|bZ:112|cB:184|bq:1|ks:t;x:80|y:168|w:32|h:4|W:-1|M:sy|bZ:0|cB:168|bq:1|fF:60|gK:60|clock:0|ks:t	x:24|y:4|w:4|h:142;x:76|y:146|w:4|h:42|flip:t;x:136|y:164|w:4|h:24;x:216|y:48|w:4|h:120	x:0|y:0|w:4|h:192;x:252|y:0|w:4|h:192;x:0|y:188|w:80|h:4;x:136|y:188|w:120|h:4;x:24|y:150|w:52|h:38|iy:t;x:140|y:168|w:112|h:20|iy:t	x:168|y:164|w:48|h:4	x:4|y:0|w:248|h:4	x:4|y:188|w:248|h:4	x:228|y:28|w:16|h:20	Q:0|an:64	x:28|y:80|w:12|h:6|W:1|M:sx|bZ:28|cB:204	x:164|y:0|w:12|h:6|W:1|M:sy|bZ:0|cB:154|lp:-1	!x:$1|y:$2|W:$3|lc:t	vy:0|vx:0	aa:360|Z:0	!x:$1|y:$2|W:1|lb:$3	$w[Yf^kYすxタす5u*+-+-v◆[el{	$v!あか*スxikフm⧗	$v!あz'0リメxikフm⧗	!x:28|y:52|w:10|h:6|W:1|next:$1	!x:$1|y:$2|w:8|h:13|aO:3|vx:$3|vy:$4	ROM:10405:433	!x:$1|y:$2|vx:$3|vy:$4|aa:110|c:$5	ROM:8114:919	ROM:2840:2825	aO:3|w:8|h:13	!	s	v10	!x:8|y:$1|w:176|h:8	x:8|y:0|w:176|h:8	flip_before	fp:n|U:f|fy:n	U:f|hu:0	$v*🐱ゆxタヨ🐱/5ゃxタヨあたち,ち,ほス.ち,ち,んlikろxタmす	$+{ぬみかかシ█おんikソxタmす	deploy_s	!Luna:$1|Terra:$2|Sol:$3	The gate opened beneath a silent sky.	You carried the truth into the night,	while she kept dreaming of Luna.	Wish we could go to Luna together.	When the blast tore down that unlawful lab	you rose, unchained,	into the free Terra.	May you find your own Terra!	Your Sol blast unmade all - yet EVE stood.	The gift you left her kept her breathing,	and promised her freedom.	Hope you'll be my Sol.	$v*テ0か.か2あぬみシんlikろ	$v++,🐱+,あぬみシあぬんlikろ	$v,サほリスxil^m✽	$v*🐱ゆxタヨ🐱/5ゃxタヨ🐱30z'+0サz'2リほかんikおxタmす	`	.	$v*q//めサxi^^も+	$v*(め+あかラyかxVyぬかラyかxVy웃んjk▤xfYqy	$|もrマa웃ょrりxコl{	$|もrょrりょaりxコl{	$|もNうyマ_iゆうおマqょqょp웃をyうおマqマp웃ょqx8yうy+こL🐱せうおい⧗,,あへyた(+をyま+こLた🐱りせうおい⧗,-あへyた(+をy]],"\t",K)fH={}hK={["array"]=function(...)return{...}end,["empty"]=function()return{}end,["[]"]=function(a,b)return a[b]end,["+"]=function(a,b)return a+b end,[".."]=function(a,b)return a..b end,["-"]=function(a,b)return a-b end,["*"]=function(a,b)return a*b end,["/"]=function(a,b)return a/b end,["%"]=function(a,b)return a%b end,["^"]=function(a,b)return a^b end,["=="]=function(a,b)return a==b end,["!="]=function(a,b)return a!=b end,["<"]=function(a,b)return a<b end,[">"]=function(a,b)return a>b end,["<="]=function(a,b)return a<=b end,[">="]=function(a,b)return a>=b end,["not"]=function(a)return not a end,["#"]=function(a)return #a end}function df(b)local a=aE(b)for s in E(a)do
if s[1]==6 then
s[1]=0 s[2]=cA(hJ[s[2]])elseif s[1]==4 then s[2]=hK[s[2]]or _b[s[2]]end
end
return a
end
function bx(e,f)f[0]=_b
local bi,n,i=e.bi or{},0,1 e.bi=bi
while i<=#e do
local s=e[i]local c,a,b=s[1],s[2],s[3]if c==0 then n+=1 bi[n]=a
elseif c==1 then
local v=type(a)=="string"and _b or f
n+=1 bi[n]=v[a]elseif c==2 or c==3 then
local d=f[a]or _b[a]if not d then d=_b for bh in E(_a(a,".",K))do d=d[bh]end end
n+=1 bi[n]=d[c==2 and b or f[b]or _b[b]]elseif c==4 then
local g=n-b+1
local h=a(unpack(bi,g,n))n=g bi[n]=h
elseif(not bi[n])==(a==1)then i+=b
else bi[n]=nil n-=1 end
i+=1
end
return bi[n]end
function e(J,...)local a=fH[J]if(not a)a=df(cA(J))fH[J]=a
return bx(a,{...})end
function D(a,...)return G({},a,...)end
function G(b,a,...)local f={...}if e("$+{🐱🐱んnZ✽い✽3◆え",a)then a=X(a,2)end
for bX in E(e("$+{いお2🐱ゆんiebm✽",a))do
local c=e("$+{い✽🐱ゆんiebm✽",bX)local v=c[2]local d=e("$+{🐱🐱んnZ✽",v)if d=="$"then v=f[e("$+{かんnZきmhgnf{",v)]
elseif d=="s"then v=X(v,2)elseif v=="t"then v=I
elseif v=="f"then v=K
elseif v=="e"then v={}else v=tonum(v)end
b[c[1]]=v
end
return b
end
eo=" !#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz{|}~█▒🐱░✽●♥☉웃⌂😐♪◆…★⧗ˇ∧❎▤▥あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョ◜◝"
fK="  1 # ! % ) + 0 ' 2 #!$ & ( * +!- !&/ 3!2&1!12%!)!3#3&!!3%3$&!$!(!##002!, #$3'#2'!#5#&. *!3(;&/!,!$$1#-!0!8.&21%2*1&($2)1$+$%26)0#$&2+3)4&8*-#:)A.#'C!5!2'?'(&*$+#)&4+8)7*+5+&@5#1*&#0,$=!4*&&4)7,7)4>(#3,#%%54!2.D*2(2$3.9**#=6%$#;%'1'0$@&-$?!02$#6!6*9>3/)$5%992,#(%&.!+40&6.'$2-;'+%B)<!)5D)<$&$(21/#F>!G$6,4,3*H#E:0;+'M!%1=#207-8@TT4.-MC5%;0'D.8&L/4'<&1(7.1.#*8(7@B*G)+):,+23-0%B!7!<)Q):*HJ>'/#G#+O30"
ep={}for i=1,#eo do ep[ord(eo,i)]=i end
function hM(J)if not di then
di={}local b="0123456789abcdef~"
for i=1,#b do q("$l░WとぬみみんnZ✽xY]]y",di,b,i)end
for i=1,#fK,2 do
q("$l░Wとあぬみシxhk]yエエあぬみシキxhk]yエエx((きY]]y",di,ep,fK,i)end
end
local a=""
for i=3,#J do
if e("$+{うおぬっ2x$yちせう⧗🐱んmY▤た(-/x8y",ax,i)then yield()end
a..=di[ep[ord(J,i)]]end
return a
end
_sb=" !#%*+-./0123456789:;<=>?ABCDEFGHIJKLMNOPQRSTUVWXYZ[]^_`abcdefghijklmnopqrstuvwxyz|~"
_sd="*t.t5wt,5vt+,t4+4|5+Xlz+~vt-X[5/x&☉y5|7y4v*xXcXbt.▒░40▒}m{…4█{50♥{7😐t/z,yxghく▤⌂vtv♥さt*xえ4wz*z-x',{}{●∧てt█yt0TU●そ★░♪+x^z.し+█✽xの**dt4-xけう{♪*つyXk★}t2x%x6xl🐱,◆けYe5にz/z0z◆むyい{▒~🐱웃❎{…}YZあ웃█⧗z2t3t1iゅわyる4z34,k^▥-z1う✽4*tYたqbgˇY4ゃ⌂もへ{を😐🐱*♪,▥,x[myx)ぬ웃"
function _si(data,i)local n=ep[ord(data,i)]i+=1
if(n>=205)n=204+(n-205)*216+ep[ord(data,i)]i+=1
return n,i
end
function cA(_)if(X(_,1,2)=="!t")return X(_,3)
if(X(_,1,2)=="!!")return _
if(X(_,1,1)!="$")return _ut(_)
if not _p then
_p=_a(_sb,"",K)local i=1
while i<=#_sd do
local a,b a,i=_si(_sd,i)b,i=_si(_sd,i)add(_p,_p[a].._p[b])end
end
local c=""local i=2
while i<=#_ do
local n n,i=_si(_,i)c..=_p[n]end
return _ut(c)end
function hP(J)local p=e("$+{アんnZyい✽んiebヨ",J)J="!!"
for fM=0,p[2]-1,256 do
if e("$+{う⧗🐱んmY▤た(-/x8y",ax)then yield()end
local n=e("$v,/0あかエぬりxfフy",p,fM)e("$v*q//めあ🐱エリみxナehY]✽",p,fM,n)for i=0,n-1 do
local a=e("$0⧗,*あへyキ",i)J..=X(eo,a,a)end
end
return J
end
hQ=_a("59,60,61,19,20,62,22,63")function aF(a)sfx(B==3 and hQ[a-15]or a,3)end
function es(d,c,f,e)local a=e and as or bp
for b in E(c)do
if b!=f and a(d,b)then return I end end
end
function hS(a,d,c)local M=a.M local b=e("$-{yょPみチ웃",a,M,d)if e("$+{⌂|[;x8yし/みネあ⌂|[;せ",b,a,c)then b=a.cB q("$l4にPら🐱り",a)end
if e("$+{⌂|ZSをyし/みネあ⌂|ZSせ",b,a,c)then b=a.bZ a.W=1 end
a[M]=b
end
function aE(J,b)J=cA(J)local a={}for bX in E(_a(J,";",K))do add(a,b and b(bX)or _a(bX,"|"))end
return a
end
hT=aE("83|32|24|8;0|111|24|8;0|119|24|8;24|111|24|8;0|47|128|8;0|55|128|8;0|63|128|8;0|71|128|8;47|0|32|32;79|0|32|32;0|79|32|32;32|79|32|32;0|127|1|1;1|127|1|1;2|127|1|1;3|127|1|1;47|32|18|12;65|32|18|12;64|79|25|25;0|0|47|47")hU={
emitter_idle=88,
emitter_fire=92,
kS=112,
kT=113,
kU=114,
}function bl(J)return aE(J,D)end
Y=D("L:50|ab:25|fu:0")q("$l~Rtd?ふ0かチカRt_nモた(-0チ⌂Rtd?た(*/웃チんjk▤")hV=bl("la:1|aO:1|w:6|h:9;la:2|aO:2|w:7|h:11;la:4|aO:3|w:8|h:13")function bp(a,b)return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function et(a)for h in E(a)do
if e("$+tdあx_J{xZiy",h)then
cb()q("$l~もr4にr🐱2◆8yし1こ;ちせネあ█tamせし1ょrウ8yネこLウ8yネょrマaりし/ょrょaまス웃カもor~もrょrをyネた⌂Rt_nりま⌂Rt_n",h)e("1|k;6|396;4|G|2")return I
end
end
end
fP={"was destroyed.","was chopped up.","was shredded to bits."}bD=bl("x:16|y:26|W:1;x:176|y:36|W:-1")aY=bl("x:40|y:113|w:24|h:8;x:128|y:113|w:24|h:8")function _init()return q("$l░nノな{/ユYkm]YmY{●らq/_,]🐱xihd^y●らq/_-*🐱xihd^yは]eす★♪0んmY▤オ0せ}+●}すオ1x@yˇo++ホヘ;ふめは_Pすニ3★♪0んmY▤オ2せ}.は^Nすニ3★♪0んmY▤オ3せし.イんmY▤いy◆えト-は[Sす★♪0んmY▤いy◆えト,ˇ_o∧y+x={●らq-+めヒ-+めヒ+,めxナehY]✽なy,ミは]>すヤ,ニ3★♪0んmY▤いy-せト1は]pすなy,ミニ3★らx]`^▤メ-x8😐う⧗🐱x]`^▤🐱x8😐う⧗🐱x]`^▤ち-ムや,は[gすヘPふx]`^▤●ホxa]{ニ/★らx]`^▤メ+x8😐う⧗🐱x]`^▤🐱x8😐う⧗🐱x]`^▤アムや/●ホx]N{ニ/★♪-+x]`^▤ヌxZYg]yウ!😐や3ˇZBホは[Rすニ3ˇZBホは[eすはaYす")end
function dl()return q("$[そ]cすひZK4/は]cすˇZKノ▥/ひ:オ-x!😐42ˇnノ▥2●}すいy.x@yˇ_pノˇd♪2*テ,x]gy●}すいy/x@yˇo+.らヘD∧y0x={●}すいy1x@yは^qすヘB∧y2マqか0웃マr🐱2りx=✽●}すいy3x@yˇo+ノˇo,ノ●}すい✽◆@yˇ[iノˇo++ふゆˇ_WZ^_hナモ2テんmYヨ●ふx]B{★~ntQい✽+エト3ヘiノˇ[i~ntQい✽,エゆヤ3★~ntQい✽-エや-ˇo++ホˇo+,ホニ-はb:すは`bすな✽.ミ")end
function as(a,b)return a.x<=b.x+b.w and a.x+a.w>=b.x
and a.y<=b.y+b.h and a.y+a.h>=b.y
end
function fT(a)local W=0
if e("$v,2ほんmYヨ")then W-=1 end
if e("$v,2ヌんmYヨ")then W+=1 end
q("$l~もoq~もoqたた(2りあち(,チマoqりた(2xfb]✽웃",W)if e("$v..い✽3,xYも,よマN")then
q("$l~もorらあり⌂Rt_nチ",a)e("1|k;6|397;4|G|2")aF(17)end
q("$l~も^oらマ^o🐱りxfYqy")end
function fU(a,b)q("$l~も_q~も_qマq웃ありイx$y",a)if not k.U then q("$l~もan~もanキ")end
if e("$|もNうyあゆ",b)then k.ev=5 end
end
function cd(b)b.hY=b.x+b.w/2 b.hZ=b.y+b.h/2
for i=1,6 do
add(cF,{x=b.hY,y=b.hZ,
vx=rnd(2)-1,vy=-rnd(2),aa=12,c=10})end
end
function ce(a,g)for p in E(a)do
p.x+=p.vx p.y+=p.vy p.vy+=g p.aa-=1
if p.aa<=0 then del(a,p)end
end
end
function ew(b,c,a)b.x+=b.vx*a
fX(b,c,a)end
function fX(b,c,a)b.y+=b.vy*a+c*a*a/2
b.vy+=c*a
end
function dq()q("$l░W░Aほx$yかをyよ🐱1ま🐱2⌂YBtqこJりx_ek{テり⌂YBtrこYgりx_ek{イりユ<✽")end
function ez(a)if(not eB)q("$l░W∧✽2/ヒ[め*か*.2xZf✽")eB=I
q("$l░Wらq/_/.ヒ[◆ihd^y")e("$0✽32あウえよたし/あイ.せよち,まイ.へy",a)q("$l░Wらq/_/.ウihd^y")end
function dr()if e("$+tDよ⌂Dt_s")then q("$l░W}td⌂Dt_sへ=y")return end
if e("$+tDゆネこ;🐱x8yネマYOウ8yうおこAほx$yかx8😐")then return end
local c=gb()if e("$|もoqxコl{た(+x8y")then q("$l░o,-~もoqウ6y")end
local a=e("6|72;4|D|1")[c]if(c=="u")a=2+e("2|k|fx;4|flr|1")%3*2
if e("$|v:い⧗◆えネこo*か1◆8😐")then
eD(k)return
end
e("$v*🐱ゆxタヨ🐱/5ゃxタヨ")local b=v23 if B>=3 then b=k.vx<0 end
e("$0✽33あマqx_ek{マrx_ek{ぬこ;🐱x8yネこLウ6き^ね",a,b)end
function cG()eE(114,6)if(A!="play"and A!="lab")return
local b=Y.ab/5 local a=4+b*9
_c(3,2,a,10,0)rect(3,2,a,10,7)_c(a+1,4,a+2,8,7)for i=1,b do
local x=5+(i-1)*9
_c(x,4,x+6,8,i<=N/5 and 11 or 5)end
end
function eF(a,b)if e("$v3いお◆Yも,う⧗あ🐱ゆx!😐",b)then a()end
end
function ir(y,a)G(_b,"gf:e|gg:e")for i=1,12 do
q("$l░W}t`_いセ*こ[Aこo,.xkg]{웃あスxkg]{웃た(/xkg]{た(,/りたた(+2xkg]{りスヌxkg]{웃x=ねxY]]y",y)end
q("$l░Wとし1こ;ちx8😐よア2まイ*ちん_qy",a)for i=1,32 do
q("$l░W}t``い✽20こ[Aこo,.xkg]{웃あアxkg]{か(/りかxkg]{ぬちx$yウえよメまアx=ねxY]]y",y,i)end
end
function it(y,t,b,z,a)z=z or 1 a=a or 0
for p in E(gf)do
q("$l░Wと⌂|qみチ웃⌂|rみチ⌂|k🐱0*⌂|YYりた(*-/チ웃みチ⌂|YYイ◆8yよアま🐱ユbk[_bee⧗",a,p,z)end
if t<40 then
local r=e("$v+ほ,あた(2チりxfYqy",t)for x=cH+8,cH+v24-8,b do
q("$l░Wとぬみチ웃シみチ█おみチx_S✽",a,x,z,y,r)end
end
for p in E(gg)do
q("$l░Wと⌂|qみチ웃⌂|rみチあ⌂|qち웃みチ웃⌂|rほ웃みチ⌂|[xナ[m_beeお",a,p,z)end
end
iv=aE([[Dr.Red|WALL-E! There you
are.|8|96;Dr.Red|The line's backed up
again.|8|96;Dr.Red|Get it moving. We
have work to do.|8|96;Dr.Red|And try not to blow
yourself up this
time.|8|96;Dr.Red|Got them all, huh?|8|96;Dr.Red|Let's see what
you've got.|8|96;Dr.Red|Not bad. The
batteries, I mean.|8|96;Dr.Red|There's more waiting.|8|96;Dr.Red|Get back out there.|8|96]])function O(bM,x,y,c)if(not iw)q("$l░W∧セ+ヒ/0めヒ2めxZf✽")iw=I
print("\014"..bM.."\015",x,y,c)end
function cf(x,y)q("$l░Wふ3あっりぬかりユ<✽",x,y)end
function cg(b,a)if(b.iy)return
_e(0,K)if b.w==4 then
for x=0,3 do _d(16,16+x,1,1,b.x+(b.flip and 3-x or x),b.y,1,b.h)end
line(b.x,b.y,b.x+3,b.y,6)else
_d(16,16,8,4,b.x,b.y,b.w,b.h)end
_e()if a then
for x=b.x+5,b.x+b.w-5,b.w-10 do
_c(x-1,b.y+4,x+1,b.y+5,5)line(x,b.y+6,x,b.y+9+H%2,12)pset(x,b.y+6,7)end
end
end
function iA()end
function iB()end
function bm(J,d,g,h)if X(J,1,4)=="ROM:"then J=hP(J)end
if X(J,1,1)=="!"then J=hM(J)end
J=cA(J)local a=0
if not h then memset(d,0,g)end
for i=1,#J,2 do
if ax and i%128==1 then yield()end
local e=tonum("0x"..X(J,i,i+1))local f,c=T(e/16)+1,e%16
for j=1,f do
local b=d+T(a/2)poke(b,bxor(peek(b),shl(c,a%2*4)))a+=1
end
end
end
lab=D("L:100|ab:25")function cJ()if e("$|v;アせよあ",cK)then return cK end
if(dA)return dA
local a={}for b in E(lab.bb)do add(a,b)end
for b in E(lab.aA)do add(a,b)end
q("$l░Wと⌂eコtZnxY]]y",a)dA=a
return a
end
function gm()for m in E(e("$|eコハ:ちエxYkkYr{"))do
local c,dB=m.x,k.U and as(k,m)local b=e("$|eコtZnオ,2エち,り")q("$l4にq♪0.ぬイ.り🐱こAち0◆)きlフ{웃チかラき_ek{웃",m,b)if dB then q("$l~もq~もqょqぬり웃",m,c)end
end
local l=lab.bu local a=l.y q("$l4にZG}yカ+tr~eコtdB⌂eコte_⌂eコtdBり🐱こAち0◆)きlフ{웃チかラy웃",l,a)if e("$|もNうろ█tdオ,ょqぬょpょax=おxYly",l,a)then
q("$l~もr~もrょrぬり웃カもorら",l,a)end
end
kV=[[GRAVITY LAB
SYSTEM FAILURE

CORE STATUS: OFFLINE|REMOTE ACCESS DETECTED

DR.RED NETWORK
CONNECTED|CAM-07 ONLINE
TARGET FOUND

UNIT: WALLE
LOCATION: OUTDOOR STORAGE|DR.RED // COMMAND

sudo WALL-E back|DR.RED // COMMAND|HUNTER UNITS

HUNTER-01 ONLINE
HUNTER-02 ONLINE|TARGET: WALLE

PURSUIT START]]
dC=aE([[WALLE|My gravity sensor's
going crazy. Where
am I?|10|0|0;CHANNEL 42|SIGNAL INTERFERENCE|12|3|0;EVE|You're in the
Gravity Lab. The
blast messed up the
field.|12|0|64;WALLE|How do I get back to
work?|10|0|0;EVE|Forget work, WALLE.
You can get out of
there.|12|0|64;EVE|Wait. He's picking
up the signal.|12|0|64;EVE|Switch to channel
42. I sent you the
key.|12|0|64;CHANNEL 42|SIGNAL INTERFERENCE|12|3|0;Dr.Red|What the hell
happened to my lab?|8|0|96;Dr.Red|Half my systems are
down, and I can't
get a clear reading
on anything!|8|0|96;Dr.Red|WALLE, find the
gravity sensor. Then
get the power back
on.|8|0|96;Dr.Red|I don't care what
broke. Just get this
place running again!|8|0|96;CHANNEL 42|SIGNAL INTERFERENCE|12|3|0]])function cM()e("0|4;0|3;4|sfx|2")end
iM=aE([[Dr.Red|I gave you one job,
WALLE.|8|96;Dr.Red|Now my lab's in
pieces, and you've
run off with my
equipment.|8|96;Dr.Red|Hunters, deploy.
Bring him down.|8|96;EVE|WALLE? Can you hear
me?|12|64;WALLE|EVE? Where are you?|10|0;EVE|I'm on my way. Just
keep moving.|12|64;EVE|WALLE! There you
are.|12|64;WALLE|EVE! You made it.|10|0;EVE|Of course. I said
I'd come.|12|64;EVE|I found these on
the way. Take them.|12|64;Dr.Red|So, you found the
exit.|8|96;Dr.Red|Don't get too
comfortable, WALLE.|8|96;Dr.Red|Units, take the
white drone.|8|96;EVE|WALLE, go! Take the
gravity device!|12|64;EVE|Don't waste this
chance on me.|12|64;WALLE|I said we'd leave
together.|10|0;Dr.Red|You came back for
her? How touching.|8|96;Dr.Red|Let's see how long
you last without
her.|8|96]])function gq()if not gr and k.x<=152 and k.y>=168 then
gr=I
for gs in E(iS)do dF(gs,I)del(dG,gs)end
dH()end
local a,eK=T(k.x/8)+1,T(k.y/8)+1
for y=max(0,eK-3),min(23,eK+3)do
for x=max(0,a-3),min(31,a+3)do
if(abs(x-a)+abs(y-eK)<=4)eL[y*32+x]=I
end
end
end
function gt()if(B==3)_c(4,4,23,187,5)_c(219,52,251,187,5)_c(24,149,75,187,5)_c(140,168,219,187,5)return
for y=T(an/8),min(23,T((an+127)/8))do for x=T(Q/8),min(31,T((Q+127)/8))do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not eL[y*32+x]then
local a=max(y*8,x>=3 and x<10 and 150 or 0)_c(x*8,a,x*8+7,y*8+7,5)end
end end
end
function gv()e("$v+0か2🐱++テ3🐱xナ[m_beeお🐱0か2🐱++テ3っxナ[mお🐱1か3🐱+*テ2っxナ[mお🐱3ち+メ2テ0っxナ[mお")end
function gx(a,b)if Y.ab<=N or not as(a,b)then return K end
N=min(Y.ab,N+b.aO)del(au,b)sfx(B==3 and 59 or 16,3)return I
end
function gy()if(not u.dK)return
local a=0
for b in E(au)do a+=b.w-5 end
while a>25 do local b=au[1]a-=b.w-5 del(au,b)end
end
function gz()if e("$|vY^ゆし-こG⌂RハZx8😐")then return end
local L,gA=nil,32767
for b in E(au)do
local a,aR=b.x+b.w/2-ae.x-3,b.y+b.h/2-ae.y-3
local c=e("$+{かラyかxVyぬかラyかxVy웃んjk▤",a,aR)if(c<gA)L=b gA=c
end
if(not L)return
local a,aR=L.x+L.w/2-ae.x-3,L.y+L.h/2-ae.y-3
local d=e("$0⧗,+あぬへ✽かチ",a,aR)local f=min(1.6,d)q("$l~Y^tq~Y^tqあぬラyみチ웃カY^tr~Y^trシぬラyみチ웃",a,d,f,aR)gx(ae,L)end
function eN(b)b.eO=60
if u.dK then
for s in E(cR())do
if bp(b,s)then q("$l4にr4にrょaかラy웃⌂|r⌂|aかラy웃をyネ⌂|rょaりし-⌂|r⌂|a웃",b,s)end
end
end
add(au,b)end
function jb()local r,g=cR(),.012*(B==1 and 1 or S)local l=B>=3 and B!=5 and 256 or 192 local aG=B>=3 and B!=5 and 192 or B>=2 and lab.aG or 128
local m={}for h in E(B>=3 and B!=5 and dL or B>=2 and lab.aY or aY)do add(m,fQ(h))end
for b in E(au)do
b.vy+=g
for M in E({"x","y"})do
local a=M=="x"and"w"or"h"local n=M=="x"and"vx"or"vy"
local i=M=="x"and"y"or"x"local o=M=="x"and"h"or"w"
local p=b[i]local t=p+b[o]local d=b[a]local e=b[M]local f=b[n]local L=e+f local c=nil
for s in E(r)do
if p<s[i]+s[o]and t>s[i]then
if f>0 and e+d<=s[M]and L+d>=s[M]then L=s[M]-d c=s
elseif f<0 and e>=s[M]+s[a]and L<=s[M]+s[a]then L=s[M]+s[a]c=s
elseif e<s[M]+s[a]and e+d>s[M]and L<s[M]+s[a]and L+d>s[M]then
L=e+d/2<s[M]+s[a]/2 and s[M]-d or s[M]+s[a]c=s end
end
end
b[M]=L
if(c)local q=M=="x"and c.gG or c.q14 b[n]=2*(q and c[M]-q or 0)-f
end
if(b.x<4 or b.x+b.w>l-4)b.x=mid(4,b.x,l-4-b.w)b.vx=-b.vx
if(b.y<0 or b.y+b.h>aG)b.y=mid(0,b.y,aG-b.h)b.vy=-b.vy
b.eO=max(0,(b.eO or 0)-1)local j=K
if b.eO==0 then
for h in E(m)do if bp(b,h)then j=I break end end
for jd in E(am or{})do if bp(b,jd)then j=I break end end
end
if j then cd(b)del(au,b)else gx(k,b)end
end
end
function eR()local a=e("$v,,い⧗めxYも,")if V then
local b=K
for s in E(cR())do if s==V then b=I end end
if e("$+{ゆまぬし1こ:いセx!😐ネこ:オ◆!😐",b,a)then V=nil return end
q("$l~もq~Otqこar웃カもr~Otrこas웃")q("$l░W}tdい⧗2x@y")elseif e("$+{よ⌂nt]FよマN",a)then
for s in E(cR())do
if e("$|もqょqょp웃をyうおマqマp웃ょqx8yよ1マrマa웃ょrりxコl{た(,をyし2マrょrりょaりxコl{た(,をy",s)then
q("$l░Oとˇar~もqょqりˇas~もrょrり",s)break
end
end
end
end
function jf()if jg()then return end
if e("$|v;アx!😐よへMす")then reward_f=e("$v,2テんmYヨ")return end
if(B==5)jh()return
if gu()then return end
if(A=="gift_intro")ji()return
if e("$|v;🐱x8yうソこ:いセせし-こ:オ◆えうy█ハAゆうyこo+2ゆ")then
eR()for s in E(cR())do s.gG=s.x s.q14=s.y end
end
ic()if e("$|v:いセせし-こ:オ◆え")then
gz()if V then eR()end
end
end
function jj()if jk()then return end
if(B==5)jl()return
if V and B==4 then jm()else io()end
if A=="play"or A=="lab"then
if not V then ja()end
end
if(A=="play"or A=="lab")and u.dM and k.U and not aH and not v18 then
R("S",V and"Exit"or"Deploy",2,118)end
if A=="gift_intro"then jn()end
if bc then gw()end
end
function jo()camera()cls(0)_e(0,K)for y=0,23 do for x=0,31 do
local a=mget(48+x,y)_d(a%16*8,T(a/16)*8,8,8,x*4,18+y*4,4,4)end end
memcpy(0x8000,24576,8192)end
function jm()camera()pal(2,133,1)pal(3,134,1)memcpy(24576,0x8000,8192)_e(0,K)for y=0,23 do for x=0,31 do
if(x<3 or x>=27 or y>=21 or x<10 and y>=18)and not eL[y*32+x]then _c(x*4,18+y*4,x*4+3,21+y*4,5)end
end end
for s in E(bB)do
if not s.iy then _d(16,16,8,4,s.x/2,18+s.y/2,s.w/2,s.h/2)end
end
for h in E(dL)do
for x=h.x,h.x+h.w-2,4 do _c(x/2,18+h.y/2,x/2+1,19+h.y/2,6)end
end
if ah then _d(0,96,24,28,ah.x/2,18+ah.y/2,ah.w/2,ah.h/2)end
_e(15,I)for cS in E({au,am})do for b in E(cS)do
_d(cS==am and 112 or(b.w-6)*8,cS==am and 112 or 56,b.w,b.h,b.x/2,18+b.y/2,b.w/2,b.h/2)end end
for f in E(bG)do
if f.aa>0 then circfill(f.x/2,18+f.y/2,1+f.aa/4,10)end
end
for c in E(dN())do _d(64,96,18,12,c.x/2-1.5,18+c.y/2-1.5,9,6,c.W<0)end
_d(0,0,16,16,k.x/2,18+k.y/2,8,8,K,S<0)_e()if ae then pal(8,10)pal(14,9)_d(64,96,18,12,ae.x/2-3,18+ae.y/2-1.5,9,6)pal(0)end
cG()gI(64,66)end
jp=aE([[EVE|Ow... Yeah, I'm
still alive.|12|64;WALLE|EVE! You're alive!|10|0;EVE|What are you still
doing here?|12|64;WALLE|I came back for you.|10|0;EVE|You should've left,
WALLE.|12|64;WALLE|I said we'd leave
together.|10|0;EVE|I'm in the lab. They
brought me back here.|12|64;EVE|The lift's broken.
There's no way up.|12|64;WALLE|There has to be.|10|0;EVE|WALLE, you can't---|12|64;WALLE|Gravity answers
to me now.|10|0]])function jt()local c=cK local g=.012*S
for b in E(am)do
b.aa-=1 local a=K
for eX=1,4 do
ju(b,g,.25)if e("$に^Rまょa>うyあx`G{",b)then
q("$l░W}ハfあx]^eyˇWとユ]{ˇW4に^Rよ⌂Y_te`ま⌂Y_teaxco{",b)if(ci)return
a=I break
elseif not b.eY and eZ(k,b)then q("$l░Wそ[ZすˇWとユ]{ˇW}ハfあx]^ey",b)a=I break
else
if eX==4 then for s in E(c)do
if eZ(b,s)then q("$l░Wとユ]{ˇW}ハfあx]^ey",b)a=I break end
end
end
end
if(a)break
end
if e("$+{ゆよ+⌂|YYたムし-⌂|rウ6yし-⌂|r⌂eコハ@x8y",a,b)then del(am,b)end
end
end
function jy()local a=e("$+ta<⌂<t^eエ")local b,aR=a[1]-C.x-14,a[2]-C.y-12
local c=gP(b,aR)if c<=.45 then
q("$l~<tqと🐱エ🐱.りカ<trとかエっり",a)if e("$|<t^e█ta<x#{せ")then q("$l~<t[[ら🐱り")
elseif e("$|<t^e🐱せ")then C.cc=1 end
q("$l~<t^e~<t^e⌂<t[[웃")else q("$l~<tq~<tqあぬラyた(./チ웃カ<tr~<trみぬラyた(./チ웃",b,c,aR)end
q("$l~<ハIら⌂<ハI🐱りxfYqyˇ[N░[Nキ")if e("$|v[N⌂Y_tebx8😐")then cU=0 gO()end
if e("$|<tiaYl^かせ")then
dQ+=1
if e("$|v]J⌂Y_tecx8😐")then
dQ=0 gO(dR)q("$l░]K♪-こ]Kり")end
end
for l in E(cj)do
l.Z+=1
if e("$にS⌂Y_t[P⌂Y_ted웃x8😐",l)then del(cj,l)
else
if e("$にS⌂Y_t[Pせ",l)then
e("$v,*ちん_qy")if(l.fa)dS[l.fa]=af.kW
end
if e("$にS⌂Y_t[Px8😐",l)then
if e("$+{マqマrマpマaxcqお",l)then cb()end
end
end
end
if gN(k)then cb()end
end
jC=D("idle:0|land:8|launch:10|rise:12|fall:14|apex:32")function jD(x,y)local a=e("$|vAメ◆)yあリテ◆)y웃",x,y)x=C.x+14+x+sin(a)*.5 y=C.y+12+y+cos(a)*.5
if e("$+{こJりたメりをyし/あこJり🐱-2x8yし1ぬこYgりたイりをyし/ぬこYgり🐱-.x8y",x,y)then return end
aI=D("!x:$1|y:$2",x,y)dq()end
function gU(a,c,d)for b in E(a)do
pal(8,b.eY and 10 or 8)cV(c or(b.aO-1)*8,d,b.w,b.h,b.x,b.y)end
end
function cV(a,b,w,h,x,y,c)_d(a,b,w,h,bH+x*ao,y*ao,w*ao,h*ao,c)end
function jI(l)if(l.Z<af.cW and H%4>=2)return
local z=ao local x=bH+l.x*z local y=l.y*z
local a=af.jJ*z local b=ceil(a)local c=l.Z>=af.cW and 10 or 8
if l.Z<af.cW then fillp(23130)end
for i=0,b-1 do
local o=(i+.5)*a/b-a/2
line(x-l.aR*o,y+l.aQ*o,x+l.aQ*320*z-l.aR*o,y+l.aR*320*z+l.aQ*o,c)end
fillp()end
gV=_a("0,12,134,15,132,4,9,128,6,13,5,133,7,135,11,1")gW=e("$0⧗*+い⧗*,い⧗*-い⧗*.い⧗*/xYkkYr⧗い⧗*0い⧗*1い⧗*2い⧗*3xYkkYr⧗い⧗+*い⧗++い⧗+,い⧗+-xYkkYr⧗x=⧗")function gY(t,a)for y=0,15 do for x=0,15 do
if e("$+{うソぬかチみほx$y웃し3ぬヌチみ🐱+チ웃ち+x$yシx8y",a,x,y,t)then q("$l░Wとスチぬスチあスチヌ웃ぬスチヌ웃ウナ[m_beeお",x,y)end
end end
end
eZ=bp ju=ew
function fc()for b in E(au)do
_d((b.w-6)*8,56,b.w,b.h,T(b.x),T(b.y),b.w,b.h)end
end
function fd()for p in E(cF)do
if B==1 then spr(119+mid(0,T((12-p.aa)/3),3),p.x-4,p.y-4)
else pset(p.x,p.y,B==2 and p.c or jR[p.aa])end
end
end
function aS(b,a)dset(b,a)kX=I
end
function ha()end
hb={"intro","delivery","lab","fifth_intro","controls","gifts"}hc=_a("SELECT LEVEL,ENDLESS,MULTIPLAYER,ACHIEVEMENTS,SETTINGS,BACK")function ck(a,J)if(J)poke(a,ord(J,1,8192))
return chr(peek(a,8192))end
function dV(a)e("$v◆[el{たたっ1🐱.🐱xナ[m_beeおあイアメxH⧗",a)end
kh={"ROM:11076:46","ROM:10838:87","ROM:10925:77","ROM:11002:74"}ki=_a("A01 : LUNA,A02 : TERRA,A03 : SOL,A04 : UNDELIVERED LETTER,A05 : NINE TO FIVE")kj=_a("MARE TRANQUILLITATIS,TERRA INCOGNITA,THE SUN ALSO RAISE,THE UNDELIVERED,NINE TO FIVE")dW={}jR=_a("9,9,9,9,10,10,10,10,7,7,7,7")function dF(b,fk)add(bG,{x=b.x+b.w/2,y=b.y+b.h/2,aa=12,fk=fk})cd(b)end
function hf()e("$v,🐱--🐱xタ✽ち🐱-.🐱xタ✽た🐱ゆxタヨほ2たたたち,か.xfYiねxタmす")q("$l░W♪.*🐱/,ユ_yˇWモ-,テ1ユ_y")if B==4 then gt()end
for h in E(dL)do ds(h)end
for b in E(bB)do q("$l░Wとょdlユ`y",b)end
if B==3 then gt()end
e("$v*🐱ゆxタヨ")if ah then e("$0⧗+.⌂Yatq⌂Yatr⌂Yatp⌂Yataへお")end
e("$v+/5ゃxタヨ")fc()for b in E(am)do
e("$0⧗+/ょpょaょqょrへお",b)if e("$にSスx$yほをy",b)then e("$0⧗+0ょqょrへ✽",b)end
end
_e()for f in E(bG)do
if f.aa>0 then
if e("$|v:オ-/せうy█t?ゆ")then q("$l░W4にr🐱0*ょYYりスxbm✽",f)
else q("$l░W♪3ちっょYYりちラき_ek{xfフy웃ょq🐱0りょr🐱0りユ<✽",f)end
else e("$0⧗+1ょqょrへ✽",f)end
end
fd()for c in E(dN())do km(c)end
if e("$|もYOウえし/こAほx$yかをy")then dr()end
end
function fl()if aJ!=I then q("$l░W∧✽21ヒ-+めヒ+,めxZf✽")end
if(not bR)q("$l░W∧✽22たヒ,め*5ゃxZf⧗")bR=I
end
dX={L=150}function dH()bB={}for cS in E(e("$+ハ:█tZ]█t]@█tZZxYkkYr⧗"))do
for b in E(cS)do add(bB,b)end
end
end
function ko()local d,f,h,g,hk=bd[1].x,bd[1].W,k.x,K,K
for m in E(bd)do
m.bN=m.y
if e("$に_?またウ8y",m)then q("$l4に_?4に_?🐱りカ+t[eh[d4に[eh[dまたキほ/0x$y",m)
else
local a,fn=m[m.M],m.W
local b=e("$|も_iあせし-い⧗,.あへy",m)q("$l░WとょZj5ゃxaL✽",m)local c,bS=m[m.M]-a,K
if b then
if(m.M=="x")hk=I
k[m.M]+=c
if e("$|vL🐱せネマrほをy")then bS=I fn=1 end
for s in E(bB)do if e("$+{ぬx!😐ネ█tdあxZiy",s,m)then bS=I break end end
if(bS)k[m.M]-=c
elseif bp(k,m)then bS=I end
if bS then
if(m.M=="x")g=I
m[m.M]=a m.W=fn
elseif b then
k.vy=0
end
if e("$+{ゆネ⌂|Pみx!😐",bS,m,fn)then q("$l4に_?4に`Dまた",m)end
if not bS then q("$l4に[eh[d4に[eh[dまたキほ/0x$y",m)end
end
end
if g then
bd[1].x=d bd[2].x=d
bd[1].W=f bd[2].W=f
if(hk)k.x=h
end
end
function hl(d,a)if(V)je()return
local j,eu=k.U,k.x
fT(S)local e=B==5 and k.U and k.vx==0 and k.vy==0 and 1 or 4  local c=1/e local h=a and .01 or 0
for i=1,e do
local f,eb=k.x,k.y
if k.vx!=0 then k.x+=k.vx*c
for b in E(d)do
if eZ(k,b)then
if f+k.w<=b.x then k.x=b.x-k.w k.vx=0
elseif f>=b.x+b.w then k.x=b.x+b.w k.vx=0 end
if(not a)k.vx=0
end
end
end
fX(k,.36*S,c)k.vy=mid(-8,k.vy,8)k.U=K local g=K
if(a)k.fp=nil
for b in E(d)do
if k.x<b.x+b.w and k.x+k.w>b.x then
kr(k,b,eb,h)if(a and k.U and not g)k.fp=b.ks and b or nil g=I
end
end
end
fU(eu,j)end
function fq(c)if(F==c)return
for s in E(aT)do
if s.craft==c then
G(s,"craft:n|Z:300")for b in E(am)do
if(b.ar==c)q("$l░W}ハfあx]^eyˇWとい✽23x@yˇWとへG{",b)
end
q("$l░Wとxd>{ˇWとx]?{",c)return
end
end
end
function dN()local a={}for s in E(aT)do if s.craft then add(a,s.craft)end end
if F then add(a,F)end
return a
end
function da(e,d)if(not d and u.dK)jb()return
local f,db=B>=3 and B!=5,B==2 or B==5
local j=f and bB or db and cJ()or{}local m,g=1/4,.012*(B==1 and 1 or S)local l=d and dN()for b in E(e)do
if(f)b.aa=(b.aa or 600)-1 b.Z=(b.Z or 0)+1
for i=1,4  do
local a,aU=K,K
if not db or not b.kY then
ew(b,g,m)if db then a=es(b,j,nil,I)end
end
if db and(b.y+b.h>=lab.aG or b.y+b.h<=0 or b.x<8 or b.x+b.w>184)then a=I end
if d and F and as(b,F)then
dF(b)aF(17)del(e,b)break
end
if not a and as(k,b)then
if d then cb()a=I
elseif N<Y.ab then
N=min(Y.ab,N+b.aO)a=I aU=I aF(16)end
end
if d then
for c in E(l)do
if(c!=b.ar or b.Z>30)and as(b,c)then fq(c)del(l,c)a=I break end
end
end
if f then
if(es(b,j)or b.x<0 or b.x+b.w>256  or b.y<0 or b.y>192  or b.aa<=0)a=I
elseif B==1 and not a then
a=(b.y+b.h>=108  and not fR(b))or b.y>=140 or b.y<=16  or b.x<=8  or b.x+b.w>=184
end
if a then
if db or B==1 then
if not aU then cd(b)end
elseif d then dF(b)aF(17)end
del(e,b)break
end
end
end
end
function kv()for i=1,#aT do
local s=aT[i]local c=s.craft
if c then
local M=c.M
if e("$+{オ,2せネぬ🐱せ",M,i)then q("$l░Wと█tZ]ちエオ/,エx]Ry",c)
else
q("$lや{yや{yょPょZjまた(./チ웃",c,M)if e("$-{yょZSをy",c,M)then c[M]=c.bZ c.W=1 end
if e("$-{yょ[;x8y",c,M)then q("$lや{y4に[;カ+tPら🐱り",c,M)end
end
else
s.Z-=1
if s.Z<=0 then
q("$l4に[kY_m}き_f{カ+tg^qm░Aイ*웃",s,i)if i==1 then q("$l░W4に[kY_m█tZ]ちエオ/,エx]Ry",s)end
end
end
c=s.craft
if c then
for kw in E(bB)do
if bp(c,kw)then q("$l░Wとx_j{ˇWふ1xY?{",c)break end
end
if e("$に[kY_mネこAょg^qmx8😐",s)then ku(c)q("$l4にg^qm░Aイ*웃",s)end
end
end
if e("$|v;ちせネこAちめせ")then
fs()end
if F then
kx()for s in E(aT)do
if e("$に[kY_mネ█t?ょ[kY_mxYly",s)then fq(s.craft)end
end
end
for c in E(dN())do if e("$+{█t?x!😐ネあ█tdxYly",c)then cb()end end
end
function kC()if eT()then return end
local a=e("0|9;6|46;4|ak|2")if e("$|v:オ-せよあ",a)then if B>=4 then dE(I)else cZ()end return end
if dD(a)then return end
if e("$|v:オ-/せし-こ:オ-3せ")then iP(a)return end
if(A!="play")return
if H==30000 then
H=15000
for s in E(aT)do s.next-=15000 end
if F then q("$l~?tg^qm~?tg^qm🐱/め*り")end
end
q("$l░A░Aキˇo1らこo1🐱りxfYqyカもYOらマYO🐱りxfYqy")if e("$v,0い✽3/xYも,")then fo()end
q("$l░WそdhすˇW}tZ;5ゃxaey")q("$l░Jらマqス웃イ.りっ2xfb]✽x_ek{ヘgらマrス웃イ.りイ.xfb]✽x_ek{")et(dL)if B==4 then gq()end
q("$l░WそdoすˇW}ハn🐱ゆx]YyˇW}ハf5ゃx]Yy")if a then kB()end
if(A!="play")return
for b in E(bG)do q("$l4にYYらょYY🐱りxfYqy",b)if e("$にYYたムうyょ_dゆ",b)then del(bG,b)end end
q("$l░W}t[?た(*2ユ^y")end
function _update()q("$l░Wらq/_-*🐱xihd^y")if P then jY()else jf()end q("$l░Wそ[eすˇWそdも*ˇWそaYす")end
function _draw()q("$l░Wらq/_-*🐱xihd^y")if P then  if dc or P==5 then
q("$l░WそcSすˇWらq2め*ヒ0め*ヒ,め◆f^f[ir✽")dc=K
else q("$l░Wらq0め*ヒ2め*ヒ,め◆f^f[ir✽")end else jj()end kl()end
function eD(p,a,z,d)a=a or iC(v0)z=z or 1 d=d or 0
local b=ceil(11*z)local g,hs=cos(a),sin(a)for y=-b,b do for x=-b,b do
local e=T((x*g+y*hs)/z+8)local f=T((-x*hs+y*g)/z+8)if e>=0 and e<16 and f>=0 and f<16 then
local c=sget(e,f)if c!=15 then pset(T((p.x+8)*z+d)+x,T((p.y+8)*z)+y,c)end
end
end end
end
function kr(p,b,c,a)if p.vy>=0 and not b.kZ and c+p.h<=max(b.y,b.bN or b.y)+a and p.y+p.h>=b.y then
p.y=b.y-p.h p.vy=0 p.U=p.U or S==1
elseif p.vy<=0 and c>=min(b.y,b.bN or b.y)+b.h-a and p.y<=b.y+b.h then
p.y=b.y+b.h p.vy=0 p.U=p.U or S==-1
end
end
__gfx__
f07241a6e7606560e760653372462d8033b625009060947271a0429360720240d227b62500f1358371a2c84231c0a275c04223a0aa35a2e050204263a322e885
7212c0a216a0d223265411f43380424490b02d7080b271b06081427b00f211f440a229c02d70e261e43890804232f0805838900bd5c2a2278081b81051ac8b10
06a212d0420420426360d2a70010387140d2803ce2a9727540e39220e2b1d0a2c42de03342a3b6c57460f100b64100917232b042643d420263f0c5f6f1000b35
102481f200b51800224381f2113d429a93d500f218113da285b518d500e256d2611681f25210408750732721c502da740074b387f22bb9f3433dcab050426591
50833d4271b0d1d5228391e231c0b212b0e3a98b8b20424020b0b31140155771ea007440f0724610da9374408160e807103d114054624085d217b285b6b3c772
04b03310f07091f6521547f3312322d6d15515a8f570557055e148200a00f02674d1b6f6d128503140e21c103d40e26c00909110a47490d211cb81c100d128f6
52f3105dd9458241946a84dc41f070d2c45515a8b2053123b26031c5f794b28038a2368055806394a19043a4409cb269c5f2b293b0f490095411f460d204d019
81e170a681211b497979a6d6f25838f73300723670f1556a84dcc25494a190802da8424447946094c05d46f6f15550b184f01214f0a212c02d404282c0acd357
46b158b20590b890872d10314244603420a70010f711a2d96240a750b1a41056b6707d8270e8d94200093420a74294b2648481418094ac90ac90e0721762a126
d2290083a884c03b8480d9103390ba006d3610a3109638079640a0465515b034308922d6f6551034501a221bb21da841abd0d4f017f5f3745550a3b0a350d410
31e05283a384ac76a35023e411cb6060d0e26b80523130554741474170b2e9d68498c6a34710a0d6a0f5d232e05d12a0b285f7528390218c103084104482a390
361bcb91730036a310a3a07300390083b02026f4d1dbb17541c0b21670d039529c83734657998084d03bd0b352b750f7c5e2e6d683225062607590b291a0e050
3a509147413480511223b26b341082e0b236157950a350fb81f67037b6001909a5f252d0524741a82297d1d549c1303720ea002a007291c06037604910555125
f450f7c5fbf3b052522a62106176d3002a002d0060a5f255314943505ab028fbf31149f3305252f662c051a0b2b15452c7505a4100d41029f39670a012a09034
30c4073737106059412a0072448001803acb1052c50190b0c473645732a073b19777c31030d300420031733212528774492bd782307332a0907312e7b1db00e0
42b1b830a0f5f331254350876049f3f0d71c10357a32a0696a00594144dbc2cadc00124202474c7d11e049106087a4985350707d93747090707d63e12a5290d7
a72296606089e351a034f7006c00f6e3401834f444e3821060e800c260342071b0724460f4f20050a400a73125f3c5a4206b73a300f65270d491109001a0e061
e4d03480324db2c9f159e1c3748460c4b21623f6b2696830c3d168c3b3d6504797d152f4505a4020b02a007205e804007922d65047982a52f42a2019f0bc31e0
bb0074105460605460505460b65a35b300f5196160505a01f717625071a02c50050040da3d7227431552411510a4804635a113c44100e4726179a4b01d2055f4
5001806926f252109174b6f310607271b0d12bc52a00d039f223b760b781c160a52a963080855037a32583d3654a10463cd73144f160d450126975f5108340a0
1ba081eba550402350314037206100f14cb2e6f74b2ba10665436352300cb012f021a032c084502750235210b244f14c0073290002e14b00a8318b96608071c0
7371b081b0731d60b1524120a26580621091e07392c1134b00406300225a962644c1f835102d25e332f0b8e346f201f09051a07abbe3916d0500500180700400
19488061ea23a28a3a98109034300562e012b0064b0040b1a4d0350114822572d974220001f0c082506037208034acd37329a83062604601066b48908596eac8
b271e001f0e091ea373cf0bc91a034ea0016831062c012a07c71e0509a6301a0c00701f0a002b06037b681d4501c00a32310529610e09c621032a04d43b21613
9810904398402300b3b2b140150037b6607091029102917160a21dcab07060337081a3306269a0b282b020e40030e40030e411cb73292c4046e3355020e43533
7015832055b8b21276f331792200b1b27114018090a723f510a0d6a0337058a3000190902921ea102331d21720cb3a5031239100d1a01beaa5509001c0805c50
81a4d0050be07051e07282d04355745075003d49f73a5060b2e660d24dd0b33d5060a550f7747426d82643f67251ab5274503da5e30290e2600957c85096b112
c07251c0790050d8900181a7011512e040d2e64ad027d282eb0050f045a77001f04d0033a45061f0b23610a0d6a0f07a931062ea00c04236b20510a3b0a44089
b251c04ad0c4d07c0430b292e0a8102ceac2b227b0fb01f09046c0552cf700c050a370907d85a8d650d62c206c2cb07176a6d292b04701a07012765210a3a822
d6f623f2008b6050f7006830a6fb10844061f0b28239b294005ae22b5096a0accbd19021a0c8b292600190b051f001ac00a652d5a21a42a9f0550b70a0818042
0210b244c0d266b202e06270365723407c297d8250b2920be405b22b833062a071b062e046b03700d27504a330aabb22d6506950c555b89069f2b2c874f62850
516050348027d140b152519610e0bba8415096598500f2a370b21a6055f43d493490c4165ac10b006914a35785000ca0c8c5e600f690b0967607b2467001ea61
7630627032f0b0b173e9005ad4f071c674a8509062a00a1140db00b08023503140b2950c8089008084a071812a557450d0230020b212e02c801dd2f9b02300b3
004292300180c012c0d212a0d05541304294f710b212d07d0ab0961535574496b06700c084b085d096e0f085624700e45260345064b0fbf462d06c0083a860d2
a750d21268f45048505166102352f484e012f0b096e0f046b26102a3902169b081dc06a3abab1979798188a631cbf372273342a3b0d550e5b05281c30074f668
7410a620a27171cb2bf04231e090d5b0e58052d580019261ea0050b09100f25250a5503300abd1abd5f0e560e39a003d8110d5e2c4b3001550330015d115d179
d5f013e550e2648130731db300d881e24bd1d8ccd5f0b4e540e2bb6b23524170a232535033723212d858d5507068e5305732e0b7a120c6002870345085503781
5020b26b20d815d530708130e520d20400b09728535252a3d2020470811060c5d24d13d26c20d2564100937081877410e510529470e190e1b297709a40b28230
336081504054d500705120c0e120c0f4e5105241f53140f970d4701700b0d5b1b2e95b410091b4a93900c07475e178b26bc480b200c140c0d140d217f499c470
04f8d530d2bb50b314aae024749300c092d501c6d9b20740b020b2b113701bc0e120787c5660d5a961d5d46005a153004067c6d202303410273034101de1e080
605d93b0d8233a50609620714188f800a5d6d282d0975085b1526096247788808791136020d20222b1b050d2715350b031d232b0d4c091e088803140d292d1b0
60d21c008390d212d084803bd202c99a70d264108380d26490d590e5905280c41b99c470d480b16823b755916028b15260b3b71091d590e54391f5523bd2a784
b007f3a8d5559140a310d293f0f18c80a488415240a3405591234130d21c10d570e510d256468090a47032585590625300f139e24476f10074b3f0b0b3a18320
55912055b05588b3b71060836050e59600f414d1265090528930b88310d297919600b890a4102779f61123a1e27b120099e5c0e29481705d94a261a0c30093e5
d0a29233002cd0276061a291f0d0a26bd277d8109670d08581baf019198bfa513731e123a83113c1e1a823135240510367081b2a00f493d205a1d293c3471a10
5160d2923090d2610252a1090009003a10131a396300e11b391003515040821b180082b3084126d292808310311331a820d2460013b11300d244e91080a3805d
36f3d2327531b463d271c008c11140b1630067c1d11b990300ec0061aaa75a0082090083a80047d275707792d256c103f3f474776af34103d541000343410093
70bc3258517449f3409b5174223051506051506051508018c24081b2121641f252f3d6d15231b12d477261f0e2c4721c410319a15d657332ac006800685a5a00
f19473050041ec004292b300c0e227b3a2976831721752c5626986f741615077d1f152a175528375c410738592414277f7a960cac0750096113bf21162c04b80
c741d9a35cd152f310f152436883c28042c4570a428920e205109a7a0710c0caa600727ba1f180b119106270077c91714512b094a112d152746800d300fa62f0
056800d311b1e805f19a0062f00aca66ec250012d1ec00680090c7451cc26250057205837552910075e371120075e3568314e38983924199d17ba1c034700520
56103b4092d36c0075f175f16cc7c1f175f15c5c75f75c4490b042942044f726445c4406801900c118c1701810b1e1311331b4314731e15170f41a002a43100b
30f07102c1491b004723a831e13108c174b30013c15087c240989103910391e50003993081707ae622a4e07116cb8353d103997081ec5083a28aa1715450c5b0
8410078112007484c0369815520002b08b25a282d1b311678bc200b8e700b3a140a21c505ab18b03e752c5a251329650d036aa5690524120a21c005031d24400
a26b7450e174507098a4d03276c2c7416a9810c7428a038750a34352105a1381f552508196208c00c9a1512a9b1098e530e103e500e182416a301393a8e1f41a
4791a8e118108122d6f240f45048c06c50a4108577439850f49bc200b28500409660f01d83f4a35031a3b84173c41063e1b810473170813052a1770018730010
d062c0460040836a4373fb0031e123e140a3e131098141b30041d19bf28460851098f430d910c0733212a910c31c003b10e336b81075c361dca140b1da220cd0
27a340e361a0e82950e835a175119bc0c780e3c8c311820900129420803470651200a351dc30ecda005109e9b840510998d1e871a071c0e3c81105e351469626
71a0c0e39c4180834100aac42045a7435371b098b81040e970e327e827a109c200b06260946a00c39bd0e30471124594a1c34551a07b42a7c400415371536098
b8408247c262a180346700f9b83450055061d98889c74112c887c289c7c11251128203b10500404251e4811874106a60d1b840b81073c8e38540e39a006118e3
91e030e39374804303340032a0ca065318099009fa40a352c2008209812260e335c0407332b020448112c8209210429a001092d331f4304481c0c79209778222
b8008262f46100d142e6e32b4077d14088b887303490c403423610f4a8500b116cd149d143c76152341200610b40c005a34081b350731271731278117312f0d6
08c1b420a2b131f531e12854d181e1314082109b7430218867002ae36720b0c781e1533841740b306990b040d756433a9b50671070627085034205393125a2fb
00f6a1961040d9709bf6408122b084c02750a3516a3a4174e9430074f20074b1f742653121a0467a85e1541281e12019e1503970153055c5741055c550da8be9
5087090013d1c392c00c7085a93a00e130f43a00d1d8fb00c33758d159d181f25200d0a205730700e1f200a3d147b10847742073e60070b028f5d11343a11352
0023b7d1575610b291d055a4e0c4b265300c5046019207a13170127013293061502320804096a0a065f2107212a098135510824150b27720b236d12012003147
2870c5419328102300f67329030074c298132057e6dbfa1001d30700e1d123f511237393709073b1472073350010017112a0733154f3a33a10d643c1c7000903
10302c10a71441c30096930acaa0a62188430803f24343101900c200a33113103073c8a30310b734b0d900049847230900744ad046019090d93a13b14752c220
083751f241c1e1308813b1d6c75096670500b5b743b424b4251340e150e138e1c7b2d900e1f200206a2008a3a3c16a881323c1e1f20022625085019060a79bf4
10b4c140392400404013403a4040e1d1f508308188c137e1317312e4b3a3e1303ae131e123c1e1fbf30008a8f2115109bc04f60020739171d600f2313ab3fa08
d6a141d17ae67332753147b7b35aa120736009e1557a9c106300313a226734c0a762908973072430133151c191a86096c080077261a071c191029c00703a9154
91029179e1c170813a03411b00e1fba35108d641d7710431b4c182311337c1718166c200537181ac96a941d154914c009c3a91c1029171c15020b04341d1b081
e16300c231130003107d6c341036ec7430f4b343d136001543101466fa53715400fa5374b31051503a7425f3105300a381b081e1244100131109fa62d0821331
b40347311331cb31205316432053cb10432014508710f10062f007d1531043415381b060e149b7003060e1306149f32bf674007449f3c57282d8d36c81600870
01c0f04b10c14040e1c17013003809f08b380900c2827282536a10b8b212ea823060e12541b8804054f280b81049728a03e246309081e89176e1c170f5d5e81d
60d1524150725181505a8150510814e114e181e50054918191c15350605174b33922502004c47040373a10704028f5005008e109c24331708120802037618a00
e50053e1c15391c171c191819300034341523123738547007317c728f50024004173040358d18192515067a151741001750574108209006a1052c1260434a1cb
52f23a00e1a31083601303c27304c1f82361b811a36a000154917600c27332f0c5e1d76c00b113b1e131f5313a10473c00c230734430ba337236f07058065040
712330e0e4c04246c1b0e7505630e700f20641a070159958604205a340e20700817060e76080c75c58064171abf58199e5b630e2515499e7b640922261a80025
00a070159381911300390093815031b3e25cb6109154065492107061ebf4d1e4cc93e1819113a911390091815031e312c040dad1813a00e1d810906131e5c100
d102586040136083123a10139150834111d271c6e70061d115e161391561b1e55a0071756060e1d147a94139009150874100d29116e7109250209220a08123e5
4100d131446070e1d1f5e27be130141350d23600cc3c58d332a8d171126080e232b06081a0813a53131403101910e71080b623c08112940032918800d1717be1
bc07f4226181a081e130d28900804015307015c158f1911341025425311360206151dae11a4002450a4720bc2710e700f881a8612581a861c150833103d10254
e403b1e13254610510813125b231e0aa6430cc25ccc15031aa4640e71054910441561004f181e030e730d271531bd212e0aa04b1934176e710cce1e030810413
e740aa8901b0700510e710f87a9400f2b700913a0041eae70093e030b44de1e750d2f962f0173310d8002088a141e4814760e0706081a03460917880333056b6
00a07054b415f11654a26430e750809079563081a070544754f1803c10a212cce7f0f85640a2653c109311a271abe7b6c05660b25178109352a27b046132f080
5690818c81b4e700c1854100d17070e29a50d83291e5008150705c54f126818c79e1d0301ce291e0305491d13291d50081f222e26490cce1c392411c80e21253
811393d851046151f29210435610d2e6a0ccb4e090e271e099819282314040ece2a360ac006d51c050815c8231e7505620e229104c50e200faf7a27b33d0a29c
c0e73056c0420210d0e71056d04202105b00a03350abe1429230a24400f0a0f0a0001b00513737eb0031e13731c1eb21873042c4e1eb0031302187701b730010
90a700e7730082c3e1d1a8b2c0d15740311b81ba004600e600360036009a003112360007006ba22b42c43231126b0007218730d23551e151c191c1913500c3ec
0071b1a04232f042356400617189a2002291c351e161e610b2c0d157b1e0c30b104089542308c1d1c19108c1e1c161c1f1c116c1531b630012c1d1c1c308c1a0
a23b00c1c31b4551f0718a1051cbd792b09c00517151eba20022eb0081e182d180b2c9d021a004c0eb7a9732c1f0d460e651a851315104c1404271e042299151
08e02187703230b20250914c00a0a212d0b2784053c3f1ec0090b2c040d0570010c032307a641b00e10500c80051718a000500511b6290e6a2a942c412517151
1ba2002284f0857300106065348390db3080c3e500c168db40f05782e084cc41c3513251815137c13d00d181890051e150a29742c432d1d8e1d1d0218730d2c4
730010137153a0db82e13b00613ddb40f05782e084ab41eb0c80b193b14875e9eb4204b1ebb29290126400a00c104d20b244b054e11b0030b2c9c0e2933061c1
4c0041f2e1c180a44310a4d60900c1913230a4501ca48092139170420430a40005e151324cdb00b0817129db67000442044032c1811271c18180db40f0577709
00e1f144c1f1c390a40002506240820bd171c04592c391c1e15170e22ba400716653c1e1b15351c15340e860391ba20022a40066db40e057890053c3c1d500e1
c112311250a4007b488031c0d1e500e196d3a748d0026053e112e108c351318900e13270e294a400d97311e0539c00e15317730020d00c3066a4000496009140
e057f94662406c3236624012f00190b0850c9004409610a017484d107500850051c16105a294a41046d2a9f1531653c034308ab2750b008700a41071e0b2c9c0
21a0040061961040e6c3b10180d032e0323048b01204d1618151323048d0029081518500e1d132c18151478048d09c30b20210c35332538153c1c0b275d00c30
93c2c1c353c18180db50205791445396f282f0015440b0c032e1f1071001546091a41060e6006146005317003b001c00804a7056e0a22b816146a186904a5012
d0e6a294535c80015460990a0071965426f0b0a410b15800907289c800d1f11d00e1f180a22ba2780001158091d151b1011526c0348071c0a410e910f14b53f1
53f1c0621031f01221872042c4d0a212f0a2973c011576d0011651c0011576f1b800516c10610116b1c00115c033011575103480075108800116fb0115e03301
154d50a400d9110bd1440b5893f04ad0e040e061e500e1f1c1f13a2200e151704ad0c01884b0b1d04a4d10f04a804920591d001d00c1f11d00813ba47004704a
802320423b4a80b1d04a8080b14a20763c0091d5b900126b00d16800a0e804f04a2044c04880448001d393304aa810442cc350407da9329a2200853490a7db10
93a2bbd282600180b092f02cc310042c47509600c900a0c3315431c16d447012510240a212d0d2b160d4a016802c70820bc0b0c90b30a071e03293f1c8004bd1
f194005360db10d053125c5c940081915c5390421cd4a0758001c01250b0e3b196248901b0815090e392b001b0875371c1c3c1e00115c8723bd1e001b02331e3
92b0017604c09132e132c1f02d1051f001764d00e393b00190f710c371c1c3d18191f02d10e1f00190904031e302a0ba50a081ba33bab0f0f710036303d302b6
90f0d3b10630d063822a8202f2e42a822a8214184294e278c0b0b102b1e4b690f0d3061a15f51082e4f2762a82c640f550a2e003472410d320d0d363d3a0f0d3
d3b3304722503950f7f5304950b040a216e0a8d0d3b6907090472447a624471002b3f2242a82f60250a275e4f2fca82a90d3b1d31af0d39047302630b0fb1044
0d47f55063f224e48202e2f870f72a1006fc1006630db006b1a63c30b01a1078fcb01a10632ab350e299a04724b01a10b303b3a6b1a6fcc647300de1f72a101a
a8100218f2e29990f7300df70610fca81090d0fcb410b303fb10a3fa5400a8c5fcf7b53cf240e278782463031ab03c24fc155810032a635400b5a3a810b0d020
b050a24d046330155039246380479080581003f2b182b4a3b0b149f2e4820218e263f202801547700d2aa8d080d02563241ad0fb1002827682022aa24d59b102
1450151092b3031a103c30f080d00378251a159002f282f2fbe200c130025015a81025632439307080c6304430d06330151002507002148220a27544f2a015a8
1026b624258006a8581003a2d9fb5076a28039253002b10263a0b063f803b10220d00dd003c0d030f724d0fb508202f20b00c1d6f26302f2a0b0fc10fc10b114
b1130270c61092b18203b630d03015b5182a496de4b0b10282b1b4b050e212a0131482031482a0d003138202c05858b58263f2fb10b118f282f202f2d2e04058
1402c6021376fc10b1c61382b48239038214b1c058582a10392afb10fb1082b3d267f213b0500b208c0026f8e470b0d4800a5058100d900dc6b063f263f24950
e29940f53082c6024507b4821402134930aa27c610f824263070f80d0610fb501af7b5b1d2603802138214f5f2fb50131402136303f682b6030d1025f830b080
c6101aa8251063f6d2004080b102b1022a13821382142a148202f66330d261a0f09280c610a4d0057d0ad2804080132a1476b41402b4348c008cf710033c0d24
f0807092307080b49084e0c4e2e4c9101413c670c5c61302c68299f259f2fc10fcb01a30f80d2af0f826fc7048f007f68250d28040f730146630b4b0c5e4c62a
60b0fb4710253c307080b430922420c6106303b118f26de4b082e48230c513c6138214e449f263021418a0bc0724a8300dd025f824fcb4a8500df6d28040b070
84e027301314131402771070d602b40282f20214fc10b3246303b62430f7b4103924b10220d2c040c05013a00c8094b47682708b3013f214f2e4500c80d9100d
100d1020d0036330f750921a10b33070d2c9b084000710e41314e449b140701382c6b182f240b063d294108015a81092630d1025d267241482e414130b106094
14020b309100f8b00c306c0350472af08015a8f0e2e0821082b070b414b414820213fb1003f20213b08469f818fb5039300c3094801510fc1042050db2002a13
0030b07013a09082761a3013026382f2b4404710f81a7285f7104820463047d26760d01302b0508213f2b102f21340471013f2fb30b01510241a471024fca8b4
1510e2e4b0b0b41402f5b0500282f282028202130218b4b1e4301524154724f0e26324131813821376c682f2140190e04614b48213820c60d91824d4d00af8b1
a0b0b3d260409070b482021418b05002b482e4491482b43440278220c6a8100d24a8109070fc241530d2008281ba33bab0f0105c35a10853a94229c300a29732
a9a1da084300904341088700c072a730421202b800d9006a000809003151a872c03372c03372c09080914132118700320034f05671a9b9d410c8c4834081ba00
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
ae341a0838c6000d341f3c5d001f354c011f11281f116e00314900a300a00047009d00470064000334163011ce371961341a8792001f7900c434bc1a16d6286b000e343f24150c914f022a170e9147786dc5141fc51464006835c5149d00683cc514a0006818c501343d2c681b68306828682f6839683168291f010268206841
68446895684068456853003d14b4146300681cb49000b4141db41419b4141eb42c7bd777062600590023be1a2313b91ebe1a1e13b91fbe1a0a2771152e0832128b080c2e712d9a2d29082e9f0c12ce07cb00029f035453691458351f191d351f821816191d1808240022126d042a9f2e00132a92011f192f1f823c16191d3c08
125c042ab72a772a440c24c6d756ce00216c11c5c91c00161d170b24400924150a2a29b0001d040b43ae000d260e06020c43ae1d244c2a4c43ae19cb79260ac61e1f191d1e1f823516191d0b4306d124110e126d042a9f2e00132a00020c5400030f430ad41b231527391c1e23199a27714f0123062e00b818062a110e2e4400
2d041b126d072b44042ec11d18197c2a160a8e00133e1b0637cf2e20d632042a44047d150e27a000140f247a27b38e701d18b0830a099d001d712479c9017550057da92674000f43078c1e2453d2b02279a70c5c430b160e0a2771430787b01b46374407431600180326ae0115c5a8a7a02492d564244c2e00132a00142d0013
5400070d260f5603265101690309080208c706764d0b06764dba010c4d08041b4d09288f000f8405a91c18b0135043230306480229048e44b0020d4400430e280a4a05964807085a4a06320e8404cf4a06570c4a06990a3ed1260d06834d0c040e0a4a0b400b100c51149135016334be1a1f631a3c7014001c397c007700b11a
95823d3a00b1a4067209a407a1ab33ab33ab03044f21178dc60018141f11231482231421c134c19b00c11a15c11a1c719b00711a147124721400c5111365277ab0117aa30014160727a001279d4700700005277a0627236600161c11500030002739194700ce38094f15a0001d35a000470018161d1e18084d040c5c1176118b
00ce00171419141113b0030d9f47034f9d0017141c1f1714b4b70117141617062e160e0d7c4fc100167c003c06342104bd000e064c4fc100ca00213cca00183cca0015a02e13d42515336b08090f27140d6b03091603ac0d0c4509ad01ac0d0845091804ac977e181600ac0d037e180aac184509180c2db60d7e21060a0c2a21
0d0c7e1f02ae320a0924460b7ece0a57010a3e190e097e085351001324210f077e880a5132010a0724210d067e0653960996ae24bb057e0724230b2e210e047e06530b6e0b2eb7037e06530c6e5700ae490d970a3309970a330e127803260917c6470a0d6e0d63052440050b02a824402c7d8c197d28137e470a6116d6b724a0
7f56240e034b3b09bc60bd6f75290ad72820266d0d2606576901c8010e24400a43005043321406517b277714430a9d4374015a89225a002715330f084357014218070e1807336b223a2798af0533084d013901034506045108044506075108078d1974012715231419054d0728834539180e0329450608180e03080645055a00
012715443905330a4d0c230f091819701aa30016be090f24130e05452f7db29e05330b4803190f0b187038160208450627232099451d7d195114072d724809500b4532293b1831394532291b45191e267f01090c480e560dcc5a180604cc7618064a03190cca09330051020e51692f534aa63b4a074405084ac8220c4a0da14a
0f207643ce0527839f01a744072783294d0139032783292c2f4d0520072783ce00192f4d092003278329392f4d0c44052783292f48003907278329054d00088f1050070b7889d70c0716055a11430804087306430806070c480064105007065a001439054a7f08bf4a1f0744054d000c08b02906331029063310290633102906
33102906331029063310290633102906334d00440cb5b509ba27c6b5330824a100090456ac0e0a181c7cac0e0cad033753b5330bad032420042d582d2002d628090924170b244002082ba92b3902082e440d0724230f2a1b5abd000f371b5a2d04bf2aa12a190a0a970a3309970833033740033e1b7612a60d27148f2a39072a
20323e39073e20322b04c3012a200b2a4013541b0b5439132b570e2a440d2e00140e54200f5440693406060bc00c4007c00e3908c7170fc078072420082e230cc00428b009230129053ec1840f405e00c0014435192d190d840b40b00605582420062e230e8401cf2429043e160f4a0c4407242008260704040ac20520064a01
77106740042a150e8e06133309100c0a4088c7160e3309100c05a1012606bb33094301061b3309100b092007aa29018e001b272c00080f00b9b90618ab030eca828232115a253f0c251a1e277119001e7c9b1a1e2e53b9821425067c2a711d7b190082010c2a160a27505a11387d8c042b710237723f08249223008201ca0718
385a54190a27500106cb63275007067c2a160f07067b1ab91e342415ba249d2601a00024219c062ea82a717da026046e2b92278c12ca0b2a9f37981600321102ca327d210a260719571a041600747b0824a8260021cc9b690107190a7d4c145daa000103260f581d7c120aa806260c19ba062a532606210c26019d032605160f
2415442bb22e9d2606210c54210c260b44042415872e210baa8c2609a82609c6067b379a430b230bcbb30506430c170a2b65d5210fcb72260515872605150f54210cd74c2609502b4ccbb34d087a27a80624150f4d08190c24150c264f0caa8c43cd034309b343049d4d0250d52187064305150a2750834d01210a48096e2600
5018b0030f169c0e4800210bc7230f26015803084300190e06062bc9d7a008cb230a2605a00648021651082e921a04374452064d04170a260664043804a77006430817d6150c48036606087c4304130c084303230f75924700022a921c34120a44002600150f2a4c034302c98e213c5d084332000f24b20224920724922d4c05
2a9254504301130c4d0ea013261a0a260e58430a40002a492e4c084a05c9840a0c15ab5716b5919797b5b50b5d055e0b25180d25b50b45090d203d0f085d0b5e08255d0818052a2801065d0f5e062d98030f5f01093c013d975d0f315e052a28094f060f4b5e042a28035c0aa666013d855d0507865e032ad40138990718035e
022ad42f071801065c2e322f5d0107187847015e012549071e091e2e561c52a7501400190715020c1e020c4f5e0125145f13049f5f012e206c9a93000c47571e872db64c082d53090f6d770d2ec6040c1d042ea84f994c07408f5d032e20093e39625d140c295db032632e234107b10c1e0287d58c065d9a165d430571000177
0dc75603c7651e0e0806c7179c0d6a260d4001888f005a6d2ab743039f880878193106022e79012801032866521c036043ca0f880813042e061b4d01210c2e281f03040d20810f095d095e0925084cb1994c072a406f7b01195d095e34195f25b32ea9072a400f1fc8082a40315d075e012a7a64080925b501850052140d3d00
2e1b0d052e1b575d055e022ea92200622ec9221c5203041e525c2e20094dc800d628022100995e0c2a1623b8b86f1d526d0f3c00395e0d2a61019100058d06084d0e720145006f1409972f2aa8aa170b2a002c4a09708d030c1f04740c19040b040c4f22352131cd1c00870b04211957345a016c2130cd1400140c0441571ccd
14002c57350ca2002c340221410c8100cd380104871ccd033404218a35cd4f0103571ccd06340319216d1f308d06490e490949907f4915c303b48ca61f4e1eb4048b3d4e31568b1f671eb477031f9c31b428095c60c402b404b16a201f0415c303201f9411833d94490004043d8c4f7f000304380908490e491e1815055e065d
08074f06931593037ba3197b00395d380c6d447b015d140257249200312aa97807885e1c095e1900391e4107a3311974351e5d475e1a74350624130c04355d1f00c918198d001907cd0721005e475f5d01073500190cd2050d245393ca1987319aa3198707175a93035da606025e1703068d0000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__label__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
000a99999999999999999999990000000000000000000000000000000000000d000000000000000000000000000000000000009999999999999999999999a000
0000a0000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000a0000
00000a000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000a00000
000000a0000aaaaaaaaaaaa0000aaaaaaaaaaaaaaaaaaaa0000000aaaaaaaaadaaaaaaaaa00aaaaaaaaaaaa00000aaaaaaaaaaaaa00aaaaaaaaaaaaaaa000000
0000000a00aaaaaaaaaaaaa000aaaaaaaaaaaaaaaaaaaa0000000aaaaaaaaaadaaaaaaaa00aaaaaaaaaaaaa0000aaaaaaaaaaaaa00aaaaaaaaaaaaaaa0000000
00000000a0aaaaaaaa9aaaaa00aaaaaaaa9aaaaaaaaaaadd0090aaaaaaaaaaadaa9aaaaaddaaaaaaaa9aaaaa000aaaaaaa9aaaaaddaaaaaaaa9aaaaadd000000
000000000aaaaaaaaaaaaaaa00aaaaaaaaaaaaadaaaaaad00000aaaaaaaaaaadaaaaaaadd0aaaaaaaaaaaaaa00aaaaaaaaaaaaadd0aaaaaaaaaaaaadd0000000
000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaadaaaaaad0000aaaaaaaaaaaadaaaaaaaddaaaaaaaaaaaaaaaa0aaaaaaaaaaaaaddaaaaaaaaaaaaaadd0000000
000000000aaaaaa00000aaaadaaaaaadddddddddaaaaaad0000aaaaaaaaaaaaddddddddd77777aa00000aaaadaaaaaaddddddddd0aaaaaaddddddddd00000000
000000000aaaaa00000aaaaadaaaaaddddddddddaaaaaad000aaaaaadaaaaadddddd77770aaa7a00000aaaaadaaaaadddddddddd0aaaaadddddddddd00000000
000000000aaaaa00000aaaaddaaaaadd00000000aaaaaad00aaaaaaadaaaaadd007700000aa77a00000aaaadaaaaaadd000000000aaaaadd0000000000000000
00000000aaaaaaaaaaaaaaadaaaaaaaaaaaaaa00aaaaaad00aaaaaadaaaaaaad77aaaa00aa7aaaaaaaaaaaadaaaaaaaaaaaaa000aaaaaaaaaaaaaa0000000000
00000000aaaaaaaaaaaaaaddaaaaaaaaaaaaa000aaaaaad0aaaaaaddaaaaaa77aaaaa000a7aaaaaaaaaaaadaaaaaaaaaaaaaa000aaaaaaaaaaaaa00000000000
00000000aaaaaaaaaaaaaaddaaaaaaaaaaaaadd0aaaaaad0aaaaaaddaaaa77adaaaaadd07aaaaaaaaaaaaadaaaaaaaaaaaaaaa00aaaaaaaaaaaaadd000000000
00000000aaaaaaaaaaaaaad0aaaaaaaaaaaadd00aaaaaadaaaaaadd0aa77aaadaaaadd77aaaaaaaaaaaaaadaaaaaaaaaaaaaaa00aaaaaaaaaaaadd0000000000
0000000aaaaaaaaaaaaadddaaaaaaaaaaaaadd00aaaaaaaaaaaadddaa7aaaaadaaaad70aaaaaaaaaaaaaddd0aaaaaaaaaaaaaaaaaaaaaaaaaaaadd0000000000
0000000aaaaaaaaaaadddddaaaaaddddddddd000aaaaaaaaaaaadd077aaaddddddd7700aaaaaaaaaaaddddd0aaaaaaaaaaaaaadaaaaaddddddddd00000000000
0000000aaaaaaaaaaaddd00aaaadddddddddd000aaaaaaaaaaadd07aaaadddddd77dd00aaaaaaaaaaaddd0000dddddddaaaaaadaaaadddddddddd00000000000
000000aaaaaaaaaaaaa000aaaaadd00000000000aaaaaaaaaaddd7aaaaadd007700000aaaaaaaaaaaaa000000ddddddaaaaaadaaaaadd0000000000000000000
000000aaaaaaaaaaaaa000aaaaad000000000000aaaaaaaaaad770aaaaad077d000000aaaaaaaaaaaaa000000000000aaaaaadaaaaad00000000000000000000
000000aaaaaa0aaaaaaa00aaaaaa0aaaaaaaa000aaaa0aaaadd700aaa7777aadaaaaa0aaaaaa0aaaaaaa000aaaaa0aaaaaaaadaaaaaa0aaaaaaaa00000000000
000000aaaa00daaaaaaa00aaaa00aaaaaaaa0000aa00aaaaddd777777a00aaadaaaa00aaaa00daaaaaaa00aaaa00aaaaaaaaddaaaa00aaaaaaaa000000000000
00000aaaa0add0aaaaaaaaaaa0aaaaaaaaaadd00a0aaaaaadd000aaaa0aaaaadaaaadaaaa0add0aaaaaaa0aaa0aaaaaaaaaadaaaa0aaaaaaaaaadd0000000000
00000aaaaadd0aaaaaaaaaaaaaaaaaaaaaadd000aaaaaaadd0000aaaaaaaaaadaaaddaaaaadd00aaaaaaaaaaaaaaaaaaaaaddaaaaaaaaaaaaaadd00000000000
00000aaaaadda00aaaaaaaaaaaaaaaaaaaadd000aaaaaaddd0000aaaaaaaaaadaaaddaaaaadd000aaaaaaaaaaaaaaaaaaaaddaaaaaaaaaaaaaadd00000000000
000000ddddda000ddddddddddddddddddddd00000ddddddd000000dddddddddddddd00ddddd0000ddddddddddddddddddddd00dddddddddddddd0d0000000000
000000dddda00000dddddddddddddddddddd00000dddddd0000000dddddddddddddd00ddddd00000dddddddddddddddddddd00dddddddddddddd00d000000000
00000000aa00000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000dd0000000
0000000a0000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000d000000
000000a00000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000d00000
00000a000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000d0000
000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000000000
0000000000000a0000000000000770000077700000777000007070000077700000777000007070000000007000000077700000777000000000d0000000000000
0000000000000a0000000000007000000070700000707000007070000007000000070000007070000000007000000070700000707000000000d0000000000000
0000555555555a5555555500007000000077000000777000007070000007000000070000007770000000007000000077700000770055555555d5555555550000
0000000000000a0000000000007070000070700000707000007770000007000000070000000070000000007000000070700000707000000000d0000000000000
0000000000000a0000000000007770000070700000707000000700000077700000070000007770000000007770000070700000777000000000d0000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
55555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
99990000999900009999000099990000999900009999000099990000999900009999000099990000999900009999000099990000999900009999000099990000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
05000000000000000000050222000000000000000000500202000000000000000000000202000000000050000000000222050000000000000000000222000050
05000050000000000000050222000000000000000000500202000000000000000000000202000000000050050000000222050dddddddddddddddddddddddd050
05000050000000000000050222000000000000000000500202000000000000000000000202000000000050050000000222050dddddddddddddddddddddddd050
999999599999999999999999221199999999999999999992021199990999999999999112021199990999999599999112299999d1111111111111111111119999
a9999959999999999999a9992211999999999999999a999202119999999999999999999999119999099a99959999911229a999d1161111111111111111119a99
9999995aa7aaaaaaaaa999992211999aa7aaaaaaaa9999920999999000000000000000000099999907999995aaa99112299999d1116111111111111111119999
0501995aa7aaaaaaaaa905022211999aa7aaaaaaaaa0509990000aaaaaaaaaaaaaaaaaaaaaaa0000999050a5aaa9911222050dd111161111111111111111d050
0501995aa7aaaaaaaaa905022211999aa7aaaaaaaaa05900aaaaa00000000000000000000000aaaaa00950a5aaa9911222050dd111116111111111111111d050
0501995aa7aaaaaaaaa905022211999aa7aaaaaaaaa0900a000000000000000000000000000000000a00900000a9911222050dd115111611111111111111d050
0501995aa7aaaaaaaaa9059aaaaaaa9aa7aaaaaaaaa05900aaaaa00000000000000000000000aaaaa009599999a9911222050dd111511111111111111111d050
0501955aa7aaaaaaaa5555900000009aa7aaaaaaaaa05099900777777777700000077777777777009990500000a9911222050dd111151111111111111111d050
05019055a7aaaaaaaa555590a000a09aa7aaaaaaaaa0501229999990000000000000000000999999a7a0500000a9911222050dd111115111111111111111d050
0501990057aaaaaaaa555590a000a09aa7aaaaaaaaa050122211999999999556665599999911999aa7a050a5aaa9911222050dd111111111111111111111d050
0501990a055aaaaaaa00559aaaaaaa9aa7aaaaaaaaa050122211999aa7a55006660055122211999aa7a050a5aaa9911222050dd111111111111111111111d050
0501990aa005aaaaaaa900040211999aa7aaaaaaaaa050122211999aa5500996669900552211999aa7a050a5aaa9911222050dd111116661666111111111d050
9999990aa7a055aaaaa999040211999aa7aaaaaaaa9999922211999666099000a00099666211999aa7999995aaa99112299999d1111161611161111111119999
a999990aa7aa005aaa4444999999999aa7aaaaaaaa9a99922211999666900055a55000666511999aa79a9995aaa9911229a999d1111161616661111111119a99
9999990aa7aa0a055a4144a05500999aa7aaaaaaaa9999922211995666005522a2255066605199000009900005555555599999d1111161616111111111119999
0501990055550aa0054044aaaaaaa49aa7aaaaaaaaa050122211995090052222a222250090519900000000aa0009911222050dd111116661666111111111d050
0501990000000aaaa04444aaaaaaa49aa7aaaaaaaaa050122211950900522222a222225009059900000050aaa000955522050dd111111111111111111111d050
0501995000050550a00550999999909aa7aaaaaaaaa050122211950905222222a222222509059900000050aaaaa0005552050dd111111111111111111111d050
0501995000000000a50055440000550aa7aaaaaaaaa050122211509005222222a222222500905900000050aaaaa5000555050dd11d11111111111111d111d050
0501995000000055050505550005500aa7aaaaaaaaa0501222115090522222000002222250905900000050aaaaa5550555050dd115111111111111115111d050
0501995555000000005550005215550aa7aaaaaaaaa050122211666052222200000222225066699aa7a050aaaaa5555555050dd125221111111111125221d050
0501999aa7000000050550020551999aa7aaaaaaaaa050122211666999999900700999999966699aa7a050aaaaa0555552050dd125221111111111125221d050
0501999aa7aaa000000000020005999aa7aaaaaaaaa050122211666052222200000222225066699aa7a050aaaaa0055502050dd1252211d1111111125221d050
0501999aa7aaa000000055550210559aa7aaaaaaaaa050122211509052222200000222225090599aa7a050aaaaa0000002050dd125221151111111125221d050
9999999aa7aaaaaa000000000211005aa7aaaaaaaa9999922211509005222222a22222250090599aa799999aaaa00000099999d1252212522111111252219999
a999999aa7aaaaaa000000050550990557aaaaaaaa9a99922211950905222222a22222250905999aa79a999aaaa0000009a999d1252212522111111252219a99
9999999aa7aaaaaaaaa000000000990005aaaaaaaa9999922211950900522222a22222500905999aa799999aaaa00000099999d125221252211d111252219999
0501999aa7aaaaaaaaa0000000555500000000000aa050122211995666052222a22225666051999aa7a050aaaaa0000002050dd125221252211511125221d050
0501999aa7aaaaaaaaa905000000000dddddddd00aa050122211995666005522a22550666051999aa7a050aaaaa0000002050dd125221252212522125221d050
0501999aa7aaaaaaaaa905000000050d77777dd00aa050122211999666900055a55000666511999aa7a050aaaaa0000002050dd125221252212522125221d050
0501999aa7aaaaaaaaa905022000000dddddddd00aa050122211999a50099000a00099005211999aa7a050aaaaa0000002050dd125221252212522125221d050
0501999aa7aaaaaaaaa905022000000dddddddd00aa050122211999aa5500996669900552211999aa7a050aaaaa0000002050dd125221252212522125221d050
0501999aa7aaaaaaaaa9050222110000000000000aa050122211999aa7a55006660055122211999aa7a050aaaaa0000002050dd125221252212522125221d050
0501999aa7aaaaaaaaa9050222110000000000000aa050122211999aa7a0aaaaaaaaa0122211999aa7a000000000000000050dd1252212500000000000000050
05019999999999999999050222119990000000009990501222119999999000000000001222119999999009555500955550050dd1252212509555500955550050
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
50555555055555505555550555555055555505555550555555055555505555550555555055555505555550555555055555505555550555555055555505555550
a0991111011111101119a90922111011110000000000999222011100909999990999999090011101119a00509500050950a099dddd0dddd05009500500950a90
909955550555555055599909225550555550000000009992220555000000000000000000000555055599005559000555909099dddd0dddd05055900505590990
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00022222022222202222050222222022222202222220502222022200000000000000000000022202222050222222022222000222220222222022222202222050
20222222022222202222220222222022222202222220222222022222202222220222222022222202222220222222022222202222220222222022222202222220
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aaaa00aa
99900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999900999
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
22222222222222222222522222222222222222222252222222222222222222225222222222222222222222522222222222222222222252222222222222222222
22222222222222222222522222222222222222222252222222222222222222225222222222222222222222522222222222222222222252222222222222222222
20000000000000000000522000000000000000000052200000000000000000005220000000000000000000522000000000000000000052200000000000000000
20555555555555555550522055555555555555555052205555555555555555505220555555555555555550522055555555555555555052205555555555555555
20500000000000000150522050000000000000015052205000000000000001505220500000000000000150522050000000000000015052205000000000000001
20500000000000001050522050000000000000105052205000000000000010505220500000000000001050522050000000000000105052205000000000000010
2050009aaaaaaa910050522050009aaaaaaa910050522050009aaaaaaa910050522050009aaaaaaa910050522050009aaaaaaa910050522050009aaaaaaa9100
20500099999999900050522050009999999990005052205000999999999000505220500099999999900050522050009999999990005052205000999999999000
20500099999999900050522050009999999990005052205000999999999000505220500099999999900050522050009999999990005052205000999999999000
20500099999999900050522050009999999990005052205000999999999000505220500099999999900050522050009999999990005052205000999999999000
20500000010000000050522050000001000000005052205000000100000000505220500000010000000050522050000001000000005052205000000100000000
20500000100000000050522050000010000000005052205000001000000000505220500000100000000050522050000010000000005052205000001000000000
20500001000000000050522050000100000000005052205000010000000000505220500001000000000050522050000100000000005052205000010000000000
20500110000000000050522050011000000000005052205001100000000000505220500110000000000050522050011000000000005052205001100000000000
20501000000000000050522050100000000000005052205010000000000000505220501000000000000050522050100000000000005052205010000000000000
20510000000000000050522051000000000000005052205100000000000000505220510000000000000050522051000000000000005052205100000000000000
20555555555555555550522055555555555555555052205555555555555555505220555555555555555550522055555555555555555052205555555555555555
22222222222222222222522222222222222222222252222222222222222222225222222222222222222222522222222222222222222252222222222222222222
22222222222222222222522222222222222222222252222222222222222222225222222222222222222222522222222222222222222252222222222222222222
22222222222222222222522222222222222222222252222222222222222222225222222222222222222222522222222222222222222252222222222222222222

__sfx__
000108001807014070100700c06008050050400202000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010c00206601d6601b65018650166401464012630106300e6200c6200a610006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00010500316402e6302a6202861000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001d00002a0422a0422a0422a0422a042290422904225042250422a0422a04225042250422504225042250422a0422a0422a0422a0422a0422a0422a0422a0422a0422a0422e0422e0422e042250422504225042
00080000096501f6200e6502863007640186200c63024610096501f6200e6502863007640186200c63024610096501f6200e6502863007640186200c630246100000000000000000000000000000000000000000
001d000023525235252352523525235252352523525235251b52525525255251d5251d5251d5251d5251d525255252552522525225252252522525225252252522525225252252522525225251e5251e5251e525
001d00000b0300b0300b0300b0300b0300b0300b0300b0300b0300b0300d0300d0300d0300d0300d0300d0300d0300d0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f030
001d00002a0422a0422a0422a0422a042290422904225042250422a0422a0422a0422a0422a0422a0422a0422a0422a0422c0422c0422a0422a0422a0422a0422704227042270422704227042250422504225042
001d0000255252552523525235252352523525235251b5251b52525525255252552525525255252552525525255252552522525225252252522525225251b5251b5251b5251b5251b5251b5251b5252252522525
001d00000f0300f0300b0300b0300b0300b0300b0300b0300b0300b0300d0300d0300d0300d0300d0300d0300d0300d0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f0300f030
001d0000250422a042270422704227042290422904225042250422a0422a042250422504225042250422504231042310422a0422a0422a042250422e0422e0422e0422e0422e0422e0422e0422e0422e0422e042
001d000022525225251e5251b5251b52527525275251b5251b52525525255251d5251d5251d5251d5251d52525525255252252522525225252252522525225252252522525225252252522525225252252525525
001d00000f0300f0300f0300b0300b0300b0300b0300b0300b0300b0300d0300d0300d0300d0300d0300d0300d0300d0300f0300f0300f0300f0300f0300f0300f0300f030120301203012030120301203012030
001d00002e0422e0422f0422f0422f0422904229042250422504225042250422504225042250422c0422c0422a0422a0422a042270422704229042290422904229042270422704227042270422a0422a0422a042
001d000025525255252352523525235252352523525235252352523525225252252522525225252552525525255251b5251b52522525225252752527525275252752522525225252252522525275252552525525
001d00001203012030140301403014030140301403014030140301403012030120301203012030120301203012030120301203012030120301203012030120301203012030120301203012030120301203012030
00020000243452b345303453734500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00030000140411a031200210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000c251132511a2612125128231000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000200001904020030190200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00060000183501c3501f3502434000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0008000018340133300c3200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00020000240401d030240200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00050000183501c3501f35024340000000000000000000002205022030290502d0403003030020300102d01029010300150000000000000000000000000000000000000000000000000000000000000000000000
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
01 03050643
00 07080943
00 0a0b0c43
02 0d0e0f43
