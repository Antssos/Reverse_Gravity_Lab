"""Dialogue-corner diagram stays inside the UI and Eva has no world annotations."""
from verify_token_cart import run

run('warehousecornerui', '''
function _init()
 start_third()
 assert(dialog_line==3 and dialog_last==4 and warehouse_pages[3][1]=="Eva" and warehouse_pages[4][1]=="Eva")
 draw_third() assert(pget(0,72)==12,"Eva intro uses cyan frame")
 warehouse_advance(true) assert(dialog_line==4 and dialog,"instruction follows Eva intro")
 for page in all({2,4}) do
  warehouse_talk(page,page) camera() cls(0) dialogue_page(warehouse_pages[page])
  local words={} for y=89,114 do for x=41,88 do add(words,pget(x,y)) end end
  warehouse_overlay() local n=1
  for y=89,114 do for x=41,88 do assert(pget(x,y)==words[n],"diagram overlaps explanation") n+=1 end end
  for y=0,71 do for x=0,127 do assert(pget(x,y)==0,"diagram must not float over the world") end end
  local ink=0 for y=96,119 do for x=90,125 do if pget(x,y)!=0 then ink+=1 end end end
  assert(ink>80,"drone and bomb missing from lower-right corner")
  for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,"corner"..page..".txt",y==0) end
 end
 warehouse_talk(5) camera() cls(0) dialogue_page(warehouse_pages[5])
 local before={} for y=0,127 do for x=0,127 do add(before,pget(x,y)) end end
 warehouse_overlay() local n=1 local changed=0
 for y=0,127 do for x=0,127 do
  if pget(x,y)!=before[n] then
   assert(x>=110 and x<=117 and y>=108 and y<=115,"Eva icon must stay in dialogue lower-right, clear of text/F") changed+=1
  end n+=1
 end end
 assert(changed>0,"Eva supply icon missing")
 for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,"evacorner.txt",y==0) end
 warehouse_talk(6,6) camera() cls(0) dialogue_page(warehouse_pages[6])
 local expected={} for y=0,127 do for x=0,127 do add(expected,pget(x,y)) end end
 warehouse_overlay() local n=1
 for y=0,127 do for x=0,127 do assert(pget(x,y)==expected[n],"unexpected top-right bay or trip/total text") n+=1 end end
 printh("PASS: corner drone/bomb diagram avoids text and F prompt; Eva overlay has no world annotations")
 extcmd("shutdown")
end
''', 'third')

