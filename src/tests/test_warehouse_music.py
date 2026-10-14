"""End-of-explosion fade into original lab audio, uninterrupted through RETURN."""
from verify_token_cart import run

run('warehousemusic', """
local original={} local calls={} local keys={} local ticks=0
local realstat=stat local realmusic=music
stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
music=function(n,fade,mask) add(calls,{n,fade,mask}) return realmusic(n,fade,mask) end
function check_bank()
 for i=0,0x11ff do assert(peek(0x3100+i)==original[i],"must restore exact original lab music and instruments") end
end
function _init()
 for i=0,0x11ff do original[i]=peek(0x3100+i) end
 start_third() dialog=nil calls={}
 eva={x=180,y=52,w=10,h=6,dir=1} cam_x=128 cam_y=0
 warehouse_capture() dialog=nil dialog_line=8 warehouse_scene(false)
 assert(#calls==1 and calls[1][1]==-1)
end
local entered=false local returned=false
function _update()
 ticks+=1
 if not entered then
  warehouse_scene(false)
  if state=="capture" then assert(#calls==1,"do not start BGM before all effects finish")
  else
   assert(ticks>=160 and state=="choice" and #smoke==0 and #debris==0,"entire explosion finished")
   assert(#calls==2 and calls[2][1]==7 and calls[2][2]==1500 and calls[2][3]==7)
   check_bank() entered=true
  end
 elseif not returned then
  warehouse_scene(false) keys[7]=true warehouse_scene(false) keys[7]=false
  assert(choice==2) warehouse_scene(true)
  assert(stage==4 and #calls==2,"RETURN must not stop or restart music") check_bank()
  start_fourth(true) assert(#calls==2,"retry initialization must not restart an already playing track") check_bank()
  local old=sfx local sound=0 sfx=function(n) sound=n end effect(16) assert(sound==16,"fourth effects use restored original bank")
  stage=3 effect(16) assert(sound==59,"third effects are mapped once") stage=4 sfx=old returned=true
 else
  assert(stat(54)>=7 and stat(54)<=12 and #calls==2,"original lab loop remains active")
  printh("PASS: original lab audio restored, fade after complete explosion, continuous RETURN/fourth initialization")
  extcmd("shutdown")
 end
end
function _draw() end
""", 'third', timeout=30)
