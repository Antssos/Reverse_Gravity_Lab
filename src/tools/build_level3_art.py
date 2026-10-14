"""Third-level atlas: shared industrial tiles plus native airborne actors."""
from pathlib import Path
import re, subprocess
from PIL import Image, ImageDraw

ROOT=Path(__file__).resolve().parents[2]
SRC=ROOT/'src';TMP=ROOT/'tmp'

def bake(exe):
    art=(SRC/'data/art.p8data').read_text()
    head,body=art.split('__gfx__\n');gfx,tail=body.split('__gff__\n')
    im=Image.new('P',(128,128))
    im.putdata([int(c,16) for row in gfx.strip().splitlines() for c in row])
    first=(SRC/'game/level1.lua').read_text()
    start=first.index('function draw_drone()')
    end=start+1+re.search(r'\nfunction ',first[start+1:]).start()
    drone=first[start:end]
    init='''function _init()
 cam_x=0 cam_y=0 drone={x=20,y=8}
 for phase in all({0,2}) do
  frame=phase cls(15) draw_drone()
  for y=2,13 do
   local row=""
   for x=11,28 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
   printh("D:"..row)
  end
 end
 extcmd("shutdown")
end
'''
    path=TMP/'bake-enemy.p8'
    path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+drone+'\n'+init)
    p=subprocess.run([str(exe),'-x',str(path)],cwd=TMP,capture_output=True,timeout=20)
    log=(p.stdout+p.stderr).decode(errors='replace')
    rows=re.findall(r'D:([0-9a-f]{18})',log)
    assert len(rows)==24,log
    # This is an independent cart. Its unused portrait cells hold flight sprites.
    d=ImageDraw.Draw(im)
    d.rectangle((64,96,127,127),fill=15)
    for phase in range(2):
        for y,row in enumerate(rows[phase*12:(phase+1)*12]):
            for x,c in enumerate(row):im.putpixel((64+x,96+phase*16+y),int(c,16))
    # EVA: ivory shell, black visor, cyan eyes, articulated hands and blue jets.
    actor=Image.new('P',(16,24),15);q=ImageDraw.Draw(actor)
    q.ellipse((1,0,14,11),fill=6)
    q.ellipse((2,1,13,10),fill=7)
    q.rounded_rectangle((3,4,12,9),radius=2,fill=0)
    q.line((4,6,6,6),fill=12);q.line((9,6,11,6),fill=12)
    q.point((5,5),fill=7);q.point((10,5),fill=7)
    q.rectangle((6,11,9,12),fill=5)
    q.polygon([(3,12),(12,12),(11,18),(9,21),(6,21),(4,18)],fill=6)
    q.polygon([(4,12),(11,12),(10,18),(8,20),(6,18)],fill=7)
    q.line((1,12,0,17),fill=6);q.line((14,12,15,17),fill=6)
    q.point((0,18),fill=7);q.point((15,18),fill=7)
    q.line((6,22,9,22),fill=12);q.point((7,23),fill=7)
    im.paste(actor.transpose(Image.Transpose.ROTATE_270),(96,96))
    # Bomb is visibly different from a yellow battery; original 6x9 footprint.
    bomb=Image.new('P',(8,16),15);q=ImageDraw.Draw(bomb)
    q.line((2,0,3,1),fill=9);q.point((2,0),fill=10)
    q.rectangle((1,2,4,7),fill=0)
    q.rectangle((0,3,5,6),fill=5)
    q.rectangle((1,3,4,6),fill=0)
    q.line((1,7,4,7),fill=6);q.point((2,4),fill=8)
    q.line((2,6,3,6),fill=9);q.point((3,8),fill=5)
    im.paste(bomb,(112,112))
    assert im.crop((96,96,120,112)).tobytes()==actor.transpose(Image.Transpose.ROTATE_270).tobytes(),"EVA overlaps another actor"
    gff,oldmap=tail.split('__map__\n');maptext,label=oldmap.split('__label__\n')
    source=[[int(row[i:i+2],16) for i in range(0,len(row),2)] for row in maptext.strip().splitlines()]
    maps=[[0]*128 for _ in range(32)]
    for y in range(24):
        for x in range(32):
            at=0 if x==0 else 23 if x==31 else 1+(x-1)%22
            maps[y][x]=source[y][24+at]
    # Bake both zones once; the existing fog reveals them without runtime branches.
    background=Image.new('P',(256,192))
    for y in range(24):
        for x in range(32):
            sid=maps[y][x]
            background.paste(im.crop((sid%16*8,sid//16*8,sid%16*8+8,sid//16*8+8)),(x*8,y*8))
    outside=background.copy()
    # Rotate and recolor the exact exterior panel, including X braces and grout.
    brick=Image.new('P',(32,48),2);q=ImageDraw.Draw(brick)
    q.rectangle((1,1,30,46),outline=5)
    q.line((2,2,29,2),fill=0);q.line((2,24,29,24),fill=0)
    q.line((3,29,28,43),fill=0);q.line((28,29,3,43),fill=0)
    brick=brick.transpose(Image.Transpose.ROTATE_90)
    brick=brick.point(lambda color:1 if color==2 else color)
    material=Image.new('P',(256,192),1)
    for y in range(-6,192,32):
        for x in range(-24,256,48):material.paste(brick,(x,y))
    for left,top,right,bottom in ((4,0,24,192),(220,52,252,192),(24,150,76,188),(140,168,216,188)):
        zone=material.crop((left,top,right,bottom));z=ImageDraw.Draw(zone)
        cx=zone.width//2
        # The exterior's slim service pipe and couplings feed the arm pivot.
        if zone.height>48:
            px=(cx+left-4)//8*8-left
            z.rectangle((px,0,px+4,zone.height-1),fill=0)
            z.line((px+1,0,px+1,zone.height-1),fill=5)
            for y in range(8,zone.height,32):
                z.rectangle((px-1,y,px+5,y+3),fill=5);z.point((px,y+1),fill=6)
            y=zone.height//2
            z.line((px+1,y,cx+3,y+8,cx-2,y+18),fill=0,width=5)
            z.line((px+1,y,cx+3,y+8,cx-2,y+18),fill=5)
            for ax,ay in ((px+1,y),(cx+3,y+8),(cx-2,y+18)):
                z.ellipse((ax-2,ay-2,ax+2,ay+2),fill=0,outline=5)
        if left==4:
            for dy in range(1,min(20,zone.height-4)):
                w=min(cx-2,dy//3+1)
                for x in range(cx-w,cx+w+1):
                    if (x+dy)%2==0:z.point((x,dy+6),fill=5)
            z.rectangle((cx-3,4,cx+3,6),fill=0)
            z.line((cx-3,6,cx+3,6),fill=9);z.line((cx-2,6,cx+2,6),fill=10)
        background.paste(zone,(left,top))
    # The wall masks these staggered pixels until it breaks; fog masks them in level 3.
    for edge,top,bottom,direction in ((78,150,184,-1),(138,168,184,1)):
        for y in range(top,bottom):
            boundary=edge+(-2,0,1,0)[(y//2)%4]
            for x in range(edge-2,edge+2):
                blue=x<boundary if direction<0 else x>=boundary
                background.putpixel((x,y),material.getpixel((x,y)) if blue else outside.getpixel((x,y)))
    for x in range(220,252):
        boundary=52+(-2,0,2,0)[(x//2)%4]
        for y in range(48,56):
            background.putpixel((x,y),material.getpixel((x,y)) if y>=boundary else outside.getpixel((x,y)))
    # Third-level resources can reuse first-level-only sprite cells.
    protected=set(range(32))|{32,33,34,48,49}
    for x,y,w,h in ((0,56,24,16),(0,96,24,32),(32,96,32,16),
                     (64,96,18,12),(64,112,18,12),(96,96,24,16),(112,112,8,16)):
        for yy in range(y//8,(y+h+7)//8):
            for xx in range(x//8,(x+w+7)//8):protected.add(yy*16+xx)
    known={im.crop((i%16*8,i//16*8,i%16*8+8,i//16*8+8)).tobytes():i for i in range(256)}
    tiles={background.crop((x*8,y*8,x*8+8,y*8+8)).tobytes() for y in range(24) for x in range(32)}
    occupied=protected|{known[t] for t in tiles if t in known}
    free=[i for i in range(256) if i not in occupied]
    print("Third background tiles:",len(tiles),"new",len(tiles-set(known)),"free",len(free))
    for key in sorted(tiles):
        if key not in known:
            assert free,"Third-level background tile capacity exceeded"
            sid=free.pop(0);known[key]=sid
            tile=Image.frombytes('P',(8,8),key)
            im.paste(tile,(sid%16*8,sid//16*8))
    for y in range(24):
        for x in range(32):maps[y][x]=known[background.crop((x*8,y*8,x*8+8,y*8+8)).tobytes()]
    pixels='\n'.join(''.join(f'{im.getpixel((x,y)):x}' for x in range(128)) for y in range(128))
    mapdata='\n'.join(''.join(f'{n:02x}' for n in row) for row in maps)
    (SRC/'data/level3_art.p8data').write_text(head+'__gfx__\n'+pixels+'\n__gff__\n'+gff+'__map__\n'+mapdata+'\n__label__\n'+label)
    print('Baked original level1 drone frames, flying EVA and bomb; shared tiles preserved.')
