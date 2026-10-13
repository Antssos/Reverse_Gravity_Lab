"""Share exact primitive calls; decoded plans are cached between frames."""
import re
import json
from pack_tables import arguments
OPS=('rectfill','rect','line','pset','circfill','circ','ovalfill','oval',
     'spr','sspr','palt','pal','fillp','camera','cls','print','ui_text','fill_box','draw_asset')
START=re.compile(r'\b('+'|'.join(OPS)+r')\(')
ATOM=r'[A-Za-z_]\w*(?:\.\w+|\[\w+\])*'
NUMBER=r'(?:\d+(?:\.\d*)?|\.\d+)'
AFFINE=re.compile(r'^[+-]?(?:'+ATOM+'|'+NUMBER+r')(?:[+-](?:'+ATOM+'|'+NUMBER+r'))*$')

def call_at(code,m):
    depth=1;quote=None
    for i in range(m.end(),len(code)):
        c=code[i]
        if quote:
            if c==quote and code[i-1]!='\\':quote=None
        elif c in "\"'":quote=c
        elif c=='(':depth+=1
        elif c==')':
            depth-=1
            if not depth:return i+1,arguments(code[m.end():i])
    raise ValueError('Unterminated draw call')

def pack(code):
    code='\n'.join(line for line in code.splitlines() if not line.lstrip().startswith('--'))
    out=[];position=0;count=0
    while (m:=START.search(code,position)):
        if re.search(r'function\s+$',code[max(0,m.start()-16):m.start()]):
            end,_=call_at(code,m)
            out.append(code[position:end]);position=end;continue
        end,args=call_at(code,m);calls=[(m[1],args)]
        while True:
            nxt=end
            while nxt<len(code) and code[nxt].isspace():nxt+=1
            following=START.match(code,nxt)
            if not following:break
            end,args=call_at(code,following);calls.append((following[1],args))
        variables=[]
        def var(expr,negative=False):
            if expr not in variables:variables.append(expr)
            return str((variables.index(expr)+1)*(-1 if negative else 1))
        def encode(expr):
            if expr in ('true','false'):return '!t' if expr=='true' else '!f'
            if re.fullmatch(r'"(?:\\.|[^"\\])*"',expr):
                try:
                    literal=json.loads(expr)
                    if not any(c in literal for c in ',;|'):return '~'+literal
                except json.JSONDecodeError:pass
            compact=re.sub(r'\s+','',expr)
            if re.search(r'\w\s+\w',expr) or not AFFINE.fullmatch(compact):return '0:'+var(expr)
            constant=0;indices=[]
            for term in re.findall(r'[+-]?[^+-]+',compact):
                neg=term.startswith('-');atom=term.lstrip('+-')
                if re.fullmatch(NUMBER,atom):constant+=float(atom)*(-1 if neg else 1)
                else:indices.append(var(atom,neg))
            return ':'.join([f'{constant:g}']+indices)
        rows=[str(OPS.index(op)+1)+'|'+','.join(encode(a) for a in args) for op,args in calls]
        replacement='draw_plan('+json.dumps(';'.join(rows))+(','+','.join(variables) if variables else '')+')'
        original=code[m.start():end]
        words=lambda s:len(re.findall(r'\w+|[+*/%=-]',s))
        if words(original)<=3+sum(words(v) for v in variables):replacement=original
        else:count+=1
        out.extend((code[position:m.start()],replacement));position=end
    out.append(code[position:])
    helper='''
draw_ops={'''+','.join(OPS)+'''}
draw_cache={}
function draw_plan(data,...)
 local vars={...} local plan=draw_cache[data]
 if not plan then
  plan={}
  for row in all(split(data,";",false)) do
   local p=split(row,"|",false) local args={}
   if p[2]!="" then
    for arg in all(split(p[2],",",false)) do
     local value
     if arg=="!t" then value={true}
     elseif arg=="!f" then value={false}
     elseif sub(arg,1,1)=="~" then value={sub(arg,2)}
     else value=split(arg,":") end
     add(args,value)
    end
   end
   add(plan,{draw_ops[tonum(p[1])],args})
  end
  draw_cache[data]=plan
 end
 for step in all(plan) do
  local args=step[3] or {} step[3]=args
  for index,value in ipairs(step[2]) do
   local v=value[1]
   if v==0 and #value==2 and value[2]>0 then v=vars[value[2]]
   else
    for i=2,#value do local n=value[i] v+=vars[abs(n)]*(n<0 and -1 or 1) end
   end
   args[index]=v
  end
  step[1](unpack(args,1,#step[2]))
 end
end
'''
    return ''.join(out)+helper,count
