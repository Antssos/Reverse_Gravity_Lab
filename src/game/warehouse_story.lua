-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","Damn it, WALLE!\nYou wrecked my lab!",8,64,0},
 {"Dr.Red","Drones! Bomb that\nscrap heap!",8,64,1},
 {"Dr.Red","Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.",8,64,1},
 {"Eva","WALLE! Batteries\nincoming!",12,32,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,32,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,32,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0},
 {"Dr.Red","You came back?\nMeet me in the lab!",8,64,0}}

function warehouse_talk(first,last)
 dialog=warehouse_pages dialog_line=first dialog_last=last f_before=stat(28,9)
end
function warehouse_advance(edge)
 if not dialog then return false end
 if edge then
  dialog_line+=1
  if dialog_line>(dialog_last or #dialog) then
   dialog=nil dialog_last=nil
   if state=="capture" then state="choice" choice_ready=false end
   if state=="summon" then warehouse_enter_boss() end
  end
 end
 return true
end
function warehouse_enter_boss()
 if start_lab then start_lab() brief_page=nil stage=5 end
 state="boss_entry"
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture" scene_age=0 dialog=nil radio=nil bombs={} batteries={}
 del(platforms,exit_floor) gate=nil rebuild_third_solids()
 third_explosion({x=228,y=48,w=24,h=4})
 if not eva then eva={x=206,y=52,w=10,h=6,dir=1} end
 music(-1,300)
end
function warehouse_scene()
 scene_age+=1
 if state=="capture" and not dialog then
  eva.x+=mid(-2,224-eva.x,2) eva.y+=mid(-1,62-eva.y,1)
  cam_x=128 cam_y=0
  if scene_age>=90 then warehouse_talk(6,6) end
 elseif state=="choice" then
  local a=stat(28,4) local d=stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and (a or d) then
   choice_ready=false
   if a then state="normal_end" music(-1,300)
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth(false)
   end
  end
 elseif state=="summon" and scene_age==60 then warehouse_talk(8,8) end
end
function warehouse_overlay()
 if dialog then
  local page=dialog[dialog_line]
  if type(page)=="string" then
   rectfill(0,72,127,127,0) print(page,4,90,7)
  else
   warehouse_panel(page[1],page[2],page[3],page[4])
   if page[5]==1 then
    palt(0,false) palt(15,true)
    sspr(64,96,18,12,86,42,36,24) sspr(112,96,6,9,112,58,6,9) palt()
   elseif page[5]==2 then spr(112,100,48)
   elseif page[5]==3 and gate then
    print("top right bay",65,40,11) print("20 / trip   200 total",30,52,7)
   end
  end
  print("f: next",96,121,6)
 elseif state=="choice" then
  warehouse_panel("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 elseif state=="boss_entry" then
  camera() cls(0)
  if draw_lab then draw_lab() camera() else
   palt(0,false) map(32,0,-32,-96,24,29) palt()
   industrial_slab({x=38,y=108,w=52,h=4},false)
   palt(0,false) palt(15,true) spr(0,56,92,2,2) palt()
  end
  rectfill(96,0,127,9,0) rectfill(0,35,127,84,0) print("gravity lab",42,45,10)
  print("dr.red awaits",40,61,8) print("boss encounter pending",22,78,6)
 end
end
