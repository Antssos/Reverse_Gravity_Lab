"""Native mask edges, whole reused wall and rubble clear of the right boundary."""
from verify_token_cart import run

run('fogwallrubble', '''
function _init()
 start_third() dialog=nil slots={} cam_x=0 cam_y=64 draw_third() camera()
 for x=24,75 do assert(pget(x,85)==5,"black edge below the spawn platform") end
 cam_x=128 cam_y=64 draw_third() camera()
 for y=0,103 do assert(pget(91,y)==5,"black edge inside the right fog") end
 for y=108,123 do for x=88,90 do assert(pget(x,y)==5,"exposed pipe below the right wall") end end
 local h=structures[2].h local flip=structures[2].flip
 flashes={{x=100,y=100,life=4}}
 warehouse_capture() assert(#flashes==0) warehouse_advance(true) warehouse_scene(false)
 assert(flashes[1].x==236 and flashes[1].y==56)
 checkpoint={x=228,y=32,charge=0,gravity=1} start_fourth(true)
 assert(structures[2].h==h and structures[2].flip==flip and #structures==4)
 assert(#break_walls==2 and break_walls[2]==structures[2])
 dialog=nil slots={} cam_x=0 cam_y=64 draw_third() camera()
 for y=86,87 do for x=24,75 do assert(pget(x,y)==5,"two-pixel fog gap") end end
 assert(pget(79,108)==6 and pget(76,108)==0,"lower wall must retain third-level orientation")
 local scar=flashes[1]
 assert(scar.x-16>=exit_floor.x and scar.x+16<=walls[2].x and scar.y-8==exit_floor.y)
 cam_x=128 cam_y=0 draw_third() camera() local edge={}
 for y=48,63 do for x=124,127 do add(edge,pget(x,y)) end end
 flashes={} draw_third() camera() local n=1
 for y=48,63 do for x=124,127 do assert(pget(x,y)==edge[n],"rubble overlaps right wall") n+=1 end end
 local whole=structures[2] player.x=144 player.y=168 fourth_route()
 assert(opened and #structures==2)
 for b in all(structures) do assert(b!=whole) end
 local count=#flashes fourth_route() assert(#flashes==count,"whole wall explodes only once")
 printh("PASS: opaque fog edges, exact whole third-level wall, one-shot demolition and inset rubble")
 extcmd("shutdown")
end
''', 'third')
