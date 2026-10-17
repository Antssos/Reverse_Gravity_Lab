-- Round progression, rewards and shared battery abilities.
function round_enter(n)
 if type(run)!="table" then run={done={},picked={},expired={},seen={},capacity=25} end
 if run.pending and run.pending!=n-1 then run.expired[run.pending]=true run.pending=nil end
 if run.done[n-1] and not run.picked[n-1] and not run.expired[n-1] then run.pending=n-1 end
 lab=lab or {}
 level.capacity=run.capacity lab.capacity=run.capacity
 local target=setting_value(n+1)
 if n==1 then level.target=target elseif n==2 then lab.target=target else third.target=target end
 deployed=nil collector=run.collect and {x=player.x,y=player.y,w=6,h=6} or nil
 reward_open=false reward_f=stat(28,9)
 save_progress()
end
-- Slots 25..30 are separate from campaign progress and handoff data.
function setting_value(i)
 local value=dget(24+i)
 local defaults=split("1,50,100,150,200,1")
 return value>0 and value or defaults[i]
end
function round_goal()
 return stage==1 and level.target or stage==2 and lab.target or third.target
end
function round_complete()
 if deposited<round_goal() then return end
 if stage==1 then finish() elseif stage==2 then lab_complete()
 elseif stage==3 then warehouse_capture() else fourth_complete() end
end
function reward_update()
 if not reward_open then
  if not run.pending or scene or tutorial or stage==2 and brief_page or dialog or fifth_story or state!="play" and state!="lab" or stage==1 and near_recycler() or (stage==2 or stage==5) and touch(player,lab.pod) or (stage==3 or stage==4) and near(gate) then
   reward_f=stat(28,9) return false
  end
 end
 local f=key_pressed(9,"reward_f")
 if not reward_open then
  if not f then return false end
  reward_open=true reward_choice=nil reward_ready=false reward_warning=false reward_page=1
 else
  if reward_warning then
   reward_age+=1
   if reward_age<225 then return true end
   reward_warning=false reward_choice=1
  else
   if reward_page<=2 then
    if f then reward_page+=1 end
    return true
   end
   local a,d=stat(28,4),stat(28,7)
   if not a and not d then reward_ready=true end
   if reward_ready and a!=d then reward_choice=a and 1 or 2 end
   if not f or not reward_choice then return true end
  end
  local n=run.pending
  if reward_choice==2 and n==3 then
   reward_warning=true reward_age=0 radio_begin() return true
  end
  run.pending=nil reward_open=false
  if reward_choice==2 then run.expired[n]=true
  else
   run.picked[n]=true
   if n==1 then run.capacity=50 level.capacity=50 lab.capacity=50
   elseif n==2 then run.bounce=true
   elseif n==3 then run.deploy=true
   else run.collect=true collector={x=player.x,y=player.y,w=6,h=6} end
  end
 end
 save_progress()
 interact_before=true f_before=true _ENV[9]=true
 return true
end
function draw_gift(x,y,notice)
 x-=8 y-=4
 local pending=notice==nil and run.pending or notice
 local c=pending and time()%1<0.5 and 11 or 6
 circfill(x+7,y+3,2,c) rectfill(x+5,y+3,x+9,y+4,c)
 line(x+4,y+5,x+10,y+5,c) pset(x+7,y+7,c)
 if pending then key_hint("F","",x+12,y) end
end
function popup_frame()
 rectfill(16,28,111,99,1)
 rect(16,28,111,99,12) rect(17,29,110,98,12) rect(19,31,108,96,12)
