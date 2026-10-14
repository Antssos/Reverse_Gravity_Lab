"""Capture warehouse story and fourth-level views through the native renderer."""
from pathlib import Path
import subprocess,sys
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'src/tools'))
from build_level3 import runtime
text=(ROOT/'src/carts/level3_preview.p8').read_text(encoding='utf-8')
lua,data=text.split('__gfx__',1)
fixture='''
function shot(name)
 draw_third()
 for y=0,127 do
  local row=""
  for x=0,127 do row=row..sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh(row,name..".txt",y==0)
 end
end
function _init()
 start_third() shot("whtalk")
 dialog=nil state="choice" shot("whchoice")
 checkpoint={x=140,y=168,charge=15,gravity=-1} start_fourth(true)
 fourth_route() shot("whfourth")
 printh("PASS: warehouse native captures") extcmd("shutdown")
end
'''
cart=ROOT/'tmp/warehouse-capture.p8'
cart.write_text(lua+fixture+'__gfx__'+data,encoding='utf-8')
p=subprocess.run([str(runtime()),'-x',str(cart),'-root_path',str(ROOT/'tmp')],cwd=ROOT/'tmp',capture_output=True,timeout=30)
log=(p.stdout+p.stderr).decode(errors='replace');print(log);assert 'PASS:' in log
palette=['000000','1d2b53','493b40','a28879','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
for name in ('whtalk','whchoice','whfourth'):
 rows=(ROOT/'tmp'/f'{name}.txt').read_text().splitlines()
 im=Image.new('RGB',(128,128))
 im.putdata([tuple(bytes.fromhex(palette[int(c,16)])) for row in rows for c in row])
 im.resize((512,512),Image.Resampling.NEAREST).save(ROOT/'tmp'/f'{name}.png')
