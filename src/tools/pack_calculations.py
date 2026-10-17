"""Cache shared arithmetic/update programs while retaining Lua evaluation order."""
import re,json

LEX=re.compile(r'--[^\n]*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|0x[\da-fA-F.]+|\d+(?:\.\d*)?|\.\d+|[A-Za-z_]\w*|\.\.|!=|<=|>=|==|\+=|-=|\*=|/=|%=|\^=|[^\s]')
GLOBALS=set('fifth_phase_pending fifth_scene_wait emitter_clock emitter_side scene_f ending fifth_ui_age fifth_page fifth_story supply_clock bomb_clock attack_clock blast_cam_x blast_cam_y blast_age reward_open reward_choice reward_ready reward_e reward_f deployed deploy_x deploy_y deploy_s collector gift_age gift_page opened has_device next_port message tutorial reverse_origin_x reverse_origin_y title_entry_x title_entry_y robot_entry_x robot_entry_y death_line fail_reason lab_reason jump_before flip_before interact_before reverse_before collection_guidance delivery_unlocked tutorial_cached facing_left capture_x dialog_last choice_ready f_before p_before choice bridge_age state stage frame gravity charge deposited cam_x cam_y flip_cooldown lab_time dialog_age dialog_line milestones accident_age crack_x roof_blast_width fade delivery_wait deposit_notice tutorial_page brief_age brief_page'.split())
GLOBAL_TABLES=set('scene bridge_entry bridge_pages lasers emitter_disabled fifth_poses boss turret fifth_config fifth_keys fifth_entry boss_route fifth_pages laser run collector deployed spark_colors asset dialog_groups dialog_queue death_lines third_effects solid_cache checkpoint shredder exit_floor break_walls fog warehouse_pages dialog flashes player level lab third gate movers slots ports recycler eva batteries bombs structures platforms walls types pits sparks debris smoke drone'.split())
PURE={'min','max','mid','abs','flr','ceil','sin','cos','sqrt','sgn','rnd'}
PRECEDENCE={'..':4,'or':1,'and':2,'==':3,'!=':3,'<':3,'>':3,'<=':3,'>=':3,'+':4,'-':4,'*':5,'/':5,'%':5,'^':6}
OPCODES=set()
LITERALS=[]

class Parser:
    def __init__(self,tokens,index):self.tokens=tokens;self.i=index
    def peek(self):return self.tokens[self.i][0] if self.i<len(self.tokens) else ''
    def take(self):v=self.peek();self.i+=1;return v
    def need(self,value):
        if self.take()!=value:raise ValueError('Unexpected token')
    def path(self):
        name=self.take()
        if not re.fullmatch(r'[A-Za-z_]\w*',name) or name in ('local','if','then','end','return','else','elseif','for','while','do','function'):raise ValueError('Not a name')
        node=('name',name)
        while self.peek() in ('.','['):
            if self.peek()=='.':
                self.take();key=self.take()
                if node[0]=='name' and '.' not in node[1]:node=('name',node[1]+'.'+key)
                else:node=('lookup',node,('string',json.dumps(key)))
            else:
                self.take();key=self.expr();self.need(']')
                node=('index',node[1],key) if node[0]=='name' else ('lookup',node,key)
        return node
    def expr(self,level=1):
        token=self.peek()
        if token=='-':
            self.take();left=('op','-',('number','0'),self.expr(6))
        elif token in ('not','#'):
            self.take();left=('call',token,[self.expr(6)])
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
        if node[0]=='lookup':raise ValueError('Computed owner assignment')
        if node[0]=='index':
            if node[2][0]=='number':return '4|'+self.register(node[1])+'|'+node[2][1]
            if node[2][0]!='name':raise ValueError('Computed assignment index')
            return '3|'+self.register(node[1])+'|'+self.register(node[2][1])
        name=node[1]
        if '.' in name:
            owner,key=name.rsplit('.',1);return '2|'+self.register(owner)+'|'+key
        if name in GLOBALS:return '2|0|'+name
        return '1|'+self.register(name)
    def emit(self,node):
        kind=node[0]
        if kind=='lookup':
            OPCODES.add('[]');return self.emit(node[1])+self.emit(node[2])+['4|[]|2']
        if kind=='index' and (node[2][0]!='name' or '.' in node[2][1]):
            OPCODES.add('[]');return self.emit(('name',node[1]))+self.emit(node[2])+['4|[]|2']
        if kind in ('name','index'):return [self.reference(node)]
        if kind=='number':return ['0|'+node[1]]
        if kind=='literal':
            OPCODES.add('not')
            return {'true':['0','4|not|1'],'false':['0|1','4|not|1'],'nil':['0']}[node[1]]
        if kind=='string':
            value=json.loads(node[1]) if node[1].startswith('"') else node[1][1:-1]
            if value not in LITERALS:LITERALS.append(value)
            return ['6|'+str(LITERALS.index(value)+1)]
        if kind=='call':
            OPCODES.add(node[1])
            return sum((self.emit(n) for n in node[2]),[])+['4|'+node[1]+'|'+str(len(node[2]))]
        op,left,right=node[1:]
        a=self.emit(left);b=self.emit(right)
        if op in ('and','or'):return a+['5|'+str(1 if op=='and' else 0)+'|'+str(len(b))]+b
        OPCODES.add(op)
        return a+b+['4|'+op+'|2']

