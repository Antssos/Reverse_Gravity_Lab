-- Standalone fifth level. All provisional balance values live in one table.
fifth_config={hp=200,tank=50,shot_interval=12,damage=2,
 supply_interval=24,bomb_interval=90,laser_interval=210,laser_warn=45,
 blast_frames=160}

function fifth_default_run(profile)
 local abilities=profile!="half"
 return {done={true,true,true,true},picked={abilities and 2 or 1,abilities and 2 or 1,abilities and 2 or 1},
  expired={},half={[2]=not abilities,[3]=not abilities,[4]=not abilities},seen={},capacity=abilities and 50 or 25,
  bounce=abilities,deploy=abilities,pending=4}
end

-- Integration entry: preserve the caller's run table; snapshot entry inventory.
function start_fifth(entry)
 entry=entry or {}
 run=entry.run or fifth_default_run(entry.profile)
 run.done=run.done or {} run.picked=run.picked or {} run.half=run.half or {}
 run.seen=run.seen or {} run.expired=run.expired or {}
 if run.pending and run.pending!=4 then run.expired[run.pending]=true run.pending=nil end
 if run.done[4] and not run.picked[4] and not run.expired[4] then run.pending=4 end
 fifth_entry={charge=entry.charge or 0,gravity=entry.gravity or 1,x=entry.x or 80,y=entry.y}
 fifth_reset()
end

function fifth_reset()
 stage=5 state="play" frame=0 gravity=fifth_entry.gravity
 lab={width=192,platform_width=32,fixed_width=40,lift_travel=28}
 level.capacity=run.capacity or 25 lab.capacity=level.capacity
 lab_layout() lab.lift={x=150,y=92,w=32,h=4}
 lab.pits={{x=8,y=lab.height-8,w=176,h=8},{x=8,y=0,w=176,h=8}}
 pits=lab.pits bombs={} batteries={} sparks={} smoke={} debris={}
 player=new_player(fifth_entry.x,fifth_entry.y or lab.platforms[1].y-16)
 charge=min(level.capacity,fifth_entry.charge) deposited=0
 turret={x=160,y=76,w=24,h=16,energy=0,cooldown=0,flash=0}
 boss_route={{105,39},{62,83},{108,112},{150,82}}
 boss={x=91,y=27,waypoint=2,w=28,h=24,max_hp=fifth_config.hp/(run.half[5] and 2 or 1),phase=1,hit=0}
 boss.hp=boss.max_hp laser=nil deployed=nil
 collector=run.collect and {x=player.x,y=player.y,w=6,h=6} or nil
 reward_open=false reward_choice=nil jump_before=stat(28,44)
 flip_cooldown=0 facing_left=false death_line=nil
 fifth_keys={} for k in all({4,7,8,9,19,22,26,44}) do fifth_keys[k]=stat(28,k) end
 fifth_ui_age=0
 next_port=1 supply_clock=0 bomb_clock=0 attack_clock=0
 lab_camera() music(7,1200,7)
 if not run.seen.fifth_intro then fifth_talk("intro") end
end

function fifth_talk(kind)
 fifth_story=kind fifth_page=1
 local pages={
  intro={{"Dr.Red","Back in my lab?\nYou brought a\nscrap heap to war.",8,96},
   {"WALLE","EVE. I'm here.\nI'll shut him down.",10,0},
   {"SYSTEM","Charge top-left: F.\nS: deploy to aim.\nSPACE: fire shells.\nE opens your gift.",11,0}},
  rescue={{"EVE","You came back...\nYou really came back.",12,64},
   {"WALLE","We leave together.\nNo more quotas.",10,0}}
 }
 fifth_pages=pages[kind]
end

function fifth_fail(reason)
 if state!="play" then return end
 state="dead" death_line=reason or "was destroyed."
 deployed=nil reward_open=false sfx(21,3)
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
    del(bombs,b) burst(b) boss.hp=max(0,boss.hp-fifth_config.damage) boss.hit=4 sfx(21,3)
    if boss.hp==0 then fifth_victory() return end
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

function fifth_aim_hit(l)
 local px,py=player.x+8-l.x,player.y+8-l.y
 local dot=px*l.dx+py*l.dy
 return dot>=0 and dot<=320 and abs(px*l.dy-py*l.dx)<9
end

