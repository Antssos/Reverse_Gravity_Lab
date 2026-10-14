"""Restore the original nine robot poses before allocating environment sprites."""
from pathlib import Path
import json
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
def restore(im):
    rows=json.loads((ROOT/'src/data/robot-source.json').read_text(encoding='utf-8'))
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
    
    return manifest
