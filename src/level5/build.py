"""Build the isolated boss cart from frozen shared assets and fifth-level modules."""
from pathlib import Path
import argparse, os, subprocess, re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
HEADER='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'

def runtime():
    candidates=[Path(os.environ.get('PICO8_EXE','pico-8/pico8.exe')),
                ROOT/'pico-8/pico8.exe',Path('C:/Users/Ants/Desktop/GameJam/pico-8/pico8.exe')]
    return next(p.resolve() for p in candidates if p.is_file())

def source():
    names=['shared.lua','industrial.lua','assets.lua','abilities.lua','handoff.lua']
    prompts=(ROOT/'src/game/ui_prompts.lua').read_text(encoding='utf-8-sig')
    progression=(ROOT/'src/game/progression.lua').read_text(encoding='utf-8')
    shared=[]
    for name in ('reward_update','draw_gift','modal_popup','draw_reward','choice_boxes'):
        shared.append(re.search(r'^function '+name+r'\(.*?(?=^function |\Z)',progression,re.M|re.S)[0])
    helpers=(HERE/'reward_helpers.lua').read_text(encoding='utf-8')
    helpers=helpers[helpers.index('function collect_cell'):]
    return '\n'.join((HERE/name).read_text(encoding='utf-8') for name in names)+'\n'+prompts+'\n'+helpers+'\n'+'\n'.join(shared)+'\n'+(
        ROOT/'src/game/level5.lua').read_text(encoding='utf-8')+'\n'+(HERE/'render.lua').read_text(encoding='utf-8')

def fixture_source(render=False):
    code=source()
    if render=='full':return code
    if render:
        code=code.replace((HERE/'handoff.lua').read_text(encoding='utf-8'),'')
    else:
        blocks=re.split(r'(?=^function \w+\()',code,flags=re.M)
        for i,block in enumerate(blocks[1:],1):
            name=re.match(r'function (\w+)',block)[1]
            if name.startswith(('draw_','industrial_')) or name in {'ui_text','lab_robot','robot_pose','blast','fifth_draw','fifth_world','fifth_hud','fifth_swarm','fifth_full_map','fifth_cannon_draw','_draw'}:
                if '\nend' in block:
                    end=block.rfind('\nend')+4
                else:
                    end=block.find('\n')
                blocks[i]='function '+name+'(...) end\n'+block[end:].lstrip('\n')
        code=''.join(blocks)
    return code

def build(fixture='',output=None,render=False):
    path=output or ROOT/'tmp/level5/standalone-prototype.p8'
    path.parent.mkdir(parents=True,exist_ok=True)
    text=HEADER+(fixture_source(render) if fixture else source())+'\n'+fixture+'\n'+(HERE/'art.p8data').read_text()+'\n'+(HERE/'audio.p8data').read_text()
    path.write_text(text,encoding='utf-8',newline='\n')
    return path

def run_fixture(name,fixture,timeout=30,render=False):
    tmp=ROOT/'tmp/level5';tmp.mkdir(parents=True,exist_ok=True)
    home=tmp/'pico-home';home.mkdir(exist_ok=True)
    path=build(fixture,tmp/(name+'.p8'),render)
    result=subprocess.run([str(runtime()),'-x',str(path),'-root_path',str(tmp),'-home',str(home)],cwd=tmp,capture_output=True,timeout=timeout)
    log=(result.stdout+result.stderr).decode(errors='replace')
    (tmp/(name+'.log')).write_text(log,encoding='utf-8')
    if 'INFO: PASS:' not in log:
        print(log[-2500:])
        raise RuntimeError(name+' failed')
    print('\n'.join(re.findall(r'INFO: (?:PASS|RESULT)[^\r\n]*',log)))
    return log

if __name__=='__main__':
    import sys
    if '--prototype' in sys.argv:print(build())
    else:subprocess.run([sys.executable,str(ROOT/'src/tools/build_game.py')],cwd=ROOT,check=True)
