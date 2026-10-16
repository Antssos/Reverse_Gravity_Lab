"""Lossless dictionary coding of the existing RLE/LZ pixel streams."""
from pathlib import Path
import json,re,collections
ROOT=Path(__file__).resolve().parents[2]
ALPHABET=''.join(json.loads((ROOT/'src/data/pico8_charset.json').read_text(encoding='utf-8')))
BASE='0123456789abcdef~'
PAIRS=[]
VOCAB=[]
PREFIXES={}
PIXEL_SOURCES=set()
PACKED_SOURCES=set()


def pack(data):
    costs=[0]*(len(data)+1);choices=[None]*len(data)
    for at in range(len(data)-1,-1,-1):
        cost,negative_length,index=min((1+costs[at+len(v)],-len(v),i) for v,i in PREFIXES[data[at]] if data.startswith(v,at))
        costs[at]=cost;choices[at]=(index,-negative_length)
    out=[];restored=[];at=0
    while at<len(data):
        index,length=choices[at];out.append(ALPHABET[index]);restored.append(VOCAB[index]);at+=length
    assert ''.join(restored)==data
    return '!!'+''.join(out)


def helpers(source):
    global PAIRS,VOCAB,PREFIXES,PIXEL_SOURCES
    PACKED_SOURCES.clear()
    PIXEL_SOURCES=set(re.findall(r'\bdecode_frame\("([0-9a-f~]+)"',source))
    for match in re.finditer(r'\b(?:title_frames|tutorial_frames|achievement_arts)=([^\n]+)',source):
        PIXEL_SOURCES.update(re.findall(r'"([0-9a-f~]+)"',match[1]))
    values=[v for v in re.findall(r'"([0-9a-f~]+)"',source) if len(v)>=32]
    ids={c:i for i,c in enumerate(BASE)}
    streams=[[ids[c] for c in v] for v in values];PAIRS=[]
    for _ in range(len(ALPHABET)-len(BASE)):
        counts=collections.Counter(pair for s in streams for pair in zip(s,s[1:]))
        if not counts:break
        pair,count=counts.most_common(1)[0]
        if count<3:break
        value=len(BASE)+len(PAIRS);PAIRS.append(pair)
        for j,s in enumerate(streams):
            out=[];i=0
            while i<len(s):
                if i+1<len(s) and tuple(s[i:i+2])==pair:out.append(value);i+=2
                else:out.append(s[i]);i+=1
            streams[j]=out
    VOCAB=list(BASE)
    for a,b in PAIRS:VOCAB.append(VOCAB[a]+VOCAB[b])
    PREFIXES={c:[] for c in BASE}
    for i,v in enumerate(VOCAB):PREFIXES[v[0]].append((v,i))
    defs=''.join(ALPHABET[a]+ALPHABET[b] for a,b in PAIRS)
    return 'pixel_alphabet='+json.dumps(ALPHABET,ensure_ascii=False)+'\npixel_pairs='+json.dumps(defs,ensure_ascii=False)+'\n'+'''
pixel_lookup={} for i=1,#pixel_alphabet do pixel_lookup[ord(pixel_alphabet,i)]=i end
function unpack_pixels(data)
 if not pixel_dictionary then
  pixel_dictionary={}
  local base="0123456789abcdef~"
  for i=1,#base do add(pixel_dictionary,sub(base,i,i)) end
  for i=1,#pixel_pairs,2 do
   add(pixel_dictionary,pixel_dictionary[pixel_lookup[ord(pixel_pairs,i)]]..pixel_dictionary[pixel_lookup[ord(pixel_pairs,i+1)]])
  end
 end
 local out=""
 for i=3,#data do
  if bridge_loader and i%128==3 and stat(1)>0.35 then yield() end
  out..=pixel_dictionary[pixel_lookup[ord(data,i)]]
 end
 return out
end
'''


def compact(code,decoder):
    def replace(m):
        try:value=json.loads(m[0])
        except ValueError:return m[0]
        if value not in PIXEL_SOURCES:return m[0]
        encoded=pack(value);PACKED_SOURCES.add(encoded)
        return json.dumps(encoded,ensure_ascii=False)
    return re.sub(r'"(?:\\.|[^"\\])*"',replace,code)
