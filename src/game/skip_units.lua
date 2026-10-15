-- P consumes one controller unit; choices and letters stay interactive.
function skip_update()
 local p=stat(28,19) local before=skip_p skip_p=p
 if not p or before!=false then return false end
 skip_current()
 key_pressed(9,"skip_f")
 local f=stat(28,9)
 f_before=f interact_before=f reward_f=f scene_f=f _ENV[9]=f
 jump_before=stat(28,44) reverse_before=stat(28,26) flip_before=reverse_before
 if fifth_keys then fifth_keys[9]=f end
 return true
end

function skip_place(x,y,g)
 player.x=x player.y=y gravity=g player.vx=0 player.vy=0
 player.grounded=true player.ride=nil player.falling_pit=nil deployed=nil
 if turret then turret.charge=0 turret.locked=stat(28,44) end
 if stage==1 then update_camera()
 elseif stage==2 or stage==5 then lab_camera()
 else
  cam_x=flr(mid(0,x-56,128)) cam_y=flr(mid(0,y-56,64))
 end
end

function skip_radio()
 if stat(49)==4 or stat(49)==5 then sfx(-1,3) end
end

function skip_current()
 if reward_open or state=="choice" or state=="dead" or state=="lab_dead" then return end
 if ending then
  -- Program 3 supplies this callback; false means notification/letter mode.
  if ending_present_skip then ending_present_skip() end
  return
 end
 if scene then skip_scene() return end
 if fifth_story then fifth_intro_done() return end
 if tutorial then tutorial_done() return end
 if brief_page then skip_radio() lab_briefing_done() return end
 if dialog then skip_dialogue() return end
 if state=="gift_intro" then skip_radio() gift_intro_done() return end
 if state=="delivery_wait" or state=="approach" then
  skip_place(recycler.x+recycler.w/2-player.w/2,level.floor-player.h,1)
  begin_accident() return
 end
 if state=="accident" then
  skip_accident()
  return
 end
 if state=="title" then start_lab() return end
 if state=="capture" then
  skip_capture()
  return
 end
 if state=="lab_clear" then
  if bridge_age>=450 and not bridge_loader then start_third() return end
  skip_lab_resources()
  skip_radio()
  if bridge_age<180 then music(0,0,7) end
  lab_bridge_done() return
 end
 if state!="play" and state!="lab" then return end
 if stage==5 then
  if fifth_phase_pending then fifth_phase_begin(1)
  else fifth_damage(boss.hp) end
 elseif stage==1 then
  skip_place(recycler.x+recycler.w/2-player.w/2,level.floor-player.h,1)
  if not delivery_unlocked then
   charge=level.capacity collection_guidance=true tutorial="delivery" tutorial_page=1
  else
   charge=min(level.capacity,level.target-deposited)
   deposited=level.target-charge deposit()
  end
 elseif stage==2 then
  has_device=true
  skip_place(lab.pod.x+lab.pod.w/2-player.w/2,lab.platforms[5].y+lab.platforms[5].h,-1)
  charge=min(level.capacity,lab.target-deposited) deposited=lab.target-charge lab_unload()
 else
  if stage==4 and not opened then
   player.x=150 player.y=168 fourth_route()
  end
  skip_place(gate.x+gate.w/2-player.w/2,stage==3 and exit_floor.y-player.h or platforms[#platforms].y+platforms[#platforms].h,stage==3 and 1 or -1)
  if stage==3 and not eva and frame<300 then
   frame=300 warehouse_eve_arrive()
   if dialog then return end
  end
  charge=min(level.capacity,third.target-deposited) deposited=third.target-charge
  third_interact()
 end
end

function skip_scene()
 if scene.kind=="bridge" and (scene.step=="signal" or scene.step=="speech") then
  skip_radio()
  if scene.step=="signal" or scene.index<8 then music(0,0,7) end
  scene_bridge_depart()
 elseif scene.kind=="finale" and scene.step=="speech" then scene_sol_depart()
 elseif scene.kind=="finale" then
  if scene.step!="blast" then
   if scene.step=="fly" then
    player.x=boss.x+boss.w/2-player.w/2 player.y=boss.y+boss.h/2-player.h/2
    scene.rotation=0.5
   end
   scene_blast()
  end
  sfx(-1,3) scene_blast_done()
 else
  -- Each loop remains in the original scene object, never its successor.
  skip_scene_animation()
 end
end

-- Keep replay loops separate so the shared cold compiler can pack dispatch.
function skip_dialogue()
 while dialog do warehouse_advance(true) end
end
function skip_accident()
 local stop=accident_age<270 and 270 or 555
 while state=="accident" and accident_age<stop do
  if drone then update_drone() end
  update_accident()
 end
 if stat(49)==60 then sfx(-1,3) end
end
function skip_capture()
 while state=="capture" and not dialog do warehouse_scene(false) end
 if state=="choice" then sfx(-1,3) end
end
function skip_lab_resources()
 if third_resources_ready and not bridge_loader then return end
 bridge_loader=bridge_loader or cocreate(load_third_resources)
 while costatus(bridge_loader)!="dead" do assert(coresume(bridge_loader)) end
 bridge_loader=nil
end
function skip_scene_animation()
 local current=scene
 while scene==current do scene_update() end
end
