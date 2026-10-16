-- The title bays are menu items; all dialogs share EVE's selector.
menu_labels=split("SELECT LEVEL,ENDLESS,MULTIPLAYER,ACHIEVEMENTS,SETTINGS,BACK")
function menu_begin()
 if not main_menu then
  save_progress() menu_ram={}
  menu_ram[1]=menu_bytes(0x8000) menu_ram[2]=menu_bytes(0xa000) menu_ram[3]=menu_bytes(0x3100)
  menu_loader=bridge_loader bridge_loader=nil
  menu_song=stat(57) and stat(54) or -1 menu_fx=stat(49) menu_note=stat(53)
  music(-1) sfx(-1,3)
  if stage>2 or state=="lab_clear" or ending then cache_titles() end
  reload(0x3100,0x3100,0x1200) menu_music=true
 end
 main_menu=1 menu_open=false menu_exit=false
 while stat(30) do local key=stat(31) end
 menu_keys={} menu_keys[9]=1
end
function menu_bytes(addr,data)
 if (data) poke(addr,ord(data,1,8192))
 return chr(peek(addr,8192))
end
function menu_return()
 music(-1)
 menu_bytes(0x8000,menu_ram[1]) menu_bytes(0xa000,menu_ram[2]) menu_bytes(0x3100,menu_ram[3])
 menu_ram=nil bridge_loader=menu_loader menu_loader=nil
 main_menu=nil menu_open=false menu_music=nil
 music(menu_song,0,7) if menu_fx>=0 then sfx(menu_fx,3,menu_note) end
 f_before=stat(28,9) if fifth_keys then fifth_keys[9]=f_before end interact_before=f_before reward_f=f_before scene_f=f_before _ENV[9]=f_before
 jump_before=stat(28,44) flip_before=stat(28,26) reverse_before=flip_before _ENV[26]=flip_before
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

function menu_start(resume,n)
 n=n or (resume and dget(1) or 1)
 local picked=resume and dget(2) or 0
 local expired=resume and dget(3) or 0
 save_ready=false main_menu=nil bridge_age=nil fifth_story=nil
 scene=nil ending=nil bridge_loader=nil menu_loader=nil menu_ram=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="menu" reload(0x3100,0x3100,0x1200) start_round()
 for i=1,4 do
  run.done[i]=i<n
  run.picked[i]=i<n and band(picked,2^(i-1))!=0
  run.expired[i]=i<n and band(expired,2^(i-1))!=0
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

function menu_pressed(key)
 local age=stat(28,key) and (menu_keys[key] or 0)+1 or 0
 menu_keys[key]=age
 return age==1 or key!=9 and age>9 and age%4==2 or age==0 and menu_taps[key] or false
