"""Run native PICO-8 acceptance checks for the lab with a small isolated fixture."""
from pathlib import Path
import re, subprocess
ROOT=Path(__file__).resolve().parents[2]
src, tmp=ROOT/'src', ROOT/'tmp'
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
parts=[]
for name in ['new_player','player_input','player_animation','spawn_battery','fire','step_particles','fill_box','touch','choose_type','integrate','integrate_y','burst','robot_pose','charge_bars','draw_charge','ui_text','crusher_box','draw_crusher']:
    start=first.index('function '+name+'(')
    match=re.search(r'\nfunction ',first[start+1:])
    end=start+1+match.start() if match else len(first)
    parts.append(first[start:end])
core=first[:first.index('ports=')]+ '\ndeath_lines={"was destroyed.","was chopped up.","was shredded to bits."}\n'
core+=(src/'data/assets.lua').read_text()+(src/'game/industrial.lua').read_text()+'\n'.join(parts)+(src/'game/level2.lua').read_text(encoding='utf-8')
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
cart=tmp/'level2-test.p8'
cart.write_text(head+core+(src/'tests/lab_checks.lua').read_text()+'\n'+(src/'data/art.p8data').read_text()+'\n'+(src/'data/audio.p8data').read_text(),encoding='utf-8',newline='\n')
result=subprocess.run([str(ROOT/'pico-8/pico8.exe'),'-x',str(cart)],cwd=tmp,capture_output=True,timeout=60)
log=(result.stdout+result.stderr).decode('utf-8',errors='replace')
(tmp/'level2-test-output.txt').write_text(log,encoding='utf-8')
print(log)
if 'PASS:' not in log: raise SystemExit(1)
