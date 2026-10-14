"""Reuse the three original portraits in a RAM sheet for warehouse dialogue."""
from pathlib import Path
from PIL import Image
from pack_level3_resources import rle
ROOT=Path(__file__).resolve().parents[2]
def bake():
 rows=(ROOT/'src/data/art.p8data').read_text().split('__gfx__\n')[1].split('__gff__')[0].strip().splitlines()
 atlas=Image.new('P',(128,128));atlas.putdata([int(c,16) for row in rows for c in row])
 sheet=Image.new('P',(128,32),15)
 sheet.paste(atlas.crop((0,0,16,16)).resize((32,32),Image.Resampling.NEAREST),(0,0))
 sheet.paste(atlas.crop((64,96,96,128)),(32,0));sheet.paste(atlas.crop((96,96,128,128)),(64,0))
 data=rle(''.join(f'{sheet.getpixel((x,y)):x}' for y in range(32) for x in range(128)))
 return r'''function warehouse_panel(speaker,text,c,portrait)
 if not warehouse_portraits then decode_frame("DATA",0xc000,2048) warehouse_portraits=true end
 rectfill(0,72,127,127,0) rect(0,72,127,127,c)
 ui_text(speaker,41,78,c)
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(portrait,0,32,32,4,84,32,32) palt() poke(0x5f54,0)
 local y=89
 for row in all(split(text,"\n",false)) do ui_text(row,41,y,7) y+=7 end
end
'''.replace('DATA',data)
