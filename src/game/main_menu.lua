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
 local p=key_pressed(19,"menu_p")
 local a=key_pressed(4,"ma") local d=key_pressed(7,"md")
 local f=key_pressed(9,"mf")
 if main_menu==1 and menu_open then
  if a!=d and (a or d) then flow=(flow+(a and #flow_nodes or 1))%(#flow_nodes+1) end
  if p then if flow==0 then menu_open=false else flow_toggle() end end
  if f then
   if flow==0 then menu_open=false
   elseif flow_enabled(flow) then flow_enter() end
  end
  return
 end
 if p then menu_begin() return end
 if menu_open then
  if a!=d and (a or d) then menu_open=a and 1 or 2 end
  if f then
   if menu_open==2 then menu_open=false
   elseif main_menu==6 then printh("REVERSE_EXIT") extcmd("shutdown")
   else menu_open=false end
  end
 elseif a!=d and (a or d) then main_menu=(main_menu+(a and -2 or 0))%6+1
 elseif f and main_menu!=2 and main_menu!=3 then menu_open=1 flow=0 if main_menu==1 then flow_prepare() end end
end

function menu_draw()
 camera() pal() palt() fillp() poke(0x5f54,0)
 pal(2,133,1) pal(3,3,1) pal(15,135,1)
 memcpy(0x6000,0xa240,0x1dc0) memset(0x7dc0,0,0x240)
 local text=menu_labels[main_menu]
 local w=#text*4+8 local x=mid(1,10+(main_menu-1)*22-w/2,127-w)
 local disabled=main_menu==2 or main_menu==3
 rectfill(x,89,x+w-1,97,disabled and 5 or 0) rect(x,89,x+w-1,97,disabled and 0 or 10)
 ui_text(text,x+4,91,disabled and 0 or 10)
 for i=2,3 do local bx=6+(i-1)*22 rectfill(bx,105,bx+8,108,5) line(bx+1,105,bx+7,105,6) end
 if not disabled then local bx=6+(main_menu-1)*22 rectfill(bx,105,bx+8,108,3) line(bx+1,105,bx+7,105,11) end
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


-- x, y, parent, entry chapter, glyph, label, entry action, action argument.
function flow_prepare()
 flow_nodes=dialog_rows("8|10|0|1|1|LEVEL 1|0|0;42|10|1|1|D|EVE TRANSMISSION|1|0;76|10|2|2|G|GIFT 1|2|1;8|30|3|2|2|LEVEL 2|0|0;42|30|4|2|D|SURVEILLANCE|3|0;76|30|5|3|G|GIFT 2|2|2;8|50|6|3|3|LEVEL 3|0|0;34|50|7|3|D|EVE DIALOGUE|4|0;86|50|8|3|?|SAVE EVE OR GET OUT|5|0;114|60|9|3|L|LUNA|10|Luna;68|60|9|4|G|GIFT 3|2|3;8|70|11|4|4|LEVEL 4|0|0;42|70|12|4|D|RESCUE TRANSMISSION|6|0;76|70|13|5|G|GIFT 4|2|4;8|90|14|5|5|LEVEL 5|0|0;34|90|15|5|D|BOSS DIALOGUE|7|0;60|90|16|5|2|BOSS PHASE 2|8|0;86|90|17|5|?|FINAL REWARD CHECK|9|0;114|82|18|5|T|TERRA|10|Terra;114|100|18|5|S|SOL|10|Sol")
 flow_mask=dget(5)
 if dget(6)!=1 then
  flow_mask=0
  for i=1,#flow_nodes do if flow_nodes[i][4]<=max(1,dget(4)) then flow_mask=bor(flow_mask,flow_bit(i)) end end
 end
end
function flow_bit(i) return shl(0x0.0001,i-1) end
function flow_enabled(i) return band(flow_mask,flow_bit(i))!=0 end
function flow_toggle()
 local on=not flow_enabled(flow) local i=flow
 if on then
  while i>0 do flow_mask=bor(flow_mask,flow_bit(i)) i=flow_nodes[i][3] end
 else
  for j=i,#flow_nodes do
   if j==i or not flow_enabled(flow_nodes[j][3]) then flow_mask=band(flow_mask,bnot(flow_bit(j))) end
  end
 end
 dset(5,flow_mask) dset(6,1)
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
end
function flow_draw()
 pal(10,15) cls(0)
 for i=1,#flow_nodes do
  local n=flow_nodes[i] local p=flow_nodes[n[3]] local c=flow_enabled(i) and 10 or 5
  if p then
   local y=(p[2]+n[2])/2
   line(p[1],p[2],p[1],y,c) line(p[1],y,n[1],y,c) line(n[1],y,n[1],n[2],c)
  end
 end
 fillp(0x5a5a)
 for j=1,4 do
  local n=flow_nodes[j==3 and 11 or j==4 and 14 or j*3]
  line(n[1],n[2],99,n[2],5) line(99,n[2],99,90,5)
 end
 line(99,90,86,90,5) fillp()
 for k=1,#flow_nodes do
  local n=flow_nodes[k] local c=flow==k and 7 or flow_enabled(k) and 10 or 5
  if n[7]==0 or n[7]==10 then rectfill(n[1]-5,n[2]-5,n[1]+5,n[2]+5,0) rect(n[1]-5,n[2]-5,n[1]+5,n[2]+5,c)
  else circfill(n[1],n[2],5,0) circ(n[1],n[2],5,c) end
  ui_text(tostr(n[5]),n[1]-1,n[2]-2,c)
 end
 local label="BACK"
 if flow>0 then local n=flow_nodes[flow] label=n[6] end
 ui_text(label,2,110,(flow==0 or flow_enabled(flow)) and 7 or 5)
 pair_hint("Select",1,120) key_hint("F","Confirm",52,120) key_hint("P","Toggle",92,120)
end
