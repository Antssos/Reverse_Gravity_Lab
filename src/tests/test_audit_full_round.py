"""Full shipping runtime, assisted supplies/placement, real modal keys and all draws.

Only the three public host adapters are replaced. All game functions, packed
programs, graphics and audio remain present. Test instructions live in a separate
data-only cartridge to avoid consuming the shipping cart's token/character budget.
This is an integration run, not an unassisted natural-play balance test.
"""
from pathlib import Path
import json,re,subprocess,sys,os,time
sys.path.insert(0,str(Path('src/tools').resolve()))
from pack_fields import pack as pack_fields
cart=Path('tmp/game-build.p8').read_text(encoding='utf8')
lua,rest=cart.split('__lua__\n',1)[1].split('__gfx__',1)
if len(lua.rstrip('\n'))>65535:
    raise SystemExit('Build candidate exceeds 65535 characters; finish a successful build before testing.')
symbols=json.loads(Path('tmp/game-symbols.json').read_text())
identifiers=json.loads(Path('tmp/game-identifiers.json').read_text())
if cart!=Path('tmp/game-build.p8').read_text(encoding='utf8'):
    raise SystemExit('Build candidate changed while loading; finish the build before testing.')
def translate(code):
    code=pack_fields(code)
    parts=re.split(r'("(?:\\.|[^"\\])*")',code)
    return ''.join(p if i%2 else re.sub(r'\b[A-Za-z_]\w*\b',lambda m:symbols.get(m[0],identifiers.get(m[0],m[0])),p) for i,p in enumerate(parts))
from pack_cold import Body,ColdCompiler
from pack_calculations import PURE,Compiler
from pack_level3_resources import compress
from pack_pixels import ALPHABET
from pack_scripts import decode_symbols,encode_symbol
sys.path.insert(0,str(Path("src/tools/fifth_checks").resolve()))
from fifth_validation import replace_function
import pack_cold
pack_cold.ColdCompiler=ColdCompiler

ROOT=Path.cwd();TMP=ROOT/'tmp'
case='audit-routes' if '--routes' in sys.argv else 'audit-performance' if '--profile' in sys.argv else 'audit-full-round'
run_case=case+'-'+str(os.getpid())
PURE.update(symbols.values())
PURE.update({'assert','printh','extcmd','flip','native_stat','reload','chr','peek'})
original_emit=Compiler.emit
def test_emit(self,node):
    if node[0]!='string':return original_emit(self,node)
    value=json.loads(node[1]);out=[]
    if value and not any(c in value for c in ':;|`~\n\r') and not re.match(r'^[+\-0-9.]',value):
        return ['0|'+value]
    for start in range(0,len(value),32):
        part=value[start:start+32]
        out += ['0|'+str(ord(c)) for c in part]+['4|chr|'+str(len(part))]
        if start:out.append('4|..|2')
    return out or ['4|chr|0']
Compiler.emit=test_emit

def program(source,params=()):
    translated=translate(source)
    PURE.update(re.findall(r'\b(\w+)\(',translated))
    body=Body(translated,list(params));body.block()
    assert not body.p.peek(),body.p.peek()
    return compress('`'.join(':'.join(str(x) for x in row) for row in body.rows))

def encoded(data):
    base=json.loads(re.search(r'_sb=("(?:\\.|[^"\\])*")',lua)[1])
    defs=json.loads(re.search(r'_sd=("(?:\\.|[^"\\])*")',lua)[1])
    lookup={c:i for i,c in enumerate(ALPHABET)}
    vocab=list(base)
    definitions=list(decode_symbols(defs))
    for j in range(0,len(definitions),2):vocab.append(vocab[definitions[j]]+vocab[definitions[j+1]])
    groups={c:[] for c in base}
    for i,v in enumerate(vocab):groups[v[0]].append((v,i))
    costs=[0]*(len(data)+1);choices=[None]*len(data)
    for at in range(len(data)-1,-1,-1):
        cost,negative_length,index=min((len(encode_symbol(i))+costs[at+len(v)],-len(v),i) for v,i in groups[data[at]] if data.startswith(v,at))
        costs[at]=cost;choices[at]=(index,-negative_length)
    out=[];at=0
    while at<len(data):
        index,length=choices[at];out.append(encode_symbol(index));at+=length
    return '$'+''.join(out)

