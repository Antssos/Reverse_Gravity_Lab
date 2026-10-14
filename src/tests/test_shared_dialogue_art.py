"""Compare the packed renderer with native source pixels, including REVERSE turns."""
from pathlib import Path
import subprocess,re,sys
from verify_token_cart import run,ROOT
sys.path.insert(0,str(ROOT/'src/tools'))
from bake_motifs import function as extract
raw=(ROOT/'src/game/level1.lua').read_text(encoding='utf-8')
cinema=(ROOT/'src/game/cinematic.lua').read_text(encoding='utf-8')
reference='\n'.join(extract(raw,n) for n in ('draw_portrait','draw_speech','dialogue_page','ui_text','draw_tutorial','robot','robot_pose'))
reference+='\n'+raw[raw.index('tutorial_pages='):raw.index('function draw_tutorial()')]
reference+='\n'+extract(cinema,'init_reverse')+'\n'+extract(cinema,'reverse_text')+'\n'+extract(cinema,'reverse_angle')
fixture='''
function dump(name)
 for y=0,127 do
  local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh(name..":"..row)
 end
end
function _init()
 SETUP
 for n=1,9 do
  camera() pal() cls(0) tutorial=n<=6 and "intro" or "delivery" tutorial_page=n<=6 and n or n-6
  local before=stat(1) draw_tutorial()
  if n>1 then assert(stat(1)-before<0.3,"dialogue page must render without a long decode") end
  dump("CARD"..n)
 end
 init_reverse()
 for n=0,15 do
  camera() pal() cls(0) reverse_text(64,64,1,n/16,7,false) dump("TURN"..n)
 end
 player={x=56,y=56,vx=0,grounded=true,land_age=0,tread=0}
 state="accident" stage=1 gravity=1
 for n=0,15 do
  camera() pal() cls(0) accident_age=270+n*7.5 robot() dump("ROBOT"..n)
 end
 printh("PASS: shared live dialogue and reverse captures") extcmd("shutdown")
end
'''
# Reference uses the editable first-level dialogue framework and original letter renderer.
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
p=ROOT/'tmp/source-dialogue.p8';p.write_text(head+reference+fixture.replace('SETUP','')+(ROOT/'src/data/art.p8data').read_text(),encoding='utf-8')
r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],capture_output=True,timeout=45)
baseline=(r.stdout+r.stderr).decode(errors='replace');(ROOT/'tmp/source-dialogue.log').write_text(baseline,encoding='utf-8');assert re.search(r'INFO: PASS:',baseline),baseline[-1000:]
packed=run('packed-dialogue-art',fixture.replace('SETUP','start_round()'),'first')
for name in ['CARD'+str(i) for i in range(1,10)]+['TURN'+str(i) for i in range(16)]+['ROBOT'+str(i) for i in range(16)]:
 expected=re.findall(name+':([0-9a-f]{128})',baseline)
 actual=re.findall(name+':([0-9a-f]{128})',packed)
 assert len(expected)==128 and actual==expected,name+' pixels differ'
print('PASS: nine live dialogue pages and sixteen REVERSE and robot orientations match source pixels')
