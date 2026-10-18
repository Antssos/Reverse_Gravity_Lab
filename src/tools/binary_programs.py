"""Binary storage for the existing cold-program compiler, with exact round trips."""
import collections
import json
import re
import zlib
import hashlib

from pack_cold import Body as BaseBody,ColdCompiler
from pack_calculations import PURE,LITERALS,LEX,Parser
from pack_pixels import ALPHABET


class BinaryParser(Parser):
    """The shared front end, with Lua's distinct concat/unary precedence."""
    precedence={'or':1,'and':2,'==':3,'!=':3,'<':3,'>':3,'<=':3,'>=':3,
                '..':4,'+':5,'-':5,'*':6,'/':6,'%':6,'^':8}

    def expr(self,level=1):
        token=self.peek()
        if token=='-':self.take();left=('op','-',('number','0'),self.expr(7))
        elif token in ('not','#'):left=('call',self.take(),[self.expr(7)])
        elif token=='{':
            self.take();items=[]
            if self.peek()!='}':
                while True:
                    value=self.expr()
                    if value[0]=='call' and value[1] not in ('record','empty','array','split'):raise ValueError('Array call may return multiple values')
                    items.append(value)
                    if self.peek()!=',':break
                    self.take()
                    if self.peek()=='}':break
            self.need('}');left=('call','array',items) if items else ('call','empty',[])
        elif token=='(':
            self.take();left=self.expr();self.need(')')
        elif token in ('true','false','nil'):left=('literal',self.take())
        elif token.startswith(('"',"'")):left=('string',self.take())
        elif re.fullmatch(r'(?:0x[\da-fA-F.]+|\d+(?:\.\d*)?|\.\d+)',token):left=('number',self.take())
        else:
            left=self.path()
            if self.peek()=='(':
                if left[0]!='name' or left[1] not in PURE:raise ValueError('Call has side effects')
                self.take();args=[]
                if self.peek()!=')':
                    while True:
                        args.append(self.expr())
                        if self.peek()!=',':break
                        self.take()
                self.need(')');left=('call',left[1],args)
        while self.peek() in self.precedence and self.precedence[self.peek()]>=level:
            op=self.take();right=self.expr(self.precedence[op]+(0 if op in ('^','..') else 1))
            left=('op',op,left,right)
        return left


class Body(BaseBody):
    def __init__(self,text,params):
        super().__init__(text,params)
        self.p=BinaryParser(self.tokens,0)

    def each_loop(self):
        # Match all() when the current element is removed by the loop body.
        p=self.p;p.need('for');name=p.take();p.need('in');p.need('all');p.need('(')
        values=p.expr();p.need(')');p.need('do')
        ident='_each_'+str(len(self.locals));index=ident+'_index';last=ident+'_last'
        self.locals.extend([name,ident,index,last]);c=ColdCompiler(self.locals)
        self.emit('s',c.reference(('name',ident)),';'.join(c.emit(values)))
        self.emit('s',c.reference(('name',index)),'0|1')
        start=len(self.rows)
        condition=('op','<=',('name',index),('call','#',[('name',ident)]))
        jump=self.emit('i',';'.join(c.emit(condition)),0)
        value=('index',ident,('name',index))
        self.emit('s',c.reference(('name',name)),';'.join(c.emit(value)))
        self.emit('s',c.reference(('name',last)),';'.join(c.emit(value)))
        self.breaks.append([]);self.block();p.need('end')
        same=('op','==',value,('name',last))
        self.emit('i',';'.join(c.emit(same)),len(self.rows)+2)
        self.emit('s',c.reference(('name',index)),';'.join(c.emit(('op','+',('name',index),('number','1')))))
        self.emit('j',start);self.rows[jump][2]=len(self.rows)
        for j in self.breaks.pop():self.rows[j][1]=len(self.rows)


def scoped_function(text):
    """Give each lexical local its own compiler register, including shadows."""
    from pico_defs import to_p8str,from_p8str
    from pico_process import Source
    from pico_tokenize import tokenize
    from pico_parse import parse,Node,NodeType,VarKind
    source=Source('function.p8',to_p8str(text))
    tokens,errors=tokenize(source)
    if errors:raise ValueError('Local-scope tokenization failed')
    root,errors=parse(source,tokens)
    if errors:raise ValueError('Local-scope parsing failed')
    aliases={};replacements={}
    def walk(node):
        if isinstance(node,Node) and node.type==NodeType.var and node.var.kind==VarKind.local and not node.var.builtin and node.var.name!='_ENV':
            if node.var not in aliases:aliases[node.var]='_q'+str(len(aliases))
            replacements[(node.idx,node.endidx)]=aliases[node.var]
        for child in node.children:walk(child)
    walk(root)
    result=source.text
    for (a,b),value in sorted(replacements.items(),reverse=True):result=result[:a]+value+result[b:]
    return from_p8str(result)


