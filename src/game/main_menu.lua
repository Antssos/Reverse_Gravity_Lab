-- The title bays are menu items; all dialogs share EVE's selector.
menu_labels=split("SELECT LEVEL,ENDLESS,MULTIPLAYER,ACHIEVEMENTS,SETTINGS,RETURN",",",false)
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
 main_menu=1 menu_open=false
 mf=stat(28,9) ma=stat(28,4) md=stat(28,7)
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
 f_before=stat(28,9) interact_before=f_before reward_f=f_before scene_f=f_before _ENV[9]=f_before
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
 dset(4,max(dget(4),stage))
 for j=1,5 do if run.done[j] then dset(7,bor(dget(7),shl(1,j-1))) end end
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
 local p=key_pressed(19,"p")
 local a=key_pressed(4,"ma") local d=key_pressed(7,"md")
 local f=key_pressed(9,"mf")
 if main_menu==4 and menu_open then
  if p or f then menu_open=false return end
  local offset=(d and 1 or 0)-(a and 1 or 0)
  if key_pressed(26,"mw") then offset-=14 end
  if key_pressed(22,"ms") then offset+=14 end
  photo=(photo+offset-1)%140+1 return
 end
 if main_menu==5 and menu_open then
  settings_update(a,d,f,p) return
 end
 if main_menu==1 and menu_open then
  if a!=d then flow=(flow+(a and #flow_nodes or 1))%(#flow_nodes+1) end
  if p then if flow==0 then menu_open=false else flow_toggle() end end
  local target=flow>0 and flow_nodes[flow][1]-64 or 0
  flow_x+=mid(-12,mid(0,target,674)-flow_x,12)
  if f then
   if flow==0 then menu_open=false
   elseif flow_enabled(flow) then flow_enter() end
  end
  return
 end
 if p and (not menu_open or main_menu>3) then menu_begin() return end
 if menu_open then
  if a!=d and main_menu>3 then menu_open=a and 1 or 2 end
  if f then
   if main_menu==6 and menu_open==1 then menu_return()
   else menu_open=false end
  end
 elseif a!=d then main_menu=(main_menu+(a and -2 or 0))%6+1
 elseif f then menu_open=1 flow=0 photo=1 settings_row=1 settings_edit=false if main_menu==1 then flow_prepare() end end
end

function menu_draw()
 camera() pal() palt() fillp() poke(0x5f54,0)
 pal(2,133,1) pal(3,3,1) pal(15,135,1)
 memcpy(0x6000,0xa240,0x1dc0) memset(0x7dc0,0,0x240)
 local text=menu_labels[main_menu]
 local w=#text*4+8 local x=mid(1,10+(main_menu-1)*22-w/2,127-w)
 rectfill(x,89,x+w-1,97,0) rect(x,89,x+w-1,97,10)
 ui_text(text,x+4,91,10)
 local bx=6+(main_menu-1)*22 rectfill(bx,105,bx+8,108,3) line(bx+1,105,bx+7,105,11)
 pair_hint("Select",1,120) key_hint("F","Confirm",54,120) key_hint("P","Menu",100,120)
 if main_menu==1 and menu_open then flow_draw() return end
 if main_menu==4 and menu_open then photo_draw() return end
 if main_menu==5 and menu_open then settings_draw() return end
 if menu_open then
  pal(1,0) pal(12,10) pal(7,10)
  modal_popup(menu_open,main_menu==6 and "Resume game?" or "IN DEVELOPMENT",true,main_menu<4 and "WALLE" or text,main_menu==6 and "RETURN" or nil) pal(0)
 end
end


-- x, y, parent, entry chapter, glyph, label, entry action, action argument.
function flow_prepare()
 flow_x=0
 flow_nodes=dialog_rows("24|48|0|1|1|LEVEL 1|0|0;66|48|1|1|D|EVE TRANSMISSION|1|0;108|84|2|2|G|GIFT 1|2|1;158|48|3|2|2|LEVEL 2|0|0;200|48|4|2|D|SURVEILLANCE|3|0;242|84|5|3|G|GIFT 2|2|2;292|48|6|3|3|LEVEL 3|0|0;334|48|7|3|D|EVE DIALOGUE|4|0;376|48|8|3|?|SAVE EVE OR GET OUT|5|0;376|84|9|3|L|LUNA|10|Luna;420|48|9|4|G|GIFT 3|2|3;470|48|11|4|4|LEVEL 4|0|0;512|48|12|4|D|RESCUE TRANSMISSION|6|0;554|84|13|5|G|GIFT 4|2|4;604|48|14|5|5|LEVEL 5|0|0;646|48|15|5|D|BOSS DIALOGUE|7|0;688|48|16|5|2|BOSS PHASE 2|8|0;730|48|17|5|D|FINAL SCENE|9|0;730|84|17|5|D|SOL SCENE|9|0;776|48|18|5|T|TERRA|10|Terra;776|84|19|5|S|SOL|10|Sol;24|24|1|1|CG|LEVEL 1 CG|11|1;158|24|4|2|CG|LEVEL 2 CG|11|2;292|24|7|3|CG|LEVEL 3 CG|11|3;470|24|12|4|CG|LEVEL 4 CG|11|4;604|24|15|5|CG|LEVEL 5 CG|11|5")
 flow_tip=1
 flow_mask=dget(6)==2 and dget(5) or 0
 for i=1,#flow_nodes do
  local n=flow_nodes[i]
  if n[7]==0 and n[4]==stage or n[8]==ending then flow_tip=i end
  if dget(6)!=2 and n[4]<=max(1,dget(4)) then flow_mask=bor(flow_mask,flow_bit(i)) end
 end
end
function flow_bit(i) return shl(0x0.0001,i-1) end
function flow_enabled(i) return band(flow_mask,flow_bit(i))!=0 end
function flow_toggle()
 local on=not flow_enabled(flow) local i=flow
 if on then
  if flow_nodes[i][7]!=11 then flow_tip=i end
  while i>0 do flow_mask=bor(flow_mask,flow_bit(i)) i=flow_nodes[i][3] end
 else
  for j=i,#flow_nodes do
   if j==i or not flow_enabled(flow_nodes[j][3]) then flow_mask=band(flow_mask,bnot(flow_bit(j))) end
  end
 end
 dset(5,flow_mask) dset(6,2)
end
function flow_enter()
 local n=flow_nodes[flow] local k=n[7] local arg=n[8]
 menu_start(true,n[4])
 if n[4]>=4 then run.deploy=true run.picked[3]=true run.expired[3]=nil end
 if k==1 then tutorial=nil state="gift_intro" gift_age=0 gift_page=1 radio_begin()
 elseif k==2 then
  dialog=nil brief_page=nil fifth_story=nil run.pending=arg run.picked[arg]=nil run.expired[arg]=nil
  reward_open=true reward_choice=nil reward_ready=false reward_warning=false
  if stage==5 then fifth_phase_pending=false end
 elseif k==3 then run.seen.bridge=nil lab_complete()
 elseif k==4 then run.seen[3]=nil run.seen[4]=nil warehouse_talk(3,4)
 elseif k==5 then
  dialog=nil run.done[3]=true state="choice" choice=nil choice_ready=false
  reload(0x3100,0x3100,0x1200) music(7,0,7)
 elseif k==6 then run.seen.fourth_bridge=nil dialog=nil scene_begin("bridge")
 elseif k==7 then fifth_talk("intro")
 elseif k==8 or k==9 then fifth_story=nil fifth_phase_begin(k==8 and 2 or 3)
 elseif k==10 then ending_enter(arg) end
 if k==11 then flow_cg(n[4]) end
end
function flow_cg(n)
 tutorial=nil brief_page=nil dialog=nil fifth_story=nil run.done[n]=true
 local scenes={begin_accident,lab_complete,warehouse_capture,fourth_complete,fifth_phase_begin}
 scenes[n](3)
end
function flow_link(a,b,c,w)
 local x=(a[1]+b[1])/2
 for d=0,w-1 do
  line(a[1],a[2]+d,x,a[2]+d,c) line(x,a[2]+d,x,b[2]+d,c) line(x,b[2]+d,b[1],b[2]+d,c)
 end
end
function flow_draw()
 pal(10,15) cls(0)
 rectfill(0,0,127,12,1) ui_text("SELECT LEVEL",5,4,15)
 ui_text("/ ROUTE",56,4,13) line(4,14,123,14,5)
 clip(0,16,128,88) camera(flr(flow_x),0)
 for grid=0,800,16 do line(grid,16,grid,102,1) end
 local path={} local ancestor=flow_tip
 while ancestor>0 do path[ancestor]=flow_enabled(ancestor) ancestor=flow_nodes[ancestor][3] end
 for i=1,#flow_nodes do
  local n=flow_nodes[i] local p=flow_nodes[n[3]]
  if p then flow_link(p,n,path[i] and 10 or flow_enabled(i) and 3 or 5,n[7]>=10 and 1 or 2) end
 end
 fillp(0x5a5a) line(108,100,730,100,5)
 for j=1,4 do
  local n=flow_nodes[j==3 and 11 or j==4 and 14 or j*3]
  local c=run.expired[n[8]] and 10 or 5
  line(n[1],n[2],n[1],100,c)
  if c==10 then line(n[1],100,730,100,c) end
 end
 line(730,100,730,84,dget(3)>0 and 10 or 5) fillp()
 for k=1,#flow_nodes do
  local n=flow_nodes[k] local x,y=n[1],n[2] local kind=n[7]
  local c=flow==k and 7 or path[k] and 10 or flow_enabled(k) and 12 or 5
  if kind==11 then
   rectfill(x-7,y-7,x+7,y+7,0) rect(x-7,y-7,x+7,y+7,c)
  elseif kind==2 or kind==5 then
   for d=-7,7 do local w=7-abs(d) line(x-w,y+d,x+w,y+d,0) pset(x-w,y+d,c) pset(x+w,y+d,c) end
  else
   local w,h=kind==0 and 20 or 11,kind==0 and 12 or 6
   rectfill(x-w+2,y-h+2,x+w+2,y+h+2,1)
   rectfill(x-w,y-h,x+w,y+h,0) rect(x-w,y-h,x+w,y+h,c)
   line(x-w+2,y-h+2,x-w+6,y-h+2,kind==0 and 10 or 5)
  end
  local text=kind==0 and n[6] or tostr(n[5])
  ui_text(text,x-#text*2,y-2,c)
  if flow==k and kind==0 then rect(x-23,y-15,x+23,y+15,10) end
 end
 camera() clip()
 line(5,105,122,105,5)
 for q=1,#flow_nodes do
  local n=flow_nodes[q] pset(5+n[1]/7,105,flow==q and 7 or flow_enabled(q) and 10 or 1)
 end
 local label="BACK"
 if flow>0 then
  local n=flow_nodes[flow] label=n[6]
  if n[7]==11 then label=label..(band(dget(7),shl(1,n[8]-1))!=0 and " / SEEN" or " / NEW") end
 end
 ui_text(label,2,110,(flow==0 or flow_enabled(flow)) and 7 or 5)
 pair_hint("Node",1,120) key_hint("F","Confirm",54,120)
end

function photo_draw()
 cls(0) ui_text("ACHIEVEMENTS",5,4,10)
 local arts=split("07707c007c000770,0bb0b33bb3cb0bb0,09909aa99aa90990",",",false)
 local labels=split("LUNA / WALK AWAY,TERRA / ALL GIFTS,SOL / GIFT LEFT BEHIND",",",false)
 for i=1,140 do
  local x=1+(i-1)%14*9 local y=16+flr((i-1)/14)*9
  rect(x,y,x+7,y+7,i==photo and 10 or 5)
  if i<=3 then
   local art=arts[i]
   for dot=0,15 do
    local c=tonum("0x"..sub(art,dot+1,dot+1))
    if c>0 then pset(x+2+dot%4,y+2+flr(dot/4),c) end
   end
  end
 end
 local label=photo<=3 and labels[photo] or "UNEXPOSED FRAME"
 ui_text(label,5,108,7)
 ui_text(photo<=3 and (band(dget(31),shl(1,photo-1))!=0 and "RECORDED" or "NOT RECORDED") or "MORE TO DISCOVER",5,114,13)
 pair_hint("Photo",1,120) key_hint("W/S","Row",53,120) key_hint("F","Back",96,120)
end

function settings_update(a,d,f,p)
 if p then menu_open=false return end
 if f then
  if settings_row==8 then menu_open=false
  elseif settings_row==7 then for i=1,6 do dset(24+i,0) end
  else settings_edit=not settings_edit end
 end
 if a==d then return end
 local delta=a and -1 or 1
 if not settings_edit then settings_row=(settings_row+delta-1)%8+1 return end
 local i=settings_row local value=setting_value(i)
 if i==1 or i==6 then
  local options=split("0.5,1,2,4,10") local at=2
  for j=1,5 do if options[j]==value then at=j end end
  value=options[(at+delta-1)%5+1]
 else value=mid(25,value+delta*25,1000) end
 dset(24+i,value)
end

function settings_draw()
 cls(0) rectfill(0,0,127,14,1)
 ui_text("SYSTEM CONFIG",6,5,10) ui_text("/ EVE",86,5,12)
 local labels=split("EVE CELLS,LEVEL 1 GOAL,LEVEL 2 GOAL,LEVEL 3 GOAL,LEVEL 4 GOAL,BOSS HP,RESET DEFAULTS,BACK",",",false)
 for i=1,8 do
  local y=20+(i-1)*10 local selected=settings_row==i
  rectfill(4,y-2,123,y+6,selected and 1 or 0)
  if selected then line(4,y-2,4,y+6,settings_edit and 12 or 10) end
  ui_text(labels[i],9,y,selected and 7 or 6)
  if i<=6 then
   local text=tostr(setting_value(i))..((i==1 or i==6) and "x" or "")
   ui_text(text,120-#text*4,y,selected and 10 or 13)
  end
 end
 line(4,101,123,101,5)
 ui_text("AUTO SAVED",6,106,12)
 pair_hint(settings_edit and "Value" or "Row",1,120)
 key_hint("F",settings_edit and "Done" or "Edit",56,120) key_hint("P","Back",94,120)
end
