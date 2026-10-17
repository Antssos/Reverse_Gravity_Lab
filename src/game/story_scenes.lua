-- Story owns time and camera; renderers only read scene and ending.
bridge_pages={
 {"EVE","Ow... Yeah, I'm\nstill alive.",12,64},
 {"WALLE","EVE! You're alive!",10,0},
 {"EVE","What are you still\ndoing here?",12,64},
 {"WALLE","I came back for you.",10,0},
 {"EVE","You should've left,\nWALLE.",12,64},
 {"WALLE","I said we'd leave\ntogether.",10,0},
 {"EVE","I'm in the lab. They\nbrought me back here.",12,64},
 {"EVE","The lift's broken.\nThere's no way up.",12,64},
 {"WALLE","There has to be.",10,0},
 {"EVE","WALLE, you can't---",12,64},
 {"WALLE","Gravity answers\nto me now.",10,0}}

function ending_resolve()
 if run.pending==4 then run.expired[4]=true run.pending=nil end
 local name="Terra"
 for i=1,4 do
  if not run.picked[i] or run.expired[i] then name="Sol" end
 end
 return name
end

function ending_enter(name)
 local id=name=="Luna" and 0 or name=="Terra" and 1 or 2
 achievement_unlock(id+1)
 ending_present_begin(name)
end

function scene_begin(kind,phase)
 scene={kind=kind,age=0,step="pan"} scene_f=stat(28,9)
 deployed=nil reward_open=false dialog=nil
 if kind=="bridge" then
  if phase then
   player.x=gate.x+gate.w/2-player.w/2 player.y=gate.y+gate.h
   cam_x=0 cam_y=0
  end
  player.vx=0 player.vy=0 player.ride=nil gravity=-1
  scene.rotation=0.5
  bridge_entry={run=run,charge=charge,gravity=1}
  if run.seen.fourth_bridge then scene_bridge_enter() return end
  state="fourth_end" scene.step="signal" radio_begin()
 elseif kind=="phase" then
  scene.phase=phase boss.phase=phase
  boss.hp=0
  boss.x=98-boss.w/2 boss.y=40-boss.h/2 boss.hit=0
  bombs={} lasers={} laser=nil
  if fifth_cancel_charge then fifth_cancel_charge() end
  if phase==3 then scene.ending=ending_resolve() scene.scale=min(128/lab.width,128/lab.height) end
 elseif kind=="finale" then
  scene.ending=type(phase)=="string" and phase or ending_resolve()
  scene.scale=min(128/lab.width,128/lab.height)
  scene.beam={x=(128-lab.width*scene.scale)/2+(player.x+8)*scene.scale,w=64}
  scene.step="speech" scene.index=1
  scene.pages=dialog_rows(scene.ending=="Sol" and "Dr.Red|No moves left,\nWALLE.|8|96;EVE|WALLE, get out of\nthere!|12|64;WALLE|EVE. Keep going.|10|0;EVE|WALLE...?|12|64" or "EVE|WALLE, move!|12|64;WALLE|EVE, no!|10|0;EVE|You came back for\nme. Now it's my\nturn.|12|64;WALLE|EVE!|10|0")
  scene.page=scene.pages[1]
 end
end

function scene_phase_speech()
 local s=scene s.step="speech" s.index=1
 s.pages=dialog_rows("Dr.Red|Not bad. You've\ntaken a piece.|8|96;Dr.Red|But you're still\nin check, WALLE.|8|96")
 s.page=s.pages[1]
end

function scene_bridge_enter(hold)
 local paused=scene
 run.seen.fourth_bridge=true scene=nil
 bridge_entry.keep_music=hold
 start_fifth(bridge_entry)
 if hold then scene=paused end
end

function scene_pan(x,y)
 if scene.age>=45 then cam_x=x cam_y=y end
 cam_x=mid(cam_x-4,x,cam_x+4) cam_y=mid(cam_y-4,y,cam_y+4)
 return cam_x==x and cam_y==y
end

function scene_resume()
 scene=nil state="play"
 jump_before=stat(28,44) flip_before=stat(28,26)
 interact_before=stat(28,9) f_before=stat(28,9) reward_f=stat(28,9)
end

function scene_blast()
 local s=scene s.step="blast_pan" s.age=0 s.actor=nil s.page=nil s.beam=nil
 deployed=nil s.scale=nil
 s.blast_x=boss.x+boss.w/2 s.blast_y=boss.y+boss.h/2
 crack_x=s.blast_x-24 roof_blast_width=48
 music(-1)
end

