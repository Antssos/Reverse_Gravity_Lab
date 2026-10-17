import re
from pathlib import Path
from reuse_game_logic import replace_function

def source(src):
    game=(src/'game/level5.lua').read_text()
    game=game[:game.index('function _init()')]
    game=replace_function(game,'third_fail','')
    game=replace_function(game,'fifth_default_run','')
    game=game.replace('run=entry.run or fifth_default_run(entry.profile)','run=entry.run or run\n if not entry.run then run.done[4]=true run.capacity=50 run.bounce=true run.deploy=true end')
    game=game.replace('boss_route={{98,34},{69,40},{48,55},{40,76},{48,97},{69,112},{98,118}}','boss_route=dialog_rows("98|34;69|40;48|55;40|76;48|97;69|112;98|118")')
    game=game.replace('local pages={\n  intro={{"Dr.Red","Back in my lab?\\nYou brought a\\nscrap heap to war.",8,96},\n   {"WALLE","EVE. I\'m here.\\nI\'ll shut him down.",10,0}},\n }\n fifth_pages=pages[kind]', 'fifth_pages=dialog_rows("Dr.Red|Back in my lab?\\nYou brought a\\nscrap heap to war.|8|96;WALLE|EVE. I\'m here.\\nI\'ll shut him down.|10|0")')
    game=game.replace('emitter_disabled={0,0}','emitter_disabled=split("0,0")')
    game=game.replace('if port then tx=lab.ports[port].x ty=lab.ports[port].y end','if port then local target=lab.ports[port] tx=target.x ty=target.y end')
    game=game.replace('fifth_deploy(false)','')
    # Settings are always present in the integrated cartridge.
    game=game.replace('setting_value and setting_value(6) or 1','setting_value(6)')
    game=game.replace('run.done=run.done or {} run.picked=run.picked or {}','')
    game=game.replace('run.seen=run.seen or {} run.expired=run.expired or {}','')
    game=game.replace('lab_layout() lab.lift=', 'fifth_solid_cache=nil lab_layout() lab.lift=')
    game=game.replace('stage=5 state="play" frame=0 gravity=fifth_entry.gravity','reload(0,0,0x3000) reload(0x3100,0x3100,0x1200) third_resources_ready=nil\n stage=5 state="play" frame=0 gravity=fifth_entry.gravity')
    game=game.replace('start_fifth({profile=stat(6)})','reload(0,0,0x3000) motifs_ready=nil portraits_ready=nil run=nil start_round()')
    game=game.replace('fifth_cells()','step_projectiles(batteries,false)')
    game=game.replace('local a,d=fifth_key(4),fifth_key(7)','')
    game=game.replace('fifth_deploy(false) lab_camera()','lab_camera()')
    game=game.replace('for b in all(fifth_solids()) do b.previous_x=b.x b.previous_y=b.y end','local m=lab.platforms[3] m.previous_x=m.x\n lab.lift.previous_y=lab.lift.y')

    game=game.replace('player=new_player(fifth_entry.x,fifth_entry.y or lab.platforms[1].y-16)','local floor=lab.platforms[1] player=new_player(fifth_entry.x,fifth_entry.y or floor.y-16)')
    game=game.replace('run.seen["fifth_"..fifth_story]=true','run.seen.fifth_intro=true')
    game=game.replace('if fifth_on_complete then fifth_on_complete(run) end','')
    game=game.replace('lab.pits={{x=8,y=lab.height-8,w=176,h=8},{x=8,y=0,w=176,h=8}}','lab.pits=fifth_pits() fifth_solid_cache=lab_solids()')
    game=game.replace('all({4,7,9,19,22,26,44})','all(split("4,7,9,19,22,26,44"))')
    game+='\nfunction fifth_pits() return {{x=8,y=lab.height-8,w=176,h=8},{x=8,y=0,w=176,h=8}} end\n'

    ability=(src/'level5/abilities.lua').read_text()
    ability=replace_function(ability,'deployed_move','')
    ability=replace_function(ability,'fifth_cells','')
    render=(src/'level5/integrated_render.lua').read_text()
    game=game.replace('lab_camera()\n if not keep_music', 'lab_camera() fifth_cache()\n if not keep_music')
    game=game.replace('step_particles(sparks,0)\n lab_camera()','step_particles(sparks,0)')
    ending=(src/'data/ending_assets.lua').read_text()+'\n'+(src/'game/ending_presentation.lua').read_text()
    ending=ending.replace('local inks={0,15,10,8,12}', 'local inks=split("0,15,10,8,12")').replace('row..=', 'row=row..')
    code=game+'\n'+ability+'\n'+render+'\n'+ending
    code=replace_function(code,'fifth_key','')
    code=re.sub(r'fifth_key\((\d+)\)',r'key_pressed(\1,\1)',code)
    # Reward dialogs also synchronize literal keys after consuming an input frame.
    code=code.replace('fifth_keys={} for k','for k').replace('fifth_keys[','_ENV[')

    for name in ('fifth_support','fifth_deploy'):code=replace_function(code,name,'')
    code=code.replace('fifth_deploy(s)','deploy_update()').replace('fifth_full_map()','fifth_world(128/lab.height)')
    code=code.replace('fifth_ui_age=0','fifth_ui_age=0 deploy_s=stat(28,22)')
    code=code.replace('local fire=key_pressed(44,44)','local fire=deployed and key_pressed(44,"jump_before")')
    code=code.replace('local f,s,w,p=key_pressed(9,9),key_pressed(22,22),key_pressed(26,26),key_pressed(19,19)','local f,w,p=key_pressed(9,9),key_pressed(26,26),key_pressed(19,19)')
    code=code.replace('local f,s,w=key_pressed(9,9),key_pressed(22,22),key_pressed(26,26)','local f,w=key_pressed(9,9),key_pressed(26,26)')


    original=re.search(r'function fifth_projectiles\(\).*?\nend',code,re.S)[0]
    block=original.replace('local solids=fifth_solids()','local solids=fifth_solid_cache local g=level.battery_g*gravity').replace('integrate(b,0,level.battery_g*gravity,0.25)','fifth_integrate(b,g,0.25)')

    block=block.replace('for s in all(solids) do','if step==4 then for s in all(solids) do').replace('if removed then break end','end\n   if removed then break end')

    code=code.replace(original,block.replace('overlap(','fifth_touch('))
    code+='\nfifth_touch=overlap fifth_integrate=integrate\n'

    for old,new in [('fifth_solids','lab_solids'),('fifth_hurt','contact_hurt'),('fifth_flip','third_flip')]:
        code=replace_function(code,old,'')
        code=code.replace(old+'(',new+'(')
    return code


