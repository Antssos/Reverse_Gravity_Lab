-- Standalone fifth level. All provisional balance values live in one table.
fifth_config={hp=100,tank=50,shot_interval=12,damage=10,
 counter_damage=2,charge_frames=30,shot_cost=10,laser_live=12,laser_width=16,
 emitter_interval=450,emitter_disable=150,
 supply_interval=24,bomb_interval=90,laser_interval=210,laser_warn=45}

function fifth_default_run(profile)
 return {done={true,true,true,true},picked={true,true,true},
  expired={},seen={},capacity=50,bounce=true,deploy=true,pending=4}
end

-- Integration entry: preserve the caller's run table; snapshot entry inventory.
function start_fifth(entry)
 entry=entry or {}
 run=entry.run or fifth_default_run(entry.profile)
 run.done=run.done or {} run.picked=run.picked or {}
 run.seen=run.seen or {} run.expired=run.expired or {}
 if run.pending and run.pending!=4 then run.expired[run.pending]=true run.pending=nil end
 if run.done[4] and not run.picked[4] and not run.expired[4] then run.pending=4 end
 fifth_entry={charge=entry.charge or 0,gravity=entry.gravity or 1,x=entry.x or 80,y=entry.y}
 fifth_reset(entry.keep_music)
 save_progress()
end

function fifth_reset(keep_music)
 scene=nil ending=nil
 stage=5 state="play" frame=0 gravity=fifth_entry.gravity
 lab={width=192,platform_width=32,fixed_width=40,lift_travel=28}
 level.capacity=run.capacity or 25 lab.capacity=level.capacity
 lab_solid_cache=nil
 lab_layout() lab.lift={x=150,y=92,w=32,h=4}
 lab.pits={{x=8,y=lab.height-8,w=176,h=8},{x=8,y=0,w=176,h=8}}
 pits=lab.pits bombs={} batteries={} sparks={} smoke={} debris={}
 player=new_player(fifth_entry.x,fifth_entry.y or lab.platforms[1].y-16)
 charge=min(level.capacity,fifth_entry.charge) deposited=0
 turret={x=160,y=76,w=24,h=16,energy=0,cooldown=0,flash=0,charge=0,locked=stat(28,44)}
 boss_route={{98,34},{69,40},{48,55},{40,76},{48,97},{69,112},{98,118}}
 boss={x=84,y=22,waypoint=2,direction=1,w=28,h=24,max_hp=fifth_config.hp,phase=1,hit=0}
 boss.hp=boss.max_hp laser=nil lasers={} deployed=nil
 fifth_story=nil fifth_scene_wait=false fifth_phase_pending=true
 emitter_disabled={0,0} emitter_clock=0 emitter_side=1
 collector=run.collect and {x=player.x,y=player.y,w=6,h=6} or nil
 reward_open=false reward_f=stat(28,9) jump_before=stat(28,44)
 flip_cooldown=0 facing_left=false death_line=nil
 fifth_keys={} for k in all({4,7,9,19,22,26,44}) do fifth_keys[k]=stat(28,k) end
 fifth_ui_age=0
 next_port=1 supply_clock=0 bomb_clock=0 attack_clock=0
 lab_camera()
 if not keep_music then music(7,1200,7) end
 if not run.seen.fifth_intro then fifth_talk("intro") end
end

function fifth_talk(kind)
 fifth_story=kind fifth_page=1
 local pages={
  intro={{"Dr.Red","Back in my lab?\nYou brought a\nscrap heap to war.",8,96},
   {"WALLE","EVE. I'm here.\nI'll shut him down.",10,0}},
 }
 fifth_pages=pages[kind]
end

function fifth_intro_done()
 run.seen.fifth_intro=true fifth_story=nil jump_before=stat(28,44)
 fifth_phase_begin(1)
end

function fifth_fail(reason)
 if state!="play" then return end
 state="dead" death_line=reason or "was destroyed."
 deployed=nil reward_open=false turret.charge=0 turret.locked=stat(28,44) sfx(21,3)
end
function third_fail(reason) fifth_fail("was destroyed.") end

function fifth_hurt()
 if state!="play" or player.immune>0 then return end
 charge-=10 player.immune=30 sfx(21,3)
 if charge<0 then fifth_fail() end
