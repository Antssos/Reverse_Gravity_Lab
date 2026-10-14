"""Verify the original explosion sample survives third-level loading and actually plays."""
from verify_token_cart import run

run('explosionaudio', """
local expected={} local ticks=0 local heard=0
function _init()
 for i=0,67 do expected[i]=peek(0x3200+60*68+i) end
 start_third() dialog=nil
 for i=0,67 do assert(peek(0x3200+58*68+i)==expected[i],"slot 58 must contain original first-level explosion") end
 eva={x=180,y=52,w=10,h=6,dir=1} cam_x=128 cam_y=0
 warehouse_capture() dialog=nil dialog_line=8 warehouse_scene(false)
 assert(not eva and state=="capture")
end
function _update()
 ticks+=1
 if stat(49)==58 then heard+=1 end
 if ticks==10 then
  assert(heard>=5,"explosion must remain audible on channel 3 after stopping BGM")
  printh("PASS: original explosion bytes preserved in slot 58; actual channel 3 plays it across "..heard.." frames")
  extcmd("shutdown")
 end
end
function _draw() end
""", 'third')
