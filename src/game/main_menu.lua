-- Explicit directory snapshot accompanies PICO-8's automatic cart data.
function storage_set(index,value)
 dset(index,value) save_dirty=true
end
function storage_flush()
 if save_dirty then cstore(0,0x5e00,256,"ants_directory.p8") save_dirty=false end
end
-- The title bays are menu items; all dialogs share EVE's selector.
save_keys={"intro","delivery","lab","fifth_intro","controls","gifts"}
menu_labels=split("SELECT LEVEL,ENDLESS,MULTIPLAYER,ACHIEVEMENTS,SETTINGS,BACK")
function menu_begin()
 if not main_menu then
  save_progress() menu_ram={}
  menu_ram[1]=menu_bytes(0x8000) menu_ram[2]=menu_bytes(0xa000) menu_ram[3]=menu_bytes(0x3100)
  menu_loader=bridge_loader bridge_loader=nil
  menu_song=stat(57) and stat(54) or -1
  music(-1) sfx(-1,3)
  if stage>2 or state=="lab_clear" or ending then cache_titles() end
  reload(0x3100,0x3100,0x1200) menu_music=true
 end
 menu_toggle=nil
 main_menu=1 menu_open=false menu_exit=false menu_dirty=true
 while stat(30) do local key=stat(31) end
 menu_keys={} menu_keys[9]=1 menu_keys[19]=1
 photo=1 flow_prepare()
end
function menu_bytes(addr,data)
 if (data) poke(addr,ord(data,1,8192))
 return chr(peek(addr,8192))
end
function menu_return()
 menu_bytes(0x8000,menu_ram[1]) menu_bytes(0xa000,menu_ram[2]) menu_bytes(0x3100,menu_ram[3])
 menu_ram=nil bridge_loader=menu_loader
 main_menu=nil
 music(menu_song,0,7)
 f_before=stat(28,9) interact_before=f_before reward_f=f_before scene_f=f_before _ENV[9]=f_before
 jump_before=stat(28,44) flip_before=stat(28,26) reverse_before=flip_before _ENV[26]=flip_before
end

function directory_current()
 if state=="dead" then return max(1,dget(1)) end
 if ending then return ending=="Luna" and 31 or ending=="Terra" and 32 or 33 end
 if reward_open then return stage==2 and 8 or stage==3 and 14 or stage==4 and 21 or 26 end
 if stage==1 then return tutorial=="intro" and 2 or tutorial=="delivery" and 4 or state!="play" and 6 or collection_guidance and 5 or 3 end
 if stage==2 then return state=="lab_clear" and 12 or state=="lab_invite" and 10 or brief_page and 7 or 9 end
 if stage==3 then return state=="choice" and 18 or state=="capture" and 16 or dialog and (dialog_line<=6 and 13 or 16) or frame>=300 and 17 or 15 end
 if stage==4 then return scene and 23 or dialog and 20 or 22 end
 return boss.phase==3 and (ending_resolve()=="Terra" and 29 or 30) or fifth_story and 25 or boss.phase==2 and 28 or 27
end

-- Commit progress and the current gift state together when an M segment ends.
function save_progress()
 if not save_ready or main_menu then return end
 local node=directory_current()
 local completed=split("4,6,10,16,18,23,28,29,30")
 local boundary=false
 for checkpoint in all(completed) do if node==checkpoint then boundary=true end end
 if not boundary then node=dget(0)==103 and max(1,dget(1)) or 1 end
 if dget(0)==103 and dget(1)==node then return end
 local picked,expired=0,0
 for i=1,4 do
  if run.picked[i] then picked+=2^(i-1) end
  if run.expired[i] then expired+=2^(i-1) end
 end
 local seen=0
 for j=1,6 do if run.seen[save_keys[j]] then seen+=2^(j-1) end end
 local unlocked=dget(5)
 if dget(0)==0 then unlocked=node
 elseif dget(0)<103 then
  local entries=split("6,10,18,23,30") unlocked=entries[max(stage,unlocked)]
 end
 unlocked=max(node,unlocked)
 local values={node,picked,expired,run.pending or 0,unlocked,0,seen,1}
 for k=1,8 do if k!=6 and dget(k)!=values[k] then storage_set(k,values[k]) end end
 if dget(0)!=103 then storage_set(0,103) end