def debug_init(lua,body,translator,aliases):
    """Use the shipped command executor for small preview entry programs."""
    import json
    from pack_cold import Body
    from pack_calculations import PURE
    from pack_pixels import ALPHABET
    from pack_level3_resources import compress
    translated=translator(lua,'function _init()\n'+body+'\nend\n')
    start=translated.index('function _init()')+len('function _init()')
    end=translated.index('\nend',start)
    PURE.update(aliases.values())
    program=Body(translated[start:end],[]);program.block()
    if program.p.peek():raise ValueError('Uncompiled preview entry')
    data=compress('`'.join(':'.join(str(v) for v in row) for row in program.rows))
    base=json.loads(re.search(r'_sb=("(?:\\.|[^"\\])*")',lua)[1])
    defs=json.loads(re.search(r'_sd=("(?:\\.|[^"\\])*")',lua)[1])
    from pack_scripts import encode_symbol,decode_symbols
    definitions=list(decode_symbols(defs))
    stream=[base.index(c) for c in data]
    for j in range(0,len(definitions),2):
        pair=(definitions[j],definitions[j+1]);value=len(base)+j//2
        out=[];i=0
        while i<len(stream):
            if i+1<len(stream) and tuple(stream[i:i+2])==pair:out.append(value);i+=2
            else:out.append(stream[i]);i+=1
        stream=out
    encoded='$'+''.join(encode_symbol(i) for i in stream)
    entry='function _init() '+aliases['execute']+'('+json.dumps(encoded,ensure_ascii=False)+') end\n'
    a=lua.index('function _init()');b=lua.index('function '+aliases.get('start_round','start_round')+'()',a)
    return lua[:a]+entry+lua[b:]
