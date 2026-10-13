"""Bake the existing robot renderer exactly; author native industrial sprites."""
from pathlib import Path
import json,re
from PIL import Image,ImageDraw
ROOT=Path(__file__).resolve().parents[2]
src=ROOT/'src'; tmp=ROOT/'tmp'; tmp.mkdir(exist_ok=True)
source=src/'data/robot-source.json'
if not source.exists():
    lua=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
    (tmp/'robot-before.lua').write_text(lua,encoding='utf-8')
    rows=re.findall(r'"([0-9a-f-]{32})"',lua)
    assert len(rows)==32
    source.write_text(json.dumps(rows,indent=2),encoding='utf-8')
rows=json.loads(source.read_text())
art=(src/'data/art.p8data').read_text()
if not (tmp/'art-before.p8data').exists(): (tmp/'art-before.p8data').write_text(art)
head,tail=art.split('__gfx__\n'); gfx,rest=tail.split('__gff__\n')
pixels=[[int(c,16) for c in line] for line in gfx.strip().splitlines()]
im=Image.new('P',(128,128)); im.putdata([p for row in pixels for p in row])
palette=['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
im.putpalette([int(c[i:i+2],16) for c in palette for i in (0,2,4)]+[0]*(768-48))
frames=[('idle',0),('run',0),('run',1),('run',2),('land',0),('launch',0),('rise',0),('fall',0),('apex',0)]
manifest=[]
for k,(pose,phase) in enumerate(frames):
    tile=Image.new('P',(16,16),15)
    for y in range(0,32,2):
        for x in range(0,32,2):
            if rows[y][x]=='-': continue
            c=int(rows[y][x],16); dx=x//2; dy=y//2
            if pose=='run' and dy>=12 and c in (5,6):
                c=6 if ((dx+phase if dy in (12,15) else dx+dy+phase)%3==0) else 5
            if dy<12:
                if pose=='land': dy=min(11,dy+1)
                elif pose=='launch': dy=max(0,dy-1)
                elif pose=='rise' and dy<6: dy=max(0,dy-1)
                elif pose=='fall' and dy<6: dy+=1
            elif pose in ('launch','rise','fall','apex'):
                if dx<6: dx+=1
                elif dx>10: dx-=1
            tile.putpixel((dx,dy),c)
    x=k%8*16; y=k//8*16; im.paste(tile,(x,y))
    manifest.append(dict(pose=pose,phase=phase,sprite=x//8+y//8*16))

# Gravity cinematic: four counterclockwise turn frames, then hold upside down.
base=im.crop((0,0,16,16))
for k,angle in enumerate((45,90,135,180)):
    turned=base.rotate(angle,resample=Image.Resampling.NEAREST,expand=False,fillcolor=15)
    im.paste(turned,(16+k*16,16))
    manifest.append(dict(pose='invert',phase=k,sprite=34+k*2))

# Recolor environment only; never remap robot, batteries or effect colors.
for sy in (32,):
    for y in range(sy,sy+8):
        for x in range(128):
            c=im.getpixel((x,y)); im.putpixel((x,y),{1:0,13:5,12:10,8:9,14:10}.get(c,c))
for y in range(40,56):
    for x in range(64):
        c=im.getpixel((x,y)); im.putpixel((x,y),{1:0,13:5,12:10,8:9,14:10}.get(c,c))
d=ImageDraw.Draw(im)
# Opaque charcoal wall panels: color 5 is the metal face, not transparent black.
for sid in (70,71,72):
    x=sid%16*8; y=sid//16*8
    d.rectangle((x,y,x+7,y+7),fill=5)
    d.line((x,y+7,x+7,y+7),fill=1); d.line((x+7,y,x+7,y+7),fill=1)
    d.point((x+1,y+1),fill=13)
    if sid==71: d.line((x+4,y+3,x+5,y+3),fill=1)
# Hazard ceiling, alternating paint stripe over a black girder.
for sid in (64,67):
    x=sid%16*8; y=sid//16*8
    d.rectangle((x,y,x+7,y+7),fill=0)
    d.line((x,y,x+7,y),fill=6)
    for yy in range(1,4):
        for xx in range(8):
            if (xx+yy)%8<4: d.point((x+xx,y+yy),fill=10)
    d.line((x,y+4,x+7,y+4),fill=5); d.point((x+6,y+6),fill=5)
# Recycler 24x28 at unused bottom-left of gfx, four rows allocated.
x,y=0,96
d.rectangle((x,y,x+23,y+31),fill=0)
d.rectangle((1,98,22,122),fill=5); d.rectangle((2,99,21,121),fill=0)
d.rectangle((3,100,20,105),fill=9); d.rectangle((4,100,19,103),fill=10)
d.rectangle((5,101,18,102),fill=0)
d.rectangle((4,108,19,118),fill=1)
for yy in (110,114,118): d.line((5,yy,18,yy),fill=5)
d.line((3,107,3,119),fill=9); d.line((20,107,20,119),fill=10)
for xx in range(2,22):
    for yy in (120,121):
        if (xx+yy)%6<3: d.point((xx,yy),fill=10)
d.line((0,123,23,123),fill=6)
for px in (2,21): d.point((px,98),fill=6); d.point((px,117),fill=6)
# Compact recycling mark in center of hopper.
d.line((10,109,14,109),fill=10); d.line((14,109,16,111),fill=10)
d.line((16,111,15,115),fill=10); d.line((15,115,11,116),fill=10)
d.line((11,116,8,113),fill=10); d.line((8,113,10,110),fill=10)
# Torn ceiling edges, 32x16; black void should remain opaque when drawn.
d.rectangle((32,96,63,111),fill=15)
for xx in range(32):
    height=[8,5,10,3,6,4,9,2][xx%8]
    if xx<8 or xx>23:
        d.line((32+xx,96,32+xx,96+height),fill=5)
        d.point((32+xx,97+(xx%2)),fill=10 if xx%4<2 else 0)
d.line((32,96,63,96),fill=6)
gfx='\n'.join(''.join(format(im.getpixel((x,y)),'x') for x in range(128)) for y in range(128))
(src/'data/art.p8data').write_text(head+'__gfx__\n'+gfx+'\n__gff__\n'+rest,encoding='utf-8')
(src/'data/robot-frames.json').write_text(json.dumps(manifest,indent=2))
im.resize((768,768),Image.Resampling.NEAREST).save(tmp/'industrial-assets.png')
print('Baked 9 exact robot frames and industrial environment/recycler sprites.')
