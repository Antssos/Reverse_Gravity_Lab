"""Drive native PICO-8 with scripted keyboard input; keep shipped game bodies intact.

Only fourth-level map helpers are replaced to make room for the driver.
All fifth-level update/draw functions and compiled programs remain unchanged.
"""
from pathlib import Path
import json,re,sys,subprocess,time
sys.path.insert(0,'src/tools')
import pack_cold
from pack_calculations import PURE
from pack_fields import ALIASES,GLOBAL_ALIASES
from pack_level3_resources import compress
SOURCE=Path('tmp/game-build.p8').read_text(encoding='utf-8')
if len(SOURCE.split('__lua__\n',1)[1].split('\n__gfx__',1)[0])>65535:
 raise SystemExit('Build candidate exceeds 65535 characters; finish a successful build before testing.')
S=json.loads(Path('tmp/game-symbols.json').read_text())
I=json.loads(Path('tmp/game-identifiers.json').read_text())
if SOURCE!=Path('tmp/game-build.p8').read_text(encoding='utf-8'):
 raise SystemExit('Build candidate changed while loading; finish the build before testing.')
def name(k):
 field=ALIASES.get(k,GLOBAL_ALIASES.get(k,k))
 return S.get(k,I.get(field,field))
def translate(source):
 parts=re.split(r'("(?:\\.|[^"\\])*")',source)
 return ''.join(p if i%2 else re.sub(r'\b[A-Za-z_]\w*\b',lambda m:name(m[0]),p) for i,p in enumerate(parts))
def replace_function(source,ident,body):
 masked=re.sub(r'"(?:\\.|[^"\\])*"|\[(=*)\[.*?\]\1\]',lambda m:' '*len(m[0]),source,flags=re.S)
 start=re.search(r'\bfunction '+re.escape(ident)+r'\(',masked).start()
 depth=0
 for m in re.finditer(r'\b(function|if|for|while|repeat|until|end)\b',masked[start:]):
  key=m[0];pos=start+m.start()
  if key=='if' and 'then' not in masked[pos:masked.find('\n',pos)]:continue
  if key in ('function','if','for','while','repeat'):depth+=1
  else:depth-=1
  if depth==0:return source[:start]+body+source[start+m.end():]
 raise ValueError(ident)
Base=pack_cold.ColdCompiler
class DriverCompiler(Base):
 def emit(self,node):
  if node[0]=='string':
   value=json.loads(node[1])
   assert not any(c in value for c in ':;|`~')
   return ['0|'+value]
  return super().emit(node)
pack_cold.ColdCompiler=DriverCompiler
def compile(source):
 source=translate(source)
 PURE.update(re.findall(r'\b(\w+)\(',source))
 b=pack_cold.Body(source,[]);b.block()
 if b.p.peek():raise ValueError(b.p.peek())
 return compress('`'.join(':'.join(str(v) for v in row) for row in b.rows))
def cart(case,init,step,limit=600,hooks='',speed=1,strip=()):
 source=SOURCE
 head,lua=source.split('__lua__\n',1);lua,art=lua.split('\n__gfx__',1)
 for helper in ('mini_world','mini_background','fourth_route','fourth_fog')+strip:
  lua=replace_function(lua,name(helper),'function '+name(helper)+'() end')
 lua=replace_function(lua,'_init','function _init() poke(0x5f2d,1) cartdata('+json.dumps('ants_fifth_validation_'+case)+') '+name('execute')+'('+json.dumps(compile(init))+') end')
 shim='''local native_stat=stat
test_keys={}
stat=function(a,b)
 if a==28 then return test_keys[b] or false end
 if a==30 then return false end
 return native_stat(a,b)
end
'''
 body=translate(hooks)+'''
local game_update=_update
function _update()
 for test_batch=1,SPEED do
 test_tick=(test_tick or 0)+1
 EXEC(STEP)
 game_update()
 if SPEED>1 then _draw() end
 if test_tick>=LIMIT then printh("DONE {{CASE}}") extcmd("shutdown") end
 end
end
'''.replace('EXEC',name('execute')).replace('STEP',json.dumps(compile(step))).replace('LIMIT',str(limit)).replace('{{CASE}}',case).replace('SPEED',str(speed))
 target=Path('tmp/fifth-'+case+'.p8')
 target.write_text(head+'__lua__\n'+shim+lua+'\n'+body+'\n__gfx__'+art,encoding='utf-8')
 raw=Path('tmp/fifth-'+case+'.raw.log')
 with raw.open('wb') as log:
  proc=subprocess.Popen(['pico-8/pico8.exe','-x',str(target.resolve())],cwd=Path.cwd(),stdout=log,stderr=subprocess.STDOUT,creationflags=0x08000000)
  timed_out=False
  deadline=time.monotonic()+max(120,limit/10+30)
  while proc.poll() is None:
   current=raw.read_text(encoding='utf-8',errors='replace').lower()
   if time.monotonic()>deadline or any(bad in current for bad in ('runtime error','syntax error','could not load','program too large','out of memory')):
    timed_out=time.monotonic()>deadline
    proc.kill();proc.wait();break
   time.sleep(0.1)
 out=raw.read_bytes()
 text=out.decode('utf-8',errors='replace')
 Path('tmp/fifth-'+case+'.log').write_text(text,encoding='utf-8')
 print(text[-5500:].encode('ascii','backslashreplace').decode())
 if timed_out or any(bad in text.lower() for bad in ('runtime error','syntax error','could not load','program too large','out of memory')):
  raise RuntimeError('Native validation failed; see '+str(raw))
 return text
init='''
start_round() start_lab()
test_old=lab_solids()
run.capacity=50 run.bounce=true run.deploy=true run.collect=true
for i=1,4 do run.done[i]=true run.picked[i]=true end
test_entry=empty() test_entry.run=run test_entry.charge=35 test_entry.gravity=1
start_fifth(test_entry)
assert(stage==5) assert(charge==35) assert(level.capacity==50)
assert(lab_solids()!=test_old) assert(collector!=nil)
printh("PASS ENTRY AND ABILITIES")
'''
step='''
test_keys[9]=false
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick%30==0 then
 printh("FRAME "..test_tick.." scene "..tostr(scene and scene.step).." story "..tostr(fifth_story).." page "..fifth_page.." menu "..tostr(main_menu).." hp "..boss.hp.." state "..state.." cpu "..stat(1).." cells "..#batteries)
end
if test_tick==140 then
 assert(not scene) assert(not fifth_story) assert(boss.hp==100)
 printh("PASS INTRO AND PHASE ENTRY")
end
'''
if __name__=='__main__':cart('entry',init,step,180)
