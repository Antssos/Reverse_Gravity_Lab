"""Use PICO-8 single-line conditional syntax only for flat statements."""
import re
def pack(code):
 out=[]
 for line in code.splitlines():
  masked=re.sub(r'"(?:\\.|[^"\\])*"','""',line)
  m=re.fullmatch(r'\s*if (.+) then (.+) end\s*',masked)
  if m and not re.search(r'\b(if|for|while|function|else|elseif|end|then)\b',m[1]+m[2]):
   # Match spans in the masked form through token positions, not string lengths.
   parts=re.split(r'("(?:\\.|[^"\\])*")',line)
   cut=next((i for i,p in enumerate(parts) if i%2==0 and ' then ' in p),None)
   if cut is not None:
    parts[0]=re.sub(r'^\s*if ', 'if (',parts[0],count=1)
    parts[cut]=parts[cut].replace(' then ',') ',1)
    parts[-1]=re.sub(r' end\s*$','',parts[-1])
    line=''.join(parts)
  out.append(line)
 code='\n'.join(out)
 pattern=re.compile(r'^if ([^\n]+) then\n((?:(?!.*\b(?:if|elseif|else|for|while|function|end)\b)[^\n]+\n)+)end$',re.M)
 return pattern.sub(lambda m:'if ('+m[1]+') '+m[2].strip().replace('\n',' '),code)
