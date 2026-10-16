from pathlib import Path
import sys,re,json,subprocess
sys.path.insert(0,'src/tools/fifth_checks')
import fifth_validation as v

def replace(code,ident,body):
    literal=r'"(?:\\.|[^"\\])*"|\[(=*)\[(.*?)\]\1\]'
    masked=re.sub(literal,lambda m:' '*len(m[0]),code,flags=re.S)
    start=re.search(r'\bfunction '+re.escape(ident)+r'\(',masked).start()
    depth=0
    for m in re.finditer(r'\b(function|if|for|while|repeat|until|end)\b',masked[start:]):
        key=m[0];pos=start+m.start()
        if key=='if' and 'then' not in masked[pos:masked.find('\n',pos)]:continue
        depth+=1 if key in ('function','if','for','while','repeat') else -1
        if depth==0:return code[:start]+body+code[start+m.end():]
    raise ValueError(ident)

base=Path('tmp/game-build.p8').read_text(encoding='utf8')
head,code=base.split('__lua__\n');code,art=code.split('\n__gfx__')
for helper in ('mini_world','mini_background','fourth_route','fourth_fog'):
    code=replace(code,v.name(helper),'function '+v.name(helper)+'() end')
init='''
cartdata("boss_revision_validation") start_round() start_lab()
run.capacity=50 run.bounce=true run.deploy=true run.collect=false
for i=1,4 do run.done[i]=true run.picked[i]=true end
local entry={} entry.run=run entry.charge=50
start_fifth(entry)
fifth_story=nil scene=nil fifth_scene_wait=false fifth_phase_pending=false
boss.x=70 boss.y=60 player.immune=300
'''
if sys.argv[1]=='pixels':
    body=init+'''
for y=0,63 do
 local row=""
 for x=0,63 do
  local pixel=peek(0x4300+y*64+flr(x/2))
  row=row..sub("0123456789abcdef",(x%2==0 and pixel%16 or flr(pixel/16))+1,(x%2==0 and pixel%16 or flr(pixel/16))+1)
 end
 printh("PIXEL "..row)
end
printh("PASS ATLAS") extcmd("shutdown")
'''
else:
    body=init+'''
assert(boss.phase==1)
fifth_phase_begin(2) scene=nil fifth_scene_wait=false
fifth_fail() fifth_reset()
assert(boss.phase==2) assert(fifth_phase_pending)
fifth_story=nil scene=nil fifth_scene_wait=false fifth_update()
assert(boss.phase==2) assert(scene.phase==2)
for tick=1,180 do if scene then scene_update() end end
assert(boss.hp==boss.max_hp) assert(#bombs==0) assert(#lasers==0)
printh("PASS SECOND PHASE RETRY")
scene=nil fifth_scene_wait=false fifth_phase_pending=false boss.x=70 boss.y=60
local b={x=112,y=100,w=1,h=1}
assert(not fifth_boss_hit(b))
b.x=118 b.y=71 assert(fifth_boss_hit(b))
b.x=120 assert(not fifth_boss_hit(b))
printh("PASS CIRCLE CORNER AND EDGE")
for mode=1,2 do
 deployed=mode==2 and lab.lift or nil
 boss.hp=100 boss.notified=false boss.phase=1
 bombs={{x=113,y=70,w=6,h=9,vx=0,vy=0,life=240,friendly=true}}
 fifth_projectiles() assert(boss.hp==90) assert(#bombs==0)
 bombs={{x=114,y=102,w=1,h=1,vx=0,vy=0,life=240,friendly=true}}
 fifth_projectiles() assert(boss.hp==90)
 bombs={} charge=50 player.immune=0 player.x=113 player.y=64
 fifth_attacks() assert(charge==40)
 player.immune=0 charge=50 player.x=116 player.y=105
 fifth_attacks() assert(charge==50)
 fifth_world(deployed and 128/lab.height)
 printh("PASS MODE "..mode.." SCALE "..fifth_scale)
 for screeny=0,127 do
  local row=""
  for screenx=0,127 do
   local ink=pget(screenx,screeny)
   row=row..sub("0123456789abcdef",ink+1,ink+1)
  end
  printh("VIEW "..mode.." "..row)
 end
end
printh("PASS ALL") extcmd("shutdown")
'''
code=replace(code,'_init','function _init()\n'+v.translate(body)+'\nend')
target=Path('tmp/boss-revision-'+sys.argv[1]+'.p8')
target.write_text(head+'__lua__\n'+code+'\n__gfx__'+art,encoding='utf8')
out=subprocess.run(['pico-8/pico8.exe','-x',str(target.resolve())],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=25,creationflags=0x08000000).stdout
Path(str(target)+'.log').write_bytes(out)
log=out.decode(errors='replace')
print('\n'.join(line for line in log.splitlines() if 'VIEW ' not in line and 'PIXEL ' not in line))
assert ('PASS ATLAS' if sys.argv[1]=='pixels' else 'PASS ALL') in log, log[-1500:]
assert 'runtime error' not in log.lower(), log[-1500:]
