"""Native tests against the exact built standalone cart, with input-only bots."""
from pathlib import Path
import subprocess
import re
import argparse
import build_level3 as build

ROOT = build.ROOT
TMP = ROOT / 'tmp'
TMP.mkdir(exist_ok=True)

def run(name, fixture, timeout=25):
    cart = TMP / (name + '.p8')
    text = build.build()
    lua, rest = text.split('\n__gfx__', 1)
    cart.write_text(lua + '\n' + fixture + '\n__gfx__' + rest, encoding='utf-8', newline='\n')
    try:
        result = subprocess.run([str(build.runtime()), '-x', str(cart), '-windowed', '1', '-root_path', str(TMP)],
                                cwd=TMP, capture_output=True, timeout=timeout)
        log = (result.stdout + result.stderr).decode(errors='replace')
    except subprocess.TimeoutExpired as exc:
        log = (exc.stdout or b'').decode(errors='replace') + '\nTIMEOUT'
    (TMP / (name + '.log')).write_text(log, encoding='utf-8')
    print(log)
    if 'PASS:' not in log:
        raise RuntimeError(name + ' failed; see ' + str(TMP / (name + '.log')))

def capacity():
    text = build.build()
    lua = text.split('__lua__\n')[1].split('\n__gfx__')[0]
    probe = re.sub(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'', '""', lua)
    probe += '\n' + 'limit_probe=0\n' * 3000
    path = TMP / 'level3-token-count.p8'
    path.write_text(build.HEADER + probe, encoding='utf-8')
    try:
        p = subprocess.run([str(build.runtime()), '-x', str(path)], capture_output=True, timeout=3)
        log = (p.stdout + p.stderr).decode(errors='replace')
    except subprocess.TimeoutExpired as exc:
        log = (exc.stdout or b'').decode(errors='replace')
    (TMP / 'level3-token-count.log').write_text(log)
    match = re.search(r'(\d+)\s*/\s*8192\s+tokens', log)
    if not match:
        raise RuntimeError(log)
    count = int(match[1]) - 9000
    assert count <= 8192 and len(lua) <= 65535
    _, mapping, used = build.audio()
    assert not used.intersection(mapping.values())
    print(f'PASS: {count}/8192 tokens; {len(lua)}/65535 chars; music slots {sorted(used)}; SFX {mapping}')

