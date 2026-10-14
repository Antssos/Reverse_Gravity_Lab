-- The fourth level opens the reserved warehouse corridors.
function start_fourth(retry)
 local entry=checkpoint entry.x=228 entry.y=32
 bridge_age=true start_third()
 stage=4 round_enter(4) eva=nil dialog=nil p_before=stat(28,19)
 charge=entry.charge gravity=entry.gravity player.x=entry.x player.y=entry.y
 player.vx=0 player.vy=0 player.grounded=false player.ride=nil
 walls[5]=nil walls[6]=nil
 gate={x=5,y=8,w=18,h=20} del(platforms,exit_floor)
 walls[3].y=184 walls[3].h=8 walls[3].w=256 del(walls,walls[4])
 slots={{age=0,next=60},{age=0,next=90},{age=0,next=150},{age=0,next=120}}
 slots[5]={age=0,next=120}
 for i=1,5 do slots[i].craft=new_quad(i) end
 quad_phase(slots[1].craft,movers[3].clock)
 break_walls={structures[3],structures[2]}
 flashes={{x=236,y=56,life=0,scar=true}}
 opened=false fog={} rebuild_third_solids() fourth_route() mini_background()
 warehouse_talk(8,9)
 cam_x=flr(mid(0,player.x-56,128)) cam_y=flr(mid(0,player.y-56,64))
end
function fourth_quad(i)
 if i==5 then return {x=230,y=54,w=12,h=6,axis="y",lo=54,hi=166,dir=1,speed=0.3,vertical_fire=true} end
 if i==3 and player.x<24 and player.y<166 then return end
 if i==3 then return {x=7,y=166,w=12,h=6,axis="y",lo=4,hi=166,dir=-1,speed=0.3,vertical_fire=true} end
 return {x=104,y=94,w=12,h=6,axis="x",lo=96,hi=204,dir=1,speed=0.45}
end
function fourth_route()
 if not opened and player.x<=152 and player.y>=168 then
  opened=true
  for wall in all(break_walls) do third_explosion(wall,true) del(structures,wall) end
  rebuild_third_solids()
 end
 local cx,cy=flr((player.x+8)/8),flr((player.y+8)/8)
 for y=max(0,cy-3),min(23,cy+3) do
  for x=max(0,cx-3),min(31,cx+3) do
   if abs(x-cx)+abs(y-cy)<=4 then fog[y*32+x]=true end
  end
 end
end
function fourth_fog()
 if stage==3 then
  rectfill(4,4,23,187,5) rectfill(219,52,251,187,5)
  rectfill(24,149,75,187,5) rectfill(140,168,219,187,5)
  return
 end
 for y=flr(cam_y/8),min(23,flr((cam_y+127)/8)) do for x=flr(cam_x/8),min(31,flr((cam_x+127)/8)) do
  if (x<3 or x>=27 or y>=21 or x<10 and y>=18) and not fog[y*32+x] then
   local top=y*8
   if x>=3 and x<10 then top=max(top,150) end
   rectfill(x*8,top,x*8+7,y*8+7,5)
  end
 end end
end
function fourth_unload() third_interact() end

function fourth_complete()
 run.done[4]=true
 state="fourth_end" deposited=third.target charge=0 dialog=nil bombs={} batteries={} music(-1)
end
