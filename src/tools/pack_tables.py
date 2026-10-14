"""Replace literal record syntax with one shared constructor in shipped Lua."""
import re
def arguments(text):
    parts = []
    start = depth = 0
    quote = None
    for i, c in enumerate(text):
        if quote:
            if c == quote and (i == 0 or text[i-1] != '\\'):
                quote = None
        elif c in '\"\'':
            quote = c
        elif c in '([{':
            depth += 1
        elif c in ')]}':
            depth -= 1
        elif c == ',' and depth == 0:
            parts.append(text[start:i].strip())
            start = i + 1
    if text.strip():
        parts.append(text[start:].strip())
    return parts



def pack(code):
    # Only known globals are batched. Local scalar assignments keep Lua scope.
    globals=set('choice bridge_age state stage frame gravity charge deposited batteries bombs flashes radio jump_before flip_before f_before p_before flip_cooldown dialog eva cam_x cam_y has_device reverse_before interact_before lab_time death_line facing_left dialog_queue drone brief_page tutorial sparks next_port dialog_age dialog_line milestones accident_age crack_x roof_blast_width debris smoke fade tutorial_page delivery_unlocked tutorial_cached'.split())
    literal=r'(?:"(?:\\.|[^"\\])*"|-?(?:\d+(?:\.\d*)?|\.\d+)(?![\w.])|true\b|false\b|nil\b|\{\})'
    assignment=re.compile(r'(?<![\w.])(?P<name>[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)?)\s*=\s*(?P<value>'+literal+r')(?=\s|$)')
    out=[];position=0
    while (m:=assignment.search(code,position)):
        name=m['name'];owner,key=name.rsplit('.',1) if '.' in name else ('_ENV',name)
        if owner=='_ENV' and key not in globals or code[max(0,m.start()-6):m.start()].strip().endswith('local'):
            out.append(code[position:m.end()]);position=m.end();continue
        rows=[(key,m['value'])];end=m.end()
        while True:
            nxt=end
            while nxt<len(code) and code[nxt].isspace():nxt+=1
            n=assignment.match(code,nxt)
            if not n:break
            nm=n['name'];own,k=nm.rsplit('.',1) if '.' in nm else ('_ENV',nm)
            if own!=owner or (own=='_ENV' and k not in globals):break
            rows.append((k,n['value']));end=n.end()
        replacement=code[m.start():end]
        if len(rows)>=2:
            values=[]
            for k,v in rows:
                if v.startswith('"'):value='s'+v[1:-1]
                else:value={'true':'t','false':'f','nil':'n','{}':'e'}.get(v,v)
                values.append(k+':'+value)
            if not any('|' in v or ':' in v for k,v in rows):
                replacement='assign('+owner+',"'+'|'.join(values)+'")'
            else:replacement='assign('+owner+',"'+','.join(k for k,v in rows)+'",'+','.join(v for k,v in rows)+')'
        out.extend((code[position:m.start()],replacement));position=end
    out.append(code[position:]);code=''.join(out)
    def walk(text):
        out=[]; i=0
        while i<len(text):
            c=text[i]
            if c in "\"'":
                j=i+1
                while j<len(text):
                    if text[j]==c and text[j-1]!='\\':break
                    j+=1
                out.append(text[i:j+1]);i=j+1
            elif c=='{':
                depth=1;j=i+1;quote=None
                while depth:
                    t=text[j]
                    if quote:
                        if t==quote and text[j-1]!='\\':quote=None
                    elif t in "\"'":quote=t
                    elif t=='{':depth+=1
                    elif t=='}':depth-=1
                    j+=1
                inner=walk(text[i+1:j-1]);parts=arguments(inner)
                fields=[re.fullmatch(r'(\w+)\s*=\s*(.+)',p,re.S) for p in parts]
                if len(parts)>=2 and all(fields):
                    keys=','.join(m[1] for m in fields)
                    values=[m[2] for m in fields]
                    if all(re.fullmatch(r'-?(?:\d+(?:\.\d*)?|\.\d+)|true|false',v) for v in values):
                        out.append('record("'+'|'.join(m[1]+':'+{'true':'t','false':'f'}.get(m[2],m[2]) for m in fields)+'")')
                    else:
                        dynamic=[];encoded=[]
                        for field,value in zip(fields,values):
                            literal=re.fullmatch(r'-?(?:\d+(?:\.\d*)?|\.\d+)|true|false|nil',value)
                            if literal:v={'true':'t','false':'f','nil':'n'}.get(value,value)
                            elif re.fullmatch(r'"[A-Za-z0-9_ ]*"',value):v='s'+value[1:-1]
                            else:
                                dynamic.append(value);v='$'+str(len(dynamic))
                            encoded.append(field[1]+':'+v)
                        out.append('record("!'+'|'.join(encoded)+'"'+(','+','.join(dynamic) if dynamic else '')+')')
                elif len(parts)>=3 and all(re.fullmatch(r'-?(?:\d+(?:\.\d*)?|\.\d+)',p) for p in parts):
                    out.append('split("'+','.join(parts)+'")')
                else:out.append('{'+inner+'}')
                i=j
            else:out.append(c);i+=1
        return ''.join(out)
    code=walk(code)
    helpers='''
function record(keys,...)
 return assign({},keys,...)
end
function assign(out,keys,...)
 local values={...}
 if #values==0 or sub(keys,1,1)=="!" then
  if sub(keys,1,1)=="!" then keys=sub(keys,2) end
  for row in all(split(keys,"|",false)) do
   local pair=split(row,":",false) local v=pair[2] local tag=sub(v,1,1)
   if tag=="$" then v=values[tonum(sub(v,2))]
   elseif tag=="s" then v=sub(v,2)
   elseif v=="t" then v=true
   elseif v=="f" then v=false
   elseif v=="e" then v={}
   else v=tonum(v) end
   out[pair[1]]=v
  end
  return out
 end
 for i,key in ipairs(split(keys,",",false)) do out[key]=values[i] end
 return out
end
'''
    return helpers+code
