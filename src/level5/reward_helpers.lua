-- Compatible helpers from the 1014 progression snapshot.
function choice_boxes(selected,left,right)
 for i=1,2 do
  local x=10+(i-1)*58 local c=selected==i and 10 or 7
  rect(x,46,x+50,82,c) rect(x+1,47,x+49,81,c)
  local label=i==1 and left or right
  ui_text(label,x+25-#label*2,62,c)
 end
end
function draw_gift(x,y,size)
 rectfill(x,y,x+size,y+size,9) rect(x,y,x+size,y+size,7)
 line(x+size/2,y,x+size/2,y+size,8) line(x,y+size/3,x+size,y+size/3,8)
end
function collect_cell(who,b)
 if level.capacity<=charge or not touch(who,b) then return false end
 charge=min(level.capacity,charge+b.value) del(batteries,b) sfx(stage==3 and 59 or 16,3) return true
end
function cell_budget()
 if not run.bounce then return end
 local total=0
 for b in all(batteries) do total+=b.value end
 while total>25 do local b=batteries[1] total-=b.value del(batteries,b) end
end
function collector_step()
 if not collector or charge>=level.capacity then return end
 local target,nearest=nil,32767
 for b in all(batteries) do
  local dx,dy=b.x+b.w/2-collector.x-3,b.y+b.h/2-collector.y-3
  local distance=fifth_distance(dx,dy)
  if distance<nearest then target=b nearest=distance end
 end
 if not target then return end
 local dx,dy=target.x+target.w/2-collector.x-3,target.y+target.h/2-collector.y-3
 local d=max(1,fifth_distance(dx,dy)) local speed=min(1.6,d)
 collector.x+=dx/d*speed collector.y+=dy/d*speed collect_cell(collector,target)
end
function draw_collector()
 if not collector then return end
 local saved=drone drone={x=collector.x+3,y=collector.y+3}
 pal(8,10) pal(14,9) draw_drone() pal(8,8) pal(14,14) drone=saved
end
