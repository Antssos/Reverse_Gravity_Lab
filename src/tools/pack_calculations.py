"""Cache shared arithmetic/update programs while retaining Lua evaluation order."""
import re,json

LEX=re.compile(r'--[^\n]*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|0x[\da-fA-F.]+|\d+(?:\.\d*)?|\.\d+|[A-Za-z_]\w*|!=|<=|>=|==|\+=|-=|\*=|/=|%=|\^=|[^\s]')
GLOBALS=set('state stage frame gravity charge deposited cam_x cam_y flip_cooldown lab_time dialog_age dialog_line milestones accident_age crack_x roof_blast_width fade delivery_wait deposit_notice tutorial_page brief_age brief_page'.split())
PURE={'min','max','mid','abs','flr','ceil','sin','cos','sqrt','sgn','rnd'}
PRECEDENCE={'or':1,'and':2,'==':3,'!=':3,'<':3,'>':3,'<=':3,'>=':3,'+':4,'-':4,'*':5,'/':5,'%':5,'^':6}
OPCODES=set()

class Parser:
    def __init__(self,tokens,index):self.tokens=tokens;self.i=index
    def peek(self):return self.tokens[self.i][0] if self.i<len(self.tokens) else ''
    def take(self):v=self.peek();self.i+=1;return v
    def need(self,value):
        if self.take()!=value:raise ValueError('Unexpected token')
    def path(self):
        name=self.take()
        if not re.fullmatch(r'[A-Za-z_]\w*',name) or name in ('local','if','then','end','return','else','elseif','for','while','do','function'):raise ValueError('Not a name')
        while self.peek()=='.':self.take();name+='.'+self.take()
        if self.peek()=='[':
            self.take();key=self.path();self.need(']')
            return ('index',name,key)
        return ('name',name)
    def expr(self,level=1):
        token=self.peek()
        if token=='-':
            self.take();left=('op','-',('number','0'),self.expr(6))
        elif token in ('not','#'):
            self.take();left=('call',token,[self.expr(6)])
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
        while self.peek() in PRECEDENCE and PRECEDENCE[self.peek()]>=level:
            op=self.take();right=self.expr(PRECEDENCE[op]+(0 if op=='^' else 1));left=('op',op,left,right)
        return left

class Compiler:
    def __init__(self):self.vars=[]
    def register(self,expr):
        if expr not in self.vars:self.vars.append(expr)
        return str(self.vars.index(expr)+1)
    def reference(self,node):
        if node[0]=='index':return 'd'+self.register(node[1])+'.'+self.register(node[2][1])
        name=node[1]
        if '.' in name:
            owner,key=name.rsplit('.',1);return 'r'+self.register(owner)+'.'+key
        if name in GLOBALS:return 'r'+self.register('_ENV')+'.'+name
        return 'v'+self.register(name)
    def emit(self,node):
        kind=node[0]
        if kind in ('name','index'):return [self.reference(node)]
        if kind=='number':return ['n'+node[1]]
        if kind=='literal':return [{'true':'bt','false':'bf','nil':'bn'}[node[1]]]
        if kind=='string':
            value=json.loads(node[1]) if node[1].startswith('"') else node[1][1:-1]
            if any(c in value for c in ',|;'):raise ValueError('String delimiter')
            return ['s'+value]
        if kind=='call':
            OPCODES.add(node[1])
            return sum((self.emit(n) for n in node[2]),[])+['f'+node[1]+':'+str(len(node[2]))]
        op,left,right=node[1:]
        a=self.emit(left);b=self.emit(right)
        if op in ('and','or'):return a+['j'+op[0]+str(len(b))]+b
        OPCODES.add(op)
        return a+b+['f'+op+':2']