def smoke():
    bot = (ROOT / 'src/tests/level3_natural.lua').read_text().split('function _init()')[0]
    fixture = PRELUDE + bot + '''
function _init() poke(0x5f2d,1) start_third() phase=0 real_ticks=0 peak_cpu=0 end
function _update()
 bot_tick() update_third() real_ticks+=1 peak_cpu=max(peak_cpu,stat(1))
 if real_ticks==60 then sfx(63,3) end
 if real_ticks==61 then
  check(stat(49)==63 and stat(57),"native SFX channel 3 and playing music")
  for ch=46,48 do check(stat(ch)>=8 and stat(ch)<=21,"music channels retain original slots") end
 end
 if real_ticks==90 then
  for i=1,2410 do bot_tick() update_third() end
  check(state=="play","runtime state="..state.." reason="..(fail_reason or "").." phase="..phase.." player="..player.x..","..player.y)
 end
end
function _draw()
 draw_third()
 if real_ticks==90 then
  for y=0,127 do
   local row=""
   for x=0,127 do row=row..sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
   printh(row,"screen.txt",y==0)
  end
  printh("PASS: native update/draw, peak update cpu "..peak_cpu)
  extcmd("shutdown")
 end
end
'''
    run('level3-smoke', fixture, timeout=12)
    from PIL import Image
    palette = ['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8',
               'ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
    rows = (TMP / 'screen.txt').read_text().splitlines()
    image = Image.new('RGB', (128,128))
    image.putdata([tuple(bytes.fromhex(palette[int(c,16)])) for row in rows for c in row])
    image.resize((512,512), Image.Resampling.NEAREST).save(TMP / 'level3-native.png')

def platform_performance():
    fixture = PRELUDE + '''
function _init()
 poke(0x5f2d,1) start_third() slots={} missiles={} bombs={} batteries={}
 local top=movers[1] gravity=-1
 player.x=top.x+top.w-player.w player.y=top.y+top.h
 player.vx=0 player.vy=0 player.grounded=true player.ride=top
 perf_ticks=0 peak_cpu=0
end
function _update()
 third_transport() third_move() perf_ticks+=1 peak_cpu=max(peak_cpu,stat(1))
 if perf_ticks==320 then
  check(state=="play" and player.ride==movers[1],"upper-right rider remains stable")
  check(peak_cpu<0.8,"upper-right rider stays within frame budget: "..peak_cpu)
  printh("PASS: upper-right platform peak cpu "..peak_cpu) extcmd("shutdown")
 end
end
function _draw() draw_third() end
'''
    run('level3-platform-performance', fixture, timeout=20)

def second_capacity():
    text = (ROOT / 'src/practice.p8').read_text(encoding='utf-8')
    start = text.index('function _init()')
    end = text.index('function start_round()', start)
    fixture = '''function _init()
 start_lab() charge=19
 spawn_battery(3,{x=player.x+8,y=player.y+8,dir=1}) lab_batteries()
 assert(charge==20) printh("PASS: compiled level2 capacity clamps") extcmd("shutdown")
end
'''
    cart = TMP / 'level2-compiled-capacity.p8'
    cart.write_text(text[:start] + fixture + text[end:], encoding='utf-8')
    result = subprocess.run([str(build.runtime()), '-x', str(cart)], capture_output=True, timeout=12)
    log = (result.stdout+result.stderr).decode(errors='replace')
    (TMP / 'level2-compiled-capacity.log').write_text(log)
    print(log)
    assert 'PASS:' in log

def windows():
    bot = (ROOT / 'src/tests/level3_natural.lua').read_text().split('function _init()')[0]
    fixture = PRELUDE + bot + '''
function _init()
 for seed in all({1,7,42}) do
  start_third(seed) phase=0 local last=nil local lower=false local upper=false
  for i=1,3100 do
   bot_tick() update_third()
   check(state=="play","seed opening survives")
   if eva then
    if last then check(abs(eva.x-last.x)<=1.21 and abs(eva.y-last.y)<=1.21,"seed eva no teleport") end
    for b in all(third_solids()) do
     if overlap(eva,b) then printh("eva collision frame "..frame.." eva "..eva.x..","..eva.y.." solid "..b.x..","..b.y) end
     check(not overlap(eva,b),"seed eva obstacle collision")
    end
    last={x=eva.x,y=eva.y}
    if eva.y>174 then lower=true end if eva.y<62 then upper=true end
   end
   if frame>=3000 then break end
  end
  check(lower and upper and deposited>=40,"seed alternate gravity collection window")
  printh("seed "..seed.." opening/window delivered "..deposited)
 end
 printh("PASS: three seed openings and eva transit windows") extcmd("shutdown")
end
'''
    run('level3-windows', fixture, timeout=30)

PRELUDE = '''
local native_stat=stat
keys={}
stat=function(n,k) if n==28 then return keys[k] or false end return native_stat(n,k) end
btnp=function() return false end
function tick(n) for i=1,n do update_third() end end
function check(v,name) if not v then printh("FAIL: "..name) extcmd("shutdown") assert(false,name) end end
'''

CONTRACTS = PRELUDE + '''
function _init()
 start_third() check(player.w==16 and player.h==16,"player dimensions")
 local b={x=0,y=0,vx=0,vy=-level.jump} local peak=0
 for i=1,100 do integrate(b,0,level.player_g,0.25) peak=min(peak,b.y) end
 check(-peak>32 and -peak<32.1,"native fixed-point jump")
 printh("jump apex "..(-peak))
 for k=1,3 do
  start_third() local a=spawn_battery(k,{x=80,y=60,dir=1})
  local c={x=a.x,y=a.y,vx=a.vx,vy=a.vy}
  for i=1,4 do integrate(a,0,level.battery_g,0.25) integrate(c,0,level.battery_g,0.25) end
  check(a.x==c.x and a.y==c.y and a.vy==c.vy,"identical integration")
  local vx=a.vx local vy=a.vy third_flip()
  check(a.vx==vx and a.vy==vy,"reversal preserves projectile velocity")
  integrate(a,0,-level.battery_g,0.25) check(a.vy<vy,"reversal acceleration")
 end
 start_third() charge=19
 local b=spawn_battery(3,{x=player.x+8,y=player.y+8,dir=1})
 step_projectiles(batteries,false) check(charge==20 and #batteries==0,"19 clamps to 20")
 charge=3 third_hurt() check(charge==0 and state=="play","3 to 0 survives")
 third_hurt() check(state=="play" and charge==0,"immunity")
 player.immune=0 charge=2 third_hurt() check(state=="dead","2 dies")
 start_third() charge=0 third_hurt() check(state=="dead","zero dies")
 start_third() charge=3 third_hurt()
 for i=1,29 do keys={} update_third() end
 check(player.immune==1,"29 immune ticks")
 keys={} update_third() check(player.immune==0,"one second immunity expires")
 for g in all({1,-1}) do
  for cells in all({0,20}) do
   start_third() gravity=g charge=cells
   eva={x=80,y=60,w=10,h=6,next=30,dir=1,route="patrol"} local friend=eva
   player.x=80 player.y=60
   local bomb=spawn_battery(1,{x=85,y=63,dir=1})
   del(batteries,bomb) bomb.vx=0 bomb.vy=0 add(bombs,bomb)
   step_projectiles(bombs,true)
   check(#bombs==0 and #flashes==1,"bomb explodes on Eva")
   check(eva==friend and state=="play" and charge==cells and player.immune==0,"Eva contact protects both Eva and overlapping player")
   frame=30 eva_update() check(#batteries==1,"Eva keeps supplying batteries after bomb impact")
  end
 end
 start_third() frame=900 aircraft_update() dialog=nil
 check(eva.y==52 and eva.x>=28 and eva.x<=30,"Eva starts on red horizontal route")
 local min_x=eva.x local max_x=eva.x local launches=0
 for i=1,700 do
  frame+=1 gravity=i<350 and 1 or -1
  third_transport() eva_update()
  check(eva.y==52,"Eva route is independent of gravity")
  min_x=min(min_x,eva.x) max_x=max(max_x,eva.x)
 end
 check(min_x<=29 and max_x>=205,"Eva covers red line in both directions")
 check(#batteries==46,"Eva fires twice per second")
 for shot in all(batteries) do check(shot.vx>0,"Eva always fires batteries right") end
 cam_x=0 cam_y=0 eva.x=100 eva.y=52 eva.waiting=true draw_third()
 check(pget(100,52)==7 and pget(100,46)==1,"Eva is white without waiting label")
 local real_eva_update=eva_update
 for which=1,2 do
  start_third() local enemy=slots[which].craft
  eva={x=enemy.x,y=enemy.y,w=10,h=6,dir=1,next=9999}
  eva_update=function() end
  local friend=eva aircraft_update()
  check(eva==friend and slots[which].craft==nil and slots[which].age==300,"Eva collision destroys enemy only")
  check(charge==5,"Eva drone kill awards five cells")
 end
 eva_update=real_eva_update
 for initial in all({0,18,20}) do
  start_third() charge=initial local enemy=slots[1].craft
  destroy_craft(enemy)
  check(charge==min(20,initial+5),"drone kill adds five cells capped at twenty")
  destroy_craft(enemy)
  check(charge==min(20,initial+5),"same drone cannot award twice")
  destroy_craft(slots[2].craft)
  check(charge==min(20,initial+10),"each enemy slot awards independently")
 end
 start_third() local defeated=slots[1].craft charge=0 third_hurt() destroy_craft(defeated)
 check(state=="dead" and charge==-3,"kill reward cannot reverse fatal damage")
 start_third() local a=slots[1].craft destroy_craft(a)
 for i=1,299 do frame+=1 aircraft_update() end
 check(slots[1].craft==nil and slots[2].craft!=nil,"independent respawn")
 frame+=1 aircraft_update() check(slots[1].craft!=nil and #craft_list()==2,"10 second replacement")
 start_third() frame=599 aircraft_update() check(dialog==nil,"no missile event")
 frame=600 aircraft_update() check(dialog==nil,"no missile dialogue at 20s")
 third_dialog({"pause test"})
 local n=frame local x=slots[1].craft.x tick(40)
 check(frame==n and slots[1].craft.x==x,"modal pauses all clocks")
 dialog=nil frame=900 aircraft_update() check(eva!=nil and dialog!=nil,"eva 30s")
 start_third() radio={text="test",life=30,x=20,y=20} keys={} tick(1)
 check(frame==1 and radio.life==29,"ordinary radio does not pause")
 start_third() deposited=200 player.x=gate.x player.y=52-16 player.grounded=true
 third_hurt() third_interact() check(state=="dead","fatal before gate")
 start_third() charge=20 player.x=gate.x player.y=gate.y+gate.h player.grounded=true
 third_interact() check(charge==0 and deposited==20 and state=="play","green terminal accepts delivery")
 deposited=200 third_interact() check(state=="end","green terminal is also exit")
 start_third() keys={[19]=true} tick(1) check(deposited==200 and state=="play","p does not exit")
 start_third() local c=slots[1].craft launch_bomb(c) local a=bombs[1]
 local b=spawn_battery(1,{x=c.x+c.w/2,y=c.y+c.h+6,dir=c.dir})
 check(a.vx==b.vx and a.vy==b.vy,"bomb uses shared launcher")
 for g in all({1,-1}) do
  for y in all({0,40,80,160}) do
   for direction in all({1,-1}) do
    start_third() gravity=g
    local c=slots[2].craft c.y=y c.dir=direction slots[1].craft=nil
    player.x=-100 player.y=-100 launch_bomb(c)
    local shot=bombs[1]
    check(shot.x+shot.w<c.x and shot.vx<0,"vertical drone fires left outside its body")
    for i=1,60 do
     c.y=mid(c.lo,c.y+c.dir*0.45,c.hi)
     step_projectiles(bombs,true)
     check(slots[2].craft==c,"right drone survives its own launch in either gravity")
    end
   end
  end
 end
 start_third() gravity=-1 player.vx=2 player.vy=-3 third_flip()
 check(player.vx==2 and player.vy==-3,"player velocity retained")
 check(flip_cooldown==30,"one second reversal cooldown")
 third_flip() check(gravity==1,"cooldown prevents second reversal")
 start_third() frame=585 aircraft_update()
 check(radio==nil,"no missile warning")
 local original=slots[1].craft destroy_craft(original) slots[1].age=30
 check(slots[2].craft!=nil,"warning does not replace other slot")
 start_third() check(spawn_missile==nil and step_missiles==nil and eva==nil and frame==0 and charge==0,"whole-round reset")
 frame=30000 slots[1].next=30060 slots[2].next=30090 keys={} tick(1)
 check(frame==15001 and slots[1].next==15060 and slots[2].next==15090,"long-run deadlines avoid number wrap")
 printh("PASS: contracts") extcmd("shutdown")
end
'''

AIRCRAFT_CLEARANCE = PRELUDE + '''
function _init()
 start_third() local first=slots[1].craft local second=slots[2].craft
 slots[1].next=9999 slots[2].next=9999
 for i=1,1250 do
  frame=1000+i third_transport() aircraft_update()
  check(slots[1].craft==first and slots[2].craft==second,"three patrol cycles avoid platform crashes")
  for craft in all(craft_list()) do
   for solid in all(third_solids()) do check(not overlap(craft,solid),"all live aircraft clear every map solid") end
  end
 end
 start_third() frame=900 aircraft_update() dialog=nil
 for i=1,1000 do
  frame+=1 third_transport() eva_update()
  for solid in all(third_solids()) do check(not overlap(eva,solid),"Eva patrol also clears moving and fixed platforms") end
 end
 start_third() local c=slots[1].craft local lift=movers[3]
 lift.y=72 lift.wait=0 lift.dir=-1
 player.x=84 player.y=56 player.grounded=false player.ride=nil
 local clock=lift.clock local x=c.x
 third_transport() frame=1001 slots[1].next=9999 aircraft_update()
 check(lift.clock==clock and c.x==x,"blocked platform also pauses crossing-drone phase")
 start_third() local enemy=slots[2].craft enemy.x=180 enemy.y=48
 slots[1].next=9999 slots[2].next=0 frame=1001 aircraft_update()
 check(slots[2].craft==nil and slots[2].age==300 and charge==5 and #flashes==1 and #bombs==0,"fixed-platform impact destroys drone before firing and awards once")
 start_third() enemy=slots[2].craft enemy.y=122 movers[2].x=150
 slots[2].next=9999 frame=1001 aircraft_update()
 check(slots[2].craft==nil and slots[2].age==300 and charge==5,"moving-platform impact destroys drone")
 for i=1,300 do frame=1001+i aircraft_update() end
 check(slots[2].craft!=nil and slots[2].craft!=enemy,"platform-crashed drone respawns after ten seconds")
 printh("PASS: synchronized patrol and platform impacts") extcmd("shutdown")
end
'''

MAP_LAYOUT = PRELUDE + '''
function _init()
 start_third()
 check(third.width==256 and third.height==192,"map is 256x192")
 check(third.wall==4,"boundary wall thickness")
 check(walls[1].x==0 and walls[1].w==4 and walls[1].h==192,"left wall meets boundary")
 check(walls[2].x==252 and walls[2].w==4 and walls[2].h==192,"right wall meets boundary")
 check(walls[3].x==0 and walls[3].y==188 and walls[3].w==80 and walls[3].h==4,"left floor remains at original wall")
 check(walls[4].x==136 and walls[4].y==188 and walls[4].w==120 and walls[4].h==4,"right floor meets boundary")
 check(walls[3].x+walls[3].w==structures[2].x+structures[2].w,"bottom corner is filled flush with short wall")
 check(platforms[1].x==24 and platforms[1].y==146 and platforms[1].w==56,"birth roof extends across the shaded gap")
 check(player.x==30,"player spawn remains at original building")
 check(platforms[2].x==140 and platforms[2].y==164 and platforms[2].w==76,"lower roof follows pit")
 check(platforms[3].x==216 and platforms[3].y==48 and platforms[3].w==40,"right gate roof")
 check(platforms[4].x==24 and platforms[4].y==0 and platforms[4].w==56 and platforms[4].h==4,"upper fixed roof flush to top")
 check(#movers==3,"three moving platforms")
 local m=movers[1] local lower=movers[2] local lift=movers[3]
 check(m.w==32 and m.h==4 and m.y==0 and m.ceiling_only and m.speed==1,"upper mover is synchronized and underside-only")
 check(lower.w==32 and lower.h==4 and lower.y==122 and 146-lower.y==24,"birth roof to lower mover is 24px")
 check(m.lo==80 and m.hi==132 and m.hi+32==slots[2].craft.x,"upper mover ends clear of drone lane")
 check(platforms[5].x==176 and platforms[5].y==48 and platforms[5].w==40,"red-line ledge joins exit roof")
 check(platforms[6].x==platforms[3].x and platforms[6].w==platforms[3].w and platforms[6].y==0 and platforms[6].h==4,"exit ceiling matches roof width at map boundary")
 check(lower.x==112 and lower.lo==112 and lower.hi==132,"lower track starts at vertical track right edge")
 check(lower.lo==lift.x+lift.w and lower.hi+lower.w==slots[2].craft.x,"lower track touches vertical mover and leaves the vertical drone lane")
 check(lift.x==80 and lift.y==168 and lift.w==32 and lift.axis=="y" and lift.lo==20 and lift.hi==168 and lift.speed==1,"vertical mover aligns with upper start and keeps boundary clearance")
 local sync_ticks=0
 while lift.dir==-1 and sync_ticks<310 do third_transport() sync_ticks+=1 end
 check(sync_ticks==208 and lift.y==20 and m.x==80,"extended upper track stays synchronized with vertical endpoint")
 check(lift.y-player.h==4 and m.y+m.h==4,"synchronized platforms leave exactly one robot height")
 for i=1,800 do
  local direction=lift.dir third_transport()
  if direction==-1 and lift.dir==1 then
   check(lift.y==20 and m.x==80,"every vertical top arrival stays aligned")
  end
 end
 start_third() m=movers[1] lower=movers[2] lift=movers[3]
 for i=1,60 do
  local upper_x=m.x local lower_x=lower.x
  third_transport()
  check(abs(m.x-upper_x)==1 and abs(lower.x-lower_x)==1,"horizontal movers advance one visible pixel every tick")
 end
 start_third() m=movers[1] lower=movers[2] lift=movers[3]
 local travel=0
 while m.dir==1 and travel<160 do third_transport() travel+=1 end
 check(m.x==132 and m.dir==-1,"moving platform reaches right endpoint")
 local lift_travel=0
 while lift.dir==-1 and lift_travel<320 do third_transport() lift_travel+=1 end
 check(lift.y==20 and lift.dir==1,"vertical platform reaches safe top endpoint")
 check(m.hi+m.w==164 and slots[2].craft.x+slots[2].craft.w==176,"upper track and exit ledge leave full twelve-pixel drone lane")
 check(structures[1].x==24 and structures[1].w==4 and structures[1].y==4,"left building structure remains in place")
 check(structures[2].x==76 and structures[2].w==4 and structures[2].y==146 and structures[2].h==42,"short building wall moves right by 4px")
 check(structures[2].x+structures[2].w==lift.x,"short wall right edge meets vertical mover")
 check(platforms[1].x+platforms[1].w==lift.x,"extended roof fills gap up to vertical mover")
 check(structures[3].x==136 and structures[3].w==4 and structures[3].y==164 and structures[3].h==24,"pit right wall reaches floor")
 check(structures[4].x==216 and structures[4].w==4 and structures[4].y==48 and structures[4].h==120,"right wall includes missing corner")
 check(shredder.x==168 and shredder.y==160 and shredder.w==48 and shredder.x+shredder.w==216,"48px shredder touches right wall")
 check(slots[1].craft.axis=="x" and abs(slots[1].craft.x-(28+176*60/208))<0.01 and slots[1].craft.lo==28 and slots[1].craft.hi==204,"left drone starts at safe synchronized phase")
 check(slots[2].craft.axis=="y" and slots[2].craft.x==164 and slots[2].craft.x+slots[2].craft.w==176,"right drone right edge follows wall left edge")
 local lane={x=164,y=0,w=12,h=160}
 for s in all(platforms) do check(not overlap(lane,s),"drone lane clears every fixed platform") end
 for moving in all(movers) do
  if moving.axis=="x" then
   local sweep={x=moving.lo,y=moving.y,w=moving.hi-moving.lo+moving.w,h=moving.h}
   check(not overlap(lane,sweep),"drone lane clears full moving-platform sweep")
  end
 end
 check(slots[2].craft.hi+slots[2].craft.h==shredder.y,"drone lower endpoint stops above shredder")
 cam_x=128 cam_y=0 draw_third()
 check(pget(gate.x-cam_x,gate.y-cam_y)==11,"exit placeholder is green")
 check(charger==nil,"charger is merged into green exit")
 start_third() gravity=-1 player.x=228 player.y=20 player.vx=0 player.vy=0
 for i=1,40 do third_move() end
 check(state=="play" and player.grounded and player.y==4,"inverted player lands safely under exit ceiling")
 start_third() player.x=173 player.y=145 player.grounded=false third_move()
 check(state=="dead" and fail_reason=="shredded","shredder is lethal")
 start_third() player.x=90 player.y=170 player.grounded=false
 for i=1,30 do if state=="play" then third_move() end end
 check(state=="dead" and fail_reason=="lost in space","floor opening is lethal")
 start_third() local top=movers[1] gravity=-1
 player.x=top.x+top.w-player.w player.y=top.y+top.h player.vx=0 player.vy=0 player.grounded=true player.ride=top
 for i=1,320 do
  third_transport() third_move()
  check(cam_x==flr(cam_x) and cam_y==flr(cam_y),"upper-right rider camera stays on whole pixels")
  check(state=="play" and player.ride==top,"upper-right rider remains stable")
 end
 check(third_solids()==third_solids(),"static collision list is reused instead of allocated every query")
 for spec in all({{1,-1},{2,1},{2,-1},{3,1},{3,-1}}) do
  start_third() local ride=movers[spec[1]] gravity=spec[2]
  player.x=ride.x+8 player.y=gravity==1 and ride.y-player.h or ride.y+ride.h
  player.vx=0 player.vy=0 player.grounded=true player.ride=ride
  for i=1,640 do
   third_transport() third_move()
   check(state=="play","moving-platform rider stays in map "..spec[1].."/"..spec[2].." frame "..i.." "..(fail_reason or ""))
   check(player.y>=0 and player.y+player.h<=188,"moving-platform rider keeps collision box inside play space")
   for other in all(movers) do
    check(not overlap(player,other),"moving-platform rider never clips a platform "..spec[1].."/"..spec[2].." frame "..i)
   end
  end
 end
 start_third() local unsafe=movers[3] gravity=-1
 unsafe.x=112 unsafe.y=184 unsafe.hi=184 unsafe.dir=1 unsafe.wait=0
 player.x=unsafe.x+8 player.y=unsafe.y+unsafe.h player.grounded=true player.ride=unsafe
 third_transport() check(state=="dead" and fail_reason=="crushed out of map","unsafe inverted rider dies instead of clipping out")
 printh("PASS: new map layout") extcmd("shutdown")
end
'''

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--case', default='all')
    parser.add_argument('--seed', type=int, default=31415)
    args = parser.parse_args()
    if args.case in ('all', 'capacity'):
        capacity()
    if args.case in ('all', 'smoke'):
        smoke()
    if args.case in ('all', 'performance'):
        platform_performance()
    if args.case in ('all', 'second'):
        second_capacity()
    if args.case in ('all', 'windows'):
        windows()
    if args.case in ('all', 'contracts'):
        run('level3-contracts', CONTRACTS)
    if args.case in ('all', 'map'):
        run('level3-map', MAP_LAYOUT)
    if args.case in ('all', 'aircraft'):
        run('level3-aircraft-clearance', AIRCRAFT_CLEARANCE)
    for case in ('routes', 'natural'):
        if args.case in ('all', case):
            path = ROOT / 'src/tests' / ('level3_' + case + '.lua')
            fixture = path.read_text().replace('31415', str(args.seed))
            run(path.stem + '-' + str(args.seed), PRELUDE + fixture, timeout=55)

