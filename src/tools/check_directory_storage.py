"""Explicitly requested storage restart checks; isolated files and PICO-8 home."""
from pathlib import Path
import json,re,subprocess
root=Path(__file__).resolve().parents[2];folder=root/'tmp/directory-storage-check';folder.mkdir(exist_ok=True)
home=folder/'runtime-home';home.mkdir(exist_ok=True)
cart=(root/'src/carts/practice.p8').read_text(encoding='utf-8');code=cart.split('__lua__\n')[1].split('\n__gfx__')[0];art='\n__gfx__'+cart.split('\n__gfx__',1)[1]
names=json.loads((root/'tmp/game-symbols.json').read_text());ids=json.loads((root/'tmp/game-identifiers.json').read_text())
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
def run(name,source):
 path=folder/(name+'.p8');path.write_text(head+source+art,encoding='utf-8')
 q=subprocess.run([str(root/'pico-8/pico8.exe'),'-home',str(home)+'/', '-x',str(path)],cwd=folder,capture_output=True,timeout=30)
 log=(q.stdout+q.stderr).decode(errors='replace');(folder/(name+'.log')).write_text(log,encoding='utf-8')
 if 'runtime error' in log.lower() or 'could not load' in log.lower() or 'program too large' in log.lower():raise RuntimeError(log[-2000:])
 return log
run('seed','function _init() for i=0,63 do poke4(0x5e00+i*4,0) end poke4(0x5e00,103) poke4(0x5e04,9) poke4(0x5e14,15) poke4(0x5e18,6) cstore(0,0x5e00,256,"ants_directory.p8") end')
# Preserve the exact compiled boot and storage code; suppress unrelated frame loops.
a=code.index('function _update()');b=code.index('function _draw()',a);end=code.index('\nfunction ',b+1)
base=(code[:a]+code[end:]).replace('function _init()','function probe_boot()',1)
results=[]
for name,action,want_stage,want_override in [
 ('reset',names['directory_reset']+'()',1,0),
 ('reopen_reset','',1,0),
 ('unlock',names['storage_set']+'(6,6)',1,6),
 ('reopen_unlock','',1,6),
 ('third_node',names['flow_prepare']+'() '+ids['flow']+'=15 '+names['flow_enter']+'() '+names['save_progress']+'()',3,6),
 ('reopen_unfinished','',1,6),
 ('third_m_end',names['flow_prepare']+'() '+ids['flow']+'=16 '+names['flow_enter']+'() '+names['save_progress']+'()',3,6),
 ('reopen_third','',3,6),
 ('same_level',names['save_progress']+'() assert(not '+ids['save_dirty']+')',3,6),
 ('gift_deferred',ids['run']+'.'+ids['picked']+'[1]=true '+names['save_progress']+'() assert(dget(2)==0 and not '+ids['save_dirty']+')',3,6),
 ('gift_m_end',names['flow_prepare']+'() '+ids['flow']+'=18 '+names['flow_enter']+'() '+ids['run']+'.'+ids['picked']+'[1]=true '+names['save_progress']+'()',3,6),
 ('reopen_gift','assert(dget(2)==1 and '+ids['run']+'.'+ids['picked']+'[1])',3,6),
 ('reset_again',names['directory_reset']+'()',1,0),
 ('reopen_again','',1,0)]:
 driver='\nfunction _init() probe_boot() '+action+' '+names['storage_flush']+'() printh("RESULT:"..'+ids['stage']+'..","..dget(0)..","..dget(1)..","..dget(5)..","..dget(6)) end\n'
 log=run(name,base+driver);m=re.search(r'RESULT:(\d+),(\d+),(\d+),(\d+),(-?\d+)',log)
 if not m:raise RuntimeError(log[-1000:])
 values=list(map(int,m.groups()));assert values[0]==want_stage and values[1]==103 and values[4]==want_override,(name,values)
 if name in ('reset','reset_again'):assert values[2:4]==[1,1],values
 if name=='reopen_third':assert values[2]==16,values
 results.append({'case':name,'stage':values[0],'version':values[1],'node':values[2],'reached':values[3],'unlock':values[4]});print(name,values,flush=True)
(folder/'results.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
