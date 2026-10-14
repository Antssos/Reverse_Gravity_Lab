-- Reused emitter sprite alias; other shared art remains in art.p8data.
asset={emitter_idle={88,2,2}}
function draw_asset(name,x,y,flip)
 local a=asset[name]
 local robot=sub(name,1,6)=="robot_"
 local opaque=robot or (a[1]>=64 and a[1]<=86)
 if opaque then palt(0,false) end
 if robot then palt(0,false) palt(15,true) end
 spr(a[1],x,y,a[2],a[3],flip)
 if opaque then palt() end
end
