"""Specialize read-only configuration values from their editable constructors."""
import re
def pack(code):
 values={}
 for table in ('level','lab','third'):
  m=re.search(r'\b'+table+r'=\{([^{}]+)\}',code)
  if not m:continue
  for field,value in re.findall(r'(\w+)=(-?(?:\d+(?:\.\d*)?|\.\d+))(?=\s*[,}])',m[0]):
   name=table+'.'+field
   if not re.search(r'\b'+re.escape(name)+r'\s*[-+*/%]?=(?!=)',code):values[name]=value
 parts=re.split(r'("(?:\\.|[^"\\])*")',code)
 for i in range(0,len(parts),2):
  for name,value in values.items():parts[i]=re.sub(r'\b'+re.escape(name)+r'\b',value+" ",parts[i])
 return ''.join(parts)
