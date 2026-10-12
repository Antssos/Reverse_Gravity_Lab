
function _init()
 local realstat=stat local keys={} local effects=0
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 sfx=function(n,ch) assert(n==4 and ch==3) effects+=1 end
 music=function() assert(false,"briefing must not alter BGM") end
 start_lab()
 for i=1,100 do update_lab() end
 assert(brief_page==1 and lab_time==0 and frame==0 and #batteries==0)
 keys={[9]=true} update_lab() assert(brief_page==2)
 for i=1,30 do update_lab() end assert(brief_page==2,"held F skips no pages")
 keys={} update_lab()
 for page=2,#lab_pages do
  assert(brief_page==page)
  cls(1) draw_lab_briefing()
  if page==2 or page==3 or page==14 then
   for y=0,127 do
    local row=""
    for x=0,127 do local c=pget(x,y)+1 row=row..sub("0123456789abcdef",c,c) end
    printh("PIX"..page..":"..row)
   end
  end
  if lab_pages[page][4]==3 then
   while brief_age<44 do update_lab() end assert(brief_page==page)
   update_lab()
  else
   keys={[9]=true} update_lab() keys={} update_lab_briefing()
  end
 end
 assert(brief_page==nil and lab_time==0 and frame==0 and effects==2)
 printh("PASS: all English portrait pages, F edge, timer pause, two radio sounds, no BGM restart")
 extcmd("shutdown")
end
