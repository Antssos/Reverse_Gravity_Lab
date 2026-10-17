"""Lossless byte-pair dictionary coding for shared calculation streams."""
import re,json,collections,hashlib
from pathlib import Path
from pack_pixels import ALPHABET
from pack_level3_resources import compress

ESCAPE=len(ALPHABET)-12

def encode_symbol(index):
 return ALPHABET[index] if index<ESCAPE else ALPHABET[ESCAPE+(index-ESCAPE)//len(ALPHABET)]+ALPHABET[(index-ESCAPE)%len(ALPHABET)]

def decode_symbols(value):
 indices={c:i for i,c in enumerate(ALPHABET)}
 at=0
 while at<len(value):
  index=indices[value[at]];at+=1
  if index>=ESCAPE:
   index=ESCAPE+(index-ESCAPE)*len(ALPHABET)+indices[value[at]];at+=1
  yield index

def pack(code,functions,decoder,alphabet_name,literals_name,lookup_name):
 pattern=re.compile(r'\b('+'|'.join(map(re.escape,functions))+r')\(("(?:\\.|[^"\\])*")')
 pool=re.search(r'\b'+re.escape(literals_name)+r'=\{([^\n]+)\}',code)
 literals=re.findall(r'"(?:\\.|[^"\\])*"',pool[1]) if pool else []
 literals=[compress(json.loads(v)) if '~' not in json.loads(v) and not json.loads(v).startswith('!!') else json.loads(v) for v in literals]
 # Expression literals are decoded at runtime too. Reject unescaped LZ
 # markers here, rather than publishing a cartridge that fails on startup.
 for value in literals:
  if value.startswith('!!'):continue
  for piece in value.split('~')[1:]:
   if not re.match(r'^[0-9a-f]{5}',piece):
    raise ValueError('Literal contains an unescaped LZ marker: '+repr(value[:80]))
 values=[json.loads(m[2]) for m in pattern.finditer(code)]+literals
 frequency=collections.Counter(values)
 values=list(dict.fromkeys(v for v in values if v.isascii() and not v.startswith('!!') and len(v)>=16))
 # Train on original programs rather than numeric LZ offsets; the runtime's
 # final plain-text decoder accepts both forms without changing execution.
 def expand(value):
  parts=value.split('~');out=parts[0]
  for piece in parts[1:]:
   if not re.match(r'^[0-9a-f]{5}',piece):return value
   start=len(out)-int(piece[:3],16)
   if start<0 or start>=len(out):return value
   for j in range(int(piece[3:5],16)):out+=out[start+j]
   out+=piece[5:]
  return out
 decoded={v:expand(v) for v in values}
 base=''.join(sorted(set(''.join(values)+''.join(decoded.values()))));indices={v:i for i,v in enumerate(base)}
 escape=ESCAPE
 symbol=encode_symbol
 def dictionary(samples,limit):
  streams=[[indices[c] for c in v] for v in samples];pairs=[]
  for _ in range(limit):
   counts=collections.Counter(pair for s in streams for pair in zip(s,s[1:]))
   if not counts:break
   pair,count=counts.most_common(1)[0]
   if count<4:break
   new=len(base)+len(pairs);pairs.append(pair)
   for j,s in enumerate(streams):
    out=[];i=0
    while i<len(s):
     if i+1<len(s) and (s[i],s[i+1])==pair:out.append(new);i+=2
     else:out.append(s[i]);i+=1
    streams[j]=out
  vocabulary=list(base)
  for a,b in pairs:vocabulary.append(vocabulary[a]+vocabulary[b])
  prefixes={c:[] for c in base}
  for i,s in enumerate(vocabulary):prefixes[s[0]].append((s,i))
  enc={}
  for original in values:
   choices=[]
   for v in dict.fromkeys((decoded[original],original)):
    costs=[0]*(len(v)+1);choice=[None]*len(v)
    for at in range(len(v)-1,-1,-1):
     options=[(len(symbol(i))+costs[at+len(s)],-len(s),i) for s,i in prefixes[v[at]] if v.startswith(s,at)]
     cost,negative_length,index=min(options);costs[at]=cost;choice[at]=(index,-negative_length)
    encoded=[];at=0
    while at<len(v):
     index,length=choice[at];encoded.append(symbol(index));at+=length
    choices.append('$'+''.join(encoded))
   enc[original]=min(choices,key=len)
  needed=set()
  def retain(index):
   if index<len(base) or index in needed:return
   needed.add(index)
   for child in pairs[index-len(base)]:retain(child)
  for value,data in enc.items():
   if len(data)<len(value):
    for index in decode_symbols(data[1:]):retain(index)
  score=sum(frequency[v]*min(len(enc.get(v,v)),len(v)) for v in values)
  return score+sum(len(symbol(a))+len(symbol(b)) for index in needed for a,b in [pairs[index-len(base)]]),pairs,enc
 raw=list(decoded.values())
 variants=[raw,raw+values,raw*2+values]
 cache_key=hashlib.sha256(code.encode('utf-8')+Path(__file__).read_bytes()).hexdigest()
 cache=Path(__file__).resolve().parents[2]/'tmp'/('script-dictionary-'+cache_key+'.json')
 try:
  pairs,enc=json.loads(cache.read_text(encoding='utf-8'))
 except (FileNotFoundError,json.JSONDecodeError):
  _,pairs,enc=min((dictionary(sample,2600) for sample in variants),key=lambda item:item[0])
  cache.write_text(json.dumps([pairs,enc],ensure_ascii=False),encoding='utf-8')
 # Keep only vocabulary reachable from streams actually selected for packing.
 selected={v:list(decode_symbols(data[1:])) for v,data in enc.items() if len(data)<len(v)}
 needed=set()
 def retain(index):
  if index<len(base) or index in needed:return
  needed.add(index)
  for child in pairs[index-len(base)]:retain(child)
 for stream in selected.values():
  for index in stream:retain(index)
 # Inline leaf entries whose definition costs more than their stream savings.
 # Parent pairs stay binary, and every expanded stream is checked below.
 while True:
  parents={child for index in needed for child in pairs[index-len(base)]}
  uses=collections.Counter()
  for value,stream in selected.items():
   for index in stream:uses[index]+=frequency[value]
  candidates=[]
  for index in needed-parents:
   a,b=pairs[index-len(base)]
   cost=len(symbol(a))+len(symbol(b))
   saving=cost-uses[index]*(cost-len(symbol(index)))
   if saving>0:candidates.append((saving,index))
  if not candidates:break
  _,index=max(candidates)
  children=pairs[index-len(base)]
  needed.remove(index)
  selected={value:[child for item in stream for child in (children if item==index else (item,))] for value,stream in selected.items()}
 mapping={i:i for i in range(len(base))};compact=[]
 for index in sorted(needed):
  a,b=pairs[index-len(base)]
  mapping[index]=len(base)+len(compact)
  compact.append((mapping[a],mapping[b]))
 pairs=compact
 enc={v:'$'+''.join(symbol(mapping[index]) for index in stream) for v,stream in selected.items()}
 def encode(v):return enc.get(v,v) if len(enc.get(v,v))<len(v) else v
 code=pattern.sub(lambda m:m[1]+'('+json.dumps(encode(json.loads(m[2])),ensure_ascii=False),code)
 pool=re.search(r'\b'+re.escape(literals_name)+r'=\{([^\n]+)\}',code)
 if pool:
  content=','.join(json.dumps(encode(v),ensure_ascii=False) for v in literals)
  code=code[:pool.start(1)]+content+code[pool.end(1):]
 defs=''.join(symbol(a)+symbol(b) for a,b in pairs)
 vocab=list(base)
 for a,b in pairs:vocab.append(vocab[a]+vocab[b])
 for original,encoded in enc.items():
  out=[];at=1
  while at<len(encoded):
   index=ALPHABET.index(encoded[at]);at+=1
   if index>=escape:index=escape+(index-escape)*len(ALPHABET)+ALPHABET.index(encoded[at]);at+=1
   out.append(vocab[index])
  assert expand(''.join(out))==decoded[original], 'Extended script dictionary round trip failed'

 helper='''
_sb=BASE
_sd=DEFS
function _si(data,i)
 local n=LOOKUP[ord(data,i)] i+=1
 if n>=ESCAPE then n=OFFSET+(n-ESCAPE)*WIDTH+LOOKUP[ord(data,i)] i+=1 end
 return n,i
end
function DECODER(_)
 if sub(_,1,2)=="!!" then return _ end
 if sub(_,1,1)!="$" then return _ut(_) end
 if not _p then
  _p=split(_sb,"",false)
  local i=1
  while i<=#_sd do
   local a,b a,i=_si(_sd,i) b,i=_si(_sd,i)
   add(_p,_p[a].._p[b])
  end
 end
 local _o="" local i=2
 while i<=#_ do
  local n n,i=_si(_,i) _o..=_p[n]
 end
 return _ut(_o)
end
'''.replace('WIDTH',str(len(ALPHABET))).replace('ESCAPE',str(escape+1)).replace('OFFSET',str(escape)).replace('BASE',json.dumps(base)).replace('DEFS',json.dumps(defs,ensure_ascii=False)).replace('DECODER',decoder).replace('ALPHABET',alphabet_name).replace('LOOKUP',lookup_name)
 code=code.replace('function '+decoder+'(', 'function _ut(',1)
 print('BPE script dictionary:',len(base),'base symbols,',len(pairs),'pairs')
 return code.replace('function _ut(',helper+'\nfunction _ut(',1)
