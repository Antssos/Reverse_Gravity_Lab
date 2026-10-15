"""Factor common controls, patrol and projectile work without changing order."""
import re,ast,json

def replace_function(code,name,body):
    start=code.index('function '+name+'(')
    m=re.search(r'\nfunction ',code[start+1:])
    end=start+1+m.start() if m else len(code)
    return code[:start]+body+'\n'+code[end:]

def pack_dialogue(code,name):
    m=re.search(r'\b'+name+r'=\{',code);start=m.end()-1
    depth=0;quote=None;end=start
    while end<len(code):
        c=code[end]
        if quote:
            if c==quote and code[end-1]!='\\':quote=None
        elif c in "\"'":quote=c
        elif c=='{':depth+=1
        elif c=='}':
            depth-=1
            if depth==0:break
        end+=1
    parts=re.split(r'("(?:\\.|[^"\\])*")',code[start:end+1])
    python=''.join(p if i%2 else p.replace('{','[').replace('}',']') for i,p in enumerate(parts))
    rows=ast.literal_eval(python)
    assert all('|' not in str(v) and ';' not in str(v) for row in rows for v in row)
    data=';'.join('|'.join(str(v) for v in row) for row in rows)
    return code[:start]+'dialog_rows('+json.dumps(data)+')'+code[end+1:]

