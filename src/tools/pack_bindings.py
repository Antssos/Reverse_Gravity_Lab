"""Share forwarding wrappers without changing their packed programs or resources."""
import json,re

WRAPPER=re.compile(r'function (\w+)\(([^)]*)\)\s*return (\w+)\(("(?:\\.|[^"\\])*")([^\n]*)\)\s*end')

def pack(code,excluded=()):
    rows=[]
    protected={'_init','_update','_draw','start_round'}|set(excluded)
    def replace(m):
        params=m[2].replace(' ','')
        args=m[5].strip().removeprefix(',').replace(' ','')
        if m[1] in protected or params!=args or '...' in params:return m[0]
        payload=json.loads(m[4])
        if '\t' in payload or '\n' in payload:return m[0]
        rows.append(m[1]+'\t'+m[3]+'\t'+payload)
        return ''
    body=WRAPPER.sub(replace,code)
    if not rows:return code,0
    chunks=[];chunk=[];size=0
    for row in rows:
        if size+len(row)+1>12000 and chunk:
            chunks.append('\n'.join(chunk));chunk=[];size=0
        chunk.append(row);size+=len(row)+1
    if chunk:chunks.append('\n'.join(chunk))
    # Each iteration owns a fresh local descriptor. Runners are resolved when
    # called, so helpers can be registered before native function definitions.
    prefix='for data in all({'+','.join(json.dumps(s,ensure_ascii=False) for s in chunks)+'}) do\n'
    prefix+='for row in all(split(data,"\\n",false)) do\nlocal p=split(row,"\\t",false)\n'
    prefix+='_ENV[p[1]]=function(...) return _ENV[p[2]](p[3],...) end\nend\nend\n'
    assert sum(len(chunk.split('\n')) for chunk in chunks)==len(rows)
    return prefix+body,len(rows)
