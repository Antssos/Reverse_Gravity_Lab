-- Shared native materials used by both levels.
function industrial_lamp(x,y)
 if x+9<cam_x or x-9>cam_x+127 or y+22<cam_y or y-2>cam_y+127 then return end
 fillp(0x5a5a)
 for dy=1,22 do
  local w=flr(dy/3)+1
  line(x-w,y+dy,x+w,y+dy,3)
 end
 fillp()
 rectfill(x-3,y-2,x+3,y,0)
 line(x-3,y,x+3,y,9) line(x-2,y,x+2,y,10)
end

function industrial_scene(page,height)
 cls(0) palt(0,false)
 map(page*24,0,0,0,24,ceil(height/8))
 if cam_y<0 then
  for y=-432,-144,144 do map(0,0,0,y,24,18) end
 end
 palt()
end

function industrial_slab(b,moving)
 if b.hidden then return end
 palt(0,false)
 if b.w==4 then
  for x=0,3 do sspr(16,16+x,1,1,b.x+(b.flip and 3-x or x),b.y,1,b.h) end
  line(b.x,b.y,b.x+3,b.y,6)
 else
  sspr(16,16,8,4,b.x,b.y,b.w,b.h)
 end
 palt()
 if moving then
  for x=b.x+5,b.x+b.w-5,b.w-10 do
   rectfill(x-1,b.y+4,x+1,b.y+5,5)
   line(x,b.y+6,x,b.y+9+frame%2,12)
   pset(x,b.y+6,7)
  end
 end
end

function industrial_pod(p,inverted)
 palt(0,false)
 sspr(0,96,24,28,p.x,p.y,24,28,false,inverted)
 palt()
end

-- The opening workshop and the bridge share these exact roof-truss strokes.
function industrial_truss(x,y,w,z)
 z=z or 1
 local right=x+(w-1)*z local bottom=y+8*z
 rectfill(x,y,right,bottom,0)
 line(x,y+z,right,y+z,5) line(x,bottom,right,bottom,9)
 for dx=0,w-1,12 do
  line(x+dx*z,y+3*z,x+(dx+5)*z,y+7*z,9)
  line(x+(dx+10)*z,y+3*z,9)
 end
end
