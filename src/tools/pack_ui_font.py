"""Bake the existing ui_text pixels into PICO-8's native custom-font memory."""
from pathlib import Path
import re,subprocess
from pack_level3_resources import ROOT,rle

def bake():
    s=(ROOT/'src/game/level1.lua').read_text();s=s[s.index('function ui_text('):]
    fixture='''function _init()
 for n=32,126 do
  cls(0) ui_text(chr(n),0,0,7)
  local row=""
  for y=0,7 do
   local bits=0
   for x=0,7 do if pget(x,y)!=0 then bits+=shl(1,x) end end
   row..=sub("0123456789abcdef",bits%16+1,bits%16+1)..sub("0123456789abcdef",flr(bits/16)+1,flr(bits/16)+1)
  end
  printh("FONT:"..n..":"..row)
 end
 extcmd("shutdown")
end
'''
    p=ROOT/'tmp/ui-font-dump.p8'
    p.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+s+fixture+'\n__gfx__\n'+'0'*128+'\n')
    r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],capture_output=True,timeout=20)
    log=(r.stdout+r.stderr).decode(errors='replace')
    chars=dict((int(n),row) for n,row in re.findall(r'FONT:(\d+):([0-9a-f]{16})',log))
    assert len(chars)==95,log[-1000:]
    pixels=['0']*4096
    # 4-pixel advances and a 6-pixel line height reproduce the old per-character positions.
    for address,value in ((0,4),(1,4),(2,6)):
        pixels[address*2:address*2+2]=f'{value%16:x}{value//16:x}'
    for n,row in chars.items():pixels[n*16:n*16+16]=row
    data=rle(''.join(pixels))
    return '''function ui_text(text,x,y,c)
 if not ui_font_ready then
  decode_frame("'''+data+'''",0x5600,0x800) ui_font_ready=true
 end
 print("\\014"..text.."\\015",x,y,c)
end
'''