function scene_update()
 if not scene and not ending then return false end
 local f=stat(28,9) local edge=f and not scene_f scene_f=f
 if ending then return ending_present_update() end
 local s=scene s.age+=1
 if s.kind=="bridge" then
  if s.step=="signal" then
   if s.age>=45 then s.step="speech" s.index=1 s.page=bridge_pages[1] end
  elseif s.step=="speech" then
   if edge then
    s.index+=1
    if s.index>#bridge_pages then
     scene_bridge_depart()
    else s.page=bridge_pages[s.index] end
   end
  elseif s.step=="rise" or s.step=="reveal" or s.step=="exit" then
   scene_bridge_motion(s)
  elseif s.step=="black" then
   if s.age==15 then music(-1) scene_bridge_enter(true) end
   if s.age==30 then music(7,500,7) end
   if s.age>=45 then scene_resume() end
  end
 elseif s.kind=="phase" then
  if s.step=="pan" then
   if scene_pan(mid(0,34,lab.width-128),0) then s.step="fill" s.age=0 end
  elseif s.step=="fill" then
   boss.hp=min(boss.max_hp,boss.max_hp*s.age/15)
   if s.age>=15 then s.step="hold" s.age=0 end
  elseif s.step=="hold" then
   if s.age>=15 then
    s.step=s.phase==3 and "wait" or "return" s.age=0
    if s.phase==2 then scene_phase_speech() end
    if s.phase==3 then s.scale=min(128/lab.width,128/lab.height) end
   end
  elseif s.step=="speech" then
   if edge then
    s.index+=1 s.page=s.pages[s.index]
    if not s.page then s.step="return" end
   end
  elseif s.step=="return" then
    if scene_pan(mid(0,player.x+8-64,lab.width-128),mid(0,player.y+8-72,lab.height-128)) then scene_resume() end
  elseif s.step=="wait" and s.age>=30 then scene_begin("finale",s.ending) end
 elseif s.kind=="finale" then
  if s.step=="speech" then
   if edge then
    s.index+=1 s.page=s.pages[s.index]
    if not s.page then
     if s.ending=="Sol" then scene_sol_depart()
     else s.step="lock" s.age=0 s.actor={x=lab.pod.x+lab.pod.w/2,y=lab.pod.y+lab.pod.h+8} end
    end
   end
  elseif s.step=="fly" then
   local t=min(1,s.age/60) s.rotation=0.5*t
   player.x=s.from_x+(boss.x+boss.w/2-8-s.from_x)*t
   player.y=s.from_y+(boss.y+boss.h/2-8-s.from_y)*t
   if t==1 then scene_blast() end
  elseif s.step=="lock" then
   local a=s.actor local dx=boss.x+boss.w/2-a.x local dy=boss.y+boss.h/2-a.y
   local d=sqrt((dx/2)^2+(dy/2)^2)*2
   if d<=3 then scene_blast()
   else a.x+=dx/d*3 a.y+=dy/d*3 end
  elseif s.step=="blast_pan" then
   if scene_pan(mid(0,s.blast_x-64,lab.width-128),mid(0,s.blast_y-64,lab.height-128)) then
    s.step="blast" s.age=0 explosion_start(s.blast_y,60)
   end
  elseif s.step=="blast" then
   step_particles(smoke,0) step_particles(debris,0.12)
   if s.age>=120 or s.age>1 and stat(49)!=60 then
    sfx(-1,3)
    scene_blast_done()
   end
  end
 end
 return true
end

function scene_bridge_depart()
 local s=scene s.step="rise" s.age=0 s.page=nil gravity=-1
 player.vy=-0.25
 s.radius=0
 s.army={} s.cells={} s.sound=-4
end
function scene_sol_depart()
 local s=scene s.step="lock" s.page=nil s.age=0
 s.actor={x=player.x+8,y=player.y+8} gravity=-1
end
function scene_blast_done()
 run.done[5]=true ending_enter(scene.ending)
end

-- Finish revealing the first view before the second half-turn and pullback.
function scene_bridge_motion(s)
 integrate(player,0,-0.006,1)
 if s.age==660 then cam_y=player.y-112 s.from_y=player.y end
 if s.age>=660 then
  player.y=s.from_y-128*min(1,(s.age-660)/113)
 end
 player.vy=max(-0.6,player.vy)
 s.zoom=s.age>=570 and min(1,0.25+(s.age-570)/120) or 1-min(0.75,max(0,s.age-180)/240)
 if s.step=="rise" or s.age<420 or s.age>=570 and s.age<660 then
  scene_pan(player.x+8-64/s.zoom,player.y+8-(64+56*mid(0,(s.age-570)/90,1))/s.zoom)
 end
 if s.step=="rise" then
  if s.age>=90 then s.step="reveal" s.age=0 end
 else
  local turn=s.age<=180 and min(60,s.age) or 120+(s.age-180)/2
  s.rotation=0.5+reverse_angle(270+turn)
  if s.age>=420 then s.rotation=0.5 end
  s.radius=s.age*0.037/s.zoom
  s.wing=s.age<180 and 96+flr(s.age/2)%2*16 or 96
  s.clear=s.age<420 and 1.5+2.5*s.age/420 or s.age<456 and 5 or s.age<480 and 6 or s.age<496 and 7 or 8
  if s.age<=420 and s.age%4==0 then bridge_army(s) end
  if s.age==508 then sfx(58,3) end
  if s.age>=773 then s.step="black" s.age=0 music(-1,500) end
 end
end

-- The cascade and final 32-frame blast finish in 120 frames (4 seconds).
-- At minimum zoom, rings fire immediately with 36, 24, 16, 12 frame gaps.
function bridge_army(s)
 for y=flr(cam_y/24)*24,cam_y+128/s.zoom,24 do
  for x=flr(cam_x/24)*24,cam_x+128/s.zoom,24 do
   local key=y*8+x/24
   if not s.cells[key] then bridge_spawn(s,x,y,key) end
  end
 end
end
function bridge_spawn(s,x,y,key)
 local dx=(x-player.x-2)/16 local dy=(y-player.y-5)/16
 if dx*dx+dy*dy<=s.radius*s.radius then
  s.cells[key]=true
  add(s.army,{x=x,y=y,born=s.age,r=12})
 end
end