end

function menu_start(resume,n)
 n=n or (resume and dget(1) or 1)
 local picked=resume and dget(2) or 0
 local expired=resume and dget(3) or 0
 local pending=resume and dget(4) or 0
 local seen=resume and dget(7) or 0
 local phase=resume and dget(0)<103 and dget(8) or 1
 save_ready=false main_menu=nil bridge_age=nil fifth_story=nil
 scene=nil ending=nil bridge_loader=nil menu_loader=nil menu_ram=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 state="menu" reload(0x3100,0x3100,0x1200) start_round()
 for i=1,4 do
  run.done[i]=i<n
  run.picked[i]=band(picked,2^(i-1))!=0
  run.expired[i]=band(expired,2^(i-1))!=0
 end
 for j=1,6 do local key=save_keys[j] run.seen[key]=band(seen,2^(j-1))!=0 end
 run.pending=pending>0 and pending<=n and pending or nil
 if run.seen.intro then tutorial=nil recall_open=not run.seen.controls end
 if run.seen.delivery then delivery_unlocked=true collection_guidance=true end
 run.capacity=run.picked[1] and 50 or 25 level.capacity=run.capacity
 run.bounce=run.picked[2] run.deploy=run.picked[3] run.collect=run.picked[4]
 if n==2 then start_lab() music(7,0,7)
 elseif n==3 or n==4 then
  start_third()
  if n==4 then checkpoint={charge=0,gravity=1} start_fourth() music(7,0,7) end
 elseif n==5 then start_fifth({run=run,charge=0}) fifth_entry.phase=max(1,phase) if phase==2 then fifth_reset() end end
 save_ready=true
 f_before=true reward_f=true interact_before=true scene_f=true
end

function directory_reset()
 menu_start(false,1)
 save_ready=false menu_begin() save_ready=true
 for i=0,8 do storage_set(i,0) end
 storage_set(0,103) storage_set(1,1) storage_set(5,1)
 storage_set(31,0) storage_set(32,0)
 achievement_queue={} achievement_toast=nil
 main_menu=1 menu_open=true flow_prepare() menu_dirty=true
end

function menu_pressed(key)
 local down=stat(28,key) local next=menu_keys[key]
 local fire=down and (not next or key!=9 and key!=19 and time()>=next)
 menu_keys[key]=down and (fire and time()+0.15 or next) or nil
 return fire or not down and menu_taps[key] or false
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
 local p=menu_pressed(19)
 if p and menu_open and main_menu%3==1 then
  if menu_toggle and time()<menu_toggle then
   menu_toggle=nil
   if dget(6)!=6 and dget(5)<=2 then storage_set(6,6)
   else directory_reset() return end
   local selected=flow flow_prepare() flow=selected menu_dirty=true
  else menu_toggle=time()+0.3 end
 end
 if a or d or w or s then menu_toggle=nil end
 if a or d or f or w or s then menu_dirty=true end
 if not menu_open or main_menu==6 then a=a or w d=d or s end
 if menu_open and main_menu<5 then
  if main_menu==1 then
   if a or d or w or s then flow_move(a and 1 or d and 2 or w and 3 or 4) end
  elseif main_menu==4 and not menu_exit then
   if w then if photo<=4 then menu_exit=true else photo-=4 end end
   if s and photo<=8 then photo+=4 end
   if a and photo%4!=1 then photo-=1 end
   if d and photo%4!=0 then photo+=1 end
  elseif s then menu_exit=false end
  if menu_exit then
   if f then menu_open=false menu_exit=false end
   return
  end
 end
 if main_menu==5 and menu_open then
  settings_update(a,d,f,w,s) return
 end
 if main_menu%3==1 and menu_open then
  if f then
   if main_menu==4 then
    if photo<6 then main_menu=1 flow_prepare() flow=ord("ABCD,",photo)-33 end
   elseif flow_nodes[flow][10] then flow_enter() end
  end
  if main_menu==1 then flow_x=mid(0,flow_nodes[flow][1]-64,flow_width-128) end
  return
 end

 if menu_open then
  if f then if main_menu==6 then menu_return() else menu_open=false end end
  return
 elseif a!=d then main_menu=(main_menu+(a and -2 or 0))%6+1
 elseif f then
  menu_open=1 photo=1 settings_row=1 if main_menu==1 then flow_prepare() end
 end
