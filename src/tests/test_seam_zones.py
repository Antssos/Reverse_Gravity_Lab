"""Native checks for continuous mitred rims, opaque crushers and revealed blue zones."""
from verify_token_cart import run
run('seamzones','''
function _init()
 start_third() dialog=nil slots={} batteries={} bombs={} flashes={} sparks={}
 cam_x=0 cam_y=64 camera(0,64) third_art_world() camera()
 for x=24,79 do assert(pget(x,82)==6) end
 for y=83,110 do assert(pget(79,y)==6 and pget(76,y)==0) end
 assert(pget(24,100)==5 and pget(40,112)==5)
 cam_x=128 camera(128,64) third_art_world() camera()
 for x=8,39 do assert(pget(x,100)==6) end
 for y=103,120 do assert(pget(8,y)==6 and pget(11,y)==0) end
 camera(128,0) cls(13) draw_crusher({x=4,y=0,w=248,h=4}) camera()
 for y=0,3 do for x=0,123 do assert(pget(x,y)!=13) end end
 checkpoint={x=144,y=168,charge=0,gravity=1} start_fourth(true) dialog=nil
 for i=0,767 do fog[i]=true end
 cam_x=0 cam_y=64 camera(0,64) third_art_world() camera()
 assert(pget(32,112)==1)
 printh("PASS: continuous black/white corners, opaque blade seam, complete fog and blue warehouse") extcmd("shutdown")
end
''','third')
run('labseams','''
function _init()
 start_lab() brief_page=nil
 assert(lab.platforms[5].x==8 and lab.platforms[5].w==50 and lab.platforms[8].x==136 and lab.platforms[8].w==48)
 assert(lab.walls[3].x==70 and lab.walls[3].y==lab.platforms[1].y+4)
 cam_x=56 cam_y=lab.height-128 draw_lab() camera()
 for y=108,127 do assert(pget(14,y)==6 and pget(65,y)==6) end
 assert(pget(30,124)==5)
 assert(overlap({x=75,y=220,w=6,h=6},lab.walls[3]))
 printh("PASS: extended laboratory ceilings, solid gray base and continuous side rims") extcmd("shutdown")
end
''','first')
