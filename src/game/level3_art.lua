-- Artwork only: the existing aircraft body hitboxes and flight routes stay authoritative.
function third_explosion(b)
 add(flashes,{x=b.x+b.w/2,y=b.y+b.h/2,life=12})
 burst(b)
end

function third_aircraft(c)
 palt(0,false) palt(15,true)
 if c==eva then
  sspr(96,96,16,24,flr(c.x)-3,flr(c.y)-7,16,24,c.dir<0)
 else
  -- Twice the first-level drone, with non-damaging rotors around its body.
  local size=c.vertical_fire and 1 or 2
  sspr(64,frame%4<2 and 96 or 112,18,12,flr(c.x+c.w/2)-9*size,flr(c.y+c.h/2)-6*size,18*size,12*size,c.dir<0)
 end
 palt()
end

function third_robot()
 local pose=robot_pose()
 local id=({idle=0,land=8,launch=10,rise=12,fall=14,apex=32})[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 palt(0,false) palt(15,true)
 spr(id,flr(player.x),flr(player.y),2,2,player.vx<0,gravity<0)
 palt()
end

function third_art_world()
 pal(2,133,1) pal(3,134,1)
 palt(0,false) map(0,0,0,0,32,24) palt()
 for b in all(platforms) do industrial_slab(b,false) end
 for b in all(movers) do industrial_slab(b,true) end
 for b in all(structures) do
  fill_box(b,5) rectfill(b.x+1,b.y,b.x+b.w-2,b.y+b.h-1,0)
  for y=b.y+3,b.y+b.h-1,16 do pset(b.x,y,6) end
 end
 for b in all(walls) do fill_box(b,5) end
 draw_crusher({x=shredder.x-1,y=shredder.y,w=shredder.w+2,h=shredder.h})
 palt(0,false)
 if gate then sspr(0,96,24,28,gate.x,gate.y,gate.w,gate.h) end
 palt(15,true)
 for b in all(batteries) do sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
 for b in all(bombs) do
  sspr(112,96,b.w,b.h,b.x,b.y,b.w,b.h)
  if b.age%8<4 then pset(b.x+2,b.y+4,8) end
 end
 palt()
 for f in all(flashes) do
  local r=(12-f.life)/2+1
  circ(f.x,f.y,r,9)
  if f.life>8 then circfill(f.x,f.y,max(1,f.life-8),f.life>10 and 7 or 10) end
 end
 for p in all(sparks) do pset(p.x,p.y,p.life>8 and 7 or p.life>4 and 10 or 9) end
 for c in all(craft_list()) do third_aircraft(c) end
 if state=="capture" and eva then
  for i=1,3 do
   pal(9,8) palt(0,false) palt(15,true)
   spr(0,max(eva.x+12,min(256,280+i*18-scene_age*2)),eva.y+8+(i-1)*8,2,2) palt() pal(9,9)
  end
 end
 if player.immune==0 or frame%4<2 then third_robot() end
end