def pack(code,minimum_saving=1):
    # Preserve operators referenced by previously emitted cold programs.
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
            if original_cost-cost<minimum_saving or not any(t[0] in PRECEDENCE or t[0].endswith('=') and t[0]!='=' for t in tokens[start:parser.i]):raise ValueError('No saving')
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
            if cost-newcost<minimum_saving:continue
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
            if cost-newcost<minimum_saving:continue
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
            if cost-newcost<minimum_saving:continue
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
            if cost-newcost<minimum_saving:continue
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
    code=''.join(out)
    # Literal IDs occur only at instruction boundaries inside packed programs.
    # Numeric operands and dialogue/route rows must remain byte-for-byte intact.
    reference=re.compile(r'(?<![\w|])6\|(\d+)')
    def is_program(value):
        return isinstance(value,str) and re.match(r'^(?:[0-6]\||[sicrvjw]:)',value) is not None
    def references(value):
        return {int(n) for n in reference.findall(value)} if is_program(value) else set()
    def decode(value):
        try:return json.loads(value)
        except json.JSONDecodeError:return None
    strings=[decode(m[0]) for m in re.finditer(r'"(?:\\.|[^"\\])*"',code)]
    used=set().union(*(references(value) for value in strings))
    while True:
        expanded=used|set().union(*(references(LITERALS[i-1]) for i in used))
        if expanded==used:break
        used=expanded
    indices={old:i+1 for i,old in enumerate(sorted(used))}
    def rewrite(value):
        return reference.sub(lambda m:'6|'+str(indices[int(m[1])]),value) if is_program(value) else value
    values=[rewrite(LITERALS[i-1]) for i in sorted(used)]
    code=re.sub(r'"(?:\\.|[^"\\])*"',lambda m:json.dumps(rewrite(decode(m[0]))) if is_program(decode(m[0])) else m[0],code)

    literals='calculation_literals={'+','.join(json.dumps(v) for v in values)+'}\n'
    return literals+helpers+code,groups

HELPERS='''
calculation_cache={}
calculation_ops={
 ["array"]=function(...) return {...} end,["empty"]=function() return {} end,["[]"]=function(a,b) return a[b] end,
 ["+"]=function(a,b) return a+b end,[".."]=function(a,b) return a..b end,["-"]=function(a,b) return a-b end,
 ["*"]=function(a,b) return a*b end,["/"]=function(a,b) return a/b end,
 ["%"]=function(a,b) return a%b end,["^"]=function(a,b) return a^b end,
 ["=="]=function(a,b) return a==b end,["!="]=function(a,b) return a!=b end,
 ["<"]=function(a,b) return a<b end,[">"]=function(a,b) return a>b end,
 ["<="]=function(a,b) return a<=b end,[">="]=function(a,b) return a>=b end,
 ["not"]=function(a) return not a end,["#"]=function(a) return #a end}
function read_calculation(code)
 local out=dialog_rows(code)
 for s in all(out) do
  if s[1]==6 then
   s[1]=0 s[2]=unpack_text(calculation_literals[s[2]])
  elseif s[1]==4 then s[2]=calculation_ops[s[2]] or _ENV[s[2]]

  end
 end
 return out
end
function evaluate_calculation(code,vars)
 vars[0]=_ENV
 local st,n,i=code.st or {},0,1 code.st=st
 while i<=#code do
  local s=code[i] local op,a,b=s[1],s[2],s[3]
  if op==0 then n+=1 st[n]=a
  elseif op==1 then
   local v=type(a)=="string" and _ENV or vars
   n+=1 st[n]=v[a]
  elseif op==2 or op==3 then
   local owner=vars[a] or _ENV[a]
   if not owner then owner=_ENV for key in all(split(a,".",false)) do owner=owner[key] end end
   n+=1 st[n]=owner[op==2 and b or vars[b] or _ENV[b]]
  elseif op==4 then
   local first=n-b+1
   local value=a(unpack(st,first,n)) n=first st[n]=value
  elseif (not st[n])==(a==1) then i+=b
  else st[n]=nil n-=1 end
  i+=1
 end
 return st[n]
end
function calculate(data,...)
 local vars,pr={...},calculation_cache[data] vars[0]=_ENV
 if not pr then
  pr={}
  for row in all(split(unpack_text(data),"`",false)) do
   local p=split(row,"?",false)
   add(pr,{split(p[1],"|"),read_calculation(p[2])})
  end
  calculation_cache[data]=pr
 end
 for s in all(pr) do
  local target=s[1]
  local key,owner=target[1]==3 and vars[target[3]] or target[3],vars[target[2]] or _ENV[target[2]]
  owner[key]=evaluate_calculation(s[2],vars)
 end
end
function compute(data,...)
 local pr=calculation_cache[data]
 if not pr then pr=read_calculation(unpack_text(data)) calculation_cache[data]=pr end
 return evaluate_calculation(pr,{...})
end
'''