lines=[]
def add(s):lines.append(s)
def tick():return 'audit_step()'
def tap(key):return f'test_keys[{key}]=false {tick()} test_keys[{key}]=true {tick()} test_keys[{key}]=false'
def modal(counter,guard,count=240):
    add(f'for {counter}=1,{count} do if {guard} then test_keys[9]={counter}%2==1 {tick()} end end test_keys[9]=false')

def wait(counter,count):add(f'for {counter}=1,{count} do {tick()} end')

def reward(index,direction=4):
    add('player.x=80 player.y=100 player.vx=0 player.vy=0')
    add(tap(9));add('assert(reward_open,"gift opens")')
    add(tap(9));add(tap(9));add(tick())
    add(tap(direction));add(tap(9))
    if index==3 and direction==7:
        add('assert(reward_warning,"G3 warning")')
        wait('warn',226)
    add('assert(not reward_open,"gift closes")')
    add(f'assert(run.picked[{index}],"gift accepted")')

add('test_keys={} run=nil cartdata("ants_audit_full_round") for slot=0,32 do dset(slot,0) end start_round()')
modal('intro','tutorial')
for batch in range(2):
    add('charge=25 player.x=88 player.y=92 player.vx=0 player.vy=0 player.grounded=true')
    add(tick());modal(f'delivery{batch}','tutorial')
    add(tap(9))
add('assert(state=="gift_intro" and run.done[1],"first goal")')
modal('giftintro','state=="gift_intro"',240)
wait('accident',700)
add('assert(state=="title","first cinematic")')
add(tap(9));add('assert(stage==2,"second entry") printh("TOUR level1 PASS")')
modal('brief','brief_page')
reward(1)
add('player.x=lab.device.x player.y=lab.device.y player.vx=0 player.vy=0')
add(tick());add('assert(has_device,"gravity device")')
for batch in range(2):
    add('charge=50 gravity=-1 player.x=lab.pod.x player.y=8 player.grounded=true player.vx=0 player.vy=0 lab_unload() iteration_draw() flip()')
add('assert(state=="lab_invite","invitation")')
add(tap(9));add(tap(9));add(tap(4));add(tap(9))
add('assert(state=="lab_clear","invite accepted")')
wait('monitor',550)
add(tap(9));add('assert(stage==3,"third entry") printh("TOUR level2 PASS")')
modal('thirdintro','dialog')
reward(2)
add('player.immune=30000')
wait('eve',650);modal('arrival','dialog')
for batch in range(3):
    add('charge=50 player.x=gate.x player.y=gate.y player.grounded=true third_interact() iteration_draw() flip()')
add('assert(state=="capture","third goal")')
modal('capture','state=="capture"',450)
add('assert(state=="choice","crossroads")')
add(tap(7));add(tap(9));add('assert(stage==4,"RETURN") printh("TOUR level3 PASS")')
modal('fourthintro','dialog')
reward(3,7)
add('assert(run.deploy,"forced deployment gift") player.immune=30000 printh("TOUR G3 PASS")')
wait('fourthplay',100)
add('third_fail("audit")');add(tap(9));add('assert(stage==4 and state=="play","fourth retry")')
modal('retryintro','dialog')
add('player.immune=30000')
for batch in range(4):
    add('charge=50 gravity=-1 player.x=gate.x player.y=gate.y player.grounded=true third_interact() iteration_draw() flip()')
