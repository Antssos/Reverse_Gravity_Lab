"""Inspect compiled command references without executing the game."""
import re,json
from minify_names import RESERVED
from pack_pixels import ALPHABET


def audit(code):
    strings=[]
    for m in re.finditer(r'"(?:\\.|[^"\\])*"',code):
        try:strings.append(json.loads(m[0]))
        except ValueError:pass
    base=json.loads(re.search(r'_sb=("(?:\\.|[^"\\])*")',code)[1])
    defs=json.loads(re.search(r'_sd=("(?:\\.|[^"\\])*")',code)[1])
    from pack_scripts import decode_symbols as symbols
    vocab=list(base)
    definitions=list(symbols(defs))
    for at in range(0,len(definitions),2):vocab.append(vocab[definitions[at]]+vocab[definitions[at+1]])
    names=set(re.findall(r'function (\w+)\(',code))|RESERVED|set('array empty [] + - * / % ^ .. == != < > <= >= not #'.split())
    aliases=re.findall(r'\b(\w+)=(\w+)(?=\s|$)',code)
    while True:
        more={name for name,value in aliases if value in names}-names
        if not more:break
        names.update(more)
    programs=0;calls=set()
    for raw in strings:
        if raw.startswith('!!'):continue
        data=''.join(vocab[index] for index in symbols(raw[1:])) if raw.startswith('$') else raw
        if not re.match(r'(?:[sicrvjw]:|[0-6]\|)',data):continue
        parts=data.split('~');decoded=parts[0]
        for part in parts[1:]:
            distance=int(part[:3],16);length=int(part[3:5],16)
            start=len(decoded)-distance
            for i in range(length):decoded+=decoded[start+i]
            decoded+=part[5:]
        programs+=1
        expressions=[]
        for row in decoded.split('`'):
            if row.startswith('p:'):continue
            if row.startswith('s:'):row=row.split(':',2)[2]
            expressions.append(row)
        calls.update(re.findall(r'(?:^|[;:])4\|([^|;:]+)\|\d+','`'.join(expressions)))
    missing=sorted(calls-names)
    if missing:raise ValueError('Unresolved packed call targets: '+', '.join(missing))
    return {'programs_inspected':programs,'distinct_call_targets':len(calls),'unresolved_calls':missing}
