"""Share forwarding wrappers without changing their packed programs or resources."""
import json,re,collections
from pack_level3_resources import compress

WRAPPER=re.compile(r'function (\w+)\(([^)]*)\)\s*return (\w+)\(("(?:\\.|[^"\\])*")([^\n]*)\)\s*end')

def optimal_chunk(encoded):
    """Choose LZ boundaries by total cost, preserving the exact program rows."""
    pieces=encoded.split('"');data=pieces[0]
    for piece in pieces[1:]:
        start=len(data)-int(piece[:3],16)
        for n in range(int(piece[3:5],16)):data+=data[start+n]
        data+=piece[5:]
    seen={};matches=[]
    for i in range(len(data)):
        best=offset=0;key=data[i:i+3]
        for at in reversed(seen.get(key,[])[-1024:]):
            if i-at>4095:break
            n=0
            while n<min(255,len(data)-i) and data[at+n]==data[i+n]:n+=1
            if n>best:best,offset=n,i-at
        matches.append((best,offset));seen.setdefault(key,[]).append(i)
    costs=[0]*(len(data)+1);steps=[1]*len(data)
    for i in range(len(data)-1,-1,-1):
        costs[i]=1+costs[i+1]
        for n in range(6,matches[i][0]+1):
            if 6+costs[i+n]<=costs[i]:costs[i]=6+costs[i+n];steps[i]=n
    out=[];i=0
    while i<len(data):
        n=steps[i]
        out.append('"'+f'{matches[i][1]:03x}{n:02x}' if n>1 else data[i]);i+=n
    result=''.join(out)
    pieces=result.split('"');restored=pieces[0]
    for piece in pieces[1:]:
        start=len(restored)-int(piece[:3],16)
        for n in range(int(piece[3:5],16)):restored+=restored[start+n]
        restored+=piece[5:]
    assert restored==data
    return min((encoded,result),key=len)

def pack(code,excluded=(),codec='lz'):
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
    runner=collections.Counter(row.split('\t')[1] for row in rows).most_common(1)[0][0]
    rows=[row.replace('\t'+runner+'\t','\t',1) if row.split('\t')[1]==runner else row for row in rows]
    rows.sort(key=lambda row:row.split('\t')[-1])
    # Registration order is independent: forwarding runners resolve on use.
    orders=[rows,sorted(rows,key=lambda row:row.split('\t')[-1][::-1]),
            sorted(rows,key=lambda row:(len(row.split('\t')[-1]),row.split('\t')[-1]))]
    orders += [sorted(rows), sorted(rows,key=lambda row:row.split('\t')[-1])]
    orders += [sorted(rows,key=lambda row:(row.split('\t')[-1][-n:],row)) for n in (2,4,8,16)]
    orders += [sorted(rows,key=lambda row:(len(row)//n,row)) for n in (16,64,256)]
    orders += [sorted(rows,key=lambda row:(row.split('\t')[-1][:n],row)) for n in (2,4,8,16)]
    orders += [list(reversed(order)) for order in orders[:]]
    candidates=[]
    limits=(30000,) if codec=='plain' else (24000,28000,30000,32000)
    for order,limit in ((order,limit) for order in orders for limit in limits):
        chunks=[];chunk=[];size=0
        for row in order:
            if size+len(row)+1>limit and chunk:
                chunks.append('\n'.join(chunk));chunk=[];size=0
            chunk.append(row);size+=len(row)+1
        if chunk:chunks.append('\n'.join(chunk))
        assert all('"' not in value for value in chunks)
        # Different UI programs alter the best LZ threshold; choose losslessly.
        if codec=='plain':
            candidates.append(chunks)
        else:
            for minimum in (6, 7, 8):
                candidates.append([compress(value,'"',minimum) for value in chunks])
    finalists=sorted(set(map(tuple,candidates)),key=lambda values:sum(map(len,values)))[:10]
    if codec=='plain':
        from cart_capacity import compressed_text_size
        # Measure the joined table: registration order affects outer PXA matches.
        chunks=min(set(map(tuple,candidates)),key=lambda values:(compressed_text_size(','.join(json.dumps(s,ensure_ascii=False) for s in values)),values))
    else:
        chunks=min(([optimal_chunk(value) for value in values] for values in finalists),
                   key=lambda values:sum(map(len,values)))
    prefix='for d in all({'+','.join(json.dumps(s,ensure_ascii=False) for s in chunks)+'}) do\n'
    prefix+='for r in all(split(_ut(d,'+json.dumps('"')+'),"\\n",false)) do\nlocal p=split(r,"\\t",false)\n'
    prefix+='if #p==2 then p[3]=p[2] p[2]='+json.dumps(runner)+' end\n'
    prefix+='_ENV[p[1]]=function(...) return _ENV[p[2]](p[3],...) end\nend\nend\n'
    # The plain decoder must exist before the forwarding table is expanded.
    start=body.index('function _ut(')
    match=re.search(r'\nfunction ',body[start+1:])
    end=start+1+match.start() if match else len(body)
    decoder=body[start:end]
    # Lua sub() already clamps its end index and accepts negative starts.
    # Apply after program compilation so this native helper stays native.
    m=re.search(r'local (\w+)=#(\w+)-tonum\("0x"\.\.sub\((\w+),1,3\)\)\+1',decoder)
    assert m, 'Plain LZ decoder start expression changed'
    decoder=decoder.replace(m[0],'').replace('sub('+m[2]+','+m[1]+')',
              'sub('+m[2]+',-tonum("0x"..sub('+m[3]+',1,3)))')
    decoder=re.sub(r'min\((\w+),#\w+\)',r'\1',decoder)

    return decoder+'\n'+prefix+body[:start]+body[end:],len(rows)
