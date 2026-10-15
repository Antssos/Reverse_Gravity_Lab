-- The title bays are menu items; all dialogs share EVE's selector.
menu_labels=split("LEVEL SELECT,ENDLESS,MULTIPLAYER,ACHIEVEMENTS,SETTINGS,EXIT",",",false)
function menu_begin()
 bridge_loader=nil
 if not main_menu then
  music(-1)
  if stage>2 or state=="lab_clear" or ending then cache_titles() end
  reload(0x3100,0x3100,0x1200) menu_music=true
 end
 ending=nil scene=nil
 main_menu=1 menu_open=false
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
 dset(4,max(dget(4),stage))
end

function menu_start(resume,n)
 n=n or (resume and dget(1) or 1)
 local picked=resume and dget(2) or 0
 local expired=resume and dget(3) or 0
 save_ready=false main_menu=nil bridge_age=nil fifth_story=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="menu" reload(0x3100,0x3100,0x1200) start_round()
 for i=1,4 do
  run.done[i]=i<n
  run.picked[i]=i<n and band(picked,2^(i-1))!=0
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
 if menu_music then music(7,500,7) menu_music=nil end
 if key_pressed(19,"menu_p") then menu_begin() return end
 local a=key_pressed(4,"ma") local d=key_pressed(7,"md")
 local f=key_pressed(9,"mf")
 if main_menu==1 and menu_open then
  if a!=d and (a or d) then flow=(flow+(a and 4 or 1))%6 end
  if f then
   if flow==0 then menu_open=false
   elseif flow<=max(1,dget(4)) then menu_start(true,flow) end
  end
  return
 end
 if menu_open then
  if a!=d and (a or d) then menu_open=a and 1 or 2 end
  if f then
   if menu_open==2 then menu_open=false
   elseif main_menu==6 then extcmd("shutdown")
   else menu_open=false end
  end
 elseif a!=d and (a or d) then main_menu=(main_menu+(a and -2 or 0))%6+1
 elseif f then menu_open=1 flow=0 end
end

function menu_draw()
 camera() pal() palt() fillp() poke(0x5f54,0)
 pal(2,133,1) pal(3,134,1)
 memcpy(0x6000,0xa240,0x1dc0) memset(0x7dc0,0,0x240)
 local text=menu_labels[main_menu]
 local w=#text*4+8 local x=mid(1,10+(main_menu-1)*22-w/2,127-w)
 rectfill(x,89,x+w-1,97,0) rect(x,89,x+w-1,97,10)
 ui_text(text,x+4,91,10)
 local bx=6+(main_menu-1)*22 rectfill(bx,105,bx+8,108,3) line(bx+1,105,bx+7,105,11)
 pair_hint("Select",1,120) key_hint("F","Confirm",54,120) key_hint("P","Menu",100,120)
 if main_menu==1 and menu_open then flow_draw() return end
 if menu_open then
  local message="COMING SOON."
  local action="CONFIRM"
  if main_menu==6 then message="Exit the game?" action="EXIT" end
  pal(1,0) pal(12,10) pal(7,10)
  modal_popup(menu_open,message,true,text,action) pal(0)
 end
end

function flow_draw()
 cls(0)
 local top=max(1,dget(4))
 for i=1,5 do
  local x=8+(i-1)*22 local c=flow==i and 7 or i<=top and 10 or 5
  if i<5 then line(x+12,46,x+22,46,c) end
  rect(x,40,x+12,52,c) ui_text(tostr(i),x+5,44,c)
 end
 line(102,53,102,65,5) line(24,65,102,65,5)
 line(24,65,24,73,5) line(54,65,54,73,5) line(84,65,84,73,5)
 rect(14,73,34,83,5) rect(44,73,64,83,5) rect(74,73,94,83,5)
 ui_text("???     ???    ???",19,76,5)
 ui_text("BACK",56,96,flow==0 and 10 or 5)
 pair_hint("Select",1,120) key_hint("F","Confirm",54,120) key_hint("P","Menu",100,120)
end