function fifth_attacks()
 local goal=boss_route[boss.waypoint]
 local dx,dy=goal[1]-boss.x-14,goal[2]-boss.y-12
 local distance=fifth_distance(dx,dy)
 if distance<=0.45 then
  boss.x=goal[1]-14 boss.y=goal[2]-12 boss.waypoint=boss.waypoint%4+1
 else boss.x+=dx/distance*0.45 boss.y+=dy/distance*0.45 end
 boss.hit=max(0,boss.hit-1)
 boss.phase=boss.hp<=boss.max_hp/2 and 2 or 1
 bomb_clock+=1 attack_clock+=1
 local interval=boss.phase==2 and 60 or fifth_config.bomb_interval
 if bomb_clock>=interval then bomb_clock=0 fifth_bomb() end
 if not laser and attack_clock>=fifth_config.laser_interval then
  attack_clock=0
  local x,y=boss.x+14,boss.y+12
  local dx,dy=player.x+8-x,player.y+8-y local d=max(1,fifth_distance(dx,dy))
  laser={x=x,y=y,dx=dx/d,dy=dy/d,age=0}
 end
 if laser then
  laser.age+=1
  if laser.age==fifth_config.laser_warn then sfx(20,3) end
  if laser.age>=fifth_config.laser_warn and fifth_aim_hit(laser) then fifth_hurt() end
  if laser.age>=fifth_config.laser_warn+12 then laser=nil end
 end
 if overlap(player,boss) then fifth_hurt() end
end

function fifth_turret()
 if turret.energy<=0 or turret.cooldown>0 then return end
 turret.energy-=1 turret.cooldown=fifth_config.shot_interval turret.flash=3
 add(bombs,{x=turret.x-16,y=turret.y+2,w=6,h=9,vx=-1.6,vy=0,life=240,friendly=true})
 sfx(22,3)
end

function fifth_victory()
 if state!="play" then return end
 state="boss_pan" deployed=nil laser=nil bombs={}
 boss.hp=0
 blast_cam_x=mid(0,boss.x+14-64,lab.width-128)
 blast_cam_y=mid(0,boss.y+12-60,lab.height-128)
end

function fifth_blast_start()
 state="boss_blast"
 blast_age=0 crack_x=boss.x-12 roof_blast_width=48
 -- Original first-level audio bank: the large explosion is sound 60.
 music(-1) explosion_start(boss.y+12,60)
end

function fifth_key(k)
 local down=stat(28,k) local edge=down and not fifth_keys[k]
 fifth_keys[k]=down return edge
end

function fifth_update()
 fifth_ui_age+=1
 local fire=fifth_key(44)
 local a,d=fifth_key(4),fifth_key(7)
 local e,f,s,w,p=fifth_key(8),fifth_key(9),fifth_key(22),fifth_key(26),fifth_key(19)
 if state=="dead" then if f then fifth_reset() end return end
 if state=="true_end" then if f then start_fifth({profile=stat(6)}) end return end
 if fifth_story then
  if f then
   fifth_page+=1
   if fifth_page>#fifth_pages then
    run.seen["fifth_"..fifth_story]=true
    if fifth_story=="rescue" then
     if run.pending==4 then run.expired[4]=true run.pending=nil end
     run.done[5]=true state="true_end" music(7,1200,7)
     if fifth_on_complete then fifth_on_complete(run) end
    end
    fifth_story=nil jump_before=stat(28,44)
   end
  end
  return
 end
 if state=="boss_pan" then
  cam_x=mid(cam_x-4,blast_cam_x,cam_x+4)
  cam_y=mid(cam_y-4,blast_cam_y,cam_y+4)
  if cam_x==blast_cam_x and cam_y==blast_cam_y then fifth_blast_start() end
  return
 end
 if state=="boss_blast" then
  blast_age+=1 step_particles(smoke,0) step_particles(debris,0.12)
  if blast_age>=fifth_config.blast_frames then state="rescue" fifth_talk("rescue") end
  return
 end
 if fifth_reward_update(e,stat(28,4),stat(28,7),f) then return end
 if p then fifth_victory() return end
 frame+=1
 for b in all(fifth_solids()) do b.previous_x=b.x b.previous_y=b.y end
 lab_transport() turret.x=lab.lift.x+10 turret.y=lab.lift.y-16 fifth_deploy(s)
 flip_cooldown=max(0,flip_cooldown-1) player.immune=max(0,player.immune-1)
 if w then fifth_flip() end
 lab_move() if state!="play" then return end
 if f then fifth_feed() end
 turret.flash=max(0,turret.flash-1) turret.cooldown=max(0,turret.cooldown-1)
 if deployed and fire then fifth_turret() end
 if state!="play" then return end
 fifth_attacks() if state!="play" then return end
 fifth_projectiles() if state!="play" then return end
 supply_clock+=1
 if supply_clock>=fifth_config.supply_interval then
  supply_clock=0
  local b=spawn_battery(choose_type(rnd()),lab.ports[next_port])
  b.vy=0.2 next_port=3-next_port
 end
 fifth_cells() collector_step() step_particles(sparks,0)
 fifth_deploy(false) lab_camera()
end

function _init()
 poke(0x5f2d,1) srand(515)
 local entry=stat(6)=="handoff" and fifth_checkpoint_read()
 start_fifth(entry or {profile=stat(6)})
end
function _update() fifth_update() end
