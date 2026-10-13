from pathlib import Path
import subprocess,re
root=Path(__file__).resolve().parents[2];src=root/'src';tmp=root/'tmp'
s=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
code=s[s.index('function tutorial_key('):]
init='''
function _init()
 for n=1,9 do
  cls()
  tutorial=n<=6 and "intro" or "delivery" tutorial_page=n<=6 and n or n-6 draw_tutorial()
  for y=72,127 do
   local data=""
   for x=0,127 do local c=pget(x,y)+1 data=data..sub("0123456789abcdef",c,c) end
   printh("CARD"..n..":"..data)
  end
 end
 extcmd("shutdown")
end
'''
cart=tmp/'tutorial-bake.p8';cart.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+code+init+'\n'+(src/'data/art.p8data').read_text(),encoding='utf-8')
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(cart)],cwd=tmp,capture_output=True,timeout=20)
log=(r.stdout+r.stderr).decode(errors='replace');(tmp/'tutorial-bake-output.txt').write_text(log)


frames=[]
for n in range(1,10):
 rows=re.findall('CARD'+str(n)+':([0-9a-f]+)',log);assert len(rows)==56
 pixels=''.join(rows);out='';i=0
 while i<len(pixels):
  j=i+1
  while j<len(pixels) and pixels[j]==pixels[i] and j-i<16:j+=1
  out+=f'{j-i-1:x}'+pixels[i];i=j
 frames.append('"'+out+'"')
(src/'data/tutorial_frames.lua').write_text('tutorial_frames={'+',\n'.join(frames)+'}\n',encoding='utf-8')
print('Baked nine unchanged first-level dialogue cards.')