end

function fifth_bomb()
 local b={x=boss.x+11,y=boss.y+boss.h,w=6,h=9,vx=0,vy=0,life=240,counter=false}
 add(bombs,b) sfx(19,3)
end

function fifth_projectiles()
 local solids=fifth_solids()
 for b in all(bombs) do
  b.life-=1 local removed=false
  for step=1,4 do
   integrate(b,0,level.battery_g*gravity,0.25)
   if (b.friendly or b.counter) and overlap(b,boss) then
    del(bombs,b) burst(b)
    fifth_damage(b.friendly and fifth_config.damage or fifth_config.counter_damage)
    if fifth_scene_wait then return end
    removed=true break
   elseif not b.friendly and overlap(player,b) then fifth_hurt() burst(b) del(bombs,b) removed=true break
   else
    for s in all(solids) do
     if overlap(b,s) then burst(b) del(bombs,b) removed=true break end
    end
   end
   if removed then break end
  end
  if not removed and (b.life<=0 or b.y<0 or b.y>lab.height) then del(bombs,b) end
 end
end

-- Called once at phase entry; story owns the pause and camera animation.
function fifth_phase_begin(phase)
 boss.phase=phase boss.max_hp=phase==3 and 999 or fifth_config.hp*(setting_value and setting_value(6) or 1) boss.hp=boss.max_hp
 boss.x=84 boss.y=28 boss.waypoint=1 boss.direction=1 boss.hit=0
 boss.notified=false bombs={} lasers={} laser=nil deployed=nil
 turret.charge=0 turret.locked=stat(28,44)
 fifth_phase_pending=false fifth_scene_wait=true
 scene_begin("phase",phase)
end

function fifth_damage(amount)
 if boss.phase>=3 or boss.notified or state!="play" then return end
 boss.hp=max(0,boss.hp-amount) boss.hit=4 sfx(21,3)
 if boss.hp>0 then return end
 boss.notified=true
 fifth_phase_begin(boss.phase+1)
end

-- Rectangle intersection with a finite beam of full width 16.
function fifth_beam_box(l,x,y,w,h)
 local dx,dy=l.dx,l.dy
 local adx,ady=abs(dx),abs(dy)
 local hw,hh=w/2,h/2
 local ax,ay=x+hw-l.x,y+hh-l.y
 local along=ax*dx+ay*dy
 local reach=adx*hw+ady*hh
 local across=abs(ax*dy-ay*dx)
 local radius=ady*hw+adx*hh
 local half=fifth_config.laser_width/2
 return along+reach>=0 and along-reach<=320 and across<=half+radius
  and abs(ax-160*dx)<=hw+160*adx+half*ady
  and abs(ay-160*dy)<=hh+160*ady+half*adx
end

function fifth_laser(port)
 local x,y=boss.x+14,boss.y+12
 local tx,ty=player.x+player.w/2,player.y+player.h/2
 if port then tx=lab.ports[port].x ty=lab.ports[port].y end
 local dx,dy=tx-x,ty-y local d=max(1,fifth_distance(dx,dy))
 add(lasers,{x=x,y=y,dx=dx/d,dy=dy/d,age=-1,port=port})
end

function fifth_attacks()
 local goal=boss_route[boss.waypoint]
 local dx,dy=goal[1]-boss.x-14,goal[2]-boss.y-12
 local distance=fifth_distance(dx,dy)
 if distance<=0.45 then
  boss.x=goal[1]-14 boss.y=goal[2]-12
  if boss.waypoint==#boss_route then boss.direction=-1
  elseif boss.waypoint==1 then boss.direction=1 end
  boss.waypoint+=boss.direction
 else boss.x+=dx/distance*0.45 boss.y+=dy/distance*0.45 end
 boss.hit=max(0,boss.hit-1)
 bomb_clock+=1 attack_clock+=1
 local interval=boss.phase==2 and 60 or fifth_config.bomb_interval
 if bomb_clock>=interval then bomb_clock=0 fifth_bomb() end
 if attack_clock>=fifth_config.laser_interval then attack_clock=0 fifth_laser() end
 if boss.phase==2 then
  emitter_clock+=1
  if emitter_clock>=fifth_config.emitter_interval then
   emitter_clock=0 fifth_laser(emitter_side) emitter_side=3-emitter_side
  end
 end
 for l in all(lasers) do
  -- Age 0..44 warns; 45..56 damages; age 57 expires.
  l.age+=1
  if l.age>=fifth_config.laser_warn+fifth_config.laser_live then del(lasers,l)
  else
   if l.age==fifth_config.laser_warn then
    sfx(20,3)
    if l.port then emitter_disabled[l.port]=fifth_config.emitter_disable end
   end
   if l.age>=fifth_config.laser_warn then
    if fifth_beam_box(l,player.x,player.y,player.w,player.h) then fifth_hurt() end
   end
  end
 end
 if overlap(player,boss) then fifth_hurt() end