def pack(first,second,third,briefing):
    first=first.replace('grounded=true,tread=0,jump_age=0,land_age=0}',
        'grounded=true,tread=0,jump_age=0,land_age=0,immune=0}')
    third=third.replace(' player.immune=0','')
    second=second.replace(' local b=spawn_battery(kind,lab.ports[side])\n sfx(side==1 and 19 or 22,3) return b',
        ' sfx(side==1 and 19 or 22,3) return spawn_battery(kind,lab.ports[side])')
    first=replace_function(first,'fire','')
    first=first.replace('fire(choose_type(rnd()),next_port)','spawn_battery(choose_type(rnd()),ports[next_port])')
    if 'function third_solids(' in third:
        third=re.sub(r'\bthird_solids\(\)','solid_cache',replace_function(third,'third_solids',''))
    if 'function third_dialog(' in third:
        third=replace_function(third,'third_dialog','')
        third=re.sub(r'third_dialog\((\{[^\n]+\})\)',r'dialog=\1 dialog_line=1',third)
    # One substep loop retains each level's original impact/pickup ordering.
    first=replace_function(first,'move_batteries','')
    first=first.replace('move_batteries()','step_projectiles(batteries,false)')
    second=replace_function(second,'lab_batteries','')
    second=second.replace('lab_batteries()','step_projectiles(batteries,false)')
    if 'function step_projectiles(' not in third:third+='\nfunction step_projectiles() end\n'
    third=replace_function(third,'step_projectiles','''function step_projectiles(list,harm)
 if not harm and run.bounce then cell_step() return end
 local roof,laboratory=stage>=3 and stage!=5,stage==2 or stage==5
 local solids=roof and solid_cache or laboratory and lab_solids() or {}
 local dt,g=1/level.substeps,level.battery_g*(stage==1 and 1 or gravity)
 local crafts=harm and craft_list()
 for b in all(list) do
  if roof then b.life=(b.life or 600)-1 b.age=(b.age or 0)+1 end
  for i=1,level.substeps do
   local removed,picked=false,false
   if not laboratory or not b.rest then
    integrate(b,0,g,dt)
    if laboratory then removed=hit_solid(b,solids,nil,true) end
   end
   if laboratory and (b.y+b.h>=lab.height or b.y+b.h<=0 or b.x<8 or b.x+b.w>184) then removed=true end
   if harm and eva and touch(b,eva) then
    third_explosion(b) sfx(17,3) del(list,b) break
   end
   if not removed and touch(player,b) then
    if harm then contact_hurt() removed=true
    elseif charge<level.capacity then
     charge=min(level.capacity,charge+b.value) removed=true picked=true sfx(16,3)
    end
   end
   if harm then
    for c in all(crafts) do
     if (c!=b.owner or b.age>30) and touch(b,c) then destroy_craft(c,b.counter) del(crafts,c) removed=true break end
    end
   end
   if roof then
    if hit_solid(b,solids) or b.x<0 or b.x+b.w>third.width or b.y<0 or b.y>third.height or b.life<=0 then removed=true end
   elseif stage==1 and not removed then
    removed=(b.y+b.h>=level.floor and not floor_gap(b)) or b.y>=140 or b.y<=level.ceiling or b.x<=level.left or b.x+b.w>=level.right
   end
   if removed then
    if laboratory or stage==1 then
     if not picked then burst(b) end
    elseif harm then third_explosion(b) sfx(17,3) end
    del(list,b) break
   end
  end
 end
end
''')
    # Observe each button exactly where its old edge detector ran.
    first=first.replace(' local e=stat(28,9)\n if e and not interact_before then deposit() end\n interact_before=e',
        ' if edge_key(9,"interact_before") then deposit() end')
    first=first.replace(' local down=stat(28,44)\n if down and not jump_before and p.grounded then',
        ' if edge_key(44,"jump_before") and p.grounded then')
    first=first.replace(' jump_before=down p.land_age=', ' p.land_age=')
    first=first.replace(' local f=stat(28,9)\n if f and not f_before then',' if edge_key(9,"f_before") then')
    first=first.replace(' f_before=f\n','')
    third=third.replace(' local f=stat(28,9) local edge=f and not f_before f_before=f',' local edge=edge_key(9,"f_before")')
    third=third.replace(' local w=stat(28,26) if w and not flip_before then third_flip() end flip_before=w',
        ' if edge_key(26,"flip_before") then third_flip() end')
    third=third.replace(' local p=stat(28,19) if p and not p_before then deposited=third.target end p_before=p',
        ' if edge_key(19,"p_before") then deposited=third.target end')
    second=second.replace(' local reverse_down=stat(28,26)\n if reverse_down and not reverse_before then lab_flip() end reverse_before=reverse_down',
        ' if edge_key(26,"reverse_before") then lab_flip() end')
    second=second.replace(' local interact_down=stat(28,9)\n if interact_down and not interact_before then\n  lab_unload()\n end\n interact_before=interact_down',
        ' if edge_key(9,"interact_before") then lab_unload() end')
    # Return status of a solid impact; each caller retains its own response.
    third=third.replace('for s in all(third_solids()) do if s!=m and overlap(player,s) then blocked=true break end end',
        'if hit_solid(player,solid_cache,m) then blocked=true end')
    third=third.replace('for s in all(solids) do if overlap(b,s) then removed=true break end end',
        'if hit_solid(b,solids) then removed=true end')
    third=third.replace('for s in all(third_solids()) do if overlap(next,s) then c.waiting=true return false end end',
        'if hit_solid(next,solid_cache) then c.waiting=true return false end')
    third=third.replace('''   for solid in all(third_solids()) do
    if overlap(c,solid) then destroy_craft(c) sfx(17,3) break end
   end''','''   if hit_solid(c,solid_cache) then destroy_craft(c) sfx(17,3) end''')
    old='''    c[axis]+=c.dir*0.45
    if c[axis]<c.lo then c[axis]=c.lo c.dir=1 end
    if c[axis]>c.hi then c[axis]=c.hi c.dir=-1 end'''
    third=third.replace(old,'    patrol(c,0.45,false)')
    old='''  m[m.axis]+=m.dir*m.speed
  if m[m.axis]>=m.hi then m[m.axis]=m.hi m.dir=-1 end
  if m[m.axis]<=m.lo then m[m.axis]=m.lo m.dir=1 end'''
    third=third.replace(old,'  patrol(m,m.speed,true)')
    if 'function eva_step(' in third:
        third=replace_function(third,'eva_step','''function eva_step(tx,ty)
 local c=eva local dx=tx-c.x
 local d=max(1,sqrt(dx*dx)) local step=min(1.2,d)
 local next={x=c.x+dx/d*step,y=c.y,w=c.w,h=c.h}
 local m=movers[3]
 local sweep={x=m.x,y=m.y-7.2,w=m.w,h=m.h+14.4}
 local crossing=c.x<m.x+m.w and c.x+c.w>m.x
 if hit_solid(next,solid_cache) or not crossing and overlap(next,sweep) then c.waiting=true return false end
 c.x=next.x c.waiting=false
 return abs(dx)<1.3
end
''')
    second=replace_function(second,'lab_flip','')
    second=second.replace('lab_flip()','third_flip()')
    third=third.replace(' if flip_cooldown>0 then return end',
        ' if flip_cooldown>0 or stage==2 and not has_device then return false end')
    for label,code in (('first',first),('second',second),('third',third)):
        code=re.sub(r'\bsfx\(([^()\n]+),3\)',r'effect(\1)',code)
        code=code.replace('effect(60)','sfx(60,3)').replace('effect(stage>=3 and 58 or 60)','sfx(stage>=3 and 58 or 60,3)')
        if label=='first':first=code
        elif label=='second':second=code
        else:third=code
    if 'dialog_groups=' in first:first=pack_dialogue(first,'dialog_groups')
    briefing=pack_dialogue(briefing,'lab_pages')
    helpers='''
third_effects=split("59,60,61,19,20,62,22,63")
function effect(id)
 sfx(stage==3 and third_effects[id-15] or id,3)
end
function edge_key(key,field)
 local down=stat(28,key) local edge=down and not _ENV[field]
 _ENV[field]=down return edge
end
function hit_solid(body,list,ignore,inclusive)
 local hit=inclusive and touch or overlap
 for b in all(list) do
  if b!=ignore and hit(body,b) then return true end end
end
function patrol(body,speed,inclusive)
 local axis=body.axis local pos=body[axis]+body.dir*speed
 if pos>body.hi or inclusive and pos==body.hi then pos=body.hi body.dir=-1 end
 if pos<body.lo or inclusive and pos==body.lo then pos=body.lo body.dir=1 end
 body[axis]=pos
end
function dialog_rows(data,reader)
 local out={}
 for row in all(split(data,";",false)) do add(out,reader and reader(row) or split(row,"|")) end
 return out
end
'''
    return first,second,third,briefing,helpers