end
function modal_popup(selected,letter,overlay,caption)
 camera() if not overlay then pal() end popup_frame()
 line(22,35,36,35,12) line(22,37,28,37,7)
 line(95,91,105,91,12) line(101,89,105,89,7)
 local cx=caption=="NOTICE" and 64 or 51
 if cx==64 then
  key_hint("P","is the only way",28,53) ui_text("to back menu",42,66,7)
 else line(83,42,83,86,12)
 if caption then
  palt(0,false) palt(15,true) sspr(0,0,16,16,85,52,22,22) palt()
 else
 -- EVE's white shell, floating arms and blue visor.
 ovalfill(87,58,104,84,7)
 ovalfill(85,45,106,63,7) ovalfill(87,49,104,59,0)
 rectfill(90,52,93,55,12) rectfill(98,52,101,55,12)
 ovalfill(85,64,88,77,6) ovalfill(104,64,107,77,7)
 end
 end
 if letter then
  local title=caption or "EVE"
  ui_text(title,cx-#title*2,42,7)
  if cx!=64 then ending_lines(letter,52,7,14,cx) end
  if caption and cx!=64 and main_menu>3 then choice_boxes(selected,"CONFIRM","BACK")
  else rect(cx-22,86,cx+21,94,12) ui_text("CONFIRM",cx-14,88,7) end
 elseif state=="lab_invite" then
  ui_text("AN INVITATION",25,38,12)
  ending_lines("Will you come with me?",52,7,14,51)
  choice_boxes(selected,"ACCEPT","REJECT")
 elseif state=="choice" then
  ui_text("YOUR CHOICE?",22,42,7)
  choice_boxes(selected,"GET OUT","RETURN")
 else
  ui_text("GIFT RECEIVED",25,38,7)
  local labels=split("ION BATTERY UPGRADE KIT|COMPOSITE ELASTIC BATTERY CASING|DEPLOYMENT MODE MECH|MICRO-INTEGRATED DRONE","|",false)
  local title=labels[run.pending]
  ending_lines(title,49,7,16,51)
  choice_boxes(selected,"ACCEPT","REJECT")
 end
 if not letter then
  pair_hint("Select",16,104)
  key_hint("F","Confirm",73,104)
 end
end
function draw_reward()
 if not gift_words then
  gift_words=dialog_rows("I found this in the\nfactory. It could\nhelp us both.|I need it too, WALLE.\nIf you take it, I'll\nhave to find another\nway.;I was counting on\nthis one, too.|But it's your\nchoice, WALLE.;I need this one too,\nWALLE.|But you'll need it\nto reach me. Please,\ntake it.;I thought this might\nbe my way out.|If you take it, I'll\nhave to find another.")
  gift_warning=split("WALLE... I'm hurt.\nI can't keep this\nchannel open.|You need that mech\nto reach me.|Please. Take it. Now.","|",false)
 end
 if reward_warning then
  if reward_age<45 then radio_draw(reward_age)
  else draw_speech("EVE: TIMED MESSAGE",gift_warning[min(3,flr((reward_age-45)/60)+1)],12,64) end
 elseif reward_page<=2 then
  draw_speech("EVE",gift_words[run.pending][reward_page],12,64) key_hint("F","Next",96,118)
 else modal_popup(reward_choice) end
end
function choice_boxes(selected,left,right)
 for i=1,2 do
  local x=21+(i-1)*30 local c=selected==i and (main_menu and 10 or 12) or 5
  rect(x,78,x+29,93,c)
  local label=i==1 and left or right
  ui_text(label,x+15-#label*2,84,main_menu and 10 or 7)
 end
end
function collect_cell(who,b)
 if level.capacity<=charge or not touch(who,b) then return false end
 charge=min(level.capacity,charge+b.value) del(batteries,b) sfx(stage==3 and 59 or 16,3) return true
end
function cell_budget()
 if not run.bounce then return end
 local total=0
 for b in all(batteries) do total+=b.w-5 end
 while total>25 do local b=batteries[1] total-=b.w-5 del(batteries,b) end
end
function collector_step()
 if not collector or charge>=level.capacity then return end
 local target,nearest=nil,32767
 for b in all(batteries) do
  local dx,dy=b.x+b.w/2-collector.x-3,b.y+b.h/2-collector.y-3
  local distance=sqrt((dx/2)^2+(dy/2)^2)
  if distance<nearest then target=b nearest=distance end
 end
 if not target then return end
 local dx,dy=target.x+target.w/2-collector.x-3,target.y+target.h/2-collector.y-3
 local d=max(0.001,sqrt((dx/2)^2+(dy/2)^2))*2 local speed=min(1.6,d)
 collector.x+=dx/d*speed collector.y+=dy/d*speed collect_cell(collector,target)
end
function draw_collector()
 if not collector then return end
 local saved=drone drone={x=collector.x+3,y=collector.y+3}
 pal(8,10) pal(14,9) draw_drone() pal(8,8) pal(14,14) drone=saved
end
function cell_solids()
 if stage==5 then return fifth_solid_cache end
 if stage>=3 then return solid_cache end
 if stage==2 then return lab_solids() end
 return {{x=0,y=level.floor,w=192,h=16},{x=0,y=0,w=192,h=level.ceiling}}
end
-- One swept movement per axis, independent of the four player physics substeps.
function register_cell(b)
 b.safe=60
 if run.bounce then
  for s in all(cell_solids()) do
   if overlap(b,s) then b.y=b.y+b.h/2<s.y+s.h/2 and s.y-b.h or s.y+s.h end
  end
 end
 add(batteries,b)
end
function cell_step()
 local solids,g=cell_solids(),level.battery_g*(stage==1 and 1 or gravity)
 local width=stage>=3 and stage!=5 and 256 or 192 local height=stage>=3 and stage!=5 and 192 or stage>=2 and lab.height or 128
 local hazards={}
 for h in all(stage>=3 and stage!=5 and blades or stage>=2 and lab.pits or pits) do add(hazards,crusher_box(h)) end
 for b in all(batteries) do
  b.vy+=g
  for axis in all({"x","y"}) do
   local size=axis=="x" and "w" or "h" local velocity=axis=="x" and "vx" or "vy"
   local cross=axis=="x" and "y" or "x" local span=axis=="x" and "h" or "w"
   local low=b[cross] local high=low+b[span] local extent=b[size]
   local old=b[axis] local speed=b[velocity] local target=old+speed local hit=nil
   for s in all(solids) do
    if low<s[cross]+s[span] and high>s[cross] then
     if speed>0 and old+extent<=s[axis] and target+extent>=s[axis] then target=s[axis]-extent hit=s
     elseif speed<0 and old>=s[axis]+s[size] and target<=s[axis]+s[size] then target=s[axis]+s[size] hit=s
     elseif old<s[axis]+s[size] and old+extent>s[axis] and target<s[axis]+s[size] and target+extent>s[axis] then
      target=old+extent/2<s[axis]+s[size]/2 and s[axis]-extent or s[axis]+s[size] hit=s end
    end
   end
   b[axis]=target
   if hit then
    local previous=axis=="x" and hit.previous_x or hit.previous_y
    b[velocity]=2*(previous and hit[axis]-previous or 0)-speed
   end
  end
  if b.x<4 or b.x+b.w>width-4 then b.x=mid(4,b.x,width-4-b.w) b.vx=-b.vx end
  if b.y<0 or b.y+b.h>height then b.y=mid(0,b.y,height-b.h) b.vy=-b.vy end
  b.safe=max(0,(b.safe or 0)-1)
  local lost=false
  if b.safe==0 then
  for h in all(hazards) do if overlap(b,h) then lost=true break end end
  for bomb in all(bombs or {}) do if overlap(b,bomb) then lost=true break end end
  end
  if lost then burst(b) del(batteries,b) else collect_cell(player,b) end
 end
end
function deploy_update()
 local edge=key_pressed(22,"deploy_s")
 if deployed then
  local valid=false
  for s in all(cell_solids()) do if s==deployed then valid=true end end
  if not valid or edge or state!="play" and state!="lab" then deployed=nil return end
  player.x=deployed.x+deploy_x player.y=deployed.y+deploy_y
  player.vx=0 player.vy=0 player.grounded=true
 elseif edge and run.deploy and player.grounded then
  for s in all(cell_solids()) do
   if player.x<s.x+s.w and player.x+player.w>s.x and (abs(player.y+player.h-s.y)<0.2 or abs(player.y-s.y-s.h)<0.2) then
    deployed=s deploy_x=player.x-s.x deploy_y=player.y-s.y break
   end
  end
 end
end
function deployed_move()
 jump_before=stat(28,44)
 player.x=deployed.x+deploy_x player.y=deployed.y+deploy_y player.vx=0 player.vy=0 player.grounded=true
end
function iteration_update()
 save_progress()
 if skip_update() then return end
 if stage!=5 and scene_update() then reward_f=stat(28,9) return end
 if stage==5 then fifth_update() return end
 if reward_update() then return end
 if state=="gift_intro" then gift_intro_update() return end
 if stage>1 and (state=="play" or state=="lab") and not dialog and not brief_page then
  deploy_update()
  for s in all(cell_solids()) do s.previous_x=s.x s.previous_y=s.y end
 end
 base_update()
 if state=="play" or state=="lab" then
  collector_step()
  if deployed then deploy_update() end
 end
end
function iteration_draw()
 if stage==5 then fifth_draw() return end
 if deployed and stage==4 then mini_world() else base_draw() end
 if state=="play" or state=="lab" then
  if not deployed then draw_collector() end
 end
 if (state=="play" or state=="lab") and run.deploy and player.grounded and not dialog and not brief_page then
  key_hint("S",deployed and "Exit" or "Deploy",2,118)
 end
 if state=="gift_intro" then gift_intro_draw() end
 if reward_open then draw_reward() end
end
-- EVE's first-level gift transmission precedes the existing accident.
function gift_intro_update()
 gift_age+=1 frame+=1
 if gift_page>=4 then cam_x+=mid(-2,level.width/2-64-cam_x,2) end
 if gift_page==4 and gift_age==30 then sfx(16,3) end
 local edge=key_pressed(9,"f_before")
 if gift_page==1 or gift_page==5 then
  if gift_age>=45 then gift_page+=1 gift_age=0 end
 elseif edge and (gift_page!=4 or gift_age>=45) then gift_page+=1 gift_age=0 if gift_page==5 then radio_begin() end end
 if gift_page==6 then gift_intro_done() end
end
function gift_intro_draw()
 local page=gift_page
 if page==1 or page==5 then
  radio_draw(gift_age)
 else
  local lines=split("Hey, little guy.\nStill on the clock?|I've got something\nfor you.|And something for\nRed, too.","|",false)
  draw_speech("E??",lines[page-1],12)
  pal(7,5) pal(6,5) pal(12,5) draw_portrait(64) pal(0)
  key_hint("F","Next",96,118)
  if page==3 or page==4 and gift_age<30 then
   local y=page==3 and 108 or 108-102*min(1,gift_age/30)
   rectfill(110,y,116,y+5,9) rectfill(109,y-2,117,y,8)
   line(113,y-2,113,y+5,10) circ(111,y-3,1,10) circ(115,y-3,1,10)
  end
 end
 if page>=4 and abs(cam_x-(level.width/2-64))<1 then
  roof_flash(cam_x)
 end
 local ready=page==5 or page==4 and gift_age>=30
 pal(6,ready and 11 or 6) draw_gift(114,6,false) pal(6,6)
 if page==4 and gift_age>=30 and gift_age<45 then blast(113,6,(45-gift_age)/2) end
end

function mini_background()
 camera() cls(0) palt(0,false)
 for y=0,23 do for x=0,31 do
  local id=mget(48+x,y)
  sspr(id%16*8,flr(id/16)*8,8,8,x*4,18+y*4,4,4)
 end end
 memcpy(0x8000,0x6000,0x2000)
end
function mini_world()
 camera() pal(2,133,1) pal(3,134,1) memcpy(0x6000,0x8000,0x2000) palt(0,false)
 for y=0,23 do for x=0,31 do
  if (x<3 or x>=27 or y>=21 or x<10 and y>=18) and not fog[y*32+x] then rectfill(x*4,18+y*4,x*4+3,21+y*4,5) end
 end end
 for s in all(solid_cache) do
  if not s.hidden then sspr(16,16,8,4,s.x/2,18+s.y/2,s.w/2,s.h/2) end
 end
 for h in all(blades) do
  for x=h.x,h.x+h.w-2,4 do rectfill(x/2,18+h.y/2,x/2+1,19+h.y/2,6) end
 end
 if gate then sspr(0,96,24,28,gate.x/2,18+gate.y/2,gate.w/2,gate.h/2) end
 palt(15,true)
 for group in all({batteries,bombs}) do for b in all(group) do
  sspr(group==bombs and 112 or (b.w-6)*8,group==bombs and 112 or 56,b.w,b.h,b.x/2,18+b.y/2,b.w/2,b.h/2)
 end end
 for f in all(flashes) do
  if f.life>0 then circfill(f.x/2,18+f.y/2,1+f.life/4,10) end
 end
 for c in all(craft_list()) do sspr(64,96,18,12,c.x/2-1.5,18+c.y/2-1.5,9,6,c.dir<0) end
 sspr(0,0,16,16,player.x/2,18+player.y/2,8,8,false,gravity<0) palt()
 if collector then pal(8,10) pal(14,9) sspr(64,96,18,12,collector.x/2-3,18+collector.y/2-1.5,9,6) pal(0) end
 draw_charge()
 fifth_gravity(64,66)
end

function gift_intro_done()
 gift_page=6
 player.x=recycler.x+recycler.w/2-player.w/2 player.vx=0 player.vy=0
 run.seen.gifts=true run.pending=1 state="delivery_wait" delivery_wait=90
end
