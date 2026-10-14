"""Run native regressions against the shipped calculation/drawing transforms."""
from pathlib import Path
import argparse,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];TMP=ROOT/'tmp'
sys.path.insert(0,str(ROOT/'src/tools'))
import test_level3 as third_tests
from pack_fields import pack as pack_fields

cart=(TMP/'game-build.p8').read_text(encoding='utf-8')
lua,rest=cart.split('__lua__\n')[1].split('__gfx__',1)
symbols=json.loads((TMP/'game-symbols.json').read_text())
reverse={v:k for k,v in symbols.items()}
pattern=re.compile(r'\b('+'|'.join(map(re.escape,symbols))+r')\b')

def translate(code):
    code=re.sub(r'\bthird_solids\(\)','solid_cache',code)
    code=re.sub(r'integrate\((\w+),0,',r'integrate(\1,',code)
    code=re.sub(r'\blab_fire\((\w+),(\d+)\)',r'spawn_battery(\1,lab.ports[\2])',code)
    code=code.replace('lab_flip()','third_flip()').replace('fourth_unload()','third_interact()').replace('check_crushers()','check_blades(pits)')
    code=pack_fields(code)
    pieces=re.split(r'("(?:\\.|[^"\\])*")',code)
    return ''.join(p if i%2 else pattern.sub(lambda m:symbols[m[0]],p) for i,p in enumerate(pieces))

warehouse_names=set("draw_portrait dialogue_page draw_speech warehouse_talk warehouse_advance warehouse_capture warehouse_scene warehouse_overlay start_fourth fourth_quad fourth_route fourth_fog fourth_unload fourth_complete".split())
third_names=warehouse_names|set('third_explosion third_aircraft third_art_world draw_boxes load_third_resources start_third quad_phase new_quad rebuild_third_solids third_transport third_flip move_on_solids third_move third_fail launch_bomb destroy_craft craft_list step_projectiles aircraft_update eva_step eva_update near third_interact update_third draw_third records'.split())
common=set('explosion_start draw_explosion burst step_particles blast menu_continue die draw_death key_pressed draw_portrait dialogue_page draw_speech contact_hurt check_blades f_pressed calculation_reference calculation_value read_calculation evaluate_calculation calculate compute record assign effect edge_key hit_solid patrol dialog_rows new_player player_input player_animation spawn_battery touch choose_type integrate integrate_y fill_box overlap draw_plan records third_flip move_on_solids step_projectiles decode_frame unpack_text unpack_pixels motif ui_text robot robot_pose draw_crusher crusher_box industrial_lamp industrial_slab draw_asset _update _draw'.split())

def trim(mode):
    blocks=re.split(r'(?=function \w+\()',lua);out=[blocks[0]]
    for block in blocks[1:]:
        name=re.match(r'function (\w+)',block)[1];original=reverse.get(name,name)
        keep=mode=='full' or (mode=='menus' and original not in {'robot_turn','reverse_text'}) or original in common or (mode=='third' and original in third_names|{'draw_charge'}) or (mode=='first' and original not in third_names)
        if original=='_init':keep=False
        if keep:out.append(block)
        else:
            end=block.rfind('\nend\n')
            tail=block[end+5:] if end>=0 else ''
            out.append('function '+name+'(...) end\n'+tail)
    return ''.join(out)

def run(name,fixture,mode='third',timeout=45):
    p=TMP/(name+'.p8')
    code=trim(mode)+translate(fixture)+'\n'
    p.write_text(cart.split('__lua__\n')[0]+'__lua__\n'+code+'__gfx__'+rest,encoding='utf-8')
    try:
        r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p),'-root_path',str(TMP)],cwd=TMP,capture_output=True,timeout=timeout)
        log=(r.stdout+r.stderr).decode(errors='replace')
    except subprocess.TimeoutExpired as exc:log=(exc.stdout or b'').decode(errors='replace')+'\nTIMEOUT'
    (TMP/(name+'.log')).write_text(log)
    print(log[-2500:])
    if not re.search(r'INFO: PASS:',log):raise RuntimeError(name+' failed')
    return log

def contracts():
    fixture=third_tests.CONTRACTS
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
    shots={'intro':'start_round()', 'delivery':'start_round() tutorial="delivery" tutorial_page=3'}
    for name,age in [('title',555),('title_header',515)]:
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
            p.write_text(cart.split('__lua__\n')[0]+'__lua__\n'+code+init+'__gfx__'+art,encoding='utf-8')
            r=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(p)],cwd=TMP,capture_output=True,timeout=30)
            log=(r.stdout+r.stderr).decode(errors='replace');(TMP/(label+'-pixel-'+name+'.log')).write_text(log)
            rows=re.findall(r'PIX:([0-9a-f]{128})',log)
            assert len(rows)==128,log[-1500:]
            outputs.append((rows[72:] if name in ('intro','delivery') else rows,re.findall(r'PAL:(\d+)',log)))
        assert outputs[0]==outputs[1],name+' pixel/palette differences'
        print('PASS: '+name+' identical pixels and palette')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--case',default='contracts');args=parser.parse_args()
    if args.case=='contracts':contracts()
    elif args.case=='smoke':smoke()
    elif args.case=='pixels':pixels()
    elif args.case=='transition':
        import test_f_transition
    elif args.case=='warehouse':
        from test_warehouse import STORY,RULES,PRELUDE,RENDER,NATURAL
        for name,fixture in [('story',STORY),('rules',RULES),('render',RENDER),('natural',NATURAL)]:
            run('packed-warehouse-'+name,PRELUDE+fixture,'third',timeout=240 if name=='natural' else 120)
    elif args.case=='story':
        run('packed-story',"""function _init()
 local real=stat local key=false
 stat=function(n,k) if n==28 then return k==9 and key end return real(n,k) end
 btnp=function() return false end
 start_round() tutorial=nil delivery_unlocked=true player.x=recycler.x player.y=92 charge=25 deposited=75
 deposit() assert(state=="delivery_wait") _draw()
 assert(pget(0,72)==8 and pget(127,127)==8)
 begin_accident()
 for i=1,270 do update_accident() end
 assert(reverse_origin_x==62+cam_x or abs(reverse_origin_x-62-cam_x)<1)
 assert(reverse_origin_y==100+cam_y or abs(reverse_origin_y-100-cam_y)<1)
 for i=271,555 do update_accident() end
 assert(state=="title")
 start_lab() assert(#lab_pages==9)
 for page=1,9 do
  local age=frame
  if lab_pages[brief_page][4]==3 then
   key=false while brief_page==page do update_lab() end
  else key=true update_lab() key=false if brief_page then update_lab() end end
  assert(frame==age)
 end
 assert(brief_page==nil)
 printh("PASS: bottom warning, Reverse origin, final title and nine paused lab dialogue pages") extcmd("shutdown")
end""",'first')
    elif args.case=='cinema':
        run('packed-cinema',"""function _init()
 start_round() tutorial=nil deposited=100 begin_accident()
 local peak=0 local worst=0
 for i=1,555 do
  local before=stat(1) update_accident() _draw()
  if i>3 and stat(1)-before>peak then peak=stat(1)-before worst=i end
 end
 printh("CINEMA:"..peak.." frame "..worst) assert(peak<1,"cinema CPU budget") printh("PASS: cinema CPU = "..peak) extcmd("shutdown")
end
""",'first',timeout=60)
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
