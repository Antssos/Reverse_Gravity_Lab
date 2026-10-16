"""Statically reconstruct the cartridge's relocated resources; never run gameplay."""
import re,json,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
LITERAL=re.compile(r'"(?:\\.|[^"\\])*"|\[(=*)\[(.*?)\]\1\]',re.S)

def decode_literal(match):
 return match[2].removeprefix('\n') if match[1] is not None else json.loads(match[0])


def audit(path):
 cart=Path(path).read_text(encoding='utf-8')
 code=cart.split('__lua__\n')[1].split('\n__gfx__')[0]
 ids=json.loads((ROOT/'tmp/game-identifiers.json').read_text(encoding='utf-8'))
 masked=LITERAL.sub(lambda m:' '*len(m[0]),code)
 def literal(name):
  head=re.search(r'\b'+re.escape(ids.get(name,name))+r'=(?!=)',masked)
  m=LITERAL.match(code,head.end()) if head else None
  if not m:raise ValueError(name+' missing')
  return decode_literal(m)
 def part(s,name):return s.split('__'+name+'__\n')[1].split('\n__')[0].strip().splitlines()
 alphabet=literal('pixel_alphabet');pairs=literal('pixel_pairs')
 vocab=list('0123456789abcdef~');lookup={c:i for i,c in enumerate(alphabet)}
 for i in range(0,len(pairs),2):vocab.append(vocab[lookup[pairs[i]]]+vocab[lookup[pairs[i+1]]])
 gfx=''.join(part(cart,'gfx'))
 rom=bytes(int(gfx[i+1]+gfx[i],16) for i in range(0,len(gfx),2))+bytes.fromhex(''.join(part(cart,'map')))+bytes.fromhex(''.join(part(cart,'gff')))
 values=[]
 literals=[]
 for m in LITERAL.finditer(code):
  try:literals.append(decode_literal(m))
  except ValueError:continue
 # The joined pool may itself use the plain LZ decoder before tab splitting.
 for call in re.finditer(r'_ut\(',code):
  first=LITERAL.match(code,call.end())
  if not first or code[first.end():first.end()+1]!=',':continue
  second=LITERAL.match(code,first.end()+1)
  if not second:continue
  data,separator=decode_literal(first),decode_literal(second)
  parts=data.split(separator);decoded=parts[0]
  for piece in parts[1:]:
   start=len(decoded)-int(piece[:3],16)
   for i in range(int(piece[3:5],16)):decoded+=decoded[start+i]
   decoded+=piece[5:]
  literals.append(decoded)
 for v in literals:
  for v in v.split("\t"):
   if re.fullmatch(r'ROM:\d+:\d+',v):
    _,at,n=v.split(':');at=int(at);n=int(n)
    if at+n>0x3100:raise ValueError('ROM reference out of bounds')
    v='!!'+''.join(alphabet[b] for b in rom[at:at+n])
   if v.startswith('!!'):values.append(v)
 def pixels(data):
  stream=''.join(vocab[lookup[c]] for c in data[2:]);parts=stream.split('~');out=parts[0]
  for p in parts[1:]:
   start=len(out)-int(p[:3],16)
   for i in range(int(p[3:5],16)):out+=out[start+i]
   out+=p[5:]
  return ''.join(out[i+1]*(int(out[i],16)+1) for i in range(0,len(out),2))
 streams=[]
 for value in set(values):
  try:streams.append(pixels(value))
  except (IndexError,ValueError,KeyError):continue
 base=(ROOT/'src/data/art.p8data').read_text(encoding='utf-8')
 tiles=bytes.fromhex(''.join(part(base,'map')[:32])).ljust(4096,b'\0')
 sources={'base_sprite':''.join(part(base,'gfx')),
          'base_map':''.join(f'{b&15:x}{b>>4:x}' for b in tiles),
          'ending_cg':''.join(part((ROOT/'src/carts/walle_eva_creation.p8').read_text(encoding='utf-8'),'gfx')).replace('e','f')}
 report={}
 for name,data in sources.items():
  if data not in streams:raise ValueError('Resource mismatch: '+name)
  report[name]={'nibbles':len(data),'exact':True,'sha256':hashlib.sha256(data.encode()).hexdigest()}
 return report


if __name__=='__main__':
 import sys
 print(json.dumps(audit(sys.argv[1] if len(sys.argv)>1 else ROOT/'tmp/game-build.p8'),indent=2))
