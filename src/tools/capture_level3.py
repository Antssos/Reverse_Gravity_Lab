from pathlib import Path
import sys
import subprocess
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'src/tools'))
import build_level3

TMP = ROOT / 'tmp'
text = (ROOT / 'src/carts/level3_preview.p8').read_text(encoding='utf-8')
lua, data = text.split('\n__gfx__', 1)
capture = '''
function _init()
 start_third()
 frame=900 aircraft_update() dialog=nil radio=nil
 -- Freeze a representative flight state; captures never alter collision geometry.
 slots[2].craft.y=96
 local a=slots[1].craft launch_bomb(a)
 local bomb=bombs[#bombs] bomb.x=120 bomb.y=104 bomb.age=4
 third_explosion({x=188,y=86,w=6,h=9})
 for f in all(flashes) do f.life=7 end
 for i=1,5 do step_particles(sparks,0.08) end
 -- Export the world layer through its real renderer, without screen-space HUD.
 draw_charge=function() end
 for ty=0,1 do for tx=0,1 do
  cam_x=tx*128 cam_y=ty*128 draw_third()
  local name="tile"..(ty*2+tx)..".txt"
  for y=0,127 do
   local row=""
   for x=0,127 do row=row..sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
   printh(row,name,y==0)
  end
 end end
 printh("PASS: exact native world panorama") extcmd("shutdown")
end
'''
cart = TMP / 'panorama.p8'
cart.write_text(lua + capture + '\n__gfx__' + data, encoding='utf-8')
proc = subprocess.run([str(build_level3.runtime()), '-x', str(cart), '-root_path', str(TMP)],
                      cwd=TMP, capture_output=True, timeout=15)
log = (proc.stdout + proc.stderr).decode(errors='replace')
print(log)
assert 'PASS:' in log
palette = ['000000','1d2b53','493b40','a28879','ab5236','5f574f','c2c3c7','fff1e8',
           'ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
panorama = Image.new('RGB', (256,192))
for i in range(4):
    rows = (TMP / f'tile{i}.txt').read_text().splitlines()
    tile = Image.new('RGB', (128,128))
    tile.putdata([tuple(bytes.fromhex(palette[int(c,16)])) for row in rows for c in row])
    panorama.paste(tile, ((i % 2)*128, (i // 2)*128))
out = ROOT / 'plan/level3-native-panorama.png'
panorama.save(out)
panorama.resize((1024,768), Image.Resampling.NEAREST).save(ROOT / 'plan/level3-native-panorama-4x.png')
print(out)
