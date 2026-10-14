"""Red threat, cut to the complete explosion, then Eva; vertical bombs start at rest."""
from verify_token_cart import run

run('redinjurydrop', '''
keys={} local realstat=stat
stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
function shot(n)
 draw_third()
 for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,"injury"..n..".txt",y==0) end
end
function _init()
 checkpoint={x=228,y=32,charge=0,gravity=1} start_fourth(true) dialog=nil
 local c=slots[3].craft launch_bomb(c) local b=bombs[#bombs]
 assert(b.vx==0 and b.vy==0 and b.x==c.x+(c.w-b.w)/2 and b.y==c.y+c.h+2)
 gravity=1 local y=b.y step_projectiles(bombs,true)
 assert(b.vx==0 and b.vy>0 and b.y>=y,"gravity alone starts the dropped bomb")
 start_third() dialog=nil player.x=228 player.y=32
 eva={x=120,y=52,w=10,h=6,dir=1} warehouse_capture()
 assert(state=="capture" and dialog_line==9 and dialog_last==9 and gate and #flashes==0)
 shot(1) assert(pget(0,72)==8,"Red threat is a red dialogue before any blast")
 for i=1,20 do update_third() end assert(dialog_line==9 and gate and #flashes==0)
 local clock=frame keys[9]=true update_third()
 assert(not dialog and state=="capture" and #flashes==0)
 update_third() assert(cam_x==64 and cam_y==0 and not gate and #flashes==1 and flashes[1].life==12)
 assert(flashes[1].x==125 and flashes[1].y==55 and not eva,"blast must be at Eva, not WALLE or exit platform")
 shot(2)
 for i=1,11 do update_third() assert(not dialog and flashes[1].life==12-i and frame==clock) end
 update_third() assert(dialog_line==6 and dialog and flashes[1].life==0)
 assert(flashes[1].x==236 and flashes[1].y==56 and flashes[1].scar,"platform rubble stays at original exit")
 shot(3) assert(pget(0,72)==12,"Eva speaks only after the explosion finishes")
 for i=1,5 do update_third() assert(dialog_line==6,"held F cannot skip Eva") end
 keys[9]=false update_third() keys[9]=true update_third()
 assert(state=="choice" and not dialog and not choice)
 printh("PASS: zero-speed bomb drop, Red threat, camera cut, full 12-frame explosion, Eva portrait dialogue and guarded choice")
 extcmd("shutdown")
end
''', 'third')