def varint(n):
    if n<0:raise ValueError('negative integer')
    if n>=16384:raise ValueError('Binary scalar exceeds two-byte format')
    out=[]
    while n>=128:out.append(n%128+128);n//=128
    return bytes(out+[n])


def lz(data):
    seen=collections.defaultdict(list);out=bytearray();at=0
    while at<len(data):
        flag_at=len(out);out.append(0);flag=0
        for bit in range(8):
            if at>=len(data):break
            best=dist=0
            for previous in reversed(seen[data[at:at+3]][-128:]):
                if at-previous>4095:break
                n=0
                while n<min(258,len(data)-at) and data[previous+n]==data[at+n]:n+=1
                if n>best:best=n;dist=at-previous
            step=best if best>=4 else 1
            if step>1:
                flag|=1<<bit;out.extend((dist%256,dist//256,step-3))
            else:out.append(data[at])
            for pos in range(at,at+step):seen[data[pos:pos+3]].append(pos)
            at+=step
        out[flag_at]=flag
    restored=bytearray();p=0
    while p<len(out):
        flag=out[p];p+=1
        for bit in range(8):
            if p>=len(out):break
            if flag&(1<<bit):
                distance=out[p]+out[p+1]*256;n=out[p+2]+3;p+=3
                for _ in range(n):restored.append(restored[-distance])
            else:restored.append(out[p]);p+=1
    assert restored==data,'Binary compression round trip'
    return bytes(out)


def quote_bytes(data):
    # The existing printable PICO-8 alphabet avoids control-byte source escapes.
    width=len(ALPHABET)-1
    return json.dumps(''.join(ALPHABET[b] if b<width else ALPHABET[width]+ALPHABET[b-width] for b in data),ensure_ascii=False)


def inflate_check(data):
    """Construction check using the same bit/Huffman rules as the Lua loader."""
    pos=0;byte=bits_left=0
    def bits(n):
        nonlocal pos,byte,bits_left
        value=0
        for i in range(n):
            if not bits_left:byte=data[pos];pos+=1;bits_left=8
            value+=(byte&1)<<i;byte//=2;bits_left-=1
        return value
    def tree(lengths):
        counts=collections.Counter(lengths);symbols=sorted(range(len(lengths)),key=lambda i:(lengths[i],i))
        return counts,[i for i in symbols if lengths[i]]
    def symbol(t):
        counts,symbols=t;code=first=index=0
        for length in range(1,16):
            code+=bits(1);count=counts[length]
            assert code<32768
            if code-first<count:return symbols[index+code-first]
            index+=count;first=(first+count)*2;code*=2
        raise ValueError('Invalid construction Huffman code')
    lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258]
    le=[0]*8+[1]*4+[2]*4+[3]*4+[4]*4+[5]*4+[0]
    db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577]
    de=[0]*4+sum(([i,i] for i in range(1,14)),[])
    out=bytearray();final=0
    while not final:
        final=bits(1);mode=bits(2)
        if mode==0:
            bits_left=0;count=bits(16);bits(8);bits(8)
            for _ in range(count):out.append(bits(8))
            continue
        if mode==1:lit=[8]*144+[9]*112+[7]*24+[8]*8;dist=[5]*32
        else:
            assert mode==2
            nl=bits(5)+257;nd=bits(5)+1;nc=bits(4)+4
            order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15];lengths=[0]*19
            for i in range(nc):lengths[order[i]]=bits(3)
            t=tree(lengths);lengths=[]
            while len(lengths)<nl+nd:
                value=symbol(t);count=1
                if value==16:count=bits(2)+3;value=lengths[-1]
                elif value==17:count=bits(3)+3;value=0
                elif value==18:count=bits(7)+11;value=0
                lengths.extend([value]*count)
            lit=lengths[:nl];dist=lengths[nl:]
        lit=tree(lit);dist=tree(dist)
        while True:
            value=symbol(lit)
            if value==256:break
            if value<256:out.append(value)
            else:
                count=lb[value-257]+bits(le[value-257]);index=symbol(dist)
                distance=db[index]+bits(de[index]);assert 0<distance<=len(out)
                for _ in range(count):out.append(out[-distance])
    return bytes(out)


