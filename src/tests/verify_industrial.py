"""Exercise actual compiled artwork, moving decks and both visible lethal drums."""
from pathlib import Path
import subprocess,re
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
src,tmp=ROOT/'src',ROOT/'tmp'
cart=(src/'carts/practice.p8').read_text()
lua,art=cart.split('__lua__\n')[1].split('__gfx__',1)
a=lua.index('function _init()');b=lua.index('function start_round()',a)
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
def run(init,name):
    path=tmp/(name+'.p8');path.write_text(head+lua[:a]+init+lua[b:]+'__gfx__'+art)
    p=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(path)],cwd=tmp,capture_output=True,timeout=30)
    return (p.stdout+p.stderr).decode(errors='replace')
checks='''function _init()
 start_round() tutorial=nil _draw()
 for x in all({20,140}) do
  start_lab() brief_page=nil player.x=x player.y=lab.height-16
  lab_move() assert(state=="lab_dead" and lab_reason=="was shredded")
 end
 start_lab() brief_page=nil
 for i=1,360 do frame=i lab_transport() _draw() end
 assert(state=="lab")
 printh("PASS: both crusher collisions, safe spawn, all drone phases and both levels render")
 extcmd("shutdown")
end
'''
log=run(checks,'industrial-verify')
if 'PASS:' not in log:raise RuntimeError(log)
print(next(l for l in log.splitlines() if 'PASS:' in l))
# Inspect the sprites protected from atlas allocation, against the pre-change Git art.
previous=None
for ref in ('HEAD:src/data/art.p8data', 'HEAD:src/art.p8data'):
    result=subprocess.run(['C:/Program Files/Git/cmd/git.exe','show',ref],capture_output=True)
    if result.returncode==0:
        previous=result.stdout.decode()
        break
if previous is None:raise RuntimeError('Committed art data not found')
def pixels(s):return s.split('__gfx__\n')[1].split('__gff__')[0].strip().splitlines()
old,new=pixels(previous),pixels((src/'data/art.p8data').read_text())
for y in range(32):
    w=128 if y<16 else 80
    assert old[y][:w]==new[y][:w],f'Robot pixels changed at row{y}'
for y in range(96,128):assert old[y][64:128]==new[y][64:128], 'Portrait pixels changed'
print('PASS: original robot animations and EVA/Dr.Red portrait pixels unchanged')
frame_check='''function _init()
 for group,frames in ipairs({title_frames,tutorial_frames}) do
  local size=group==1 and 8192 or 3584
  for i=1,#frames do
   decode_frame(frames[1],0xc000,size)
   if i>1 then decode_frame(frames[i],0xc000,size,true) end
   for row=0,size/64-1 do
    local data=""
    for x=0,63 do
     local n=peek(0xc000+row*64+x)
     data..=sub("0123456789abcdef",n%16+1,n%16+1)..sub("0123456789abcdef",flr(n/16)+1,flr(n/16)+1)
    end
    printh("F"..group..":"..i..":"..data)
   end
  end
 end
 extcmd("shutdown")
end
'''
log=run(frame_check,'frame-compression-verify')
for group,name in enumerate(('title_frames','tutorial_frames'),1):
    frames=re.findall(r'"([0-9a-f]+)"',(src/'data'/(name+'.lua')).read_text())
    for i,frame in enumerate(frames,1):
        expected=''.join(frame[j+1]*(int(frame[j],16)+1) for j in range(0,len(frame),2))
        actual=''.join(re.findall(f'F{group}:{i}:([0-9a-f]+)',log))
        assert actual==expected,f'{name} frame{i} native decode differs: '+log[-500:]
print('PASS: native lossless reconstruction of both title frames and all nine tutorial frames')
capture='''function _init()
 start_lab() brief_page=nil player.grounded=true
 draw_charge=function() end print=function() end
 printh("HEIGHT:"..lab.height)
 for cy in all({0,lab.height-128}) do for cx in all({0,64}) do
  cam_x=cx cam_y=cy _draw()
  for y=0,127 do
   local row=""
   for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
   printh("PIX:"..row)
  end
 end end
 extcmd("shutdown")
end
'''
log=run(capture,'lab-map-verify')
rows=re.findall(r'PIX:([0-9a-f]{128})',log)
assert len(rows)==512,log[-1000:]
palette=['000000','1d2b53','493b40','a28879','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
rgb=[tuple(int(c[i:i+2],16) for i in (0,2,4)) for c in palette]
height=int(re.search(r'HEIGHT:(\d+)',log)[1])
im=Image.new('RGB',(192,height))
for n,(cx,cy) in enumerate(((0,0),(64,0),(0,height-128),(64,height-128))):
    frame=Image.new('RGB',(128,128));frame.putdata([rgb[int(c,16)] for row in rows[n*128:(n+1)*128] for c in row])
    im.paste(frame,(cx,cy))
im.resize((768,height*4),Image.Resampling.NEAREST).save(tmp/'lab-map-actual.png')
print(f'Captured full native 192x{height} map.')
