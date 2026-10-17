-- Warehouse story pages reuse the existing portraits and gameplay sprites.
warehouse_pages={
 {"Dr.Red","I gave you one job,\nWALLE.",8,96},
 {"Dr.Red","Now my lab's in\npieces, and you've\nrun off with my\nequipment.",8,96},
 {"Dr.Red","Hunters, deploy.\nBring him down.",8,96},
 {"EVE","WALLE? Can you hear\nme?",12,64},
 {"WALLE","EVE? Where are you?",10,0},
 {"EVE","I'm on my way. Just\nkeep moving.",12,64},
 {"EVE","WALLE! There you\nare.",12,64},
 {"WALLE","EVE! You made it.",10,0},
 {"EVE","Of course. I said\nI'd come.",12,64},
 {"EVE","I found these on\nthe way. Take them.",12,64},
 {"Dr.Red","So, you found the\nexit.",8,96},
 {"Dr.Red","Don't get too\ncomfortable, WALLE.",8,96},
 {"Dr.Red","Units, take the\nwhite drone.",8,96},
 {"EVE","WALLE, go! Take the\ngravity device!",12,64},
 {"EVE","Don't waste this\nchance on me.",12,64},
 {"WALLE","I said we'd leave\ntogether.",10,0},
 {"Dr.Red","You came back for\nher? How touching.",8,96},
 {"Dr.Red","Let's see how long\nyou last without\nher.",8,96}}

function warehouse_talk(first,last)
 last=last or first
 if run.seen[first] then
  if first<last then warehouse_talk(first+1,last) else dialog=nil dialog_line=last+1 end
  return
 end
 dialog=warehouse_pages dialog_line=first dialog_last=last or first f_before=stat(28,9)
end
function warehouse_advance(edge)
 if dialog then
 if edge then
  run.seen[dialog_line]=true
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
 run.done[3]=true
 state="capture"
 eva=eva or {x=100,y=52,w=10,h=6,dir=1}
 capture_x=(eva.x<cam_x or eva.x+eva.w>cam_x+128) and mid(0,eva.x-59,128) or cam_x
 warehouse_talk(11,13)
end
function warehouse_scene(edge)
 if state=="capture" then
  cam_x=mid(cam_x-4,capture_x,cam_x+4)
  if cam_x!=capture_x then return end
  if eva then
   if dialog_line!=16 then warehouse_talk(14,15) return end
   flashes={eva}
   eva.x+=eva.w/2 eva.y+=eva.h/2 eva.life=160
   crack_x=eva.x-24 roof_blast_width=48
   music(-1)
   explosion_start(eva.y+1) eva=nil
   del(platforms,exit_floor) gate=nil rebuild_third_solids()
  else
   local f=flashes[1]
   f.life-=1 step_particles(smoke,0) step_particles(debris,0.12)
   if f.life==0 then
    reload(0x3100,0x3100,0x1200) music(7,1500,7)
    flashes={{x=236,y=56,life=0,scar=true}}
    state="choice" choice_ready=false choice=nil
   end
  end
 elseif state=="choice" then
  local a,d=stat(28,4),stat(28,7)
  if not a and not d then choice_ready=true end
  if choice_ready and a!=d then choice=a and 1 or 2 end
  if edge and choice then
   if choice==1 then run.expired[3]=true ending_enter("Luna")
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
 elseif state=="choice" then
  modal_popup(choice)
 end
end
