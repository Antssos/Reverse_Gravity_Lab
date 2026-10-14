"""Native regressions for buffered F taps and the restored workshop rear wall."""
from verify_token_cart import run
run('packed-input','''
local native_stat=stat local held=false local queued={}
stat=function(n,k)
 if n==28 then return k==9 and held end
 if n==30 then return #queued>0 end
 if n==31 then return deli(queued,1) end
 return native_stat(n,k)
end
btnp=function() return false end
function tap() add(queued,"f") _update() end
function _init()
 start_round() assert(tutorial_page==1)
 tap() assert(tutorial_page==2,"fast tap was lost")
 held=true tap() assert(tutorial_page==3)
 tap() assert(tutorial_page==3,"held repeat skipped a page")
 held=false _update() tap() assert(tutorial_page==4)
 add(queued,"F") _update() assert(tutorial_page==5)
 start_lab() assert(brief_page==1)
 tap() assert(brief_page==2,"lab fast tap was lost")
 start_round() tutorial=nil _draw()
 local visible=0
 for y=24,80 do for x=36,91 do if pget(x,y)!=0 then visible+=1 end end end
 assert(visible>1800,"workshop rear wall is missing")
 for y=0,127 do
  local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end
  printh(row,"workshop.txt",y==0)
 end
 printh("PASS: fast F taps in all dialogues, hold filtering and intact workshop rear wall") extcmd("shutdown")
end
''','first')

run('packed-input-third','''
local native_stat=stat local queued={}
stat=function(n,k)
 if n==28 then return false end
 if n==30 then return #queued>0 end
 if n==31 then return deli(queued,1) end
 return native_stat(n,k)
end
btnp=function() return false end
function _init()
 start_third() assert(dialog_line==1)
 add(queued,"f") _update() assert(dialog_line==2,"warehouse fast tap was lost")
 add(queued,"f") _update() assert(dialog_line==3)
 add(queued,"f") _update() assert(not dialog and deposited==0 and frame==0)
 printh("PASS: warehouse buffered taps and closing F consumed") extcmd("shutdown")
end
''','third')
