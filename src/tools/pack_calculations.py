"""Cache shared arithmetic/update programs while retaining Lua evaluation order."""
import re,json

LEX=re.compile(r'--[^\n]*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|0x[\da-fA-F.]+|\d+(?:\.\d*)?|\.\d+|[A-Za-z_]\w*|!=|<=|>=|==|\+=|-=|\*=|/=|%=|\^=|[^\s]')
GLOBALS=set('next_port message tutorial reverse_origin_x reverse_origin_y title_entry_x title_entry_y robot_entry_x robot_entry_y death_line fail_reason lab_reason jump_before flip_before interact_before reverse_before collection_guidance delivery_unlocked tutorial_cached facing_left capture_x dialog_last choice_ready f_before p_before choice bridge_age state stage frame gravity charge deposited cam_x cam_y flip_cooldown lab_time dialog_age dialog_line milestones accident_age crack_x roof_blast_width fade delivery_wait deposit_notice tutorial_page brief_age brief_page'.split())
GLOBAL_TABLES=set('solid_cache checkpoint shredder exit_floor break_walls fog warehouse_pages dialog flashes player level lab third gate movers slots ports recycler eva batteries bombs structures platforms walls types pits sparks debris smoke drone'.split())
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
        if expr in GLOBAL_TABLES:return expr
        if expr not in self.vars:self.vars.append(expr)
        return str(self.vars.index(expr)+1)
    def reference(self,node):
        if node[0]=='index':return '3|'+self.register(node[1])+'|'+self.register(node[2][1])
        name=node[1]
        if '.' in name:
            owner,key=name.rsplit('.',1);return '2|'+self.register(owner)+'|'+key
        if name in GLOBALS:return '2|0|'+name
        return '1|'+self.register(name)
    def emit(self,node):
        kind=node[0]
        if kind in ('name','index'):return [self.reference(node)]
        if kind=='number':return ['0|'+node[1]]
        if kind=='literal':
            OPCODES.add('not')
            return {'true':['0','4|not|1'],'false':['0|1','4|not|1'],'nil':['0']}[node[1]]
        if kind=='string':
            value=json.loads(node[1]) if node[1].startswith('"') else node[1][1:-1]
            if any(c in value for c in ',|;'):raise ValueError('String delimiter')
            return ['0|'+value]
        if kind=='call':
            OPCODES.add(node[1])
            return sum((self.emit(n) for n in node[2]),[])+['4|'+node[1]+'|'+str(len(node[2]))]
        op,left,right=node[1:]
        a=self.emit(left);b=self.emit(right)
        if op in ('and','or'):return a+['5|'+str(1 if op=='and' else 0)+'|'+str(len(b))]+b
        OPCODES.add(op)
        return a+b+['4|'+op+'|2']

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
                if target.startswith('1|'):raise ValueError('Local target')
                actions.append(target+'?'+ ';'.join(expression));end=tokens[parser.i-1][2]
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
            payload='`'.join(actions)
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
            script=';'.join(compiler.emit(expression))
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
            script=';'.join(compiler.emit(expression))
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
            script=';'.join(compiler.emit(expression))
            newcost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if cost<=newcost:continue
            replacement='compute('+json.dumps(script)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            out.extend((code[position:start],replacement));position=end;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):continue
    out.append(code[position:])
    code=''.join(out)
    tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')]
    out=[];position=0
    for i,(token,start,end) in enumerate(tokens):
        if token!='local' or start<position or i+3>=len(tokens) or tokens[i+2][0]!='=':continue
        try:
            parser=Parser(tokens,i+3);expression=parser.expr();compiler=Compiler()
            cost=sum(1 for t,_,_ in tokens[i+3:parser.i] if t not in ('.',',',')',']'))
            script=';'.join(compiler.emit(expression))
            newcost=3+sum(len(LEX.findall(v))-v.count('.') for v in compiler.vars)
            if cost<=newcost:continue
            replacement='compute('+json.dumps(script)+(','+','.join(compiler.vars) if compiler.vars else '')+')'
            first=tokens[i+3][1];last=tokens[parser.i-1][2]
            out.extend((code[position:first],replacement));position=last;groups+=1
        except (ValueError,IndexError,TypeError,json.JSONDecodeError):continue
    out.append(code[position:])
    start=HELPERS.index('calculation_ops={')
    end=HELPERS.index('\nfunction read_calculation',start)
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
function read_calculation(code)
 local out=dialog_rows(code)
 for step in all(out) do
  if step[1]==4 then step[2]=calculation_ops[step[2]] or _ENV[step[2]]

  end
 end
 return out
end
function evaluate_calculation(code,vars)
 vars[0]=_ENV
 local stack,n,i=code.stack or {},0,1 code.stack=stack
 while i<=#code do
  local step=code[i] local op,a,b=step[1],step[2],step[3]
  if op==0 then n+=1 stack[n]=a
  elseif op==1 then n+=1 stack[n]=vars[a]
   if type(a)=="string" then stack[n]=_ENV[a] end
  elseif op==2 then n+=1 stack[n]=(vars[a] or _ENV[a])[b]
  elseif op==3 then n+=1 stack[n]=(vars[a] or _ENV[a])[vars[b]]
  elseif op==4 then
   local first=n-b+1
   local value=a(unpack(stack,first,n)) n=first stack[n]=value
  elseif (not stack[n])==(a==1) then i+=b
  else stack[n]=nil n-=1 end
  i+=1
 end
 return stack[n]
end
function calculate(data,...)
 local vars,program={...},calculation_cache[data] vars[0]=_ENV
 if not program then
  program={}
  for row in all(split(unpack_text(data),"`",false)) do
   local p=split(row,"?",false)
   add(program,{split(p[1],"|"),read_calculation(p[2])})
  end
  calculation_cache[data]=program
 end
 for step in all(program) do
  local target=step[1]
  local key,owner=target[1]==3 and vars[target[3]] or target[3],vars[target[2]] or _ENV[target[2]]
  owner[key]=evaluate_calculation(step[2],vars)
 end
end
function compute(data,...)
 local program=calculation_cache[data]
 if not program then program=read_calculation(unpack_text(data)) calculation_cache[data]=program end
 return evaluate_calculation(program,{...})
end
'''