end

function menu_cached_draw()
 if menu_dirty or main_menu==5 then
  menu_draw() memcpy(0x8000,0x6000,0x2000) menu_dirty=false
 else memcpy(0x6000,0x8000,0x2000) end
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
   modal_popup(1,"IN DEVELOPMENT",true,main_menu==6 and "NOTICE" or menu_labels[main_menu]) pal(0)
  end
 end
 key_hint("W","",1,120) key_hint("A","",10,120) key_hint("S","",19,120) key_hint("D","Move",28,120)
 key_hint("F","Confirm",88,120)
end


-- x, y, parent, entry chapter, glyph, label, entry action, action argument, optional achievement ID.
function flow_prepare()
 flow_nodes=dialog_rows("24|60|0|1|1|L10 : MODERN TIMES|0|0;70|60|1|1|D11|D11 : CLOCK IN|12|intro;112|60|2|1|M11|M11 : THE DAILY GRIND|13|1;154|60|3|1|D12|D12 : NEXT IN LINE|12|delivery;196|60|4|1|M12|M12 : DELIVERY CIRCUIT|13|2;238|60|5|1|D13|D13 : A FAULT IN THE LINE|1|0;288|60|6|2|2|L20 : NEWTON'S ERROR|0|1;318|88|7|2|G10|G10 : ENTANGLEMENT|2|1;338|60|7|2|M21|M21 : ZERO-POTENTIAL POINT|13|1;388|60|9|2|D21|D21 : AN INVITATION|5|0;388|32|10|2||A05 : NINE TO FIVE|11|0|5;438|60|10|3|3|L30 : THE WILD HUNT|0|0;488|60|12|3|D31|D31 : A VOICE IN THE STATIC|13|0;513|88|13|3|G20|G20 : A NARROWER PATH|2|2;538|60|13|3|M31|M31 : THE PREY TURNS|13|1;580|60|15|3|D32|D32 : THE WHITE STAG|4|0;622|60|16|3|M32|M32 : THE GATE UNSEALED|13|2;664|60|17|3|C31|C31 : THE LAST CROSSROADS|5|0;714|60|18|4|4|L40 : INTO THE ABYSS|0|0;764|60|19|4|D41|D41 : A VOW AGAINST THE WORLD|13|0;789|88|20|4|G30|G30 : THE UNBEARABLE WEIGHT OF BEING|2|3;814|60|20|4|M41|M41 : FORTUNE'S WHEEL|13|1;856|60|22|4|D42|D42 : A VOICE FROM THE ABYSS|6|0;906|60|23|5|5|L50 : THE RED KING'S ENDGAME|0|0;956|60|24|5|D51|D51 : WHITE TO MOVE|7|0;981|88|25|5|G40|G40 : THE LAST GAMBIT|2|4;1006|60|25|5|M51|M51 : THE OPENING|13|1;1048|60|27|5|M52|M52 : NO SAFE SQUARE|8|1;1090|60|28|5|D53|D53 : CASTLING|9|Terra;1090|88|28|5|D54|D54 : FIREFLY|9|Sol;664|32|18|3||A01 : MARE TRANQUILLITATIS|11|Luna|1;1132|60|29|5||A02 : TERRA INCOGNITA|11|Terra|2;1132|88|30|5||A03 : THE SUN ALSO RAISE|11|Sol|3;1188|60|32|5||A04 : THE UNDELIVERED|11|Letter|4")
 local unlocked=dget(6)==6 and 34 or dget(5)
 flow_width=128
 for i=1,#flow_nodes do
  local n=flow_nodes[i]
  flow_width=max(flow_width,n[1]+24)
  if n[7]==0 and n[4]==stage then flow=i end
  if n[6]==0 then n[6]=n[5] end
  n[10]=n[7]!=11 and i<=unlocked or n[7]==11 and menu_recorded(n[9])
  n[11]=n[10] and 11 or 5
 end
 if dget(0)==103 then flow=dget(1) end
 flow_x=mid(0,flow_nodes[flow][1]-64,flow_width-128)
