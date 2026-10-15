-- Shared ending clock: 30 fps, three captions, credit, then EVE's letter.
ending_words={
 Luna={"The gate opened beneath a silent sky.","You carried the truth into the night,","while she kept dreaming of Luna.","Wish we could go to Luna together."},
 Terra={"When the blast tore down that unlawful lab","you rose, unchained,","into the free Terra.","May you find your own Terra!"},
 Sol={"Your Sol blast unmade all - yet EVE stood.","The gift you left her kept her breathing,","and promised her freedom.","Hope you'll be my Sol."}}

function ending_present_begin(name)
 scene=nil ending=name state="ending"
 deployed=nil reward_open=false dialog=nil fifth_story=nil
 ending_card={age=0,mail=0,choice=1,f=stat(28,9)}
 camera() pal() palt() fillp() poke(0x5f54,0)
 ending_image_load()
 ending_present_music()
end

-- Restore the cartridge audio bank before playing the shared ending theme.
function ending_present_music()
 music(-1) reload(0x3100,0x3100,0x1200) music(19,0,7)
end

function ending_present_skip()
 if not ending or not ending_card then return false end
 ending_card.age=1500 ending_card.f=stat(28,9)
 return true
end

function ending_present_update()
 if not ending then return false end
 local e=ending_card
 local held=stat(28,9) local edge=held and not e.f e.f=held
 if e.age<1500 then e.age+=1 return true end
 if e.mail==1 then
  local a,d=stat(28,4),stat(28,7)
  if a!=d then e.choice=a and 1 or 2 end
 end
 if edge then
  if e.mail==0 then e.mail=1 e.choice=1
  elseif e.mail==1 then
   if e.choice==2 then ending_present_reset() else e.mail=0 end
  end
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
 if t<1020 or t>=1260 then
  memcpy(0x6000,0x8000,0x2000)
  ending_title(12,13)
 end
 if t>=120 and t<1020 then
  local n=flr((t-120)/300)+1 local u=(t-120)%300
  local fade=min(1,min(u/15,(299-u)/15))
  local inks={0,15,10,8,12} local ink=inks[1+ceil(max(0,fade)*4)]
  local words=ending_words[ending]
  ending_lines(words[n],108-flr(u/150),ink)
 elseif t>=1140 and t<1260 then ui_text("by Ants.",48,61,12) end
 if t>=1500 then
  local c=e.mail==0 and 13 or 12
  rectfill(115,15,126,24,0) rect(116,16,125,23,c)
  line(116,16,121,20,c) line(121,20,125,16,c)
  if e.mail==0 then key_hint("F","Read",96,27,12)
  else
   for i=0,15 do pal(i,i,1) end
   cls(0) ending_title(7,10)
   modal_popup(e.choice,ending_words[ending][4])
  end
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
    rectfill(px+1,6+y*2,px+2,7+y*2,accent)
    rectfill(px,5+y*2,px+1,6+y*2,ink)
   end
  end end
 end
end
