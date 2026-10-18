"""Statically reconstruct the cartridge's relocated resources; never run gameplay."""
import re,json,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
LITERAL=re.compile(r'"(?:\\.|[^"\\])*"|\[(=*)\[(.*?)\]\1\]',re.S)

def decode_literal(match):
 return match[2].removeprefix('\n') if match[1] is not None else json.loads(match[0])


def audit(path,identifiers_path=None,include_menu=True,extra_sources=None,extra_literals=(),include_ending=True):
 cart=Path(path).read_text(encoding='utf-8')
 code=cart.split('__lua__\n')[1].split('\n__gfx__')[0]
 ids=json.loads(Path(identifiers_path or ROOT/'tmp/game-identifiers.json').read_text(encoding='utf-8'))
 masked=LITERAL.sub(lambda m:' '*len(m[0]),code)
 def literal(name):
  head=re.search(r'\b'+re.escape(ids.get(name,name))+r'=(?!=)',masked)
  m=LITERAL.match(code,head.end()) if head else None
  if not m:raise ValueError(name+' missing')
  return decode_literal(m)
 def part(s,name):
  sections=s.split('__'+name+'__\n',1)
  return sections[1].split('\n__')[0].strip().splitlines() if len(sections)>1 else []
 alphabet=literal('pixel_alphabet');pairs=literal('pixel_pairs')
 vocab=list('0123456789abcdef~');lookup={c:i for i,c in enumerate(alphabet)}
 for i in range(0,len(pairs),2):vocab.append(vocab[lookup[pairs[i]]]+vocab[lookup[pairs[i+1]]])
 gfx=''.join(part(cart,'gfx')).ljust(16384,'0')
 # P8 writers may omit all-zero sections and trailing zero rows.
 rom=bytes(int(gfx[i+1]+gfx[i],16) for i in range(0,len(gfx),2))+bytes.fromhex(''.join(part(cart,'map'))).ljust(4096,b'\0')+bytes.fromhex(''.join(part(cart,'gff'))).ljust(256,b'\0')
 values=[];text_values=[]
 decoded=[]
 for m in LITERAL.finditer(code):
  try:v=decode_literal(m)
  except ValueError:continue
  # The joined pool can reuse the game's LZ decoder with a private separator.
  tail=re.match(r',("(?:\\.|[^"\\])*")\)',code[m.end():])
  if tail:
   marker=json.loads(tail[1])
   if marker in ('"','\u3055','\u30bb') and marker in v:
    pieces=v.split(marker);v=pieces[0]
    for piece in pieces[1:]:
     start=len(v)-(ord(piece[0])-35)*85-ord(piece[1])+35
     for j in range(ord(piece[2])-35):v+=v[start+j]
     v+=piece[3:]
  decoded.append(v)
 for v in [*decoded,*extra_literals]:
  for v in v.split("\t"):
   text_values.append(v)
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
 if not include_ending:sources.pop('ending_cg',None)
 sources.update(extra_sources or {})
 report={}
 for name,data in sources.items():
  if data not in streams:raise ValueError('Resource mismatch: '+name)
  report[name]={'nibbles':len(data),'exact':True,'sha256':hashlib.sha256(data.encode()).hexdigest()}
 if not include_menu:return report
 # Verify menu data after every text/program compression pass.
 from pack_scripts import decode_symbols
 program_vocab=list(literal('_sb'));definitions=list(decode_symbols(literal('_sd')))
 for at in range(0,len(definitions),2):
  program_vocab.append(program_vocab[definitions[at]]+program_vocab[definitions[at+1]])
 menu=(ROOT/'src/game/main_menu.lua').read_text(encoding='utf-8')
 route=json.loads(re.search(r'flow_nodes=dialog_rows\(("(?:\\.|[^"\\])*")\)',menu)[1])
 recovered=[]
 for value in text_values:
  if not value.startswith('$') and not value.startswith(route[:10]):continue
  try:
   data=''.join(program_vocab[index] for index in decode_symbols(value[1:])) if value.startswith('$') else value
   pieces=data.split('~');data=pieces[0]
   for piece in pieces[1:]:
    start=len(data)-int(piece[:3],16)
    for i in range(int(piece[3:5],16)):data+=data[start+i]
    data+=piece[5:]
   if data.startswith(route[:10]):recovered.append(data)
  except (IndexError,ValueError,KeyError):continue
 if route not in recovered or any(value!=route for value in recovered):
  raise ValueError('Menu route data differs from editable source')
 report['menu_routes']={'nodes':len(route.split(';')),'exact':True,'sha256':hashlib.sha256(route.encode()).hexdigest()}
 return report


if __name__=='__main__':
 import sys
 print(json.dumps(audit(sys.argv[1] if len(sys.argv)>1 else ROOT/'tmp/game-build.p8'),indent=2))