end
function flow_move(direction)
 if menu_exit then menu_exit=direction!=4 return end
 local target=ord("@route_links@",(flow-1)*4+direction)-52
 if target==0 then menu_exit=true else flow=target end
end

function flow_enter(resume)
 local n=flow_nodes[flow] local k=n[7] local arg=n[8]
 if k==11 then
  if resume then menu_start(true,n[4]) ending_enter(arg) else main_menu=4 photo=n[9] end
  return
 end
 menu_start(true,n[4])
 if k%13==0 then
  if arg==0 then
   if stage==3 and k==13 then for before=1,3 do warehouse_advance(true) end end
   return
  end
  if stage==2 then lab_briefing_done()
  else
   tutorial_done()
   if stage==1 then collection_guidance=arg==2 end
   if stage==1 and arg==2 then
    charge=level.capacity collection_guidance=true delivery_unlocked=true
   end
   if stage==3 or stage==4 then
    for i=1,stage==3 and 6 or 3 do warehouse_advance(true) end
    if stage==3 and arg==2 then
     frame=300 warehouse_eve_arrive() for after=1,4 do warehouse_advance(true) end
    end
   elseif stage==5 then fifth_story=nil fifth_phase_pending=false run.seen.fifth_intro=true end
  end
 elseif k==1 then tutorial=nil state="gift_intro" gift_age=0 gift_page=1 radio_begin()
 elseif k==2 then
  dialog=nil brief_page=nil fifth_story=nil run.pending=arg run.picked[arg]=nil run.expired[arg]=nil
  reward_open=true reward_choice=nil reward_ready=false reward_warning=false reward_page=1
  if stage==5 then fifth_phase_pending=false end
 elseif k==4 then frame=300 warehouse_eve_arrive()
 elseif k==5 then
  dialog=nil choice=nil choice_ready=false
  if stage==2 then state="lab_invite" invite_page=1 deposited=lab.target music(-1)
  else
   run.done[3]=true state="choice"
   reload(0x3100,0x3100,0x1200) music(7,0,7)
  end
 elseif k==6 then run.seen.fourth_bridge=nil dialog=nil scene_begin("bridge",true)
 elseif k==7 then fifth_talk("intro")
 elseif k==8 or k==9 then
  fifth_story=nil fifth_phase_begin(k==8 and 2 or 3)
  if k==9 then scene_begin("finale",arg)
  elseif arg==1 then boss.hp=boss.max_hp scene_resume()
  else boss.hp=boss.max_hp scene_phase_speech() end
 elseif k==12 then
  tutorial=arg tutorial_page=1 collection_guidance=arg=="delivery"
  charge=collection_guidance and level.capacity or 0
 else ending_enter(arg) end
