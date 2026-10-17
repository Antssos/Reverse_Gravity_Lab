-- Shared native-size keycaps and charging progress.
function draw_cells()
 for b in all(batteries) do
  sspr((b.w-6)*8,56,b.w,b.h,flr(b.x),flr(b.y),b.w,b.h)
 end
end
function draw_sparks()
 for p in all(sparks) do
  if stage==1 then spr(119+mid(0,flr((12-p.life)/3),3),p.x-4,p.y-4)
  else pset(p.x,p.y,stage==2 and p.c or spark_colors[p.life]) end
 end
end
function key_hint(key,label,x,y,c)
 c=c or 7
 local w=#key*4+4
 rectfill(x,y,x+w-1,y+7,5)
 rect(x,y,x+w-1,y+7,c) ui_text(key,x+2,y+2,c)
 ui_text(label,x+w+4,y+2,c)
end
function power_hint(x,y,value,target,active,left,above)
 local text="["..value.."/"..target.."]"
 ui_text(text,x-#text*2,y,11)
 if active then key_hint("F","Deliver",max(left+1,x-20),y+(above and -10 or 7)) end
end

function pair_hint(label,x,y,vertical)
 key_hint(vertical and "W" or "A","",x,y) key_hint(vertical and "S" or "D",label,x+13,y)
 ui_text("/",x+9,y+2,7)
end
