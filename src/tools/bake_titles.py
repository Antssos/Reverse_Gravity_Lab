"""Bake static title frames in PICO-8; keep cinematic.lua as the editable source."""
from pathlib import Path
import subprocess, re
ROOT = Path(__file__).resolve().parents[2]
src, tmp = ROOT / 'src', ROOT / 'tmp'
source = (src / 'game/cinematic.lua').read_text(encoding='utf-8-sig')
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
source+='\n'+first[first.index('function ui_text('):]+'\n'+(src/'game/ui_prompts.lua').read_text(encoding='utf-8-sig')
head = 'pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
capture = '''
function _init()
 init_reverse() title_building=true
 for t in all({515,545}) do
  reverse_title(t)
  for y=0,127 do
   local row=""
   for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
   printh("PIX:"..row)
  end
 end
 extcmd("shutdown")
end
'''
cart = tmp / 'bake-titles.p8'
cart.write_text(head + source + capture + (src/'data/art.p8data').read_text(), encoding='utf-8', newline='\n')
result = subprocess.run([str(ROOT/'pico-8/pico8.exe'), '-x', str(cart)], cwd=tmp,
                        capture_output=True, timeout=45)
log = (result.stdout+result.stderr).decode('utf-8', errors='replace')
(tmp/'bake-titles-output.txt').write_text(log, encoding='utf-8')
rows = re.findall(r'PIX:([0-9a-f]{128})', log)
if len(rows)!=256: raise RuntimeError('Title capture failed: '+log[-1000:])
# The release label uses the finished title artwork before gameplay UI is drawn.
artpath = src / 'data/art.p8data'
art = artpath.read_text()
artpath.write_text(art.split('__label__\n')[0] + '__label__\n' +
                   '\n'.join(rows[128:]) + '\n', encoding='utf-8', newline='\n')
def encode(pixels):
    out=''; i=0
    while i<len(pixels):
        n=1
        while n<16 and i+n<len(pixels) and pixels[i+n]==pixels[i]: n+=1
        out+=f'{n-1:x}'+pixels[i]; i+=n
    return out
frames=[encode(''.join(rows[k:k+128])) for k in (0,128)]
(src/'data/title_frames.lua').write_text('title_frames={'+','.join('"'+v+'"' for v in frames)+'}\n',
                                   encoding='utf-8', newline='\n')
print('Baked title frames:', [len(f) for f in frames])
