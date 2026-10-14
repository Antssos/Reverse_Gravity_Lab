"""Red/Eva sequence, fixed fourth-level spawn, rubble and P completion."""
from verify_token_cart import run

run('warehouseentryfix', '''
keys={} local realstat=stat
stat=function(n,k) if n==49 then return -1 end if n==28 then return keys[k] or false end return realstat(n,k) end
function _init()
 start_third() dialog=nil player.x=80 player.y=80 charge=17 gravity=-1
 eva={x=40,y=52,w=10,h=6,dir=1}
 warehouse_capture()
 assert(state=="capture" and dialog_line==10 and eva and gate)
 keys[9]=true update_third() keys[9]=false update_third() for i=1,12 do update_third() end
 assert(dialog_line==7 and eva and gate)
 assert(cam_x==0 and cam_y==64 and #flashes==0)
 for i=1,120 do update_third() end
 assert(dialog_line==7 and eva and frame==0)
 keys[9]=true update_third() keys[9]=false update_third()
 for i=1,161 do update_third() end
 assert(state=="choice") keys[7]=true update_third() keys[7]=false
 assert(stage==3 and choice==2) keys[9]=true update_third() keys[9]=false
 assert(stage==4 and player.x==228 and player.y==32)
 assert(checkpoint.x==228 and checkpoint.y==32 and charge==17 and gravity==-1)
 assert(#flashes==1 and flashes[1].scar and flashes[1].life==0 and flashes[1].y-8==48)
 local robots=0 local realrobot=robot
 robot=function() robots+=1 realrobot() end
 dialog=nil draw_third() assert(robots==1)
 local withscar={} camera()
 for y=48,63 do for x=96,123 do add(withscar,pget(x,y)) end end
 local rubble=flashes flashes={} draw_third() camera() local changed=0 local n=1
 for y=48,63 do for x=96,123 do if pget(x,y)!=withscar[n] then changed+=1 end n+=1 end end
 assert(changed>0,"rubble must be visible at the old bay") flashes=rubble
 charge=0 deposited=75 player.x=8 player.y=100 third_fail("test") start_fourth(true)
 assert(player.x==228 and player.y==32 and charge==17 and deposited==0)
 for b in all(solid_cache) do assert(not overlap(player,b),"spawn inside a wall") end
 keys[19]=true start_fourth(true) update_third() assert(state=="play")
 keys[19]=false update_third() keys[19]=true update_third()
 assert(state=="fourth_end" and deposited==100 and charge==0 and not dialog and #bombs==0)
 draw_third() for y=0,127 do for x=0,127 do assert(pget(x,y)==0) end end
 printh("PASS: Red/Eva sequence, one player, fixed spawn/retry, visible rubble and fresh P black ending")
 extcmd("shutdown")
end
''', 'third')
