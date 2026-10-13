from pathlib import Path
import subprocess
root=Path(__file__).resolve().parents[2]; src=root/'src';tmp=root/'tmp'
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
ui=first[first.index('function ui_text'):]
lab=(src/'game/level2.lua').read_text(encoding='utf-8-sig')
player=first[first.index('function new_player('):first.index('\nfunction player_input(')]
spawn=first[first.index('function spawn_battery('):first.index('\nfunction fire(')]
code=first[:first.index('ports=')]+spawn+'\n'+lab[:lab.index('function start_lab()')]+'function lab_camera() end\n'+player+'\n'+lab[lab.index('function start_lab()'):lab.index('function lab_camera()')]+lab[lab.index('function update_lab()'):lab.index('function lab_robot()')]+ui+(src/'data/lab_dialogue_data.lua').read_text()+(src/'game/lab_dialogue.lua').read_text()
checks=(src/'tests/briefing_checks.lua').read_text()
# Avoid one extra update after the final radio page; speech always has a successor.
cart=tmp/'briefing-check.p8'
cart.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+code+checks+'\n'+(src/'data/art.p8data').read_text(),encoding='utf-8')
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(cart)],cwd=tmp,capture_output=True,timeout=20)
log=(r.stdout+r.stderr).decode(errors='replace');(tmp/'briefing-check-output.txt').write_text(log)
print(next((line for line in log.splitlines() if 'PASS:' in line),log[:1000]))
if 'PASS:' not in log: raise SystemExit(1)
