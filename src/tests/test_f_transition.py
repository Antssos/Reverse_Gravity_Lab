"""F-only menus, timed warehouse bridge and its fade-out/fade-in handoff."""
from verify_token_cart import run
run('bridgehandoff','''
function _init()
 local real=stat local key=false
 stat=function(n,k) if n==28 then return k==9 and key end return real(n,k) end
 local calls={} music=function(a,b,c) add(calls,{a,b,c}) end
 start_lab() lab_complete() assert(bridge_age==0 and state=="lab_clear")
 assert(calls[1][1]==-1 and calls[1][2]==1500)
 for i=1,449 do key=i>=440 update_lab() assert(stage==2 and state=="lab_clear") end
 assert(#calls==2 and calls[2][1]==0 and calls[2][2]==1500)
 update_lab() assert(bridge_age==450 and state=="lab_clear")
 key=false update_lab() key=true update_lab()
 assert(stage==3 and state=="play" and dialog_line==1 and not bridge_age and #calls==2)
 update_third() assert(dialog_line==1)
 printh("PASS: five timed lines, held-F guard and continuous music handoff") extcmd("shutdown")
end
''','menus')
run('firstfmenus','''
function _init()
 local real=stat local key=false
 stat=function(n,k) if n==28 then return k==9 and key end return real(n,k) end
 btnp=function(n) return n==5 end
 start_round() tutorial=nil die() _update() assert(state=="dead")
 key=true _update() assert(state=="play" and tutorial=="intro")
 key=false tutorial=nil state="title" _update() key=true _update()
 assert(stage==2 and brief_page==1) update_lab() assert(brief_page==1)
 key=false brief_page=nil lab_fail("test") update_lab() assert(state=="lab_dead")
 key=true update_lab() assert(state=="lab" and brief_page==1)
 charge=20 camera() cls(0) draw_charge() assert(pget(42,5)==5 and pget(33,5)==11)
 charge=25 draw_charge() assert(pget(42,5)==11)
 printh("PASS: first/second F restart, F title, X ignored and 25-cell HUD") extcmd("shutdown")
end
''','first')
run('thirdfmenus','''
function _init()
 local real=stat local key=false
 stat=function(n,k) if n==28 then return k==9 and key end return real(n,k) end
 btnp=function(n) return n==5 end
 start_third() dialog=nil third_fail("test") update_third() assert(state=="dead")
 key=true update_third() assert(state=="play" and stage==3 and dialog_line==1)
 update_third() assert(dialog_line==1)
 key=false checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(true)
 third_fail("test") update_third() assert(state=="dead")
 key=true update_third() assert(state=="play" and stage==4 and not dialog)
 printh("PASS: third/fourth F restart with held-key filtering; X ignored") extcmd("shutdown")
end
''','third')

run('bridgepixels','''
function _init()
 start_lab() lab_complete()
 for n=0,10 do
  bridge_age=({0,89,90,179,180,269,270,359,360,449,450})[n+1]
  local rows=split(bridge_text,"\\n")
  cls(0) for i=1,min(5,flr(bridge_age/90)+1) do print(rows[i*2-1],2,34+(i-1)*12,7) end
  if bridge_age>=450 then ui_text("F: Continue",42,100,7) end
  local expected={} for y=0,127 do for x=0,127 do add(expected,pget(x,y)) end end
  draw_lab() local i=1 for y=0,127 do for x=0,127 do assert(pget(x,y)==expected[i],"line timing or removed completion text") i+=1 end end
 end
 start_round() camera() cls(0) print("f: continue",44,120,7)
 local glyph={} for y=120,124 do for x=44,87 do add(glyph,pget(x,y)) end end
 reverse_title(555) local i=1 for y=120,124 do for x=44,87 do assert(pget(x,y)==glyph[i],"title F caption") i+=1 end end
 printh("PASS: exact three-second line reveals, delayed F prompt and baked F title label") extcmd("shutdown")
end
''','first',timeout=60)
