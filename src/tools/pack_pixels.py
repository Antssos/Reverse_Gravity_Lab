"""Lossless two-symbol pixel-data coding with the native printable charset."""
from pathlib import Path
import json,re,collections
ROOT=Path(__file__).resolve().parents[2]
ALPHABET=''.join(json.loads((ROOT/'src/data/pico8_charset.json').read_text(encoding='utf-8')))
LIMIT=len(ALPHABET)-1
PAIRS=[]
def pack(data):
 odd=len(data)%2
 padded=data+'0'*odd
 codes=[PAIRS.index(padded[i:i+2]) for i in range(0,len(padded),2)]
 encoded='!'+ALPHABET[odd]+''.join(ALPHABET[b] if b<LIMIT else ALPHABET[LIMIT]+ALPHABET[b-LIMIT] for b in codes)
 recovered=''.join(PAIRS[b] for b in codes)
 assert (recovered[:-1] if odd else recovered)==data
 return encoded

def helpers(source):
 global PAIRS
 symbols='0123456789abcdef~'
 counts=collections.Counter()
 for data in re.findall(r'"([0-9a-f~]+)"',source):
  data+='0'*(len(data)%2)
  counts.update(data[i:i+2] for i in range(0,len(data),2))
 PAIRS=sorted((a+b for a in symbols for b in symbols),key=lambda p:(-counts[p],p))
 return 'pixel_alphabet="'+ALPHABET+'"\npixel_pairs="'+''.join(PAIRS)+'"\n'+'''
function unpack_pixels(data)
 if not pixel_lookup then
  pixel_lookup={} for i=1,#pixel_alphabet do pixel_lookup[ord(pixel_alphabet,i)]=i-1 end
 end
 local out="" local i=3
 while i<=#data do
  local b=pixel_lookup[ord(data,i)] i+=1
  if b==#pixel_alphabet-1 then b+=pixel_lookup[ord(data,i)] i+=1 end
  out..=sub(pixel_pairs,b*2+1,b*2+2)
 end
 return sub(out,1,#out-pixel_lookup[ord(data,2)])
end
'''
def compact(code,decoder):
 for name in ('title_frames','tutorial_frames'):
  match=re.search(r'\b'+name+r'=([^\n]+)',code)
  if match:
   line=re.sub(r'"([0-9a-f~]+)"',lambda m:'"'+pack(m[1])+'"',match[0])
   code=code[:match.start()]+line+code[match.end():]
 return re.sub(r'\b'+decoder+r'\("([0-9a-f~]+)"',lambda m:decoder+'("'+pack(m[1])+'"',code)
