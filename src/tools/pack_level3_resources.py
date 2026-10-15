"""Bake stage-three native resources for lossless in-cart memory replacement."""
from pathlib import Path
import re,subprocess
ROOT=Path(__file__).resolve().parents[2]

def compress(data,marker='~',minimum=8):
    seen={};out=[];i=0
    while i<len(data):
        key=data[i:i+3];best=0;offset=0
        for at in reversed(seen.get(key,[])[-1024:]):
            distance=i-at
            if distance>4095:break
            n=0
            while n<min(255,len(data)-i) and data[at+n]==data[i+n]:n+=1
            if n>best:best=n;offset=distance
        step=best if best>=minimum else 1
        out.append(f'{marker}{offset:03x}{best:02x}' if best>=minimum else data[i])
        for j in range(i,i+step):seen.setdefault(data[j:j+3],[]).append(j)
        i+=step
    encoded=''.join(out);parts=encoded.split(marker);restored=parts[0]
    for p in parts[1:]:
        start=len(restored)-int(p[:3],16)
        for n in range(int(p[3:5],16)):restored+=restored[start+n]
        restored+=p[5:]
    assert restored==data
    return encoded

def rle(pixels):
    out=[];i=0
    while i<len(pixels):
        count=1
        while count<16 and i+count<len(pixels) and pixels[i+count]==pixels[i]:count+=1
        out.append(f'{count-1:x}'+pixels[i]);i+=count
    return compress(''.join(out))

def build(audio_only=False):
    if audio_only:
        from build_level3 import audio,HEADER
        data,_,_=audio()
        s=HEADER+'\n__gfx__\n'+'0'*128+'\n'+data
    else:s=(ROOT/'tmp/level3-resources.p8').read_text()
    fixture='''
function _init()
 for group,bounds in ipairs({{0,0x2000},{0x3100,0x4300}}) do
  for addr=bounds[1],bounds[2]-1,64 do
   local row=""
   for i=addr,addr+63 do
    local n=peek(i)
    row..=sub("0123456789abcdef",n%16+1,n%16+1)..sub("0123456789abcdef",flr(n/16)+1,flr(n/16)+1)
   end
   printh("MEM"..group..":"..row)
  end
 end
 extcmd("shutdown")
end
'''
    before,after=s.split('__gfx__',1)
    p=ROOT/'tmp/level3-resource-dump.p8';p.write_text(before.split('__lua__')[0]+'__lua__\n'+fixture+'__gfx__'+after)
    result=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],cwd=ROOT/'tmp',capture_output=True,timeout=20)
    log=(result.stdout+result.stderr).decode(errors='replace')
    arrays=[]
    if not audio_only:
        base='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+fixture+(ROOT/'src/data/art.p8data').read_text()
        basepath=ROOT/'tmp/base-resource-dump.p8';basepath.write_text(base)
        result=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(basepath)],cwd=ROOT/'tmp',capture_output=True,timeout=20)
        baselog=(result.stdout+result.stderr).decode(errors='replace')
        original=''.join(re.findall('MEM1:([0-9a-f]+)',baselog))
        assert len(original)==0x4000,baselog[-1000:]

    for group,size in ((1,0x2000),(2,0x1200)):
        pixels=''.join(re.findall(f'MEM{group}:([0-9a-f]+)',log))
        assert len(pixels)==size*2,log[-1000:]
        if group==1 and not audio_only:
            pixels=''.join(f'{int(a,16)^int(b,16):x}' for a,b in zip(pixels,original))
        arrays.append(rle(pixels))
    print('Lossless third-level resource strings:',*[len(x) for x in arrays])
    code='function load_third_resources()\n'
    code+=' if bridge_age!=true then decode_frame("'+arrays[1]+'",0x3100,0x1200) end\n'
    if not audio_only:code+=' if not third_resources_ready then decode_frame("'+arrays[0]+'",0,0x2000,true) third_resources_ready=true end\n'
    return code+'end\n'
