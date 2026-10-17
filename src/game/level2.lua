-- Prototype geometry; replace the drawing helpers when lab artwork arrives.
lab={width=192,target=100,capacity=25,seconds=180,
 interval=18,lift_travel=28,platform_width=32,fixed_width=40}

function start_lab()
 lab_layout()
 state="lab" tutorial=nil stage=2 frame=0 lab_time=0 gravity=1
 has_device=false flip_cooldown=0
 reverse_before=false jump_before=false interact_before=false p_before=stat(28,19)
 charge=0 deposited=0 batteries={} sparks={} next_port=1
 death_line=nil
 player=new_player(80,lab.platforms[1].y-16) player.immune=0
 lab.lift={x=182-lab.platform_width,y=(lab.vertical_top+lab.vertical_bottom)/2,w=lab.platform_width,h=4}
 lab_solid_cache=nil
 lab_solids()
 lab.pits={{x=8,w=176,y=lab.height-8,h=8},{x=8,y=0,w=176,h=8}}
 round_enter(2)
 facing_left=false dialog=nil dialog_queue={} drone=nil
 lab_camera()
 brief_page=1 if run.seen.lab then brief_page=nil end
 interact_before=stat(28,9)
 if brief_page then render_lab_briefing() end
end

function lab_layout()
 platform_gap=28
 local top=0 local instrument=8+2*platform_gap
 lab.lift_top=instrument+platform_gap
 lab.lift_bottom=lab.lift_top+lab.lift_travel
 local low=lab.lift_bottom+3*platform_gap
 lab.height=low+21
 lab.platforms={{x=70,y=low,w=52,h=4},{x=10,y=low-platform_gap,w=lab.fixed_width,h=4},
 {x=64,y=low-2*platform_gap,w=lab.platform_width,h=4},
 {x=96,y=instrument,w=lab.fixed_width,h=4},{x=8,y=top,w=50,h=8},
 {x=58,y=instrument+platform_gap,w=lab.fixed_width,h=4},{x=10,y=lab.lift_bottom,w=lab.fixed_width,h=4},{x=136,y=top,w=48,h=8}}
 lab.walls={{x=0,y=0,w=8,h=lab.height},{x=184,y=0,w=8,h=lab.height},{x=70,y=low+4,w=52,h=17},{x=70,y=low,w=4,h=21},{x=118,y=low,w=4,h=21,flip=true}}
 lab.ports={{x=14,y=low,dir=1},{x=178,y=low,dir=-1}}
 lab.vertical_top=instrument
 lab.vertical_bottom=lab.platforms[3].y-16
 lab.device={x=94,y=instrument-29,w=8,h=10}
 lab.pod={x=10,y=top+8,w=24,h=28}
end

function lab_camera()
 cam_x=flr(mid(0,player.x+8-64,lab.width-128))
 cam_y=flr(mid(0,player.y+8-72,lab.height-128))
end

function lab_solids()
 if stage==5 and fifth_solid_cache then return fifth_solid_cache end
 if lab_solid_cache then return lab_solid_cache end
 local out={}
 for b in all(lab.walls) do add(out,b) end
 for b in all(lab.platforms) do add(out,b) end
 add(out,lab.lift) lab_solid_cache=out
 return out
end

function lab_transport()
 for m in all({lab.platforms[3]}) do
  local old,rider=m.x,player.grounded and touch(player,m)
  local left=64
  local right=lab.lift.x-lab.platform_width
  m.x=left+flr((right-left)*(1+sin(frame/360))/2)
  if rider then player.x+=m.x-old end
 end
 local l=lab.lift local old_y=l.y l.old_y=old_y
 l.y=lab.vertical_top+(lab.vertical_bottom-lab.vertical_top)*(1+sin(frame/360))/2
 if player.grounded and touch(player,{x=l.x,y=old_y,w=l.w,h=l.h}) then
  player.y+=l.y-old_y player.vy=0
 end
end

function lab_fail(reason)
 state="lab_dead" lab_reason=reason
 death_line=death_lines[flr(rnd(3))+1] sfx(21,3)
end

function lab_flip()
 if not has_device then return false end
 if flip_cooldown>0 then return false end
 gravity=-gravity flip_cooldown=30 player.grounded=false
 sfx(18,3) return true
end

