"""Check P shortcuts against actual level entry/update functions in native PICO-8."""
from pathlib import Path
import re, subprocess
root=Path(__file__).resolve().parents[2]; src=root/'src'; tmp=root/'tmp'
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
parts=[]
for name in ['new_player','spawn_battery','start_round','_update','begin_accident','update_camera']:
    start=first.index('function '+name+'(')
    match=re.search(r'\nfunction ',first[start+1:])
    end=start+1+match.start() if match else len(first)
    parts.append(first[start:end])
code=first[:first.index('ports=')]+'\n'.join(parts)
code+='\n'+(src/'game/level2.lua').read_text()+'\n'+(src/'tests/skip_checks.lua').read_text()
cart=tmp/'skip-test.p8'
cart.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+code)
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(cart)],capture_output=True,timeout=15)
log=(r.stdout+r.stderr).decode(errors='replace')
(tmp/'skip-test-output.txt').write_text(log)
print(log)
if 'PASS:' not in log:raise SystemExit(1)