add('assert(scene and scene.kind=="bridge","fourth bridge") printh("TOUR fourth goal PASS")')
modal('bridge','scene',1250)
add('assert(stage==5,"fifth entry") printh("TOUR level4 PASS")')
modal('bossintro','fifth_story or scene',240)
reward(4)
add('assert(run.collect and run.deploy,"abilities inherited")')
add('fifth_fail()');add(tap(9));modal('bossretry','scene or fifth_story')
add('assert(stage==5 and state=="play","fifth retry") printh("TOUR fifth retry PASS deploy "..tostr(run.deploy).." scene "..tostr(scene and scene.step))')
add('save_ready=true save_progress()')
add('for battle=1,6000 do test_keys[9]=false test_keys[22]=false test_keys[26]=false player.immune=30000')
add('if fifth_story or scene and scene.page then test_keys[9]=battle%8==0 end')
add('if not scene and not fifth_story and not ending then if turret.energy==0 then if deployed then test_keys[22]=true else player.x=10 player.y=8 player.vx=0 player.vy=0 player.grounded=true gravity=-1 charge=50 test_keys[9]=battle%2==0 end elseif not deployed then player.x=100 player.y=lab.platforms[4].y+4 player.vx=0 player.vy=0 player.grounded=true test_keys[22]=battle%2==0 else test_keys[9]=battle%32==0 end end')
add(tick())
add('if battle%120==0 then printh("BATTLE "..battle.." phase "..boss.phase.." hp "..boss.hp.." mem "..stat(0).." deploy "..tostr(run.deploy).." dep "..tostr(deployed!=nil).." energy "..turret.energy.." story "..tostr(fifth_story).." scene "..tostr(scene and scene.step).." state "..state.." charge "..charge.." g "..gravity.." xy "..player.x..","..player.y) end')
add('if ending then assert(ending=="Terra","full route ending") printh("TOUR default HP boss PASS") break end end')
add('assert(ending=="Terra","complete boss battle")')
wait('letterclock',1565)
add(tap(9));add('assert(ending_card.mail==1,"letter opens")')
add(tap(9));add('assert(ending_card.mail==2,"letter confirms")')
add('menu_start(false,1) assert(stage==1 and run.capacity==25 and not run.done[5],"new round")')
add('printh("PASS: full five-level handoff, renders, gifts, retries, default HP boss, ending letter and new round") extcmd("shutdown")')

if '--boss-only' in sys.argv:
    first=next(i for i,line in enumerate(lines) if line.startswith('for battle='))
    lines=['test_keys={} cartdata("ants_audit_full_round") menu_start(true,5)']+lines[first:]

if '--profile' in sys.argv:
    lines=[]
    add('test_keys={} cartdata("ants_audit_performance") for slot=0,32 do dset(slot,0) end start_round()')
    setups=['tutorial=nil','start_lab() brief_page=nil','start_third() dialog=nil','checkpoint={} checkpoint.charge=35 checkpoint.gravity=1 start_fourth() dialog=nil','start_fifth() fifth_story=nil scene=nil fifth_phase_pending=false fifth_scene_wait=false']
    for stage_index,setup in enumerate(setups,1):
        start_line=len(lines)
        add(setup)
        add('run.pending=nil run.bounce=true run.capacity=50 level.capacity=50 collector=nil batteries={} player.immune=30000')
        add('for cell=1,25 do local b={} b.x=32+cell%8*16 b.y=70+flr(cell/8)*14 b.w=6 b.h=9 b.vx=0.5 b.vy=0 b.value=1 register_cell(b) b.safe=10000 end')
        add('for sample=1,60 do local before=stat(1) iteration_update() local middle=stat(1) iteration_draw() local after=stat(1) if sample%15==0 then printh("PROFILE stage "..stage.." update "..(middle-before).." draw "..(after-middle).." fps "..stat(7).." cells "..#batteries) end flip() end')
        if '--capture' in sys.argv:
            add('printh("SHOT "..stage) for palette=0,15 do printh("PAL:"..peek(0x5f10+palette)) end for pixel_y=0,127 do local row="" for pixel_x=0,127 do row=row..sub("0123456789abcdef",pget(pixel_x,pixel_y)+1,pget(pixel_x,pixel_y)+1) end printh("PIX:"..row) end')
        for line_index in range(start_line,len(lines)):
            lines[line_index]=re.sub(r'\b(cell|sample|b|before|middle|after|palette|pixel_y|pixel_x|row)\b',lambda m:m[0]+str(stage_index),lines[line_index])
    add('printh("PASS: full five-level handoff performance samples") extcmd("shutdown")')

if '--routes' in sys.argv:
    lines=[]
    add('test_keys={} cartdata("ants_audit_routes") for slot=0,32 do dset(slot,0) end start_round() dset(6,6) flow=1 flow_prepare()')
    add('for route=1,#flow_nodes do flow=route flow_enter() if main_menu then menu_draw() else iteration_draw() end printh("ROUTE PASS "..route) flow_prepare() end')
    add('printh("PASS: full five-level handoff route entries") extcmd("shutdown")')

assertions={}
def compact_assertion(match):
    key='C'+str(len(assertions)+1)
    assertions[key]=json.loads(match[1])
    return ','+json.dumps(key)+')'
