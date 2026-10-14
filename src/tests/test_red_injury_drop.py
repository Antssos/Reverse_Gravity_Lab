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
 printh("PASS: vertical bomb retains zero initial speed before gravity accelerates it")
 extcmd("shutdown")
end
''', 'third')
