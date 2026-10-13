"""Render the new art over the current map and audit obsolete route fixtures."""
from pathlib import Path
import sys,subprocess,re
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'src/tools'))
import build_level3 as build
TMP=ROOT/'tmp'
cart=build.build();lua,art=cart.split('\n__gfx__',1)
fixture='''
function _init()
 poke(0x5f2d,1) start_third()
 local seen_bomb=false
 for i=1,1000 do
  player.immune=30000 dialog=nil update_third() draw_third()
  seen_bomb=seen_bomb or #bombs>0
  assert(state=="play")
 end
 assert(eva!=nil and seen_bomb)
 sparks={} flashes={}
 third_explosion({x=100,y=100,w=6,h=9})
 assert(#sparks==6 and #flashes==1)
 for i=1,12 do step_particles(sparks,0.08) end
 assert(#sparks==0)
 printh("PASS: 1000 simulated updates/renders, Eva entry, bomb sprites, original six-particle lifecycle")
 extcmd("shutdown")
end
'''
path=TMP/'level3-art-render.p8';path.write_text(lua+fixture+'\n__gfx__'+art)
p=subprocess.run([str(build.runtime()),'-x',str(path)],cwd=TMP,capture_output=True,timeout=30)
log=(p.stdout+p.stderr).decode(errors='replace')
assert 'PASS:' in log,log
print(next(row for row in log.splitlines() if 'PASS:' in row))
# The input bot still assumes a removed charger and the old floor/ramps.
baseline=subprocess.run(['C:/Program Files/Git/cmd/git.exe','show','ef768af67c3f6bbe064d8d7625bef14265a5f182:src/game/level3.lua'],cwd=ROOT,capture_output=True,check=True).stdout.decode()
bot=(ROOT/'src/tests/level3_natural.lua').read_text()
prelude='keys={} local real=stat stat=function(n,k) if n==28 then return keys[k] or false end return real(n,k) end btnp=function() return false end\n'
path=TMP/'level3-old-route-audit.p8'
path.write_text(build.HEADER+build.shared()+baseline+prelude+bot+'\n__gfx__\n'+'0'*128)
p=subprocess.run([str(build.runtime()),'-x',str(path)],cwd=TMP,capture_output=True,timeout=30)
log=(p.stdout+p.stderr).decode(errors='replace')
(TMP/'level3-old-route-audit.log').write_text(log)
assert 'FAIL: natural 146 walle destroyed delivered 0' in log,log
print('CONFIRMED: obsolete natural bot also fails at frame146 in pre-art baseline; not an artwork regression.')
