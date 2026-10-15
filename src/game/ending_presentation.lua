-- Shared ending clock: 30 fps, three captions, credit, then EVE's letter.
ending_words={
 Luna={"The gate opened beneath a silent sky.","You carried the truth into the night,","while she kept dreaming of Luna.","Wish we could go to Luna together."},
 Terra={"When the blast tore down that unlawful lab","you rose, unchained,","into the free Terra.","May you find your own Terra!"},
 Sol={"Your Sol blast unmade all - yet EVE stood.","The gift you left her kept her breathing,","and promised her freedom.","Hope you'll be my Sol."}}

function ending_present_begin(name)
 scene=nil ending=name state="ending"
 deployed=nil reward_open=false dialog=nil fifth_story=nil
 ending_card={age=0,mail=0,f=stat(28,9)}
 camera() pal() palt() fillp() poke(0x5f54,0)
 ending_image_load()
 ending_present_music()
end

-- Program 4 may replace this one entry when the shared ending track arrives.
function ending_present_music()
 music(7,0,7)
end

function ending_present_skip()
 if not ending or not ending_card then return false end
 ending_card.age=960 ending_card.f=stat(28,9)
 return true
end

function ending_present_update()
 if not ending then return false end
 local e=ending_card
 local held=stat(28,9) local edge=held and not e.f e.f=held
 if e.age<960 then e.age+=1 return true end
 if edge then
  if e.mail<2 then e.mail+=1
  else ending_present_reset() end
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

-- Wrap by words; each semantic caption keeps its full 120-frame slot.
function ending_lines(text,y,c)
 local row="" local lines={}
 for word in all(split(text," ",false)) do
  if #row+#word+1>30 then add(lines,row) row="" end
  row..=(#row>0 and " " or "")..word
 end
 add(lines,row)
 for line in all(lines) do ui_text(line,64-#line*2,y,c) y+=7 end
end

function ending_present_draw()
 if not ending then return false end
 local e=ending_card local t=e.age
 camera() pal() palt() fillp() poke(0x5f54,0) cls(0)
 for i=1,16 do pal(i-1,ending_palette[i],1) end
 if t<480 or t>=720 then
  memcpy(0x6000,0x8000,0x2000)
  ui_text(ending,64-#ending*2,8,12)
 end
 if t>=120 and t<480 then
  local n=flr(t/120) local u=t%120
  local fade=min(1,min(u/15,(119-u)/15))
  local inks={0,15,10,8,12} local ink=inks[1+ceil(max(0,fade)*4)]
  local words=ending_words[ending]
  ending_lines(words[n],108-flr(u/60),ink)
 elseif t>=600 and t<720 then ui_text("by Ants.",48,61,12) end
 if t>=960 then
  local c=e.mail==0 and 13 or 12
  rectfill(115,15,126,24,0) rect(116,16,125,23,c)
  line(116,16,121,20,c) line(121,20,125,16,c)
  if e.mail==0 then key_hint("F","Read",96,27,12)
  elseif e.mail==1 then
   rectfill(2,39,125,88,0) rect(2,39,125,88,12)
   ui_text("EVE",58,44,12)
   local words=ending_words[ending]
   ending_lines(words[4],56,12)
   key_hint("F","Close",48,78,12)
  else key_hint("F","Restart",44,116,12) end
 end
 return true
end