function lab_move()
 if deployed then deployed_move() return end
 local p=player local old_x=p.x local landed=p.grounded
 player_input(gravity)
 local g=level.player_g*gravity
 local solids=lab_solids() local dt=1/level.substeps
 for i=1,level.substeps do
  local ox=p.x local oy=p.y
  p.x+=p.vx*dt
  for b in all(solids) do
   if p.y<b.y+b.h and p.y+p.h>b.y and p.x<b.x+b.w and p.x+p.w>b.x then
    if ox+p.w<=b.x then p.x=b.x-p.w
    elseif ox>=b.x+b.w then p.x=b.x+b.w end
    p.vx=0
   end
  end
  integrate_y(p,g,dt) p.vy=mid(-8,p.vy,8) p.grounded=false
  for b in all(solids) do
   if p.x<b.x+b.w and p.x+p.w>b.x then
    if p.vy>=0 and oy+p.h<=max(b.y,b.old_y or b.y) and p.y+p.h>=b.y then
     p.y=b.y-p.h p.vy=0 p.grounded=gravity>0
    elseif p.vy<=0 and oy>=min(b.y,b.old_y or b.y)+b.h and p.y<=b.y+b.h then
     p.y=b.y+b.h p.vy=0 p.grounded=gravity<0
    end
   end
  end
 end
 player_animation(old_x,landed)
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 lab_camera()
 check_blades(lab.pits)
end

function lab_fire(kind,side)
 local b=spawn_battery(kind,lab.ports[side])
 sfx(side==1 and 19 or 22,3) return b
end

function lab_batteries()
 if run.bounce then cell_step() return end
 local solids=lab_solids() local dt=1/level.substeps
 for b in all(batteries) do
  for i=1,level.substeps do
   local hit=false
   if not b.rest then
    integrate(b,0,level.battery_g*gravity,dt)
    for wall in all(solids) do if touch(b,wall) then hit=true break end end
   end
   if hit or b.y+b.h>=lab.height or b.y+b.h<=0 or b.x<8 or b.x+b.w>184 then
    burst(b) del(batteries,b) break
   elseif touch(player,b) and charge<lab.capacity then
    charge=min(lab.capacity,charge+b.value) sfx(16,3) del(batteries,b) break
   end
  end
 end
end

function lab_unload()
 if gravity>=0 or not player.grounded or not touch(player,lab.pod) then return end
 if charge==0 then return end
 deposited=min(lab.target,deposited+charge) charge=0
 sfx(23,3)
 if deposited>=lab.target then
  state="lab_invite" invite_page=1 choice=nil choice_ready=false interact_before=true music(-1)
 end
end

-- The surveillance feed is silent; its music transition stays at frame 180.
bridge_text="GRAVITY LAB\nSYSTEM FAILURE\n\nCORE STATUS: OFFLINE|REMOTE ACCESS DETECTED\n\nDR.RED NETWORK\nCONNECTED|CAM-07 ONLINE\nTARGET FOUND\n\nUNIT: WALLE\nLOCATION: OUTDOOR STORAGE|DR.RED // COMMAND\n\nsudo WALL-E back|DR.RED // COMMAND|HUNTER UNITS\n\nHUNTER-01 ONLINE\nHUNTER-02 ONLINE|TARGET: WALLE\n\nPURSUIT START"
function lab_complete()
 run.done[2]=true
 state="lab_clear" bridge_age=run.seen.bridge and 540 or 0 frame=0 brief_page=nil deposited=lab.target charge=0
 music(-1)
 if run.seen.bridge then load_third_resources() music(0,0,7)
 end
end
function update_lab()
 if state=="lab_reject" then
  if f_pressed("interact_before") then menu_begin() end
  return
 end
 if state=="lab_invite" then
  local edge=f_pressed("interact_before")
  if invite_page<=2 then
   if edge then invite_page+=1 end
   return
  end
  local a,d=stat(28,4),stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and a!=d then choice=a and 1 or 2 end
  if edge and choice then
   if choice==1 then lab_complete() else
    achievement_unlock(5)
    local saved=run save_ready=false start_round() run=saved save_ready=true tutorial=nil
    camera(32,0) workshop() robot() camera()
    memcpy(0x8000,0x6000,0x2000) stage=2 state="lab_reject" interact_before=true music(-1)
   end
  end
  return
 end
 if brief_page then update_lab_briefing() return end
 if state=="lab_dead" then
  menu_continue(start_lab) return
 elseif state=="lab_clear" then
  frame+=1
  bridge_age=min(540,bridge_age+1)
  if bridge_age==1 then
   bridge_loader=cocreate(load_third_resources)
  end
  if bridge_loader then
   assert(coresume(bridge_loader))
   if costatus(bridge_loader)=="dead" then bridge_loader=nil end
  end
  if bridge_age==180 then sfx(-1,3) music(0,0,7) end
  if bridge_age>=540 and not bridge_loader then lab_bridge_done() end
  menu_continue(start_third,bridge_age>=540 and not bridge_loader) return
 end
 player.immune=max(0,player.immune-1)
 lab_time+=1 frame+=1 flip_cooldown=max(0,flip_cooldown-1)
 lab_transport()
 local reverse_down=stat(28,26)
 if reverse_down and not reverse_before then lab_flip() end reverse_before=reverse_down
 lab_move()
 if state!="lab" then return end
 if not has_device and touch(player,lab.device) then
  has_device=true sfx(20,3)
 end
 if frame%lab.interval==1 then
  lab_fire(choose_type(rnd()),next_port) next_port=3-next_port
 end
 lab_batteries()
 step_particles(sparks,0)
 if f_pressed("interact_before") then lab_unload() end

