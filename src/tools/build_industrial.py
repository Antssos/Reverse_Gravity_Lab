"""Native indexed tiles and shared map backdrops; preserve robot/portrait pixels."""
from pathlib import Path
import re
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
src = ROOT / 'src'
layout=(src/'game/level2.lua').read_text()
gap=int(re.search(r'platform_gap=(\d+)',layout)[1])
travel=int(re.search(r'lift_travel=(\d+)',layout)[1])
low=8+6*gap+travel
lab_height=low+21
art = (src / 'data/art.p8data').read_text()
head, body = art.split('__gfx__\n')
gfx, tail = body.split('__gff__\n')
atlas = Image.new('P', (128, 128))
atlas.putdata([int(c, 16) for row in gfx.strip().splitlines() for c in row])
d = ImageDraw.Draw(atlas)
# Shared gray slab face and hovering deck, unused upper-sheet cells.
for x in (96, 104, 112, 120):
    d.rectangle((x, 16, x+7, 31), fill=0)
    d.rectangle((x, 17, x+7, 19), fill=5)
    d.line((x, 16, x+7, 16), fill=6)
    d.line((x, 19, x+7, 19), fill=0)
    d.line((x, 20, x+7, 20), fill=5)
    d.point((x+1, 18), fill=0)
    d.point((x+6, 18), fill=6)
    d.line((x+1, 23, x+6, 23), fill=5)
    if x>=104:
        d.rectangle((x+2, 21, x+4, 22), fill=5)
        d.line((x+2, 23, x+4, 23), fill=12)
        d.line((x+3, 24, x+3, 27), fill=12)
        d.point((x+3, 24), fill=7)
# Black lacquer, green fluorescent chamber: shared first-level recycler + lab pod.
d.rectangle((0, 96, 23, 127), fill=0)
d.rectangle((1, 98, 22, 121), fill=5)
d.rectangle((2, 99, 21, 120), fill=0)
d.rectangle((5, 102, 18, 118), fill=2)
d.line((6, 103, 17, 103), fill=3)
for x in (3, 20):
    d.line((x, 103, x, 117), fill=11)
    d.point((x, 103), fill=7)
for x,y in ((2,100),(21,100),(2,119),(21,119)):
    d.point((x,y), fill=6)
d.rectangle((7, 98, 16, 99), fill=0)
d.line((9, 99, 14, 99), fill=11)
d.polygon([(13,106),(10,111),(13,111),(10,116),(16,109),(13,109)], fill=11)
d.line((4, 121, 19, 121), fill=11)
d.line((5, 122, 18, 122), fill=3)
d.line((1, 123, 22, 123), fill=5)
# Violet handheld gravity instrument, unused 8x16 cell.
d.rectangle((120, 48, 127, 63), fill=0)
d.rectangle((121, 50, 126, 57), fill=5)
d.rectangle((122, 51, 125, 56), fill=13)
d.line((123, 52, 124, 52), fill=7)
d.line((123, 55, 124, 55), fill=14)
d.point((120, 53), fill=9)
d.point((127, 53), fill=9)
d.line((122, 58, 125, 58), fill=5)

def scene(height, lab):
    im=Image.new('P',(192,height),0)
    q=ImageDraw.Draw(im)
    # Broad recessed panels and cross braces, deliberately repeated in tile space.
    for y in range(0,height,48):
        for x in range(8,184,32):
            q.rectangle((x,y,x+31,y+47),fill=2)
            q.rectangle((x+1,y+1,x+30,y+46),outline=5)
            q.line((x+2,y+2,x+29,y+2),fill=0)
            q.line((x+2,y+24,x+29,y+24),fill=0)
            q.line((x+3,y+29,x+28,y+43),fill=0)
            q.line((x+28,y+29,x+3,y+43),fill=0)
    for x in ((0,50,136,184) if lab else (0,56,136,184)):
        q.rectangle((x,0,x+7,height-1),fill=0)
        q.line((x,0,x,height-1),fill=5)
        q.line((x+7,0,x+7,height-1),fill=5)
        for y in range(8,height,32):
            q.line((x+1,y,x+6,y+15),fill=5)
            q.line((x+6,y,x+1,y+15),fill=5)
            q.rectangle((x,y+16,x+7,y+18),fill=9)
            q.point((x+1,y+17),fill=5)
    for x in (40,120):
        q.rectangle((x,0,x+4,height-1),fill=0)
        q.line((x+1,0,x+1,height-1),fill=5)
        for y in range(8,height,32):
            q.rectangle((x-1,y,x+5,y+3),fill=5)
            q.point((x,y+1),fill=6)
    # Recessed articulated arm; dark silhouettes never mimic a platform edge.
    for x,y in ((24,64),) if lab else ((144,64),):
        q.line((x,y,x+12,y+8,x+18,y+23),fill=0,width=5)
        q.line((x,y,x+12,y+8,x+18,y+23),fill=5,width=1)
        for cx,cy in ((x,y),(x+12,y+8),(x+18,y+23)):
            q.ellipse((cx-3,cy-3,cx+3,cy+3),fill=0,outline=5)
        q.line((x+18,y+23,x+22,y+28),fill=5)
    if lab:
        # Unlit central machinery, gray steel without purple background lamps.
        # Solid supporting mass beneath the lowest central spawn slab.
        q.rectangle((70,low+4,121,height-1),fill=0)
        for x in range(72,120,16):
            q.rectangle((x,low+5,x+13,height-2),fill=2,outline=5)
            q.line((x+2,low+7,x+11,low+15),fill=0)
        # Broad broken upper architecture, charging mount at left stays intact.
    return im

