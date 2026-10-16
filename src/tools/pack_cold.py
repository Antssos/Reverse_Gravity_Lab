"""Compile cold, loop-free Lua bodies into shared expression/branch programs."""
import re,json
from pack_calculations import Parser,Compiler,LEX,PURE,GLOBALS,GLOBAL_TABLES

class ColdCompiler(Compiler):
 def __init__(self,locals):super().__init__();self.locals=locals
 def register(self,name):
  if name=="_ENV":return "0"
  if name in self.locals:return str(self.locals.index(name)+1)
  if '.' in name and name.split('.')[0] in self.locals:raise ValueError('Nested local owner needs native lookup')
  return name
 def reference(self,node):
  if node==('name','_ENV'):return '1|0'
  if node[0]=='name' and '.' not in node[1] and node[1] not in self.locals:return '2|0|'+node[1]
  return super().reference(node)

class Body:
 def __init__(self,code,params):
  self.tokens=[(m[0],m.start(),m.end()) for m in LEX.finditer(code) if not m[0].startswith('--')];self.p=Parser(self.tokens,0);self.locals=list(params);self.rows=[];self.breaks=[]
 def expr(self):
  c=ColdCompiler(self.locals);return ';'.join(c.emit(self.p.expr()))
 def emit(self,op,*args):self.rows.append([op,*args]);return len(self.rows)-1
 def block(self):
  p=self.p
  while p.peek() and p.peek() not in ('end','else','elseif'):
   if p.peek()=='if':self.condition();continue
   if p.peek()=='while':self.while_loop();continue
   if p.peek()=='for':
    if self.tokens[p.i+2][0]=='in':self.each_loop()
    else:self.numeric_loop()
    continue
   if p.peek()=='break':
    p.take()
    if not self.breaks:raise ValueError('Break outside loop')
    self.breaks[-1].append(self.emit('j',0));continue
   if p.peek() in ('repeat','function','break'):raise ValueError('Native loop/function')
   if p.peek()=='return':
    p.take();value=''
    if p.peek() not in ('end','else','elseif',''):value=self.expr()
    if p.peek()==',':raise ValueError('Multiple returns')
    self.emit('r',value);continue
   local=p.peek()=='local'
   if local:p.take()
   lhs=[p.path()]
   while p.peek()==',':p.take();lhs.append(p.path())
   if local:
    for path in lhs:
     if path[0]!='name' or '.' in path[1]:raise ValueError('Local path')
     if path[1] not in self.locals:self.locals.append(path[1])
   op=p.peek()
   if op in ('=','+=','-=','*=','/=','%='):
    p.take();values=[self.expr()]
    while p.peek()==',':p.take();values.append(self.expr())
    if len(lhs)!=len(values):raise ValueError('Tuple arity')
    if len(lhs)>1:
     for value in values:self.emit('v',value)
     for path in reversed(lhs):self.emit('p',ColdCompiler(self.locals).reference(path))
     continue
    c=ColdCompiler(self.locals)
    if lhs[0][0]=='lookup' and op!='=':raise ValueError('Computed compound assignment stays native')
    if op!='=':
     values[0]=';'.join(c.emit(lhs[0]))+';'+values[0]+';4|'+op[0]+'|2'
    if lhs[0][0]=='lookup':
     self.emit('w',';'.join(c.emit(lhs[0][1])),';'.join(c.emit(lhs[0][2])),values[0])
    else:self.emit('s',c.reference(lhs[0]),values[0])
   elif op=='(' and len(lhs)==1:
    p.i-=len(LEX.findall(lhs[0][1]));self.emit('c',self.expr())
   elif local and len(lhs)==1:self.emit('s',ColdCompiler(self.locals).reference(lhs[0]),'0')
   else:raise ValueError('Unsupported statement')
 def while_loop(self):
  p=self.p;p.need('while');start=len(self.rows)
  condition=self.expr();p.need('do');jump=self.emit('i',condition,0)
  self.breaks.append([]);self.block();p.need('end');self.emit('j',start)
  self.rows[jump][2]=len(self.rows)
  for j in self.breaks.pop():self.rows[j][1]=len(self.rows)
 def numeric_loop(self):
  p=self.p;p.need('for');name=p.take();p.need('=')
  initial=self.expr();p.need(',');limit=self.expr();step='1'
  if p.peek()==',':p.take();step=p.take()
  if not re.fullmatch(r'[1-9][0-9]*',step):raise ValueError('Nonpositive numeric step')
  p.need('do')
  if name in self.locals:raise ValueError('Shadowed loop variable')
  self.locals.append(name);end_name='_loop_end_'+str(len(self.locals));self.locals.append(end_name)
  c=ColdCompiler(self.locals);ref=c.reference(('name',name));end_ref=c.reference(('name',end_name))
  self.emit('s',ref,initial);self.emit('s',end_ref,limit)
  start=len(self.rows)
  condition=';'.join(c.emit(('op','<=',('name',name),('name',end_name))))
  jump=self.emit('i',condition,0);self.breaks.append([]);self.block();p.need('end')
  increment=';'.join(c.emit(('op','+',('name',name),('number',step))))
  self.emit('s',ref,increment);self.emit('j',start);self.rows[jump][2]=len(self.rows)
  for j in self.breaks.pop():self.rows[j][1]=len(self.rows)
 def each_loop(self):
  p=self.p;p.need('for');name=p.take();p.need('in');p.need('all');p.need('(')
  values=p.expr();p.need(')');p.need('do')
  if name in self.locals:raise ValueError('Shadowed loop')
  ident='_each_'+str(len(self.locals));index=ident+'_index'
  self.locals.extend([name,ident,index]);c=ColdCompiler(self.locals)
  self.emit('s',c.reference(('name',ident)),';'.join(c.emit(values)))
  self.emit('s',c.reference(('name',index)),'0|1')
  start=len(self.rows)
  condition=('op','<=',('name',index),('call','#',[('name',ident)]))
  jump=self.emit('i',';'.join(c.emit(condition)),0)
  self.emit('s',c.reference(('name',name)),';'.join(c.emit(('index',ident,('name',index)))))
  self.breaks.append([]);self.block();p.need('end')
  self.emit('s',c.reference(('name',index)),';'.join(c.emit(('op','+',('name',index),('number','1')))))
  self.emit('j',start);self.rows[jump][2]=len(self.rows)
  for j in self.breaks.pop():self.rows[j][1]=len(self.rows)
 def condition(self):
  p=self.p;exits=[]
  while True:
   p.take();condition=self.expr();p.need('then');jump=self.emit('i',condition,0);self.block()
   exits.append(self.emit('j',0));self.rows[jump][2]=len(self.rows)
   if p.peek()!='elseif':break
  if p.peek()=='else':p.take();self.block()
  p.need('end')
  for j in exits:self.rows[j][1]=len(self.rows)

