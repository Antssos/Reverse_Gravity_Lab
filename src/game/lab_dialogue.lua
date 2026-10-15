-- Speech advances on F; the two radio interruptions last 1.5 seconds.
function render_lab_briefing()
 brief_age=0
 local page=lab_pages[brief_page]
 if page[4]==3 then radio_begin() end
end
function update_lab_briefing()
 brief_age+=1
 local edge,radio=f_pressed("interact_before"),lab_pages[brief_page][4]==3
 if (radio and brief_age>=45) or (not radio and edge) then
  brief_page+=1
  if brief_page>#lab_pages then
   lab_briefing_done()
  else render_lab_briefing() end
 end
end
function draw_lab_briefing()
 local p=lab_pages[brief_page]
 if p[4]==3 then radio_draw(brief_age) return end
 draw_speech(p[1],p[2],p[3],p[5])
 if p[4]==1 then
  rectfill(108,104,115,115,12) rect(109,105,114,114,7) print("w",110,108,0)
 elseif p[4]==2 then
  palt(0,false) sspr(0,96,24,28,102,104,12,14) palt()
 end
 key_hint("F","Next",96,118)
end

-- Every radio interruption plays the same static effect.
function radio_begin()
 sfx(4,3)
end
function radio_draw(age)
 draw_speech("CHANNEL 42","SIGNAL INTERFERENCE",12)
 for i=1,5 do
  local y=74+(age*7+i*13)%44
  line(2,y,125,y,i%2==0 and 5 or 0)
 end
end

function lab_briefing_done()
 run.seen.lab=true brief_page=nil
 jump_before=stat(28,44) reverse_before=stat(28,26)
end