images=[scene(144,False),scene((lab_height+7)//8*8,True)]
# Capture the static workshop once, keeping crushers, recycler and emitters dynamic.
import subprocess
rear=images[0].crop((64,24,128,104)).tobytes()
native=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
asset_code=(src/'data/assets.lua').read_text().replace(' local a=asset[name]',' if sub(name,1,7)=="emitter" or name=="fan" or name=="machine" then return end\n local a=asset[name]')
fixture='function industrial_scene() cls(15) end\nfunction draw_crusher() end\nfunction draw_recycler() end\nfunction _init() fade=0 frame=0 next_port=1\n'
for cx,cy in ((0,0),(64,0),(0,16),(64,16)):
    fixture+=f'camera({cx},{cy}) cam_y={cy} workshop() camera()\nfor y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh("BG:"..row) end\n'
fixture+='extcmd("shutdown") end\n'
path=ROOT/'tmp/bake-workshop.p8'
path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+native+'\n'+asset_code+'\n'+(src/'game/industrial.lua').read_text()+'\n'+fixture+'\n'+art)
result=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(path)],cwd=ROOT/'tmp',capture_output=True,timeout=20)
log=(result.stdout+result.stderr).decode(errors='replace');rows=re.findall(r'BG:([0-9a-f]{128})',log);assert len(rows)==512,log[-2000:]
for i,(cx,cy) in enumerate(((0,0),(64,0),(0,16),(64,16))):
    tile=Image.new('P',(128,128));tile.putdata([int(c,16) for row in rows[i*128:(i+1)*128] for c in row]);mask=tile.point(lambda c:255 if c!=15 else 0,'L');images[0].paste(tile,(cx,cy),mask)
assert images[0].crop((64,24,128,104)).tobytes()==rear,"Camera-offset capture damaged the workshop rear wall"
# Reserve every region read by the actual cartridge, including portraits and text.
used=set(range(32))|{32,33,48,49}
for x,y,w,h in [(0,32,48,8),(32,40,16,16),(0,40,16,16),
                 (64,40,48,16),(0,56,24,16),(56,56,32,8),
                 (0,96,24,32),(32,96,32,16),(64,96,64,32),(120,48,8,16)]:
    for yy in range(y//8,(y+h+7)//8):
        for xx in range(x//8,(x+w+7)//8): used.add(yy*16+xx)
# Wall and ceiling assets are baked into maps; no runtime reads these two cells.
used-={66,67}
free=[i for i in range(1,256) if i not in used]
tiles={}; maps=[[0]*128 for _ in range(32)]
for page,im in enumerate(images):
    for y in range(im.height//8):
        for x in range(24):
            tile=im.crop((x*8,y*8,x*8+8,y*8+8))
            key=bytes(tile.getdata())
            if key not in tiles:
                if not free: raise RuntimeError(f'Background needs more than {len(tiles)} free tiles')
                sid=free.pop(0); tiles[key]=sid
                atlas.paste(tile,(sid%16*8,sid//16*8))
            maps[y][page*24+x]=tiles[key]
gfx='\n'.join(''.join(format(atlas.getpixel((x,y)),'x') for x in range(128)) for y in range(128))
gff, oldmap=tail.split('__map__\n')
_, label=oldmap.split('__label__\n')
mapdata='\n'.join(''.join(f'{n:02x}' for n in row) for row in maps)
(src/'data/art.p8data').write_text(head+'__gfx__\n'+gfx+'\n__gff__\n'+gff+'__map__\n'+mapdata+'\n__label__\n'+label)
print(f'Industrial backdrops: {len(tiles)} unique tiles, {len(free)} spare; robot and portraits preserved.')
