"""Store lossless pixel streams in the single cartridge's sprite/map ROM."""
import json,re,hashlib
from pack_pixels import ALPHABET,PACKED_SOURCES
from pack_level3_resources import compress


def section(art,name):
    return art.split('__'+name+'__\n',1)[1].split('\n__',1)[0].strip().splitlines()


def rle(pixels):
    out=[];i=0
    while i<len(pixels):
        n=1
        while n<16 and i+n<len(pixels) and pixels[i+n]==pixels[i]:n+=1
        out.append(f'{n-1:x}'+pixels[i]);i+=n
    return compress(''.join(out))


def bootstrap(art):
    gfx=''.join(section(art,'gfx'))
    assert len(gfx)==16384
    rows=section(art,'map')
    raw=bytes.fromhex(''.join(rows[:32])).ljust(4096,b'\0')
    assert len(raw)==4096
    tiles=''.join(f'{b&15:x}{b>>4:x}' for b in raw)
    return ('function restore_base()\n decode_frame('+json.dumps(rle(gfx))+',0,0x2000)\n'
            +' decode_frame('+json.dumps(rle(tiles))+',0x2000,0x1000)\nend\n'+RUNTIME)


RUNTIME="""
function resource_data(data)
 -- 0x5500 is outside save RAM, the custom font and the fifth-level cache.
 local p=split(sub(data,5),":") data="!!"
 for at=0,p[2]-1,256 do
  if bridge_loader and stat(1)>0.35 then yield() end
  local n=min(256,p[2]-at)
  reload(0x5500,p[1]+at,n)
  for i=0,n-1 do
   local id=peek(0x5500+i)+1
   data..=sub(pixel_alphabet,id,id)
  end
 end
 return data
end
"""


def pack(code,art):
    strings=[]
    for m in re.finditer(r'"(?:\\.|[^"\\])*"',code):
        try:value=json.loads(m[0])
        except ValueError:continue
        if value in PACKED_SOURCES and len(value)>40:strings.append(value)
    indices={c:i for i,c in enumerate(ALPHABET)}
    archive=bytearray();refs={};manifest=[]
    for value in sorted(set(strings),key=len,reverse=True):
        data=bytes(indices[c] for c in value[2:])
        if len(archive)+len(data)>0x3100:continue
        offset=len(archive);archive.extend(data)
        assert '!!'+''.join(ALPHABET[i] for i in archive[offset:])==value
        refs[value]=f'ROM:{offset}:{len(data)}'
        manifest.append({'offset':offset,'bytes':len(data),'encoded_sha256':hashlib.sha256(value.encode()).hexdigest()})
    def replace(m):
        try:value=json.loads(m[0])
        except ValueError:return m[0]
        return json.dumps(refs[value]) if value in refs else m[0]
    result=re.sub(r'"(?:\\.|[^"\\])*"',replace,code)
    used=len(archive);archive.extend(b'\0'*(0x3100-used))
    gfx='\n'.join(''.join(f'{b&15:x}{b>>4:x}' for b in archive[y:y+64]) for y in range(0,8192,64))
    tiles='\n'.join(archive[y:y+128].hex() for y in range(8192,12288,128))
    art=re.sub(r'(__gfx__\n).*?(?=\n__)',lambda m:m[1]+gfx,art,flags=re.S)
    art=re.sub(r'(__map__\n).*?(?=\n__)',lambda m:m[1]+tiles,art,flags=re.S)
    flags='\n'.join(archive[y:y+128].hex() for y in range(12288,12544,128))
    art=re.sub(r'(__gff__\n).*?(?=\n__)',lambda m:m[1]+flags,art,flags=re.S)
    print('ROM pixel archive:',used,'/ 12544 bytes,',len(refs),'streams,',len(code)-len(result),'code characters saved')
    return result,art,{'bytes':used,'streams':manifest,'code_characters_saved':len(code)-len(result)}
