-- Speech advances on F; the two radio interruptions last 1.5 seconds.
function render_lab_briefing()
 brief_age=0
 if lab_pages[brief_page][4]==3 then sfx(4,3) end
end
function update_lab_briefing()
 brief_age+=1
 local f=stat(28,9) local radio=lab_pages[brief_page][4]==3
 if (radio and brief_age>=45) or (not radio and f and not interact_before) then
  brief_page+=1
  if brief_page>#lab_pages then
   brief_page=nil jump_before=stat(28,44) reverse_before=stat(28,26)
  else render_lab_briefing() end
 end
 interact_before=f
end
function draw_lab_briefing()
 local p=lab_pages[brief_page]
 rectfill(0,72,127,127,0) rect(0,72,127,127,p[3])
 ui_text(p[1],41,78,p[3])
 if p[4]!=3 then
  local w=p[5]==0 and 16 or 32
  palt(0,false) palt(15,true) sspr(p[5],p[5]==0 and 0 or 96,w,w,4,84,32,32) palt()
 end
 local y=89
 for row in all(split(p[2],"\n",false)) do ui_text(row,41,y,7) y+=7 end
 if p[4]==1 then
  rectfill(108,104,115,115,12) rect(109,105,114,114,7) print("w",110,108,0)
 elseif p[4]==2 then
  palt(0,false) sspr(0,96,24,28,102,104,12,14) palt()
 elseif p[4]==3 then
  for i=1,5 do
   local y=74+(brief_age*7+i*13)%44
   line(2,y,125,y,i%2==0 and 5 or 0)
  end
 end
 if p[4]!=3 then ui_text("F: Next",96,121,6) end
end