RUNTIME='''
_bw=split(WORDS,"\\t",false)
_ba=ALPHABET
_bl={} for i=1,#_ba do _bl[ord(_ba,i)]=i-1 end
_bi=1
function _bbyte()
 local n
 if _bi<=ROMCOUNT then
  local at=_bi-1
  if at%256==0 then reload(0x5500,ROMSTART+at,min(256,ROMCOUNT-at)) end
  n=peek(0x5500+at%256)
 else
  n=_bl[ord(_bs,_bt)] _bt+=1
  if n==WIDTH then n+=_bl[ord(_bs,_bt)] _bt+=1 end
 end
 _bi+=1 return n
end
function _binflate()
 local out="" _bt=1 _bi=1
 while _bi<=PACKEDSIZE do
  local flags=_bbyte()
  for bit=0,7 do
   if _bi>PACKEDSIZE then break end
   if band(flags,shl(1,bit))!=0 then
    local d=_bbyte()+_bbyte()*256 local n=_bbyte()+3
    local piece=sub(out,#out-d+1)
    while n>0 do out..=sub(piece,1,min(n,#piece)) n-=#piece end
   else out..=chr(_bbyte()) end
  end
 end
 _bd=out
end
function _bu()
 local value=ord(_bd,_bp) _bp+=1
 if value>=128 then value=value%128+ord(_bd,_bp)*128 _bp+=1 end
 return value
end
function _br()
 local n=_bu()
 return n%2==0 and n/2 or _bw[flr(n/2)]
end
_bo={
 ["array"]=function(...) return {...} end,["empty"]=function() return {} end,
 ["[]"]=function(a,b) return a[b] end,["+"]=function(a,b) return a+b end,
 ["-"]=function(a,b) return a-b end,["*"]=function(a,b) return a*b end,
 ["/"]=function(a,b) return a/b end,["%"]=function(a,b) return a%b end,
 ["^"]=function(a,b) return a^b end,[".."]=function(a,b) return a..b end,
 ["=="]=function(a,b) return a==b end,["!="]=function(a,b) return a!=b end,
 ["<"]=function(a,b) return a<b end,[">"]=function(a,b) return a>b end,
 ["<="]=function(a,b) return a<=b end,[">="]=function(a,b) return a>=b end,
 ["not"]=function(a) return not a end,["#"]=function(a) return #a end}
function _bexpr()
 local out={} local count=_bu()
 for i=1,count do
  local op=_bu() local a,b
  if op==0 then local n=_bu() a=n>0 and tonum(_bw[n]) or nil
  elseif op==1 then a=_br()
  elseif op==2 then a=_br() b=_bw[_bu()]
  elseif op==3 then a=_br() b=_br()
  elseif op==4 then a=_bw[_bu()] b=_bu()
  elseif op==5 then a=_bu() b=_bu()
  else op=0 a=_bw[_bu()] end
  add(out,{op,a,b})
 end
 return out
end
function _btarget()
 local op=_bu() local a=_br() local b
 if op==2 then b=_bw[_bu()]
 elseif op==3 then b=_br()
 elseif op==4 then b=tonum(_bw[_bu()]) end
 return {op,a,b}
end
_bc={}
function _bload(id)
 if _bc[id] then return _bc[id] end
 if not _bd then _binflate() end
 _bp=_bstarts[id] local out={}
 for i=1,_bu() do
  local op=_bu() local row={op}
  if op==0 then row[2]=_bu()+1
  elseif op==1 then row[2]=_bexpr() row[3]=_bu()+1
  elseif op==2 then row[2]=_bexpr() row[3]=_bexpr() row[4]=_bexpr()
  elseif op==3 then row[2]=_btarget()
  elseif op==4 then row[2]=_btarget() row[3]=_bexpr()
  else row[2]=_bexpr() end
  add(out,row)
 end
 _bc[id]=out return out
end
function _bowner(a,vars)
 local owner=vars[a] or _ENV[a]
 if not owner then owner=_ENV for key in all(split(a,".",false)) do owner=owner[key] end end
 return owner
end
function _be(code,vars)
 local st,n,i={},0,1
 while i<=#code do
  local s=code[i] local op,a,b=s[1],s[2],s[3]
  if op==0 then n+=1 st[n]=a
  elseif op==1 then n+=1 st[n]=(type(a)=="string" and _ENV or vars)[a]
  elseif op==2 or op==3 then
   local owner=_bowner(a,vars)
   n+=1 st[n]=owner[op==2 and b or vars[b] or _ENV[b]]
  elseif op==4 then
   local first=n-b+1 local value=(_bo[a] or _ENV[a])(unpack(st,first,n)) n=first st[n]=value
  elseif (not st[n])==(a==1) then i+=b
  else st[n]=nil n-=1 end
  i+=1
 end
 return st[n]
end
function _bx(id,...)
 local code=_bload(id) local vars={...} vars[0]=_ENV
 local i,n,stack=1,0,{}
 while i<=#code do
  local p=code[i] local op=p[1]
  if op==0 then i=p[2]
  elseif op==1 then if _be(p[2],vars) then i+=1 else i=p[3] end
  elseif op==2 then
   local owner=_be(p[2],vars) local key=_be(p[3],vars)
   owner[key]=_be(p[4],vars) i+=1
  elseif op==5 then n+=1 stack[n]=_be(p[2],vars) i+=1
  elseif op==3 or op==4 then
   local target=p[2] local value=stack[n]
   if op==4 then value=_be(p[3],vars) else stack[n]=nil n-=1 end
   if target[1]==1 then vars[target[2]]=value
   else
    local owner=_bowner(target[2],vars)
    local key=target[3]
    if target[1]==3 then key=vars[key] or _ENV[key] end
    owner[key]=value
   end
   i+=1
  elseif op==6 then return _be(p[2],vars)
  else _be(p[2],vars) i+=1 end
 end
end
_bstarts=split(STARTS)
for i,name in ipairs(split(NAMES)) do
 local id=i _ENV[name]=function(...) return _bx(id,...) end
end
'''

