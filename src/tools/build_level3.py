"""Build the standalone placeholder level using the baseline shared physics."""
from pathlib import Path
import re
import os

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'src'
HEADER = 'pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'

def runtime():
    candidates = [Path(os.environ.get('PICO8_EXE', 'pico-8/pico8.exe')),
                  ROOT / 'pico-8/pico8.exe', ROOT.parent.parent / 'pico-8/pico8.exe']
    return next((p.resolve() for p in candidates if p.is_file()), candidates[1])

def shared():
    first = (SRC / 'game/level1.lua').read_text(encoding='utf-8-sig')
    names = ['overlap','draw_drone','draw_portrait','menu_continue','die','draw_death','new_player', 'player_input', 'player_animation', 'spawn_battery',
             'explosion_start','draw_explosion','blast','touch', 'choose_type', 'integrate', 'integrate_y', 'fill_box',
             'draw_speech','dialogue_page','ui_text','charge_bars', 'draw_charge','robot_pose','burst','step_particles','crusher_box','draw_crusher']
    parts = [first[:first.index('ports=')]]
    parts.append((SRC/'game/ui_prompts.lua').read_text(encoding='utf-8-sig'))
    for name in names:
        start = first.index('function ' + name + '(')
        match = re.search(r'\nfunction ', first[start + 1:])
        end = start + 1 + match.start() if match else len(first)
        parts.append(first[start:end])
    return '\n'.join(parts)

def audio():
    text = (ROOT / 'music/bgm/part3/retrogressive_game_v1.p8').read_text()
    sounds = text.split('__sfx__\n')[1].split('\n__music__')[0].strip().splitlines()
    music = text.split('__music__\n')[1].strip().splitlines()
    # Keep music slots exactly as authored. Relocate gameplay SFX outside them.
    effects = (SRC / 'data/audio.p8data').read_text().split('__sfx__\n')[1].split('\n__music__')[0].strip().splitlines()
    used = set()
    for row in music:
        for i in range(0, 6, 2):
            n = int(row.split()[1][i:i+2], 16)
            if n < 64:
                used.add(n)
    free = [n for n in range(64) if n not in used]
    mapping = dict(zip([16, 17, 18, 21, 23], free[-5:]))
    sounds += ['0' * 168] * (64 - len(sounds))
    assert 58 not in used and 58 not in mapping.values()
    from radio_audio import scan_row
    assert 5 in free and 5 not in mapping.values()
    sounds[5] = scan_row()
    sounds[58] = effects[60]
    for old, new in mapping.items():
        sounds[new] = effects[old]
    from achievement_audio import with_achievement
    return with_achievement('\n__sfx__\n' + '\n'.join(sounds) + '\n__music__\n' + '\n'.join(music) + '\n'), mapping, used

def build():
    data, mapping, _ = audio()
    from bake_warehouse_dialogue import bake as dialogue_art
    code = (SRC/'game/resource_decode.lua').read_text()+'\n'+shared() + '\n' + (SRC/'game/industrial.lua').read_text() + '\n' + (SRC/'game/level3_art.lua').read_text() + '\n' +dialogue_art()+'\n'+(SRC/'game/warehouse_story.lua').read_text()+'\n'+(SRC/'game/level4.lua').read_text()+'\n'+(SRC / 'game/progression.lua').read_text(encoding='utf-8')+'\n'+(SRC / 'game/level3.lua').read_text(encoding='utf-8')
    code=code.replace('function _update()', 'function base_update()').replace('function _draw()', 'function base_draw()')+'\nfunction _update() iteration_update() end\nfunction _draw() iteration_draw() end\n'
    for old, new in mapping.items():
        code = re.sub(r'\bsfx\(' + str(old) + r',', f'sfx({new},', code)
    art=(SRC/'data/level3_art.p8data').read_text()
    return HEADER + code + '\n' + art + '\n' + data

if __name__ == '__main__':
    import sys,subprocess
    if '--resources-only' in sys.argv:
        from build_level3_art import bake
        bake(runtime())
        out=ROOT/'tmp/level3-resources.p8'
        out.write_text(build(),encoding='utf-8',newline='\n')
        print(out)
    else:
        subprocess.run([sys.executable,str(SRC/'tools/build_game.py')],check=True)
