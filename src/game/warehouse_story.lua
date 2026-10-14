-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","Damn it, WALLE!\nYou wrecked my lab!",8,96,0},
 {"Dr.Red","Drones! Bomb that\nscrap heap!",8,96,1},
 {"Eva","Don't worry,\nI'm on the way.",12,64,0},
 {"Eva","Reverse gravity to\nreturn fire.\nDrone down:\n+5 energy.",12,64,1},
 {"Eva","WALLE! Batteries\nincoming!",12,64,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,64,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,64,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0},
 {"Dr.Red","You dare come back?\nWithout her to gather\nscattered batteries,\nyou stand no chance!",8,96,0},
 {"Dr.Red","You damn thing.\nTry this!",8,96,0}}

function warehouse_talk(first,last)
 dialog=warehouse_pages dialog_line=first dialog_last=last or first f_before=stat(28,9)
end
function warehouse_advance(edge)
 if dialog then
 if edge then
  dialog_line+=1
  if dialog_line>dialog_last then
   dialog=nil
  end
 end
 return true
 end
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture"
 eva=eva or {x=100,y=52,w=10,h=6,dir=1}
 capture_x=(eva.x<cam_x or eva.x+eva.w>cam_x+128) and mid(0,eva.x-59,128) or cam_x
 warehouse_talk(10)
end
function warehouse_scene(edge)
 if state=="capture" then
  cam_x=mid(cam_x-4,capture_x,cam_x+4)
  if cam_x!=capture_x then return end
  if eva then
   if dialog_line!=8 then warehouse_talk(7) return end
   flashes={eva}
   eva.x+=eva.w/2 eva.y+=eva.h/2 eva.life=160
   crack_x=eva.x-24 roof_blast_width=48
   music(-1)
   explosion_start(eva.y+1) eva=nil
   del(platforms,exit_floor) gate=nil rebuild_third_solids()
  else
   local f=flashes[1]
   if f.life==61 and stat(49)>=0 then return end
   f.life-=1 step_particles(smoke,0) step_particles(debris,0.12)
   if f.life==60 then music(7,1500,7) end
   if f.life==0 then
    flashes={{x=236,y=56,life=0,scar=true}}
    state="choice" choice_ready=false choice=nil
   end
  end
 elseif state=="choice" then
  local a,d=stat(28,4),stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and a!=d then choice=a and 1 or 2 end
  if edge and choice then
   if choice==1 then state="normal_end"
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth()
   end
  end
 end
end
function warehouse_overlay()
 if dialog then
  local page=dialog[dialog_line]
   dialogue_page(page)
   if page[5]==1 then
    palt(0,false) palt(15,true)
    sspr(64,96,18,12,90,96,36,24) sspr(112,112,6,9,118,110,6,9) palt()
   elseif page[5]==2 then spr(112,110,108)
   end
 elseif state=="choice" then
  ui_text("YOUR CHOICE ?",38,24,7)
  rect(10,46,60,82,7) rect(11,47,59,81,7)
  rect(68,46,118,82,7) rect(69,47,117,81,7)
  ui_text("GET OUT",22,62,7) ui_text("RETURN",82,62,7)
  ui_text("Press",2,103,7)
  rect(23,101,29,109,7) ui_text("A",25,103,7)
  rect(31,101,37,109,7) ui_text("D",33,103,7)
  ui_text("to select,",39,103,7)
  rect(80,101,86,109,7) ui_text("F",82,103,7)
  ui_text("to choose",88,103,7)
  if choice then
   local x=choice*58-48
   rect(x,46,x+50,82,10) rect(x+1,47,x+49,81,10)
  end
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 end
end