INFLATE='''
function _bits(n)
 local value=0
 for i=0,n-1 do
  if _bn==0 then _bb=_bbyte() _bn=8 end
  value+=band(_bb,1)*2^i _bb=flr(_bb/2) _bn-=1
 end
 return value
end
function _bht(lengths)
 local counts,offsets,symbols={},{},{}
 for length in all(lengths) do counts[length]=(counts[length] or 0)+1 end
 local sum=1
 for length=1,15 do offsets[length]=sum sum+=counts[length] or 0 end
 for i=1,#lengths do
  local length=lengths[i]
  if length>0 then symbols[offsets[length]]=i-1 offsets[length]+=1 end
 end
 return {counts,symbols}
end
function _bhs(tree)
 local code,first,index=0,0,1
 for length=1,15 do
  code+=_bits(1) local count=tree[1][length] or 0
  if code-first<count then return tree[2][index+code-first] end
  index+=count first=(first+count)*2 code*=2
 end
 assert(false,"invalid compressed code")
end
function _binflate()
 _bt=1 _bi=1 _bn=0 local out="" local final=0
 local lb=split("3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258")
 local le=split("0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0")
 local db=split("1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577")
 local de=split("0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13")
 while final==0 do
  final=_bits(1) local mode=_bits(2)
  if mode==0 then
   _bn=0 local count=_bits(16) _bits(8) _bits(8)
   for i=1,count do out..=chr(_bits(8)) end
  else
   local lit,dist={},{}
   if mode==1 then
    for i=0,287 do add(lit,i<144 and 8 or i<256 and 9 or i<280 and 7 or 8) end
    for i=1,32 do add(dist,5) end
   else
    assert(mode==2)
    local nl=_bits(5)+257 local nd=_bits(5)+1 local nc=_bits(4)+4
    local order=split("16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15")
    local lengths={} for i=1,19 do lengths[i]=0 end
    for i=1,nc do lengths[order[i]+1]=_bits(3) end
    local tree=_bht(lengths) lengths={}
    while #lengths<nl+nd do
     local value=_bhs(tree) local count=1
     if value==16 then count=_bits(2)+3 value=lengths[#lengths]
     elseif value==17 then count=_bits(3)+3 value=0
     elseif value==18 then count=_bits(7)+11 value=0 end
     for i=1,count do add(lengths,value) end
    end
    for i=1,nl do add(lit,lengths[i]) end
    for i=nl+1,nl+nd do add(dist,lengths[i]) end
   end
   lit=_bht(lit) dist=_bht(dist)
   while true do
    local value=_bhs(lit)
    if value==256 then break end
    if value<256 then out..=chr(value)
    else
     local index=value-256 local count=lb[index]+_bits(le[index])
     index=_bhs(dist)+1 local distance=db[index]+_bits(de[index])
     local piece=sub(out,#out-distance+1)
     while count>0 do out..=sub(piece,1,min(count,#piece)) count-=#piece end
    end
   end
  end
 end
 _bd=out _bp=1 _bw={}
 local count=_bu()
 for i=1,count do local size=_bu() _bw[i]=sub(_bd,_bp,_bp+size-1) _bp+=size end
 _boffset=_bp-1
end
'''


