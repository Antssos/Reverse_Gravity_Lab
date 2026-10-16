-- Shared by the photo wall and every in-game unlock. IDs are one-based.
achievement_arts=split("07707c007c000770,0bb0b33bb3cb0bb0,09909aa99aa90990",",",false)
achievement_labels=split("LUNA / WALK AWAY,TERRA / ALL GIFTS,SOL / GIFT LEFT BEHIND")
achievement_queue={}

function achievement_icon(id,x,y)
 local art=achievement_arts[id]
 for dot=0,15 do
  local c=tonum("0x"..sub(art,dot+1,dot+1))
  if c>0 then pset(x+dot%4,y+flr(dot/4),c) end
 end
end

function achievement_unlock(id)
 local bit=shl(1,id-1)
 if band(dget(31),bit)==0 then
  dset(31,bor(dget(31),bit)) add(achievement_queue,id)
 end
end

function achievement_step()
 if achievement_toast and time()>=achievement_until then achievement_toast=nil end
 if not achievement_toast and achievement_queue[1] then
  achievement_toast=deli(achievement_queue,1) achievement_until=time()+5
  sfx(23,3,8,16)
 end
end

-- Runs after the final HUD/modal/cutscene pass, in screen coordinates.
function achievement_draw()
 if not achievement_toast then return end
 camera() clip() pal(0) fillp()
 -- Ending CGs use a display palette; preserve it and select its UI inks.
 if peek(0x5f11)==12 then
  pal(split("15,2,14,4,5,6,12,8,6,6,14,1"))
 end
 rectfill(0,108,126,127,1)
 rect(3,113,10,120,7) achievement_icon(achievement_toast,5,115)
 ui_text("ACHIEVEMENT UNLOCKED",14,111,7)
 ui_text(achievement_labels[achievement_toast],14,120,7)
 pal(0)
end
