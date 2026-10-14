"""Shared 25-cell balance, first-level blade recovery, P skip and sealed rooms."""
from verify_token_cart import run
run('balancefirst','''
function _init()
 start_round() tutorial=nil assert(level.capacity==25 and player.immune==0)
 charge=25 player.x=44 player.y=112 player.falling_pit=pits[1]
 check_crushers() assert(charge==15 and state=="play" and not player.falling_pit and player.vy<0)
 player.y=112 check_crushers() assert(charge==15)
 player.immune=0 player.y=112 check_crushers() assert(charge==5)
 player.immune=0 player.y=112 check_crushers() assert(state=="dead")
 start_lab() assert(lab.capacity==25) charge=25 contact_hurt() assert(charge==15)
 printh("PASS: first and second capacity 25, shared damage 10 and first blade recovery") extcmd("shutdown")
end
''','first')
run('balancethird','''
function _init()
 keys={} local realstat=stat stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 start_third() assert(#walls==6 and platforms[6].x==4 and platforms[6].w==20)
 charge=20 local c=slots[1].craft destroy_craft(c) assert(charge==25) destroy_craft(c) assert(charge==25)
 start_third() dialog=nil charge=25 gravity=-1 player.x=194 player.y=151 player.vy=2
 third_move() assert(charge==15 and player.y<shredder.y and player.vy<0)
 for b in all(solid_cache) do assert(not overlap(player,b),"rebound must stay outside sealed rooms and walls") end
 start_third() keys[19]=true update_third() assert(state=="capture" and not gate and dialog_line==6 and not eva)
 keys[19]=false
 checkpoint={x=228,y=28,charge=25,gravity=1} start_fourth(true)
 assert(#walls==3 and platforms[5].x==4)
 gravity=-1 player.x=6 player.y=4 player.grounded=true
 for i=1,4 do charge=25 third_interact() end
 assert(deposited==100 and state=="fourth_end")
 printh("PASS: kill +5 capped at 25, sealed-room rebound, third P skip and four fourth-level deliveries") extcmd("shutdown")
end
''','third')