def compile(code,protected=(),audio=b''):
    from ordered_png import function
    from cart_capacity import load_codec
    load_codec()
    from pico_defs import to_p8str,from_p8str
    from pico_tokenize import parse_string_literal
    LITERALS.clear()
    names=set(re.findall(r'^function (\w+)\(',code,re.M))
    PURE.update(names|set('printh band bor bxor bnot shl shr extcmd cocreate coresume costatus assert yield add del deli sfx music reload srand stat time poke memcpy memset palt pal camera clip cls rect rectfill line pset spr sspr print map circ circfill fillp type tostr tonum split sub peek ord chr abs min max mid flr ceil sqrt sin cos rnd sgn _brestore_audio'.split()))
    selected=[];failures={}
    for name in sorted(names):
        old=function(code,name)
        m=re.match(r'function \w+\(([^)]*)\)\s*',old)
        if name in protected or '...' in m[1]:continue
        # Array constructors and record keys have already been lowered.
        try:
            scoped=scoped_function(old)
            sm=re.match(r'function \w+\(([^)]*)\)\s*',scoped)
            params=[p.strip() for p in sm[1].split(',') if p.strip()]
            text=scoped[sm.end():].rsplit('end',1)[0]
            text=re.sub(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
                        lambda token:json.dumps(from_p8str(parse_string_literal(to_p8str(token[0]))),ensure_ascii=False),text)
            body=Body(text,params);body.block()
            if body.p.peek():raise ValueError('Unparsed body')
            if len(LEX.findall(old))<8:continue
            selected.append((name,old,body.rows))
        except (ValueError,IndexError,TypeError,json.JSONDecodeError) as exc:failures[name]=str(exc)
    words=[];lookup={}
    def word(text):
        if text not in lookup:lookup[text]=len(words)+1;words.append(text)
        return lookup[text]
    def ref(text):
        return varint(int(text)*2 if text.isdigit() else word(text)*2+1)
    targets=collections.Counter();expressions=collections.Counter();instructions=collections.Counter()
    for _,_,rows in selected:
        for op,*args in rows:
            if op=='j':continue
            if op in ('s','p'):targets[args[0]]+=1
            exprs=args[1:] if op=='s' else [] if op=='p' else args[:1] if op=='i' else args
            for text in exprs:
                expressions[text]+=1
                for row in text.split(';') if text else []:instructions[row]+=1
    target_values=[v for v,_ in targets.most_common()]
    expression_values=[v for v,_ in expressions.most_common()]
    instruction_values=[v for v,_ in instructions.most_common()]
    target_ids={v:i+1 for i,v in enumerate(target_values)}
    expression_ids={v:i+1 for i,v in enumerate(expression_values)}
    instruction_ids={v:i+1 for i,v in enumerate(instruction_values)}
    def target_definition(text):
        parts=text.split('|');op=int(parts[0]);out=varint(op)+ref(parts[1])
        if op==2 or op==4:out+=varint(word(parts[2]))
        elif op==3:out+=ref(parts[2])
        return out
    def instruction_definition(row):
        p=row.split('|');op=int(p[0]);out=varint(op)
        if op==0:out+=varint(word(p[1]) if len(p)>1 else 0)
        elif op==1:out+=ref(p[1])
        elif op==2:out+=ref(p[1])+varint(word(p[2]))
        elif op==3:out+=ref(p[1])+ref(p[2])
        elif op==4:out+=varint(word(p[1]))+varint(int(p[2]))
        elif op==5:out+=varint(int(p[1]))+varint(int(p[2]))
        elif op==6:out+=varint(word(LITERALS[int(p[1])-1]))
        else:raise ValueError('Unknown expression opcode')
        return out
    macros=bytearray(varint(len(instruction_values)))
    for value in instruction_values:macros+=instruction_definition(value)
    macros+=varint(len(target_values))
    for value in target_values:macros+=target_definition(value)
    def target(text):return varint(target_ids[text])
    def expression(text):
        sequence=text.split(';') if text else []
        return varint(len(sequence))+b''.join(varint(instruction_ids[row]) for row in sequence)
    blob=bytearray();starts=[]
    opcodes={'j':0,'i':1,'w':2,'p':3,'s':4,'v':5,'r':6,'c':7}
    for name,old,rows in selected:
        starts.append(len(blob)+1);blob+=varint(len(rows))
        for op,*args in rows:
            blob+=varint(opcodes[op])
            if op=='j':blob+=varint(int(args[0]))
            elif op=='i':blob+=expression(args[0])+varint(int(args[1]))
            elif op=='w':
                for expr in args:blob+=expression(expr)
            elif op=='p':blob+=target(args[0])
            elif op=='s':blob+=target(args[0])+expression(args[1])
            else:blob+=expression(args[0])
        code=code.replace(old,'',1)
    if len(blob)>32700:raise ValueError('Binary programs exceed one PICO-8 string: '+str(len(blob)))
    if any('\t' in w for w in words):raise ValueError('Tab in binary literal pool')
    from cart_capacity import load_codec
    load_codec()
    from pico_defs import to_p8str
    pool=bytearray(varint(len(words)))
    for value in words:
        raw=to_p8str(value).encode('latin1');pool+=varint(len(raw))+raw
    uncompressed=audio+bytes(pool+macros+blob)
    if len(uncompressed)>32700:raise ValueError('Compressed program pool too large: '+str(len(uncompressed)))
    compressor=zlib.compressobj(9,zlib.DEFLATED,-15)
    packed=compressor.compress(uncompressed)+compressor.flush()
    assert zlib.decompress(packed,-15)==uncompressed
    assert inflate_check(packed)==uncompressed,'Lua-format inflater construction round trip'
    # Reconstruct every instruction, expression, target and jump from bytes.
    cursor=len(audio)
    def u():
        nonlocal cursor
        n=uncompressed[cursor];cursor+=1
        if n>=128:n=n%128+uncompressed[cursor]*128;cursor+=1
        return n
    decoded_words=[]
    for _ in range(u()):
        size=u();decoded_words.append(uncompressed[cursor:cursor+size].decode('latin1'));cursor+=size
    assert decoded_words==[to_p8str(w) for w in words]
    def w():return decoded_words[u()-1]
    def r():
        n=u();return n//2 if n%2==0 else decoded_words[n//2-1]
    def instr():
        op=u()
        if op==0:
            n=u();return (op,decoded_words[n-1] if n else None)
        if op==1:return (op,r())
        if op==2:return (op,r(),w())
        if op==3:return (op,r(),r())
        if op==4:return (op,w(),u())
        if op==5:return (op,u(),u())
        return (op,w())
    def canonical(row):
        p=row.split('|');op=int(p[0])
        def cr(s):return int(s) if s.isdigit() else to_p8str(s)
        if op==0:return (op,to_p8str(p[1]) if len(p)>1 else None)
        if op==1:return (op,cr(p[1]))
        if op==2:return (op,cr(p[1]),to_p8str(p[2]))
        if op==3:return (op,cr(p[1]),cr(p[2]))
        if op==4:return (op,to_p8str(p[1]),int(p[2]))
        if op==5:return (op,int(p[1]),int(p[2]))
        return (op,to_p8str(LITERALS[int(p[1])-1]))
    definitions=[instr() for _ in range(u())]
    assert definitions==[canonical(v) for v in instruction_values]
    decoded_targets=[]
    for _ in range(u()):
        op=u();owner=r();key=w() if op in (2,4) else r() if op==3 else None
        decoded_targets.append((op,owner,key))
    def target_canonical(text):
        p=text.split('|');op=int(p[0]);owner=int(p[1]) if p[1].isdigit() else to_p8str(p[1])
        key=None if op==1 else int(p[2]) if op==3 and p[2].isdigit() else to_p8str(p[2])
        return op,owner,key
    assert decoded_targets==[target_canonical(v) for v in target_values]
    offset=cursor
    def expr_read():return [definitions[u()-1] for _ in range(u())]
    def expr_expected(text):return [canonical(v) for v in text.split(';')] if text else []
    for i,(_,_,rows) in enumerate(selected):
        assert cursor==offset+starts[i]-1 and u()==len(rows)
        for op,*args in rows:
            assert u()==opcodes[op]
            if op=='j':assert u()==int(args[0])
            elif op=='i':assert expr_read()==expr_expected(args[0]) and u()==int(args[1])
            elif op=='w':
                for text in args:assert expr_read()==expr_expected(text)
            elif op=='p':assert decoded_targets[u()-1]==target_canonical(args[0])
            elif op=='s':assert decoded_targets[u()-1]==target_canonical(args[0]) and expr_read()==expr_expected(args[1])
            else:assert expr_read()==expr_expected(args[0])
    assert cursor==len(uncompressed)
    runtime=RUNTIME.replace('_bw=split(WORDS,"\\t",false)\n','').replace('_bi=1\n','')
    used_ops={row.split('|')[1] for row in instruction_values if row.startswith('4|')}
    op_start=runtime.index('_bo={');op_end=runtime.index('function _bexpr()',op_start)
    table=runtime[op_start:op_end]
    table=re.sub(r'\["([^"\n]+)"\]=(function\([^\n]*? end),?',lambda m:m[0] if m[1] in used_ops else '',table)
    runtime=runtime[:op_start]+table+runtime[op_end:]
    start=runtime.index('function _binflate()');end=runtime.index('function _bu()',start)
    runtime=runtime[:start]+INFLATE+'\n'+runtime[end:]
    old=runtime[runtime.index('function _bexpr()'):runtime.index('_bc={}\n')]
    new=old.replace('function _bexpr()\n local out={} local count=_bu()\n for i=1,count do\n','function _binst()\n')
    new=new.replace('  add(out,{op,a,b})\n end\n return out\nend',' return {op,a,b}\nend')
    new=new.replace('function _btarget()','function _btinst()')
    new+='''
function _bexpr()
 local out={}
 for i=1,_bu() do add(out,_bdefs[_bu()]) end
 return out
end
function _btarget() return _btargets[_bu()] end
'''
    runtime=runtime.replace(old,new)
    runtime=runtime.replace(' _boffset=_bp-1',''' _bdefs={} local count=_bu()
 for i=1,count do _bdefs[i]=_binst() end
 _btargets={} count=_bu()
 for i=1,count do _btargets[i]=_btinst() end
 _boffset=_bp-1''')
    if audio:
        runtime=runtime.replace('_bd=out _bp=1 _bw={}',f'_bd=out _bp={len(audio)+1} _bw={{}} _baudio=sub(out,1,{len(audio)})')
        runtime=runtime.replace(' _boffset=_bp-1',' _boffset=_bp-1 _brestore_audio()')
        runtime+='\nfunction _brestore_audio() for i=1,'+str(len(audio))+',128 do poke(0x3100+i-1,ord(_baudio,i,128)) end end\n'
    runtime=runtime.replace('_bp=_bstarts[id]','_bp=_bstarts[id]+_boffset')
    runtime=runtime.replace('ALPHABET',json.dumps(ALPHABET,ensure_ascii=False))
    runtime=runtime.replace('WIDTH',str(len(ALPHABET)-1)).replace('PACKEDSIZE',str(len(packed)))
    runtime=runtime.replace('STARTS',json.dumps(','.join(map(str,starts)))).replace('NAMES',json.dumps(','.join(n for n,_,_ in selected)))
    report={'functions':len(selected),'binary_bytes':len(blob),'packed_bytes':len(packed),'words':len(words),
            'compiled_functions':[n for n,_,_ in selected],'native_fallbacks':failures,
            'deflate_exact_round_trip':True,'compressed_pool_bytes':len(uncompressed),'word_pool_bytes':len(pool),
            'shared_expressions':len(expression_values),'shared_instructions':len(instruction_values),'shared_targets':len(target_values)}
    report['base_audio_bytes']=len(audio)
    report.update(binary_ast_exact_round_trip=True,lua_format_inflate_exact_round_trip=True,
                  uncompressed_sha256=hashlib.sha256(uncompressed).hexdigest(),
                  original_function_sha256={n:hashlib.sha256(old.encode()).hexdigest() for n,old,_ in selected})
    report['_packed']=packed
    report['_words']=words
    return runtime+'\n'+code,packed,report