def pack(code):
    OPCODES.clear()
    tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')]
    out=[];position=0;i=0;groups=0
    while i<len(tokens):
        start=i;actions=[];end=None;compiler=Compiler()
        try:
            parser=Parser(tokens,i)
            while True:
                lhs=parser.path()
                if lhs[0]=='name' and '.' not in lhs[1] and lhs[1] not in GLOBALS:raise ValueError('Local target')
                if parser.i>0 and tokens[start-1][0]=='local':raise ValueError('Local declaration')
                op=parser.take()
                if op not in ('=','+=','-=','*=','/=','%=','^='):raise ValueError('Not assignment')
                rhs=parser.expr()
                if op!='=':rhs=('op',op[0],lhs,rhs)
                target=compiler.reference(lhs);expression=compiler.emit(rhs)
                if target.startswith('v'):raise ValueError('Local target')
                actions.append(target+'|'+','.join(expression));end=tokens[parser.i-1][2]
                nxt=parser.i
                if nxt>=len(tokens) or code[end:tokens[nxt][1]].strip():break
                look=Parser(tokens,nxt)
                try:
                    look.path()
                    if look.peek() not in ('=','+=','-=','*=','/=','%=','^='):break
                except (ValueError,IndexError):break
                # A local assignment ends this program and remains in its own scope.
                name=tokens[nxt][0]
                if name not in GLOBALS and look.i==nxt+1:break
            original=code[tokens[start][1]:end]
            payload=';'.join(actions)
            replacement='calculate('+json.dumps(payload)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            original_cost=sum(1 for t,_,_ in tokens[start:parser.i] if t not in ('.',',',')',']'))
            cost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if original_cost<=cost or not any(t[0] in PRECEDENCE or t[0].endswith('=') and t[0]!='=' for t in tokens[start:parser.i]):raise ValueError('No saving')
            out.extend((code[position:tokens[start][1]],replacement));position=end;i=parser.i;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):i=start+1
    out.append(code[position:]);code=''.join(out)
    # Share long predicates too. Short-circuit branches remain lazy in the plan.
    tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')]
    out=[];position=0
    for i,(token,start,end) in enumerate(tokens):
        if token not in ('if','elseif','while','return') or start<position:continue
        try:
            parser=Parser(tokens,i+1);expression=parser.expr();compiler=Compiler()
            following=tokens[parser.i][0]
            if token in ('if','elseif') and following!='then':continue
            if token=='while' and following!='do':continue
            if token=='return' and following not in ('end','else','elseif'):continue
            cost=sum(1 for t,_,_ in tokens[i+1:parser.i] if t not in ('.',',',')',']'))
            script=','.join(compiler.emit(expression))
            newcost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if cost<=newcost:continue
            replacement='compute('+json.dumps(script)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            first=tokens[i+1][1];last=tokens[parser.i-1][2]
            out.extend((code[position:first],replacement));position=last;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):continue
    out.append(code[position:]);code=''.join(out)
    # Calls used as values share the same arithmetic evaluator as conditions.
    tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')]
    out=[];position=0
    for i,(token,start,end) in enumerate(tokens):
        if token not in PURE or start<position or i+1>=len(tokens) or tokens[i+1][0]!='(':continue
        try:
            parser=Parser(tokens,i);expression=parser.expr(7);compiler=Compiler()
            cost=sum(1 for t,_,_ in tokens[i:parser.i] if t not in ('.',',',')',']'))
            script=','.join(compiler.emit(expression))
            newcost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if cost<=newcost:continue
            replacement='compute('+json.dumps(script)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            last=tokens[parser.i-1][2]
            out.extend((code[position:start],replacement));position=last;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):continue
    out.append(code[position:]);code=''.join(out)
    # Arithmetic argument expressions retain their original call position.
    tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')]
    spans=[]
    for i,(token,start,end) in enumerate(tokens[:-1]):
        if not re.fullmatch(r'[A-Za-z_]\w*',token) or tokens[i+1][0]!='(' or token in ('if','while','for'):continue
        if i>0 and tokens[i-1][0]=='function':continue
        depth=0;first=i+2
        for j in range(i+2,len(tokens)):
            t=tokens[j][0]
            if t in ('(','[','{'):depth+=1
            elif t in (')',']','}'):
                if depth==0:
                    if first<j:spans.append((first,j))
                    break
                depth-=1
            elif t==',' and depth==0:
                if first<j:spans.append((first,j))
                first=j+1
    out=[];position=0
    for first,last in sorted(spans,key=lambda pair:(tokens[pair[0]][1],-tokens[pair[1]-1][2])):
        start=tokens[first][1];end=tokens[last-1][2]
        if start<position:continue
        try:
            parser=Parser(tokens,first);expression=parser.expr();compiler=Compiler()
            if parser.i!=last:continue
            cost=sum(1 for t,_,_ in tokens[first:last] if t not in ('.',',',')',']'))
            script=','.join(compiler.emit(expression))
            newcost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if cost<=newcost:continue
            replacement='compute('+json.dumps(script)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            out.extend((code[position:start],replacement));position=end;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):continue
    out.append(code[position:])
    start=HELPERS.index('calculation_ops={')
    end=HELPERS.index('\nfunction calculation_reference',start)
    rows=re.findall(r'\["([^"]+)"\]=(function\([^\n]+? end)',HELPERS[start:end])
    table='calculation_ops={'+','.join('["'+key+'"]='+body for key,body in rows if key in OPCODES)+'}\n'
    helpers=HELPERS[:start]+table+HELPERS[end:]
    return helpers+''.join(out),groups

