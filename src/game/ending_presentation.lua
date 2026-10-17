-- Shared ending clock: 30 fps, three captions, credit, then EVE's letter.
ending_words={
 Luna={"The gate opened beneath a silent sky.","You carried the truth into the night,","while she kept dreaming of Luna.","Wish we could go to Luna together."},
 Terra={"When the blast tore down that unlawful lab","you rose, unchained,","into the free Terra.","May you find your own Terra!"},
 Sol={"Your Sol blast unmade all - yet EVE stood.","The gift you left her kept her breathing,","and promised her freedom.","Hope you'll be my Sol."}}

function ending_present_begin(name)
 save_progress()
 scene=nil ending=name state="ending"
 deployed=nil reward_open=false dialog=nil fifth_story=nil
 ending_card={age=-60,mail=0}
 camera() pal() palt() fillp() poke(0x5f54,0)
 ending_image_load()
 memcpy(0x6000,0x8000,0x2000) ending_title(12,13)
 memcpy(0x8000,0x6000,0x2000)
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
  if e.mail>=32 then menu_begin()
  elseif e.mail==1 then
   e.mail=2
   local id=ending=="Luna" and 1 or ending=="Terra" and 2 or 3
   storage_set(32,bor(dget(32),shl(1,id-1)))
   if dget(32)==7 then achievement_unlock(4) end
  elseif e.age>=1500 and e.mail==0 then e.mail=1 end
 end
 return true
end

-- Wrap by words; each semantic caption keeps its full 300-frame slot.
function ending_lines(text,y,c,width,center)
 local row="" local lines={}
 for paragraph in all(split(text,"\n",false)) do
 for word in all(split(paragraph," ",false)) do
  if #row>0 and #row+#word+1>width then add(lines,row) row="" end
  row..=(#row>0 and " " or "")..word
 end
 add(lines,row) row=""
 end
 for line in all(lines) do ui_text(line,max(4,center-#line*2),y,c) y+=7 end
end

function ending_present_draw()
 if not ending then return false end
 local e=ending_card local t=e.age
 camera() pal() palt() fillp() poke(0x5f54,0) cls(0)
 for i=1,16 do pal(i-1,ending_palette[i],1) end
 if t>=0 then
  memcpy(0x6000,0x8000,0x2000)
  if t<30 then ending_reveal(t) end
  if t<900 then ending_lines(ending_words[ending][flr(t/300)+1],108,12,30,64)
  elseif t<1200 then ui_text("by Ants",50,108,12) end
 end
 pal(7,12) pal(5,10) pal(11,14) pal(6,8)
 if e.mail<16 then draw_gift(114,6,t>=1500 and e.mail<2) end

 pal(0)
 if e.mail>=16 and e.mail<32 then
  for dot=0,7 do pset(113+(e.mail-15)*(1+dot%3),2+dot+sin(e.mail+dot)*2,8) end
 end
 if e.mail>=32 then key_hint("F","Menu",96,118) end
 if e.mail==1 then
  pal(7,12) pal(12,1) pal(1,15) pal(6,8) pal(9,6) pal(8,7)
  modal_popup(1,ending_words[ending][4],true) pal(0)
 end
 return true
end

function ending_title(ink,accent,text)
 local glyphs={M="Q_UQQ",I="_DDD_",L="PPPP_",U="QQQQN",N="QYUSQ",A="NQ_QQ",T="_DDDD",E="_P^P_",R="^Q^TR",S="OPNA^",O="NQQQN"}
 text=text or ending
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

function ending_reveal(t,left)
 for y=0,15 do for x=0,15 do
  if (left and x*2+y%4 or (x*7+y*11)%31)>t then rectfill(x*8,y*8,x*8+7,y*8+7,0) end
 end end
end

function ending_theme()
 reload(0x3100,0x3100,0x1200) music(19,500,7)
end
