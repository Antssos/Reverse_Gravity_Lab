-- Shared native-size keycaps and charging progress.
function key_hint(key,label,x,y,c)
 c=c or 7
 local w=#key*4+4
 if not hint_clear then rectfill(x,y,x+w-1,y+7,5) end
 rect(x,y,x+w-1,y+7,c) ui_text(key,x+2,y+2,c)
 ui_text(label,x+w+4,y+2,c)
end
function power_hint(x,y,value,target,active,left,above)
 local text="["..value.."/"..target.."]"
 ui_text(text,x-#text*2,y,11)
 if active then key_hint("F","Deliver",max(left+1,x-20),y+(above and -10 or 7)) end
end

function pair_hint(label,x,y)
 key_hint("A","",x,y) key_hint("D",label,x+13,y)
 ui_text("/",x+9,y+2,7)
end

function choice_button(label,x,y,w,h,c)
 rect(x,y,x+w-1,y+h-1,c)
 ui_text(label,x+w/2-#label*2,y+ceil((h-5)/2),7)
end