end
function menu_update()
 if menu_music then music(7,500,7) menu_music=nil end
 menu_taps={}
 while stat(30) do
  local k=ord(stat(31)) if k<97 then k+=32 end
  k-=93 menu_taps[k]=true
 end
 local a=menu_pressed(4) local d=menu_pressed(7)
 local f=menu_pressed(9)
 local w=menu_pressed(26) local s=menu_pressed(22)
 if not menu_open or main_menu==6 then a=a or w d=d or s end
 if menu_open and main_menu<5 then
  if main_menu==1 then
   if a or d or w or s then flow_move(a and 1 or d and 2 or w and 3 or 4) end
  elseif main_menu==4 and not menu_exit then
   if w then if photo<=4 then menu_exit=true else photo-=4 end end
   if s and photo<=8 then photo+=4 end
   if a and photo%4!=1 then photo-=1 end
   if d and photo%4!=0 then photo+=1 end
   if a or d or w or s then flow_confirm=nil end
  elseif s then menu_exit=false end
  if menu_exit then
   flow_confirm=nil
   if f then menu_open=false menu_exit=false end
   return
  end
 end
 if main_menu==5 and menu_open then
  settings_update(a,d,f,w,s) return
 end
 if main_menu%3==1 and menu_open then
  if flow_confirm and time()>flow_confirm then
   flow_confirm=nil
   if main_menu==4 then
    if photo<=#achievement_arts then main_menu=1 flow_prepare() flow=21+photo end
   elseif flow_nodes[flow][10] or flow_nodes[flow][7]==11 then flow_enter() end
  elseif f then
   if flow_confirm then
    flow_confirm=nil
    local tab=main_menu
    if dget(6)==6 then
     for reset=0,7 do dset(reset,0) end
     dset(31,0) achievement_queue={} achievement_toast=nil
     menu_start(false,1) menu_begin() main_menu=tab menu_open=1
    else dset(6,6) dset(31,2^#achievement_arts-1) end
    local selected=flow flow_prepare() flow=selected
   else flow_confirm=time()+0.3 end
  end
  if main_menu==1 then flow_x=mid(0,flow_nodes[flow][1]-64,flow_width-128) end
  return
 end
 if menu_open then
  if main_menu==6 and a!=d then menu_open=mid(1,menu_open+(a and -1 or 1),2) end
  if f then if main_menu==6 and menu_open==1 then menu_return() else menu_open=false end end
  return
 elseif a!=d then main_menu=mid(1,main_menu+(a and -1 or 1),6)
 elseif f then
  menu_open=1 photo=1 settings_row=1 if main_menu==1 then flow_prepare() end
 end
end

function menu_draw()
 camera() pal() palt() fillp() poke(0x5f54,0)
 pal(2,133,1) pal(3,3,1) pal(15,135,1)
 if main_menu==1 and menu_open then flow_draw()
 elseif main_menu==4 and menu_open then photo_draw()
 elseif main_menu==5 and menu_open then settings_draw()
 else
  memcpy(0x6000,0xa240,0x1dc0) memset(0x7dc0,0,0x240)
  local text=menu_labels[main_menu]
  local w=#text*4+8 local x=mid(1,10+(main_menu-1)*22-w/2,127-w)
  rectfill(x,89,x+w-1,97,0) rect(x,89,x+w-1,97,10)
  ui_text(text,x+4,91,10)
  local bx=6+(main_menu-1)*22 rectfill(bx,105,bx+8,108,3) line(bx+1,105,bx+7,105,11)
  if menu_open then
   pal(1,0) pal(12,10) pal(7,10)
   modal_popup(menu_open,main_menu==6 and "RESUME GAME?" or "IN DEVELOPMENT",true,menu_labels[main_menu],main_menu==6 and "RETURN" or nil) pal(0)
  end
 end
 key_hint("W","",1,120) key_hint("A","",10,120) key_hint("S","",19,120) key_hint("D","Move",28,120) key_hint("F","Confirm",88,120)
end


-- x, y, parent, entry chapter, glyph, label, entry action, action argument, optional achievement ID.
function flow_prepare()
 flow_nodes=dialog_rows("24|60|0|1|1|LEVEL 1|0|0;66|60|1|1|D|EVE TRANSMISSION|1|0;108|88|2|2|G|LEAVE GIFT FOR EVE|2|1;158|60|2|2|2|LEVEL 2|0|0;200|60|4|2|D|SURVEILLANCE|3|0;242|88|5|3|G|LEAVE GIFT FOR EVE|2|2;280|60|5|3|D|EVE DIALOGUE|4|0;326|60|7|3|3|LEVEL 3|0|0;376|60|8|3|?|SAVE EVE OR GET OUT|5|0;376|84|9|3|L|LUNA|10|Luna|1;420|88|9|4|G|LEAVE GIFT FOR EVE|2|3;470|60|9|4|4|LEVEL 4|0|0;512|60|12|4|D|RESCUE TRANSMISSION|6|0;554|88|13|5|G|LEAVE GIFT FOR EVE|2|4;594|60|13|5|D|BOSS DIALOGUE|7|0;662|60|15|5|5|LEVEL 5|0|0;728|60|16|5|2|BOSS PHASE 2|8|0;770|60|17|5|D|FINAL SCENE|9|Terra;770|84|17|5|D|SOL SCENE|9|Sol;816|60|18|5|T|TERRA|10|Terra|2;816|84|19|5|S|SOL|10|Sol|3;376|32|10|3|A|LUNA|11|Luna|1;790|32|20|5|A|TERRA|11|Terra|2;862|32|21|5|A|SOL|11|Sol|3")
 local unlocked=dget(6)==6
 flow_width=128
 for i=1,#flow_nodes do
  local n=flow_nodes[i]
  flow_width=max(flow_width,n[1]+24)
  if n[7]==0 and n[4]==stage then flow=i end
  n[10]=unlocked n[11]=unlocked and 11 or 5
 end
 flow_x=mid(0,flow_nodes[flow][1]-64,flow_width-128)
end
function flow_move(direction)
 flow_confirm=nil
 if menu_exit then menu_exit=direction!=4 return end
 local target=ord("@route_links@",(flow-1)*4+direction)-65
 if target==0 then menu_exit=true else flow=target end
end

function flow_enter()
 local n=flow_nodes[flow] local k=n[7] local arg=n[8]
 if k==11 then main_menu=4 photo=n[9] return end
 menu_start(true,n[4])
 if n[4]>=4 then run.deploy=true run.picked[3]=true run.expired[3]=nil end
 if k==0 then
  if stage==2 then lab_briefing_done()
  else
   tutorial_done()
   if stage==3 or stage==4 then warehouse_advance(true) warehouse_advance(true)
   elseif stage==5 then fifth_story=nil fifth_phase_pending=false run.seen.fifth_intro=true end
  end
 elseif k==1 then tutorial=nil state="gift_intro" gift_age=0 gift_page=1 radio_begin()
 elseif k==2 then
  dialog=nil brief_page=nil fifth_story=nil run.pending=arg run.picked[arg]=nil run.expired[arg]=nil
  reward_open=true reward_choice=2 reward_ready=false reward_warning=false
  if stage==5 then fifth_phase_pending=false end
 elseif k==3 then run.seen.bridge=nil lab_complete()
 elseif k==4 then run.seen[3]=nil run.seen[4]=nil warehouse_talk(3,4)
 elseif k==5 then
  dialog=nil run.done[3]=true state="choice" choice=nil choice_ready=false
  reload(0x3100,0x3100,0x1200) music(7,0,7)
 elseif k==6 then run.seen.fourth_bridge=nil dialog=nil scene_begin("bridge")
 elseif k==7 then fifth_talk("intro")
 elseif k==8 or k==9 then fifth_story=nil fifth_phase_begin(k==8 and 2 or 3)
 else ending_enter(arg) end
end
function flow_draw()
 menu_header("SELECT LEVEL")
 clip(0,16,128,88) camera(flow_x,0)
 for grid=flr(flow_x/16)*16,flow_x+128,16 do line(grid,16,grid,102,1) end
 for i=1,#flow_nodes do
  local n=flow_nodes[i] local p=flow_nodes[n[3]]
  if p then line(p[1],p[2],n[1],p[2],5) line(n[1],p[2],n[1],n[2],5) end
  if n[7]==2 then fillp(0x5a5a) line(n[1],n[2]+10,n[1],102,5) fillp() end
 end
 fillp(0x5a5a) line(108,102,770,102,5) line(770,102,770,84,5) fillp()
 for k=1,#flow_nodes do
  local n=flow_nodes[k] local x,y=n[1],n[2] local kind=n[7]
  if x+24>=flow_x and x-24<=flow_x+128 then
  local enabled=n[10]
  local c=flow==k and not menu_exit and 7 or enabled and 12 or 5
  local w,h=kind==0 and 20 or kind==11 and 12 or 11,kind%11==0 and 12 or 6
  if kind==2 then
   for d=-13,13 do
    local span=10-abs(d)
    if c==7 then pset(x-span-3,y+d,10) pset(x+span+3,y+d,10) end
    if span>=0 then line(x-span+2,y+d+2,x+span+2,y+d+2,1) line(x-span,y+d,x+span,y+d,0) pset(x-span,y+d,c) pset(x+span,y+d,c) end
   end
   line(x-4,y-4,x-1,y-7,n[11])
  else
   rectfill(x-w+2,y-h+2,x+w+2,y+h+2,1)
   rectfill(x-w,y-h,x+w,y+h,0) rect(x-w,y-h,x+w,y+h,c)
   line(x-w+2,y-h+2,x-w+6,y-h+2,n[11])
   if kind==11 and enabled then achievement_icon(n[9],x-8,y-7) end
   if c==7 then rect(x-w-3,y-h-3,x+w+3,y+h+3,10) end
  end
  local text=not enabled and "?" or kind==0 and n[6] or kind==11 and "" or tostr(n[5])
  ui_text(text,x-#text*2,y-2,c)
  end
 end
 camera() clip()
 rectfill(flow_x/flow_width*128,105,(flow_x+128)/flow_width*128-1,106,5)
 local n=flow_nodes[flow]
 rectfill(1,108,126,116,1) line(1,108,1,116,10)
 ui_text(n[10] and n[6] or "?",4,110,10)
 menu_back(menu_exit)
end

function menu_header(title)
 cls(0) rectfill(0,0,127,14,1)
 ui_text(title,6,5,10)
end
function photo_draw()
 menu_header("ACHIEVEMENTS")
 for i=1,12 do
  local x=10+(i-1)%4*27 local y=18+flr((i-1)/4)*29
  local c=i==photo and not menu_exit and 10 or 5
  rect(x,y,x+25,y+25,c) rect(x+1,y+1,x+24,y+24,c)
  rect(x+3,y+3,x+22,y+22,c)
  if i<=3 and band(dget(31),shl(1,i-1))!=0 then achievement_icon(i,x+5,y+5)
  else ui_text("?",x+11,y+10,c) end
 end
 local unlocked=photo<=3 and band(dget(31),shl(1,photo-1))!=0
 rectfill(4,106,123,118,1) line(4,106,4,118,10)
 ui_text(unlocked and achievement_labels[photo] or "?",6,108,10)
 ui_text(unlocked and "RECORDED" or "NOT RECORDED",6,114,13)
 menu_back(menu_exit)
end

function settings_update(a,d,f,w,s)
 if menu_open==2 then
  if f then menu_open=1 end
  return
 end
 if w!=s then settings_row=mid(0,settings_row+(w and -1 or 1),8) end
 if f then
  if settings_row==0 then menu_open=false
  elseif settings_row==8 then menu_open=2
  elseif settings_row==7 then for i=1,6 do dset(24+i,0) end
  end
 end
 if a==d then return end
 local delta=a and -1 or 1
 if settings_row==0 or settings_row>6 then return end
 local i=settings_row local value=setting_value(i)
 if i==1 or i==6 then
  local options=split("0.5,1,2,4,10") local at=2
  for j=1,5 do if options[j]==value then at=j end end
  value=options[(at+delta-1)%5+1]
 else value=mid(25,value+delta*25,1000) end
 dset(24+i,value)
end

function settings_draw()
 if menu_open==2 then
  menu_header("LEARN MORE") ui_text("/ ANTS",86,5,12)
  rectfill(4,31,123,94,1) line(4,31,4,94,10)
  local big=chr(6).."w"..chr(6).."t"
  print(big.."all designed",16,43,10)
  print(big.."by ants",36,61,10)
  ui_text("wscazsos@gmail.com",28,83,7)
 
  return
 end
 menu_header("SYSTEM CONFIG")
 menu_back(settings_row==0)
 local labels=split("EVE CELLS,LEVEL 1 GOAL,LEVEL 2 GOAL,LEVEL 3 GOAL,LEVEL 4 GOAL,BOSS HP,RESET DEFAULTS,LEARN MORE",",",false)
 for i=1,8 do
  local y=20+(i-1)*10 local selected=settings_row==i
  rectfill(4,y-2,123,y+6,selected and 1 or 0)
  if selected then line(4,y-2,4,y+6,10) end
  ui_text(labels[i],9,y,selected and 7 or 6)
  if i<=6 then
   local text=tostr(setting_value(i))..((i==1 or i==6) and "x" or "")
   ui_text(text,120-#text*4,y,selected and 10 or 13)
  end
 end
 line(4,101,123,101,5)
 ui_text("AUTO SAVED",6,106,12)

end

function menu_back(selected)
 rectfill(104,5,126,13,1) rectfill(102,3,124,11,0)
 rect(102,3,124,11,selected and 7 or 12)
 if selected then rect(100,1,126,13,10) end
 ui_text("Back",106,5,selected and 7 or 12)
end