driver_source=re.sub(r',\s*("(?:\\.|[^"\\])*")\)',compact_assertion,'\n'.join(lines))
(TMP/(run_case+'-assertions.json')).write_text(json.dumps(assertions,indent=2),encoding='utf8')
payload=program(driver_source)
assert len(payload)<16384,len(payload)
data=payload.encode('ascii')+b'\0'
data+=b'\0'*(16384-len(data))
gfx=''.join(f'{b&15:x}{b>>4:x}' for b in data[:8192])
rows='\n'.join(gfx[i:i+128] for i in range(0,len(gfx),128))
mapdata=data[8192:12288].hex()
maprows='\n'.join(mapdata[i:i+256] for i in range(0,len(mapdata),256))
print('Payload bytes',len(payload),flush=True)
assert len(payload)<12288
(TMP/(run_case+'-data.p8')).write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n__gfx__\n'+rows+'\n__map__\n'+maprows+'\n',encoding='utf-8')
boot='''poke(0x5f2d,1) reload(0x8000,0,0x3000,"tour-data.p8")
local data=""
for at=0,12287 do
 local byte=peek(0x8000+at)
 if byte==0 then break end
 data=data..chr(byte)
end
execute(data)'''
boot=encoded(program(boot.replace('tour-data.p8',run_case+'-data.p8')))
stat=encoded(program('if n==28 then return test_keys[k] or false end return native_stat(n,k)',('n','k')))
runtime=replace_function(lua,'_init','function _init() '+symbols['execute']+'('+json.dumps(boot,ensure_ascii=False)+') end')
runtime=replace_function(runtime,'_update','')
runtime=replace_function(runtime,'_draw','')
runtime+='\n'+translate('function audit_step() iteration_update() iteration_draw() audit_tick=(audit_tick or 0)+1 if audit_tick%4==0 then flip() end end')+'\n'
runtime+='\nnative_stat=stat\nfunction stat(n,k) if n==28 then return test_keys[k] or false end if n==30 then return false end return native_stat(n,k) end\n'
case='audit-routes' if '--routes' in sys.argv else 'audit-performance' if '--profile' in sys.argv else 'audit-full-round'
path=TMP/(run_case+'.p8')
path.write_text(cart.split('__lua__\n')[0]+'__lua__\n'+runtime+'__gfx__'+rest,encoding='utf-8')
print('Full shipping function set; external test command bytes:',len(payload),flush=True)
raw_log=TMP/(run_case+'.raw.log')
with raw_log.open('wb') as output:
    proc=subprocess.Popen([str(ROOT/'pico-8/pico8.exe'),'-x',str(path),'-root_path',str(TMP)],cwd=TMP,stdout=output,stderr=subprocess.STDOUT,creationflags=0x08000000)
    deadline=time.monotonic()+900
    while proc.poll() is None:
        current=raw_log.read_text(encoding='utf8',errors='replace').lower()
        if time.monotonic()>deadline or any(error in current for error in ('runtime error','syntax error','out of memory','could not load','program too large')):
            proc.kill();proc.wait();break
        time.sleep(0.1)
log=(TMP/(run_case+'.raw.log')).read_text(encoding='utf8',errors='replace')
(TMP/(case+'.log')).write_text(log,encoding='utf-8')
print(log[-5000:].encode('ascii','backslashreplace').decode())
expected='default HP boss, ending letter and new round' if case=='audit-full-round' else 'performance samples' if case=='audit-performance' else 'route entries'
assert 'PASS:' in log and expected in log, case+' failed'



if '--capture' in sys.argv:
    from PIL import Image
    colors=['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
    extended={128:'291814',129:'111d35',130:'422136',131:'125359',132:'742f29',133:'493b40',134:'a28879',135:'f3ef7d'}
    for block in log.split('SHOT ')[1:]:
        number=int(block.splitlines()[0]);rows=re.findall(r'PIX:([0-9a-f]{128})',block)
        palette=[int(v) for v in re.findall(r'PAL:(\d+)',block)]
        assert len(rows)==128 and len(palette)==16
        rgb=[tuple(bytes.fromhex(extended[c] if c>=128 else colors[c])) for c in palette]
        image=Image.new('RGB',(128,128));image.putdata([rgb[int(c,16)] for row in rows for c in row])
        image.resize((512,512),Image.Resampling.NEAREST).save(TMP/f'audit-level-{number}.png')
