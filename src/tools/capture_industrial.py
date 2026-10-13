"""Capture the exact assembled cartridge, including native display palettes."""
from pathlib import Path
import subprocess,re
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
src,tmp=ROOT/'src',ROOT/'tmp'
cart=(src/'carts/practice.p8').read_text()
lua=cart.split('__lua__\n')[1].split('__gfx__')[0]
art='__gfx__'+cart.split('__gfx__',1)[1]
a=lua.index('function _init()');b=lua.index('function start_round()',a)
shots={'workshop':'start_round() tutorial=nil cam_y=0',
       'lab_bottom':'start_lab() brief_page=nil lab_transport() lab_camera()',
       'lab_top':'start_lab() brief_page=nil player.x=30 player.y=16 lab_camera()',
       'lab_mid':'start_lab() brief_page=nil player.x=100 player.y=115 lab_camera()'}
palette=['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
extended={128:'291814',129:'111d35',130:'422136',131:'125359',132:'742f29',133:'493b40',134:'a28879',135:'f3ef7d'}
for name,setup in shots.items():
    init='''function _init()
 %s
 local cost=stat(1) _draw()
 printh("COST:"..(stat(1)-cost))
 for i=0,15 do printh("PAL:"..peek(0x5f10+i)) end
 for y=0,127 do
  local row=""
  for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh("PIX:"..row)
 end
 extcmd("shutdown")
end
'''%setup
    path=tmp/(name+'-verify.p8')
    path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+lua[:a]+init+lua[b:]+art)
    out=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(path)],cwd=tmp,capture_output=True,timeout=30)
    log=(out.stdout+out.stderr).decode(errors='replace')
    rows=re.findall(r'PIX:([0-9a-f]{128})',log)
    if len(rows)!=128:raise RuntimeError(log)
    colors=[int(n) for n in re.findall(r'PAL:(\d+)',log)]
    rgb=[]
    for n in colors:
        c=extended[n] if n>=128 else palette[n]
        rgb.append(tuple(int(c[i:i+2],16) for i in (0,2,4)))
    im=Image.new('RGB',(128,128));im.putdata([rgb[int(c,16)] for row in rows for c in row])
    im.resize((768,768),Image.Resampling.NEAREST).save(tmp/(name+'-actual.png'))
    print(name,re.findall(r'COST:(.*)',log), 'capture PASS')
