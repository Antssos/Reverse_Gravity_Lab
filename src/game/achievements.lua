-- Shared by the photo wall and every in-game unlock. IDs are one-based.
achievement_arts={"f0500607c017c007065007500617b0060c~00815d~0100a27a0060c37100c70060c37a02627300650162706a036f050","f0503c90472c604b4c40015b0c071c01300c3b4c060c2001261b3c031c0110010c4b1c230c0110011c2b0c530110012c0b1c430c0120014c330c0130014c032b0c0140013c230c016001360c03019031f050","6009e00990091049200940293a09040950190a370a090440191a371a0940190a570a090410390a471a09041910193a072a090430295a190440293a1904500469145009044914094009203420098009e00970","f04057066006874006274027300770060007061006200c301c10071006102c2~0100b071~0220b20177017063097066006170b17700716072b07000650070600072b06~0120c4b000690060bf060"}
achievement_labels=split("A01 : LUNA,A02 : TERRA,A03 : SOL,A04 : UNDELIVERED LETTER,A05 : NINE TO FIVE")
achievement_names=split("MARE TRANQUILLITATIS,TERRA INCOGNITA,THE SUN ALSO RAISE,THE UNDELIVERED,NINE TO FIVE")
achievement_queue={}

function achievement_icon(id,x,y)
 if id>4 then memcpy(0x8000,0,128) else decode_frame(achievement_arts[id],0x8000,128) end
 poke(0x5f54,0x80)
 for row=0,15 do
  sspr(row%8*16,flr(row/8),16,1,x,y+row)
 end
 poke(0x5f54,0)
end

function achievement_unlock(id)
 local bit=shl(1,id-1)
 if band(dget(31),bit)==0 then
  storage_set(31,bor(dget(31),bit)) add(achievement_queue,id)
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
 local text=achievement_names[achievement_toast]
 local x=125-#text*4
 rectfill(x-3,117,127,127,1)
 ui_text(text,x,120,7)
 pal(0)
end
