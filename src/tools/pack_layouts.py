"""Serialize initial geometry from the native source constructors."""
from pathlib import Path
import subprocess,re,json
from build_level3 import shared,ROOT,HEADER

def bake():
    before=HEADER+shared()+(ROOT/'src/game/level3.lua').read_text()
    after='\n'+'0'*128+'\n'
    fixture='''
function round_enter() run={seen={}} end
function warehouse_talk() end
function render_lab_briefing() end
function _init()
 local keys=split("x,y,w,h,dir,axis,lo,hi,speed,wait,hold,clock,ceiling_only,is_mover,launch_dir,flip,hidden",",",false)
 function dump(name,list)
  local rows={}
  for b in all(list) do
   local row={}
   for key in all(keys) do
    local v=b[key]
    if v!=nil then
     if type(v)=="boolean" then v=v and "t" or "f"
     elseif type(v)=="string" then v="s"..v
     else v=tostr(v) end
     add(row,key..":"..v)
    end
   end
   local text=""
   for field in all(row) do text..=(text=="" and "" or "|")..field end
   add(rows,text)
  end
  local text=""
  for row in all(rows) do text..=(text=="" and "" or ";")..row end
  printh(name.."="..text)
 end
 start_third()
 dump("third_platforms",platforms) dump("third_movers",movers)
 dump("third_structures",structures) dump("third_walls",walls)
 dump("third_shredder",{shredder}) dump("third_gate",{gate})
 dump("third_quad1",{new_quad(1)}) dump("third_quad2",{new_quad(2)})
 start_lab()
 dump("lab_platforms",lab.platforms) dump("lab_walls",lab.walls)
 dump("lab_ports",lab.ports) dump("lab_device",{lab.device}) dump("lab_pod",{lab.pod})
 dump("lab_lift",{lab.lift}) dump("lab_pits",lab.pits)
 for key in all(split("height,lift_top,lift_bottom,vertical_top,vertical_bottom",",",false)) do
  printh("scalar_"..key.."="..lab[key])
 end
 extcmd("shutdown")
end
'''
    p=ROOT/'tmp/layout-constructor-dump.p8'
    second=(ROOT/'src/game/level2.lua').read_text()
    second=re.sub(r'function draw_lab\(\).*?(?=\nfunction |\Z)', '', second, flags=re.S)
    p.write_text(before+second+fixture+'__gfx__'+after)
    r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],cwd=ROOT/'tmp',capture_output=True,timeout=20)
    log=(r.stdout+r.stderr).decode(errors='replace')
    values=dict(re.findall(r'(third_\w+|lab_\w+|scalar_\w+)=(.*)',log))
    values={k:v.strip() for k,v in values.items()}
    assert len(values)==20,log[-2000:]
    return values

def pack(first,second,third):
    data=bake()
    for name in ('types','ports','pits'):
        m=re.search(r'\b'+name+r'=\{',first);start=m.end()-1;depth=0;end=start
        while end<len(first):
            if first[end]=='{':depth+=1
            elif first[end]=='}':
                depth-=1
                if not depth:break
            end+=1
        rows=re.findall(r'\{([^{}]+)\}',first[start:end+1])
        encoded=';'.join('|'.join(key+':'+value for key,value in re.findall(r'(\w+)\s*=\s*(-?[\d.]+)',row)) for row in rows)
        first=first[:start]+'records('+json.dumps(encoded)+')'+first[end+1:]
    a=third.index(' platforms={{');b=third.index(' rebuild_third_solids()',a)
    replacement=''.join(' '+group+'=records('+json.dumps(data['third_'+group])+')\n' for group in ('platforms','movers','structures','walls'))
    third=third[:a]+replacement+third[b:]
    third=third.replace(' local gap=third.gap local fixed=third.fixed_width local moving=third.moving_width\n','')
    third=third.replace(' local birth_y=third.birth_y local low_y=third.low_y\n','')
    third=third.replace('birth_y-level.robot_size','third.birth_y-level.robot_size')
    for name in ('shredder','gate'):
        third=re.sub(r' '+name+r'=\{[^\n]+\}', ' '+name+'=record('+json.dumps(data['third_'+name])+')',third)
    a=third.index('function new_quad(');b=third.index('function rebuild_third_solids(',a)
    third=third[:a]+'function new_quad(i)\n if stage==4 and i>=3 then return fourth_quad(i) end\n return record(i==1 and '+json.dumps(data['third_quad1'])+' or '+json.dumps(data['third_quad2'])+')\nend\n'+third[b:]
    a=second.index('function lab_layout()');b=second.index('function lab_camera()',a)
    scalars='|'.join(k[7:]+':'+v for k,v in data.items() if k.startswith('scalar_'))
    replacement='function lab_layout()\n platform_gap=28 assign(lab,'+json.dumps(scalars)+')\n'
    for name in ('platforms','walls','ports','device','pod'):
        fn='record' if name in ('device','pod') else 'records'
        replacement+=' lab.'+name+'='+fn+'('+json.dumps(data['lab_'+name])+')\n'
    second=second[:a]+replacement+'end\n'+second[b:]
    second=re.sub(r' lab.lift=\{[^\n]+\}', ' lab.lift=record('+json.dumps(data['lab_lift'])+')',second)
    second=re.sub(r' lab.pits=\{[^\n]+\}', ' lab.pits=records('+json.dumps(data['lab_pits'])+')',second)
    first='''
function records(data)
 return dialog_rows(data,record)
end
'''+first
    return first,second,third
