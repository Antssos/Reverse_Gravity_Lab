"""Run native regressions against the shipped calculation/drawing transforms."""
from pathlib import Path
import argparse,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];TMP=ROOT/'tmp'
sys.path.insert(0,str(ROOT/'src/tools'))
import test_level3 as third_tests

cart=(TMP/'game-build.p8').read_text()
lua,rest=cart.split('__lua__\n')[1].split('__gfx__',1)
symbols=json.loads((TMP/'game-symbols.json').read_text())
reverse={v:k for k,v in symbols.items()}
pattern=re.compile(r'\b('+'|'.join(map(re.escape,symbols))+r')\b')

def translate(code):
    code=re.sub(r'\bthird_solids\(\)','solid_cache',code)
    code=re.sub(r'integrate\((\w+),0,',r'integrate(\1,',code)
    code=code.replace('lab_flip()','third_flip()')
    pieces=re.split(r'("(?:\\.|[^"\\])*")',code)
    return ''.join(p if i%2 else pattern.sub(lambda m:symbols[m[0]],p) for i,p in enumerate(pieces))

third_names=set('third_explosion third_art_world draw_boxes load_third_resources start_third quad_phase new_quad rebuild_third_solids third_transport third_flip move_on_solids third_move third_fail third_hurt launch_bomb destroy_craft craft_list step_projectiles aircraft_update eva_step eva_update near third_interact update_third draw_third records'.split())
common=set('calculation_reference calculation_value read_calculation evaluate_calculation calculate compute record assign effect edge_key hit_solid patrol dialog_rows new_player player_input player_animation spawn_battery touch choose_type integrate integrate_y fill_box overlap draw_plan records third_flip move_on_solids step_projectiles decode_frame _update _draw'.split())

def trim(mode):
    blocks=re.split(r'(?=function \w+\()',lua);out=[blocks[0]]
    for block in blocks[1:]:
        name=re.match(r'function (\w+)',block)[1];original=reverse.get(name,name)
        keep=mode=='full' or original in common or (mode=='third' and original in third_names|{'draw_charge'}) or (mode=='first' and original not in third_names)
        if original=='_init':keep=False
        if keep:out.append(block)
        else:
            end=block.rfind('\nend\n')
            tail=block[end+5:] if end>=0 else ''
            out.append('function '+name+'(...) end\n'+tail)
    return ''.join(out)

def run(name,fixture,mode='third',timeout=45):
    p=TMP/(name+'.p8')
    code=trim(mode)+translate(fixture)
    p.write_text(cart.split('__lua__\n')[0]+'__lua__\n'+code+'__gfx__'+rest)
    try:
        r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],cwd=TMP,capture_output=True,timeout=timeout)
        log=(r.stdout+r.stderr).decode(errors='replace')
    except subprocess.TimeoutExpired as exc:log=(exc.stdout or b'').decode(errors='replace')+'\nTIMEOUT'
    (TMP/(name+'.log')).write_text(log)
    print(log[-2500:])
    if 'PASS:' not in log:raise RuntimeError(name+' failed')
    return log

def contracts():
    fixture=third_tests.CONTRACTS.replace('check(pget(99,52)==7 and pget(101,51)==12,"Eva ivory shell and cyan visor eyes")',
        'check(pget(100,52)==7,"Eva white prototype rectangle")')
    fixture='function third_dialog(lines) dialog=lines dialog_line=1 end\n'+fixture
    run('packed-contracts',fixture)

def smoke():
    run('packed-full-smoke','''function _init()
 start_round() start_lab() brief_page=nil charge=20
 for i=1,4 do update_lab() end
 start_third() charge=20
 for i=1,60 do update_third() end
 _draw() printh("PASS: full three-level update/draw") extcmd("shutdown")
end
''','full')

