-- The title bays are menu items; all dialogs share EVE's selector.
menu_labels=split("NEW GAME,CONTINUE,LEVEL SELECT,ENDLESS,ACHIEVEMENTS,SETTINGS",",",false)
function menu_begin()
 ending=nil scene=nil bridge_loader=nil
 main_menu=1 menu_open=false
 cache_titles()
 mf=stat(28,9) ma=stat(28,4) md=stat(28,7)
end

-- Save only level-entry progress and reward choices, never transient actors.
function save_progress()
 if not save_ready then return end
 local picked,expired=0,0
 for i=1,4 do
  if run.picked[i] then picked+=2^(i-1) end
  if run.expired[i] then expired+=2^(i-1) end
 end
 dset(1,stage) dset(2,picked) dset(3,expired) dset(0,101)
end

function menu_start(resume)
 local n=resume and dget(1) or 1
 local picked=resume and dget(2) or 0
 local expired=resume and dget(3) or 0
 save_ready=false main_menu=nil bridge_age=nil fifth_story=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="menu" reload(0x3100,0x3100,0x1200) start_round()
 for i=1,4 do
  run.done[i]=i<n
  run.picked[i]=band(picked,2^(i-1))!=0
  run.expired[i]=band(expired,2^(i-1))!=0
 end
 run.capacity=run.picked[1] and 50 or 25
 run.bounce=run.picked[2] run.deploy=run.picked[3] run.collect=run.picked[4]
 if n==2 then start_lab() music(7,0,7)
 elseif n==3 or n==4 then
  start_third()
  if n==4 then checkpoint={charge=0,gravity=1} start_fourth() music(7,0,7) end
 elseif n==5 then start_fifth({run=run}) end
 save_ready=true save_progress()
 f_before=true reward_f=true interact_before=true scene_f=true
end

function menu_update()
 local a=key_pressed(4,"ma") local d=key_pressed(7,"md")
 local f=key_pressed(9,"mf")
 if menu_open then
  if a!=d and (a or d) then menu_open=a and 1 or 2 end
  if f then
   if menu_open==2 then menu_open=false
   elseif main_menu==1 then menu_start(false)
   elseif main_menu==2 and dget(0)==101 then menu_start(true)
   elseif main_menu==6 then extcmd("shutdown")
   else menu_open=false end
  end
 elseif a!=d and (a or d) then main_menu=(main_menu+(a and -2 or 0))%6+1
 elseif f then menu_open=1 end
end

function menu_draw()
 camera() pal() palt() fillp() poke(0x5f54,0)
 pal(2,133,1) pal(3,134,1)
 reverse_title(555)
 local text=menu_labels[main_menu]
 local w=#text*4+8 local x=mid(1,10+(main_menu-1)*22-w/2,127-w)
 rectfill(x,98,x+w-1,106,0) rect(x,98,x+w-1,106,10)
 ui_text(text,x+4,100,10)
 rectfill(0,119,127,127,0)
 pair_hint("Select",1,120) key_hint("F","Confirm",88,120)
 if menu_open then
  local message="COMING SOON."
  local action="CONFIRM"
  if main_menu==1 then message="Overwrite save?"
  elseif main_menu==2 then message=dget(0)==101 and "Resume level?" or "NO SAVE."
  elseif main_menu==6 then message="Exit the game?" action="EXIT" end
  pal(1,0) pal(12,10) pal(7,10)
  modal_popup(menu_open,message,true,text,action) pal(0)
 end
end