end

function fifth_turret()
 if turret.energy<fifth_config.shot_cost or turret.cooldown>0 then return end
 turret.energy-=fifth_config.shot_cost turret.cooldown=fifth_config.shot_interval turret.flash=3
 add(bombs,{x=turret.x-16,y=turret.y+2,w=6,h=9,vx=-0.8,vy=0,life=240,friendly=true})
 sfx(22,3)
end

function fifth_charge()
 local held=stat(28,44)
 if not held then turret.charge=0 turret.locked=false return end
 if not deployed then turret.charge=0 turret.locked=true return end
 if turret.locked or turret.energy<fifth_config.shot_cost or turret.cooldown>0 then
  turret.charge=0 return
 end
 turret.charge+=1
 if turret.charge>=fifth_config.charge_frames then
  fifth_turret() turret.charge=0 turret.locked=true
 end
end

function fifth_supply()
 supply_clock+=1
 if supply_clock>=fifth_config.supply_interval then
  supply_clock=0
  if emitter_disabled[next_port]==0 then
   local b=spawn_battery(choose_type(rnd()),lab.ports[next_port]) b.vy=0.2
  end
  next_port=3-next_port
 end
end

function fifth_key(k)
 local down=stat(28,k) local edge=down and not fifth_keys[k]
 fifth_keys[k]=down return edge
end

function fifth_update()
 -- Scene and reward modals each consume the complete input frame.
 if scene_update() then fifth_scene_wait=true return end
 if fifth_scene_wait then
  fifth_scene_wait=false bomb_clock=0 attack_clock=0 emitter_clock=0 emitter_side=1
  turret.charge=0 turret.locked=stat(28,44)
  for k in all({4,7,9,19,22,26,44}) do fifth_keys[k]=stat(28,k) end
  reward_f=stat(28,9) jump_before=stat(28,44)
  return
 end
 if fifth_phase_pending and not fifth_story and state=="play" then fifth_phase_begin(1) return end
 if reward_update() then return end
 fifth_ui_age+=1
 local f,s,w=fifth_key(9),fifth_key(22),fifth_key(26)
 if state=="dead" then if f then fifth_reset() end return end
 if fifth_story then
  if f then
   fifth_page+=1
   if fifth_page>#fifth_pages then
    fifth_intro_done()
   end
  end
  return
 end
 if state!="play" or boss.phase>=3 then return end
 frame+=1
 for b in all(fifth_solids()) do b.previous_x=b.x b.previous_y=b.y end
 lab_transport() turret.x=lab.lift.x+10 turret.y=lab.lift.y-16 fifth_deploy(s)
 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if w then fifth_flip() end
 lab_move() if state!="play" then return end
 if f then fifth_feed() end
 turret.flash=max(0,turret.flash-1) turret.cooldown=max(0,turret.cooldown-1)
 fifth_charge()
 if state!="play" then return end
 fifth_attacks() if state!="play" then return end
 fifth_projectiles() if state!="play" then return end
 if fifth_scene_wait then return end
 fifth_supply()
 for i=1,2 do emitter_disabled[i]=max(0,emitter_disabled[i]-1) end
 fifth_cells() collector_step() step_particles(sparks,0)
 fifth_deploy(false)
 if not deployed then turret.charge=0 turret.locked=stat(28,44) end
 lab_camera()
end

function _init()
 poke(0x5f2d,1) srand(515)
 local entry=stat(6)=="handoff" and fifth_checkpoint_read()
 start_fifth(entry or {profile=stat(6)})
end
function _update() fifth_update() end
