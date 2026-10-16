"""Share forwarding wrappers without changing their packed programs or resources."""
import json,re,collections
from pack_level3_resources import compress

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
    rows.sort(key=lambda row:row.split('\t')[1:])
    original=rows[:]
    runner=collections.Counter(row.split('\t')[1] for row in rows).most_common(1)[0][0]
    rows=[row.replace('\t'+runner+'\t','\t',1) if row.split('\t')[1]==runner else row for row in rows]
    assert [row.replace('\t','\t'+runner+'\t',1) if row.count('\t')==1 else row for row in rows]==original
    # Registration order is independent: forwarding runners resolve on use.
    orders=[rows,sorted(rows,key=lambda row:row.split('\t')[-1][::-1]),
            sorted(rows,key=lambda row:(len(row.split('\t')[-1]),row.split('\t')[-1]))]
    orders += [sorted(rows), sorted(rows,key=lambda row:row.split('\t')[-1])]
    orders += [sorted(rows,key=lambda row:(row.split('\t')[-1][-n:],row)) for n in (2,4,8,16)]
    orders += [sorted(rows,key=lambda row:(len(row)//n,row)) for n in (16,64,256)]
    orders += [list(reversed(order)) for order in orders[:]]
    candidates=[]
    for order in orders:
        chunks=[];chunk=[];size=0
        for row in order:
            if size+len(row)+1>30000 and chunk:
                chunks.append('\n'.join(chunk));chunk=[];size=0
            chunk.append(row);size+=len(row)+1
        if chunk:chunks.append('\n'.join(chunk))
        assert all('\r' not in value for value in chunks)
        candidates.append([compress(value,'\r',7) for value in chunks])
    chunks=min(candidates,key=lambda values:sum(len(value) for value in values))
    prefix='for data in all({'+','.join(json.dumps(s,ensure_ascii=False) for s in chunks)+'}) do\n'
    prefix+='for row in all(split(_ut(data,"\\r"),"\\n",false)) do\nlocal p=split(row,"\\t",false)\n'
    prefix+='if #p==2 then p[3]=p[2] p[2]='+json.dumps(runner)+' end\n'
    prefix+='_ENV[p[1]]=function(...) return _ENV[p[2]](p[3],...) end\nend\nend\n'
    # The plain decoder must exist before the forwarding table is expanded.
    start=body.index('function _ut(')
    match=re.search(r'\nfunction ',body[start+1:])
    end=start+1+match.start() if match else len(body)
    decoder=body[start:end]
    return decoder+'\n'+prefix+body[:start]+body[end:],len(rows)