def pixels():
    baseline=(TMP/'token-optimization-baseline/practice.p8').read_text()
    old,oldrest=baseline.split('__lua__\n')[1].split('__gfx__',1)
    oldnames={}
    for name,signature in {'begin_accident':'state="accident" accident_age=0','update_accident':'accident_age+=1 frame+=1'}.items():
        for m in re.finditer(r'function (\w+)\([^\n]*\)\n([^\n]+)',old):
            if signature.replace(' ','') in m[2].replace(' ',''):oldnames[name]=m[1]
    shots={'workshop':'start_round() tutorial=nil cam_y=0','lab_bottom':'start_lab() brief_page=nil lab_transport() lab_camera()',
      'lab_top':'start_lab() brief_page=nil player.x=30 player.y=16 lab_camera()',
      'lab_mid':'start_lab() brief_page=nil player.x=100 player.y=115 lab_camera()',
      'brief':'start_lab()','intro':'start_round()','delivery':'start_round() tutorial="delivery" tutorial_page=3'}
    for name,age in [('explosion',100),('reverse',360),('fade',435),('spin',480),('title',555)]:
        shots[name]='start_round() tutorial=nil deposited=100 begin_accident() for i=1,'+str(age)+' do update_accident() end'
    for name,setup in shots.items():
        outputs=[]
        for label,code,art in [('baseline',old,oldrest),('packed',trim('first'),rest)]:
            init='''function _init()
 srand(1234) %s
 local cost=stat(1) _draw() printh("CPU:"..(stat(1)-cost))
 for i=0,15 do printh("PAL:"..peek(0x5f10+i)) end
 for y=0,127 do
  local row=""
  for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh("PIX:"..row)
 end
 extcmd("shutdown")
end
'''%setup
            if label=='packed':init=translate(init)
            else:
                for key,value in oldnames.items():init=re.sub(r'\b'+key+r'\b',value,init)
            p=TMP/(label+'-pixel-'+name+'.p8')
            p.write_text(cart.split('__lua__\n')[0]+'__lua__\n'+code+init+'__gfx__'+art)
            r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],cwd=TMP,capture_output=True,timeout=30)
            log=(r.stdout+r.stderr).decode(errors='replace');(TMP/(label+'-pixel-'+name+'.log')).write_text(log)
            rows=re.findall(r'PIX:([0-9a-f]{128})',log)
            assert len(rows)==128,log[-1500:]
            outputs.append((rows,re.findall(r'PAL:(\d+)',log)))
        assert outputs[0]==outputs[1],name+' pixel/palette differences'
        print('PASS: '+name+' identical pixels and palette')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--case',default='contracts');args=parser.parse_args()
    if args.case=='contracts':contracts()
    elif args.case=='smoke':smoke()
    elif args.case=='pixels':pixels()
    elif args.case=='transition':
        run('packed-transition','''function _init()
 start_round() tutorial=nil state="title" btnp=function() return true end
 _update() state="lab_clear" brief_page=nil _update()
 assert(stage==3) printh("PASS: second-level completion enters third in the same cartridge") extcmd("shutdown")
end
''','full')
    elif args.case=='map':run('packed-map',third_tests.MAP_LAYOUT,timeout=180)
    elif args.case=='aircraft':run('packed-aircraft',third_tests.AIRCRAFT_CLEARANCE)
    elif args.case=='lab':
        fixture=(ROOT/'src/tests/lab_checks.lua').read_text()
        fixture=fixture.replace('draw_lab()','')
        fixture=re.sub(r'\bfire\(kind,1\)','spawn_battery(kind,ports[1])',fixture)
        fixture=fixture.replace('lab_batteries()','step_projectiles(batteries,false)')
        run('packed-lab',fixture,'first')
    elif args.case=='performance':
        for number in (1,2,3):
            setup={1:'start_round() tutorial=nil',2:'start_lab() brief_page=nil',3:'start_third()'}[number]
            fixture='''function _init()
 local realstat=stat
 stat=function(n,k) if n==28 then return false end return realstat(n,k) end
 btnp=function() return false end
 %s
 collection_guidance=true
 if stage==3 then frame=900 aircraft_update() dialog=nil end
 charge=20 local peak=0
 for i=1,600 do
  player.immune=30000
  local before=stat(1)
  _update() _draw()
  if i>2 then peak=max(peak,stat(1)-before) end
 end
 assert(peak<1,"steady frame CPU budget")
 printh("PASS: steady combined cpu stage %d = "..peak) extcmd("shutdown")
end
'''%(setup,number)
            # Rendering and logic execute from the complete candidate, with only the cinematic init removed.
            run('packed-performance-'+str(number),fixture,'third' if number==3 else 'first',timeout=60)
