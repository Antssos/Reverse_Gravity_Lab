-- Shared ending clock: 30 fps, three captions, credit, then EVE's letter.
ending_words={
 Luna={"The gate opened beneath a silent sky.","You carried the truth into the night,","while she kept dreaming of Luna.","Wish we could go to Luna together."},
 Terra={"When the blast tore down that unlawful lab","you rose, unchained,","into the free Terra.","May you find your own Terra!"},
 Sol={"Your Sol blast unmade all - yet EVE stood.","The gift you left her kept her breathing,","and promised her freedom.","Hope you'll be my Sol."}}

function ending_present_begin(name)
 scene=nil ending=name state="ending"
 deployed=nil reward_open=false dialog=nil fifth_story=nil
 ending_card={age=-60,mail=0}
 camera() pal() palt() fillp() poke(0x5f54,0)
 ending_image_load()
 ending_present_music()
end

-- Fade the old track before the two-second black interval.
function ending_present_music()
 music(-1,500)
end

function ending_present_skip()
 if not ending or not ending_card then return false end
 if ending_card.age<0 then ending_theme() end
 ending_card.age=1500
 return true
end

function ending_present_update()
 if not ending then return false end
 local e=ending_card
 local edge=key_pressed(9,"ending_f")
 if e.age<1500 then e.age+=1 end
 if e.age==-15 then ending_theme() end
 if e.mail>=2 and e.mail<32 then e.mail+=1 end
 if e.age<1200 then return true end
 if edge then
  if e.mail==1 then e.mail=2
  elseif e.age<1500 or e.mail==32 then ending_present_reset()
  elseif e.mail==0 then e.mail=1 end
 end
 return true
end

function ending_present_reset()
 ending=nil ending_card=nil scene=nil run=nil checkpoint=nil
 fifth_entry=nil bridge_entry=nil bridge_loader=nil fifth_story=nil deployed=nil collector=nil
 boss=nil turret=nil lasers=nil emitter_disabled=nil fifth_scene_wait=nil
 third_resources_ready=nil motifs_ready=nil portraits_ready=nil warehouse_portraits=nil
 camera() pal() palt() fillp() poke(0x5f54,0)
 music(-1) reload(0,0,0x3000) reload(0x3100,0x3100,0x1200)
 start_round()
 f_before=true reward_f=true interact_before=true scene_f=true p_before=stat(28,19)
end

-- Wrap by words; each semantic caption keeps its full 300-frame slot.
function ending_lines(text,y,c,width,center)
 local row="" local lines={}
 for word in all(split(text," ",false)) do
  if #row+#word+1>(width or 30) then add(lines,row) row="" end
  row..=(#row>0 and " " or "")..word
 end
 add(lines,row)
 for line in all(lines) do ui_text(line,(center or 64)-#line*2,y,c) y+=7 end
end

function ending_present_draw()
 if not ending then return false end
 local e=ending_card local t=e.age
 camera() pal() palt() fillp() poke(0x5f54,0) cls(0)
 for i=1,16 do pal(i-1,ending_palette[i],1) end
 if t>=0 then
  memcpy(0x6000,0x8000,0x2000) ending_title(12,13)
  if t<30 then ending_reveal(t) end
  if t<900 then ending_lines(ending_words[ending][flr(t/300)+1],108,12)
  elseif t<1200 then ui_text("by Ants",50,108,12) end
 end
 pal(7,12) pal(5,10) pal(11,14) pal(6,8)
 if e.mail<16 then draw_gift(114,6,t>=1500 and e.mail<2) end
 if t>=1200 and t<1500 or e.mail==32 then key_hint("F","Menu",96,118,12) end
 pal(0)
 if e.mail>=16 and e.mail<32 then
  for dot=0,7 do pset(113+(e.mail-15)*(1+dot%3),2+dot+sin(e.mail+dot)*2,8) end
 end
 if e.mail==1 then
  pal(7,12) pal(12,1) pal(1,15) pal(6,8) pal(9,6) pal(8,7)
  modal_popup(1,ending_words[ending][4],true) pal(0)
 end
 return true
end

function ending_title(ink,accent)
 local glyphs={L="PPPP_",U="QQQQN",N="QYUSQ",A="NQ_QQ",T="_DDDD",E="_P^P_",R="^Q^TR",S="OPNA^",O="NQQQN"}
 local text=ending
 local x=64-#text*6
 for i=1,#text do
  local ch=ord(text,i) if ch>=97 then ch-=32 end
  local rows=glyphs[chr(ch)]
  for y=1,5 do for col=0,4 do
   if band(shr(ord(rows,y)-64,4-col),1)==1 then
    local px=x+(i-1)*12+col*2+flr((5-y)/2)
    rectfill(px+1,12+y*2,px+2,13+y*2,accent)
    rectfill(px,11+y*2,px+1,12+y*2,ink)
   end
  end end
 end
end

function ending_reveal(t)
 for y=0,15 do for x=0,15 do
  if (x*7+y*11)%31>t then rectfill(x*8,y*8,x*8+7,y*8+7,0) end
 end end
end

function ending_theme()
 reload(0x3100,0x3100,0x1200) music(19,500,7)
end