end

function lab_robot()
 local pose=robot_pose()
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 palt(0,false) palt(15,true)
 spr(id,flr(player.x),flr(player.y),2,2,facing_left,gravity<0) palt()
end

function draw_lab()
 camera() pal()
 if state=="lab_reject" then
  memcpy(0x6000,0x8000,0x2000)
  rectfill(0,0,127,29,0) rectfill(0,100,127,127,0)
  ending_title(12,13,"Martis") ui_text("NINE TO FIVE",40,105,12) key_hint("F","Return",46,118) return
 end
 if state=="lab_invite" then
  cls(0)
  if invite_page<=2 then
   draw_speech("EVE",invite_page==1 and "WALLE, I found a\nway out." or "We could leave this\nplace. Together.",12,64) key_hint("F","Next",96,118)
  else modal_popup(choice) end
  return
 end
 if state=="lab_dead" then
  draw_death() return
 elseif state=="lab_clear" then
  draw_lab_bridge()
  return
 end
 pal(2,133,1) pal(3,134,1)
 camera(flr(cam_x),flr(cam_y)) industrial_scene(1,lab.height)
 for h in all(lab.pits) do draw_crusher(h) end
 circfill(98,40,23,0) circ(98,40,23,9)
 circfill(98,40,16,2) circ(98,40,16,10)
 line(87,40,109,40,9) line(98,29,98,51,9)
 circfill(98,40,5,0)
 industrial_lamp(86,98) industrial_lamp(160,10)
 fill_box(lab.walls[3],5)
 for i,b in ipairs(lab.platforms) do industrial_slab(b,i==3) end
 for i=4,5 do industrial_slab(lab.walls[i]) end
 industrial_slab(lab.lift,true)
 if not has_device then
  local d=lab.device
  palt(0,false) sspr(120,48,8,10,d.x,d.y,8,10) palt()
 end
 local pod=lab.pod
 industrial_pod(pod,true)
 power_hint(pod.x+pod.w/2,pod.y+pod.h+4,deposited,lab.target,player.grounded and gravity<0 and touch(player,pod) and charge>0,cam_x)
 if has_device and touch(player,lab.device) then key_hint("W","Reverse",lab.device.x-12,lab.device.y-10) end
 for side=1,2 do local port=lab.ports[side]
  draw_asset("emitter_idle",port.x-(side==1 and 13 or 2),port.y-8,side==2)
 end
 palt(0,false) palt(15,true)
 for b in all(batteries) do
  sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h)
 end
 palt()
 for p in all(sparks) do pset(p.x,p.y,p.c) end
 lab_robot() camera() draw_charge()
 if brief_page then draw_lab_briefing() end
end

function draw_lab_bridge()
 local beat=flr(bridge_age/90)
 cls(0)
 if beat>=2 then
  pal(1,2) palt(0,false) map(48,10,4,50,15,7)
  rectfill(4,100,123,107,5) line(4,100,123,100,6)
  local jump=max(0,1-abs(bridge_age-300)/30)*14
  palt(15,true) spr(0,34,78-jump,2,2) palt()
  rect(31,75,53,95,8)
  rectfill(4,48,123,51,0) fillp(frame%6<3 and 0x5a5a or 0xa5a5)
  rectfill(4,48,123,51,8) fillp()
  if frame%90<15 then print("[  REC]",94,54,7) circfill(101,56,1,8) end
 end
 rectfill(0,108,127,127,0) rect(2,2,125,125,2)
 print("RED PROTOCOL / CAM-07",6,8,8)
 print(split(bridge_text,"|",false)[beat+1],6,18,8)
 if beat>=5 then
  local x=mid(-18,(bridge_age-450)/1.5-18,42)
  palt(0,false) palt(15,true)
  sspr(64,96,18,12,x,62,18,12)
  sspr(64,96,18,12,110-x,62,18,12,true)
  palt()
 end
 line(4,frame%50+50,123,frame%50+50,8)
 if beat==4 then draw_speech("Dr.Red","How dare you.",8,96) end
 if bridge_age>=540 then
  key_hint("F","Continue",42,112)
 end
end

function lab_bridge_done()
 bridge_age=540 run.seen.bridge=true
end
