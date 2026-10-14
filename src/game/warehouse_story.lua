-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","Damn it, WALLE!\nYou wrecked my lab!",8,96,0},
 {"Dr.Red","Drones! Bomb that\nscrap heap!",8,96,1},
 {"Dr.Red","Reverse gravity to\nsend bombs back.\nDestroy a drone:\n+5 energy.",8,96,1},
 {"Eva","WALLE! Batteries\nincoming!",12,64,2},
 {"Eva","Charge the bay at\nthe top right to\nopen the warehouse\ndoor!",12,64,3},
 {"Eva","Don't worry about me.\nTake the gravity\ndevice. Get out!",12,64,0},
 {"WALLE","We leave together!\nHer blast opened a\nright-hand tunnel.\nPower the left bay.",10,0,0}}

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
  end
 end
 return true
end
function warehouse_capture()
 if stage!=3 or state!="play" then return end
 state="capture" scene_age=0 dialog=nil radio=nil bombs={} batteries={}
 del(platforms,exit_floor) gate=nil rebuild_third_solids()
 third_explosion({x=228,y=48,w=24,h=4},true)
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
   if a then state="normal_end" music(-1,300)
   else
    checkpoint={x=player.x,y=player.y,charge=charge,gravity=gravity}
    start_fourth(false)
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
    sspr(64,96,18,12,86,42,36,24) sspr(112,112,6,9,112,58,6,9) palt()
   elseif page[5]==2 then spr(112,100,48)
   elseif page[5]==3 and gate then
    print("top right bay",65,40,11) print("25 / trip   200 total",30,52,7)
   end
 elseif state=="choice" then
  draw_speech("WALLE","A: Thanks, Eva. I'll\nexpose the illegal\nexperiments outside.\nD: We leave together.",10,0)
 elseif state=="normal_end" then
  camera() cls(0) print("normal end",44,55,7) print("the truth leaves the warehouse",7,69,6)
 end
end
