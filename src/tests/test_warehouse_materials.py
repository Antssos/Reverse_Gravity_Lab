"""Native material/geometry regressions for the revised warehouse."""
from verify_token_cart import run
run('warehousefix','''
function _init()
 local scorch={} for y=96,111 do for x=32,63 do add(scorch,sget(x,y)) end end
 start_third() dialog=nil slots={} bombs={} sparks={} batteries={}
 local i=1 for y=96,111 do for x=32,63 do assert(sget(x,y)==scorch[i],"original scorch asset") i+=1 end end
 cam_x=0 cam_y=0 camera() third_art_world() assert(pget(12,0)==6,"third left ceiling must mask blade")
 cam_x=128 camera(128,0) third_art_world() camera()
 for y=48,51 do assert(pget(124,y)==6,"outer wall rim stays continuous") end
 flashes={} third_explosion({x=140,y=164,w=4,h=24},true)
 camera() cls(1) motif(9,40,40)
 local fire=false for y=40,71 do for x=40,71 do if pget(x,y)==9 or pget(x,y)==10 then fire=true end end end assert(fire)
 for i=1,20 do update_third() end assert(#flashes==1 and flashes[1].scar and flashes[1].life==0)
 checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(true) dialog=nil
 cam_x=0 cam_y=0 camera() third_art_world() assert(pget(12,0)==6,"fourth left ceiling remains")
 printh("PASS: first-level scorch and explosion reused, wall rim continuous and both left ceilings covered") extcmd("shutdown")
end
''','third')