HELPERS='''
calculation_cache={}
calculation_ops={
 ["+"]=function(a,b) return a+b end,["-"]=function(a,b) return a-b end,
 ["*"]=function(a,b) return a*b end,["/"]=function(a,b) return a/b end,
 ["%"]=function(a,b) return a%b end,["^"]=function(a,b) return a^b end,
 ["=="]=function(a,b) return a==b end,["!="]=function(a,b) return a!=b end,
 ["<"]=function(a,b) return a<b end,[">"]=function(a,b) return a>b end,
 ["<="]=function(a,b) return a<=b end,[">="]=function(a,b) return a>=b end,
 ["not"]=function(a) return not a end,["#"]=function(a) return #a end}
function calculation_reference(code)
 local kind=sub(code,1,1) local p=split(sub(code,2),".",false)
 return {kind,tonum(p[1]),kind=="d" and tonum(p[2]) or p[2]}
end
function read_calculation(code)
 local out={}
 for token in all(split(code,",",false)) do
  local kind=sub(token,1,1) local rest=sub(token,2)
  local step
  if kind=="r" or kind=="d" or kind=="v" then
   local ref=calculation_reference(token)
   step={kind=="v" and 1 or kind=="r" and 2 or 3,ref[2],ref[3]}
  elseif kind=="f" then
   local p=split(rest,":",false) step={4,calculation_ops[p[1]] or _ENV[p[1]],tonum(p[2])}
  elseif kind=="j" then step={5,sub(rest,1,1)=="a",tonum(sub(rest,2))}
  else
   local value
   if kind=="n" then value=tonum(rest)
   elseif kind=="s" then value=rest
   elseif rest=="t" then value=true
   elseif rest=="f" then value=false end
   step={0,value}
  end
  add(out,step)
 end
 return out
end
function evaluate_calculation(code,vars)
 local stack=code.stack or {} code.stack=stack local n=0 local i=1
 while i<=#code do
  local step=code[i] local op=step[1]
  if op==0 then n+=1 stack[n]=step[2]
  elseif op==1 then n+=1 stack[n]=vars[step[2]]
  elseif op==2 then n+=1 stack[n]=vars[step[2]][step[3]]
  elseif op==3 then n+=1 stack[n]=vars[step[2]][vars[step[3]]]
  elseif op==4 then
   local first=n-step[3]+1
   local value=step[2](unpack(stack,first,n)) n=first stack[n]=value
  elseif (not stack[n])==step[2] then i+=step[3]
  else stack[n]=nil n-=1 end
  i+=1
 end
 return stack[n]
end
function calculate(data,...)
 local vars={...} local program=calculation_cache[data]
 if not program then
  program={}
  for row in all(split(data,";",false)) do
   local p=split(row,"|",false)
   add(program,{calculation_reference(p[1]),read_calculation(p[2])})
  end
  calculation_cache[data]=program
 end
 for step in all(program) do
  local target=step[1]
  local key=target[1]=="d" and vars[target[3]] or target[3]
  vars[target[2]][key]=evaluate_calculation(step[2],vars)
 end
end
function compute(data,...)
 local program=calculation_cache[data]
 if not program then program=read_calculation(data) calculation_cache[data]=program end
 return evaluate_calculation(program,{...})
end
'''
