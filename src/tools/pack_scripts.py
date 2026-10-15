"""Lossless byte-pair dictionary coding for shared calculation streams."""
import re,json,collections
from pack_pixels import ALPHABET
from pack_level3_resources import compress

def pack(code,functions,decoder,alphabet_name,literals_name,lookup_name):
 pattern=re.compile(r'\b('+'|'.join(map(re.escape,functions))+r')\(("(?:\\.|[^"\\])*")')
 pool=re.search(r'\b'+re.escape(literals_name)+r'=\{([^\n]+)\}',code)
 literals=re.findall(r'"(?:\\.|[^"\\])*"',pool[1]) if pool else []
 literals=[compress(json.loads(v)) if '~' not in json.loads(v) and not json.loads(v).startswith('!!') else json.loads(v) for v in literals]
 values=[json.loads(m[2]) for m in pattern.finditer(code)]+literals
 values=[v for v in values if v.isascii() and not v.startswith('!!') and len(v)>=16]
 base=''.join(sorted(set(''.join(values))));indices={v:i for i,v in enumerate(base)}
 streams=[[indices[c] for c in v] for v in values];pairs=[]
 for _ in range(len(ALPHABET)-len(base)):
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
 for v in values:
  costs=[0]*(len(v)+1);choice=[None]*len(v)
  for at in range(len(v)-1,-1,-1):
   options=[(1+costs[at+len(s)],-len(s),i) for s,i in prefixes[v[at]] if v.startswith(s,at)]
   cost,negative_length,index=min(options);costs[at]=cost;choice[at]=(index,-negative_length)
  encoded=[];at=0
  while at<len(v):
   index,length=choice[at];encoded.append(ALPHABET[index]);at+=length
  enc[v]='$'+''.join(encoded)
 def encode(v):return enc.get(v,v) if len(enc.get(v,v))<len(v) else v
 code=pattern.sub(lambda m:m[1]+'('+json.dumps(encode(json.loads(m[2])),ensure_ascii=False),code)
 pool=re.search(r'\b'+re.escape(literals_name)+r'=\{([^\n]+)\}',code)
 if pool:
  content=','.join(json.dumps(encode(v),ensure_ascii=False) for v in literals)
  code=code[:pool.start(1)]+content+code[pool.end(1):]
 defs=''.join(ALPHABET[a]+ALPHABET[b] for a,b in pairs)
 helper='''
_sb=BASE
_sd=DEFS
function DECODER(data)
 if sub(data,1,2)=="!!" then return data end
 if sub(data,1,1)!="$" then return _ut(data) end
 if not _sp then
  _sp={}
  for i=1,#_sb do _sp[i]=sub(_sb,i,i) end
  for i=1,#_sd,2 do add(_sp,_sp[LOOKUP[ord(_sd,i)]].._sp[LOOKUP[ord(_sd,i+1)]]) end
 end
 local out=""
 for i=2,#data do out..=_sp[LOOKUP[ord(data,i)]] end
 return _ut(out)
end
'''.replace('BASE',json.dumps(base)).replace('DEFS',json.dumps(defs,ensure_ascii=False)).replace('DECODER',decoder).replace('ALPHABET',alphabet_name).replace('LOOKUP',lookup_name)
 code=code.replace('function '+decoder+'(', 'function _ut(',1)
 print('BPE script dictionary:',len(base),'base symbols,',len(pairs),'pairs')
 return code.replace('function _ut(',helper+'\nfunction _ut(',1)
