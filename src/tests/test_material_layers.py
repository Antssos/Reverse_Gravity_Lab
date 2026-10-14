"""Native pixel regressions for blade bounds, foreground masks and EVA exhaust."""
from verify_token_cart import run
run('packedmaterial', '''
function _init()
 start_third() dialog=nil slots={} batteries={} bombs={} flashes={} sparks={} eva=nil
 assert(shredder.y==164 and platforms[2].w==32)
 cls(13) draw_crusher({x=20,y=24,w=70,h=8}) assert(pget(90,24)==13)
 cls(13) draw_crusher({x=20,y=24,w=48,h=4})
 for y=24,27 do assert(pget(68,y)==13) end
 local blue=false for y=24,27 do for x=20,67 do if pget(x,y)==1 then blue=true end end end assert(blue)
 cls(13) industrial_slab({x=40,y=20,w=4,h=30})
 assert(pget(40,30)==6 and pget(41,30)==5 and pget(42,30)==5 and pget(43,30)==0)
 cam_x=0 cam_y=64 camera(0,64) third_art_world()
 camera() assert(pget(40,100)==5)
 eva={x=60,y=52,w=10,h=6,dir=1} frame=2 camera() cls(13) third_aircraft(eva)
 assert(pget(80,53)==12 and pget(82,54)==12 and pget(84,55)==12)
 printh("PASS: cropped blue crushers, rotated slab, reserved fog and EVA exhaust") extcmd("shutdown")
end
''','third')
run('packedlabmask', '''
function _init()
 start_lab() brief_page=nil camera() cls(13)
 draw_crusher({x=8,y=20,w=176,h=8})
 assert(pget(0,24)==13)
 cls(13) draw_crusher({x=8,y=0,w=176,h=8})
 for i,b in ipairs(lab.platforms) do industrial_slab(b,i==3) end
 assert(pget(20,0)==6 and pget(20,7)==0)
 cam_y=lab.height-128 camera(0,cam_y) cls(13)
 draw_crusher(lab.pits[1])
 fill_box(lab.walls[3],5)
 for i=4,5 do industrial_slab(lab.walls[i]) end
 camera() assert(pget(80,124)==5)
 local blue=false for y=120,127 do for x=20,60 do if pget(x,y)==1 then blue=true end end end assert(blue)
 printh("PASS: laboratory ceiling blocks mask crusher strips") extcmd("shutdown")
end
''','first')

