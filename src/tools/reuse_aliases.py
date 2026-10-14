"""Inline stable global object aliases without adding property lookups."""
import re
def pack(code):
 blocks=re.split(r'(?=\nfunction \w+\()',code)
 for i,block in enumerate(blocks):
  for m in list(re.finditer(r'\blocal (\w+)=(player|eva|recycler|drone)(?=\s|$)',block)):
   name,globalname=m.groups()
   if re.search(r'\bfor '+name+r'\b|\blocal '+name+r'\s*=(?!'+globalname+r'\b)',block):continue
   block=block.replace(m[0],'',1)
   parts=re.split(r'("(?:\\.|[^"\\])*")',block)
   block=''.join(p if j%2 else re.sub(r'\b'+name+r'\b',globalname,p) for j,p in enumerate(parts))
  for m in list(re.finditer(r'\blocal (\w+)=(-?(?:\d+(?:\.\d*)?|\.\d+))(?:\s*/\s*(4))?(?=\s+(?:local|if|for|while|return)|\s*\n)',block)):
   name,value,div=m.groups()
   rest=block.replace(m[0],"",1)
   if re.search(r'\b'+name+r'\s*[-+*/%]?=(?!=)|\bfor '+name+r'\b|\blocal '+name+r'\b',rest):continue
   if div:value=str(float(value)/4)
   parts=re.split(r'("(?:\\.|[^"\\])*")',rest)
   block=''.join(p if j%2 else re.sub(r'\b'+name+r'\b',value+' ',p) for j,p in enumerate(parts))
  blocks[i]=block
 return ''.join(blocks)
