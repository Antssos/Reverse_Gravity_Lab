from pathlib import Path
import re
root=Path(__file__).resolve().parents[2];src=root/'src'
first=(src/'game/level1.lua').read_text(encoding='utf-8-sig')
parts=[]
for name in ['menu_continue','draw_death','draw_portrait','draw_speech','dialogue_page','new_player','player_input','player_animation','spawn_battery','step_particles','fill_box','touch','choose_type','integrate','integrate_y','burst','robot_pose','charge_bars','draw_charge','ui_text','crusher_box','draw_crusher']:
 start=first.index('function '+name+'(')
 match=re.search(r'\nfunction ',first[start+1:])
 end=start+1+match.start() if match else len(first)
 parts.append(first[start:end])
core=first[:first.index('ports=')]+ '\ndeath_lines={"was destroyed.","was chopped up.","was shredded to bits."}\n'
core+=(src/'data/assets.lua').read_text()+(src/'game/industrial.lua').read_text()+'\n'.join(parts)+(src/'game/level2.lua').read_text(encoding='utf-8')
core+='\n'+(src/'data/lab_dialogue_data.lua').read_text(encoding='utf-8')+'\n'+(src/'game/lab_dialogue.lua').read_text(encoding='utf-8')
core+='''
function load_third_resources() end
function start_third() state="third" end
function _init()
 poke(0x5f2d,1) start_lab() music(7,0,7)
end
function _update() update_lab() end
function _draw() draw_lab() end
'''
head='pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'
(src/'carts/level2_preview.p8').write_text(head+core+'\n'+(src/'data/art.p8data').read_text()+'\n'+(src/'data/audio.p8data').read_text(),encoding='utf-8',newline='\n')