def pack(code):
 PURE.update({'peek','deli','ord','chr'})
 names=set(re.findall(r'function (\w+)\(',code));PURE.update(names|set('printh band bor bxor bnot shl shr cartdata dget dset extcmd cocreate coresume costatus assert yield compute calculate add del sfx music reload srand stat time poke memcpy memset palt pal camera clip cls rect rectfill line pset spr sspr print map circ circfill fillp type tostr tonum split sub'.split()))
 protected=set('ending_reveal bridge_backdrop ending_lines empty touch overlap step_particles integrate integrate_y patrol player_input player_animation evaluate_calculation read_calculation calculate compute record assign unpack_text decode_frame unpack_pixels draw_portrait third_transport move_on_solids step_projectiles robot_turn reverse_text iteration_draw cell_step collector_step draw_charge deploy_update aircraft_update update_third fourth_route load_third_resources fifth_projectiles fifth_swarm fifth_full_map fifth_swarm_unit'.split())
 blocks=re.split(r'(?=\nfunction \w+\()', '\n'+code);out=[];count=0
 for block in blocks:
  m=re.match(r'\nfunction (\w+)\(([^)]*)\)\n',block)
  if not m or m[1] in protected or (' in all(' in block and (not m[1].startswith('fifth_') and m[1] not in {'ending_present_update','ending_present_draw','ending_lines','draw_speech','workshop','base_draw','draw_third','floor_gap','third_flip','menu_draw','menu_start','save_progress'} or 'del(' in block)) or '...' in m[2]:out.append(block);continue
  ends=list(re.finditer(r'\nend(?=\s*(?:\n|$))',block))
  end=ends[-1].start() if ends else -1
  if end<0:out.append(block);continue
  try:
   params=[p.strip() for p in m[2].split(',') if p.strip()];body=Body(block[m.end():end],params);body.block()
   if body.p.peek():raise ValueError('Unexpected end')
   rows=[':'.join(str(x) for x in row) for row in body.rows]
   payload='`'.join(rows)
   if any(':' in str(x) for row in body.rows for x in row):raise ValueError('Delimiter')
   new=m[0]+' return execute('+json.dumps(payload)+(','+','.join(params) if params else '')+')\nend'+block[end+4:]
   if len(LEX.findall(block))-len(LEX.findall(new))<1:raise ValueError('No saving')
   out.append(new);count+=1
  except (ValueError,IndexError,TypeError,json.JSONDecodeError) as e:
   if m[1].startswith(('fifth_','flow_')):print('Native helper:',m[1],str(e))
   out.append(block)
 return ''.join(out)+'\n'+HELPERS,count

HELPERS='''
execution_cache={}
function execute(data,...)
 local code=execution_cache[data]
 if not code then
  code={}
  for row in all(split(unpack_text(data),"`",false)) do
   local p=split(row,":",false) local op=p[1]
   if op=="j" then p[2]=tonum(p[2])+1
   elseif op=="w" then for j=2,4 do p[j]=read_calculation(p[j]) end
   elseif op=="p" then p[2]=split(p[2],"|")
   elseif op=="s" then p[2]=split(p[2],"|") p[3]=read_calculation(p[3])
   else p[2]=read_calculation(p[2]) if op=="i" then p[3]=tonum(p[3])+1 end end
   add(code,p)
  end
  execution_cache[data]=code
 end
 local vars={...} local i=1 local stack={} local n=0
 while i<=#code do
  local p=code[i] local op=p[1]
  if op=="j" then i=p[2]
  elseif op=="i" then if evaluate_calculation(p[2],vars) then i+=1 else i=p[3] end
  elseif op=="w" then
   local owner=evaluate_calculation(p[2],vars) local key=evaluate_calculation(p[3],vars)
   owner[key]=evaluate_calculation(p[4],vars) i+=1
  elseif op=="v" then n+=1 stack[n]=evaluate_calculation(p[2],vars) i+=1
  elseif op=="s" or op=="p" then
   local target=p[2] local value=stack[n]
   if op=="s" then value=evaluate_calculation(p[3],vars) end
   if op=="p" then stack[n]=nil n-=1 end
   if target[1]==1 then vars[target[2]]=value
   else
    local owner=vars[target[2]] or _ENV[target[2]]
    if not owner then owner=_ENV for key in all(split(target[2],".",false)) do owner=owner[key] end end
    owner[target[1]==3 and (vars[target[3]] or _ENV[target[3]]) or target[3]]=value
   end
   i+=1
  elseif op=="r" then return evaluate_calculation(p[2],vars)
  else evaluate_calculation(p[2],vars) i+=1 end
 end
end
'''
