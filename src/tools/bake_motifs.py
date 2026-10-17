"""Bake native drawing motifs into a separate RAM sprite sheet."""
from pathlib import Path
import re,subprocess,json
from PIL import Image
from pack_level3_resources import rle
from reuse_game_logic import replace_function
ROOT=Path(__file__).resolve().parents[2]
def function(code,name):
 a=code.index('function '+name+'(');m=re.search(r'\nfunction ',code[a+1:]);return code[a:a+1+m.start()] if m else code[a:]
def bake(first,second):
 raw=(ROOT/'src/game/level1.lua').read_text();industrial=(ROOT/'src/game/industrial.lua').read_text()
 items=[]
 for width,height in ((24,8),(128,8)):
  for phase in range(4):items.append((width,height,f'frame={phase*4.5} draw_crusher({{x=0,y=0,w={width},h={height}}})'))
 for age in (90,102,114,128):
  items.append((32,32,f'level={{width=192}} stage=1 state="accident" accident_age=89 frame=0 player={{x=40,y=32,w=16,h=16,vx=0,vy=0}} recycler={{x=40,w=24}} crack_x=40 roof_blast_width=16 smoke={{}} debris={{}} reverse_y=0 for i=90,{age} do update_accident() end camera(0,-31) draw_accident() camera()'))
 for i in range(4):items.append((1,1,''))
 for phase in (0,2):items.append((18,12,f'frame={phase} drone={{x=9,y=6}} cam_x=0 cam_y=0 draw_drone()'))
 items.append((25,25,'industrial_lamp(12,2)'))
 items.append((47,47,'circfill(23,23,23,0) circ(23,23,23,9) circfill(23,23,16,2) circ(23,23,16,10) line(12,23,34,23,9) line(23,12,23,34,9) circfill(23,23,5,0)'))
 source='\n'.join(function(raw,n) for n in ('crusher_box','draw_crusher','draw_drone','update_accident','draw_accident','roof_flash','blast','step_particles','integrate','integrate_y','update_camera','explosion_start','draw_explosion'))+'\n'+function(industrial,'industrial_lamp')+'\n'
 init='function _init() srand(31415)\n'
 for index,(w,h,body) in enumerate(items):
  cw,ch=(96,96) if 8<=index<12 else (w,h)
  init+=f'cls(15) {body}\nprinth("ITEM:{index}")\nfor y=0,{ch-1} do local row="" for x=0,{cw-1} do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh("ROW:"..row) end\n'
 init+='extcmd("shutdown") end\n'
 path=ROOT/'tmp/bake-motifs.p8';path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+source+init+(ROOT/'src/data/art.p8data').read_text())
 result=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(path)],cwd=ROOT/'tmp',capture_output=True,timeout=30)
 log=(result.stdout+result.stderr).decode(errors='replace');groups=re.split(r'ITEM:\d+',log)[1:];assert len(groups)==len(items),log[-2000:]
 atlas=Image.new('P',(128,128),15);sheets=[atlas,Image.new('P',(128,64),15)];free_banks=[[(0,0,128,128)],[(0,0,128,64)]];positions=[None]*len(items)
 for index in sorted(range(len(items)),key=lambda i:items[i][0]*items[i][1],reverse=True):
  bank=0 if index<24 else 1
  free=free_banks[bank]
  w,h,_=items[index];options=[(min(r[2]-w,r[3]-h),r[2]*r[3],j) for j,r in enumerate(free) if w<=r[2] and h<=r[3]]
  assert options,'Motif sheet full'
  _,_,j=min(options);x,y,rw,rh=free.pop(j)
  # Split every free rectangle around the placement, preserving usable strips.
  rectangles=free+[(x,y,rw,rh)];free=[]
  for fx,fy,fw,fh in rectangles:
   if fx>=x+w or fx+fw<=x or fy>=y+h or fy+fh<=y:free.append((fx,fy,fw,fh));continue
   if fx<x:free.append((fx,fy,x-fx,fh))
   if fx+fw>x+w:free.append((x+w,fy,fx+fw-x-w,fh))
   if fy<y:free.append((fx,fy,fw,y-fy))
   if fy+fh>y+h:free.append((fx,y+h,fw,fy+fh-y-h))
  free=[r for i,r in enumerate(free) if not any(i!=j and q[0]<=r[0] and q[1]<=r[1] and q[0]+q[2]>=r[0]+r[2] and q[1]+q[3]>=r[1]+r[3] for j,q in enumerate(free))]
  free_banks[bank]=free
  rows=re.findall(r'ROW:([0-9a-f]+)',groups[index]);cw,ch=(96,96) if 8<=index<12 else (w,h);assert len(rows)==ch
  tile=Image.new('P',(cw,ch));tile.putdata([int(c,16) for row in rows for c in row]);tile=tile.resize((w,h),Image.Resampling.NEAREST);sheets[bank].paste(tile,(x,y));positions[index]=(x,y,w,h)
 data=rle(''.join(f'{atlas.getpixel((x,y)):x}' for y in range(128) for x in range(128)))
 helper='''
function motif(id,x,y,width,height)
 if not motifs_ready then decode_frame("DATA",0xe000,8192) motifs_ready=true end
 local p=motif_frames[id] width=width or p[3]
 poke(0x5f54,0xe0) palt(0,false) palt(15,true)
 sspr(p[1],p[2],width,p[4],x,y,width,height or p[4])
 palt() poke(0x5f54,0)
end
'''.replace('DATA',data)
 helper='motif_frames=dialog_rows('+json.dumps(';'.join('|'.join(map(str,p)) for p in positions))+')\n'+helper
 first=replace_function(first,'draw_drone','function draw_drone() motif(frame%4<2 and 17 or 18,flr(drone.x-cam_x)-9,flr(drone.y-cam_y)-6) end')
 first=replace_function(first,'draw_crusher','''function draw_crusher(h)
 rectfill(h.x,h.y or 113,h.x+h.w-1,(h.y or 113)+(h.h or 8)-1,1)
 for x=h.x,h.x+h.w-1,128 do
  motif((h.w==24 and 0 or 4)+flr((frame/18+h.x/96)%1*4)+1,x,h.y or 113,min(128,h.x+h.w-x),h.h)
 end
end''')
 second=second.replace('circfill(98,40,23,0) circ(98,40,23,9)\n circfill(98,40,16,2) circ(98,40,16,10)\n line(87,40,109,40,9) line(98,29,98,51,9)\n circfill(98,40,5,0)','motif(20,75,17)')
 return first,second,helper