end
function flow_draw()
 menu_header("SELECT LEVEL")
 clip(0,16,128,88) camera(flow_x,0)
 for grid=flr(flow_x/16)*16,flow_x+128,16 do line(grid,16,grid,102,1) end
 local gift_end=0
 for i=1,#flow_nodes do
  local n=flow_nodes[i] local p=flow_nodes[n[3]]
  if p then
   if n[7]==9 and n[8]=="Sol" then gift_end=p[1] fillp(0x5a5a) line(p[1],p[2],p[1],102,5) line(p[1],n[2],n[1],n[2],5) fillp()
   elseif n[2]==p[2] then rectfill(p[1],n[2]-1,n[1],n[2]+1,5)
   else line(p[1],p[2],n[1],p[2],5) line(n[1],p[2],n[1],n[2],5) end
  end
  if n[7]==2 then fillp(0x5a5a) line(n[1],n[2]+10,n[1],102,5) fillp() end
  if n[7]==11 and n[9]<4 then
   local last=flow_nodes[#flow_nodes]
   line(n[1],n[2],last[1],n[2],5) line(last[1],n[2],last[1],last[2],5)
  end
 end
 fillp(0x5a5a) line(flow_nodes[8][1],102,gift_end,102,5) fillp()
 for k=1,#flow_nodes do
  local n=flow_nodes[k] local x,y=n[1],n[2] local kind=n[7]
  if x+24>=flow_x and x-24<=flow_x+128 then
  local enabled=n[10]
  local c=flow==k and not menu_exit and 7 or enabled and 12 or 5
  local w=kind%10==0 and 20 or kind==11 and 12 or 11
  local h=w==11 and 6 or 12
  if kind==2 or kind==5 then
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
  local text=not enabled and "?" or kind==0 and "LEVEL "..sub(n[6],2,2) or kind==11 and "" or tostr(n[5])
  ui_text(text,x-#text*2,y-2,c)
  end
 end
 camera() clip()
 rectfill(flow_x/flow_width*128,105,(flow_x+128)/flow_width*128-1,106,5)
 local n=flow_nodes[flow]
 rectfill(1,107,126,118,1)
 ending_lines(n[10] and n[6] or "?",n[10] and #n[6]>29 and 107 or 110,10,29,0)
 menu_back(menu_exit)
end

function menu_header(title)
 cls(0) rectfill(0,0,127,14,1)
 ui_text(title,6,5,10)
end
function menu_recorded(id)
 return dget(6)==6 or dget(6)!=-1 and band(dget(31),shl(1,id-1))!=0
end
function photo_draw()
 menu_header("ACHIEVEMENTS")
 for i=1,12 do
  local x=10+(i-1)%4*27 local y=18+flr((i-1)/4)*29
  local c=i==photo and not menu_exit and 10 or 5
  rect(x,y,x+25,y+25,c) rect(x+1,y+1,x+24,y+24,c)
  rect(x+3,y+3,x+22,y+22,c)
  if i<6 and menu_recorded(i) then achievement_icon(i,x+5,y+5)
  else ui_text("?",x+11,y+10,c) end
 end
 local unlocked=photo<6 and menu_recorded(photo)
 rectfill(4,106,123,118,1) line(4,106,4,118,10)
 ui_text(unlocked and achievement_labels[photo] or "?",6,108,10)
 ui_text(unlocked and "RECORDED" or "NOT RECORDED",6,114,13)
 menu_back(menu_exit)
end

function settings_update(a,d,f,w,s)
 if menu_open==2 then
  if f then
   credits_page+=1 credits_start=time()
   if credits_page>3 then menu_open=1 end
  end
  return
 end
 if w!=s then settings_row=mid(0,settings_row+(w and -1 or 1),8) end
 if f then
  if settings_row==0 then menu_open=false
  elseif settings_row==8 then menu_open=2 credits_page=1 credits_start=time()
  elseif settings_row==7 then for i=1,6 do storage_set(24+i,0) end
  end
 end
 if a==d then return end
 local delta=a and -1 or 1
 if settings_row==0 or settings_row>6 then return end
 local i=settings_row local value=setting_value(i)
 if i==1 or i==6 then
  local options=split("0.5,1,2,4,10") local at=2
  for j=1,6 do if options[j]==value then at=j end end
  value=options[(at+delta-1)%5+1]
 else value=mid(25,value+delta*25,1000) end
 storage_set(24+i,value)
end

function settings_draw()
 if menu_open==2 then
  credits_draw()
  ending_reveal((time()-credits_start)*30,true)
  credits_text()
 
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



function credits_draw()
 menu_header("LEARN MORE") ui_text("/ ANTS",100,5,12)
 rectfill(4,31,123,94,1) line(4,31,4,94,10)
 local titles=split("2026 rhynic,thanks all,all designed,gamejam,testers,by ants",",",false)
 local top=titles[credits_page]
 local big=chr(6,119,6,116)
 print(big..top,64-#top*4,43,10)
 print(big..titles[credits_page+3],36,61,10)
end

function credits_text()
 local text=credits_page==1 and "welcome to play" or "wscazsos@gmail.com"
 if credits_page==2 then
  -- Entries 3, 4 and 5 are editable name placeholders.
  local names=split("A Program Duck,Rhynic Studio,3,4,5",",",false)
  text=names[flr(time()-credits_start)%5+1]
 end
 ui_text(text,64-#text*2,83,7)
end
