"""Fourth-level counter kills convert only the victim's bombs, preserving motion."""
from verify_token_cart import run

run('fourthbombcells', """
keys={} local realstat=stat
stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
function press() keys[9]=true update_third() keys[9]=false update_third() end
function _init()
 checkpoint={x=228,y=32,charge=7,gravity=1} start_fourth(true) dialog=nil
 local c=slots[1].craft local other=slots[2].craft
 for i=1,3 do launch_bomb(c) end launch_bomb(other)
 local originals={}
 for i=1,3 do
  local b=bombs[i] b.vx=i-2 b.vy=-i b.age=20+i b.life=140+i
  add(originals,{x=b.x,y=b.y,vx=b.vx,vy=b.vy,age=b.age,life=b.life})
 end
 destroy_craft(c,true)
 assert(charge==7 and #bombs==1 and bombs[1].owner==other and #batteries==3,"no automatic charge; convert all and only victim bombs")
 for i=1,3 do
  local b=batteries[i] local old=originals[i]
  assert(b.value==3 and b.w==types[3].w and b.h==types[3].h,"standard large battery")
  assert(b.x==old.x and b.y==old.y and b.vx==old.vx and b.vy==old.vy and b.age==old.age and b.life==old.life,"conversion preserves position, velocity and timers")
  for g in all({1,-1}) do
   integrate(b,0,level.battery_g*g,1/level.substeps)
   integrate(old,0,level.battery_g*g,1/level.substeps)
   assert(b.x==old.x and b.y==old.y and b.vx==old.vx and b.vy==old.vy,"unchanged acceleration in both gravities")
  end
 end
 destroy_craft(c,true) assert(charge==7 and #batteries==3,"one conversion per death")
 destroy_craft(other) assert(charge==7 and #bombs==1,"environment kills do not award cells")
 local b=batteries[1] batteries={b} bombs={} slots={} b.x=100 b.y=80 b.vx=0 b.vy=0 player.x=100 player.y=80
 step_projectiles(batteries,false) assert(charge==10 and #batteries==0,"collecting converted cell grants three energy")
 start_third() dialog=nil charge=7 destroy_craft(slots[1].craft,true) assert(charge==12,"third-level reward remains five")
 checkpoint={x=228,y=32,charge=0,gravity=1} start_fourth()
 assert(dialog_line==8 and dialog_last==9)
 press() assert(dialog_line==9 and dialog and warehouse_pages[9][1]=="Dr.Red")
 draw_third() assert(pget(0,72)==8,"Red uses red framed portrait dialogue")
 for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,"returnred.txt",y==0) end
 press() assert(not dialog and state=="play")
 start_fourth(true) assert(not dialog,"retry skips return taunt")
 printh("PASS: owner-specific bomb conversion, original momentum/acceleration, +3 on pickup, third reward and RETURN Red dialogue")
 extcmd("shutdown")
end
""", 'third')
