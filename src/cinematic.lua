-- REVERSE lettering is cached once, then transformed as chunky pixels.
function init_reverse()
 reverse_pixels={}
 local glyph={
 r={"11110","10001","10001","11110","10100","10010","10001"},
 e={"11111","10000","10000","11110","10000","10000","11111"},
 v={"10001","10001","10001","10001","10001","01010","00100"},
 s={"01111","10000","10000","01110","00001","00001","11110"}}
 local word="reverse"
 for i=1,#word do
  local g=glyph[sub(word,i,i)]
  for y=1,7 do for x=1,5 do
   if sub(g[y],x,x)=="1" then add(reverse_pixels,{(i-1)*6+x-1,y-1}) end
  end end
 end
end

function reverse_text(cx,cy,scale,angle,c,shout,industrial)
 local ca=cos(angle) local sa=sin(angle)
 for p in all(reverse_pixels) do
  local shear=industrial and (3-p[2])*0.65 or 0
  local dx=(p[1]-20+shear)*scale local dy=(p[2]-3)*scale
  local x=cx+dx*ca-dy*sa local y=cy+dx*sa+dy*ca
  local stroke=industrial and scale-0.3 or scale-1
  rectfill(x,y,x+max(0,stroke),y+max(0,scale-1),c)
 end
 if shout then
  local dx=23*scale
  for y=-3,3 do
   if y!=1 then
    local px=cx+dx*ca-y*scale*sa
    local py=cy+dx*sa+y*scale*ca
    rectfill(px,py,px+max(0,scale-1),py+max(0,scale-1),c)
   end
  end
 end
end

function dim_workshop()
 local f=fade
 if f<=0 then return end
 pal(5,f>=2 and 0 or 1)
 pal(13,f>=2 and 0 or 5) pal(6,f>=3 and 0 or 5)
 pal(1,0) pal(2,0) pal(4,f>=4 and 0 or 1)
 pal(3,0)
 pal(9,f>=4 and 0 or 4) pal(10,f>=5 and 0 or 9)
 pal(7,f>=5 and 0 or 6)
end

function accident_dialog()
 local t=accident_age
 if t<140 then
  local a,b
  if t<60 then a="God, there's a fucking" b="bomb here"
  elseif t<120 then a="Oh no!" b="the Gravity Lab!"
  else a="Reverse!" end
  local w=max(#a,b and #b+4 or 0)*4+8
  local x=mid(1,recycler.x+12-cam_x-w/2,126-w)
  local y=b and 44 or 50
  rectfill(x,y,x+w,63,0) rect(x,y,x+w,63,9)
  line(x+8,64,x+11,67,9)
  print(a,x+4,y+4,10)
  if b then
   print(b,x+4,y+11,10)
   if t<60 then
    -- Two long dashes, preserving the interrupted em-dash delivery.
    local ex=x+4+#b*4
    line(ex,y+13,ex+5,y+13,10) line(ex+7,y+13,ex+12,y+13,10)
   end
  end
 else
  reverse_text(64,reverse_y,1,0,10,true)
 end
end

function reverse_title(t)
 cls(0)
 local dt=max(0,t-235)
 local angle=min(1,dt/70)
 local scale=dt<45 and 1+dt*0.08 or max(2.7,4.6-(dt-45)*0.0475)
 local cy=24+min(1,dt/65)*38
 if dt<65 then
  -- No border or subtitle during the lone-word spin.
  reverse_text(64,cy,scale,angle,10,false)
 else
  -- Industrial italic yellow wordmark, violet glitch and gravity orbit.
  local y=cy-10
  -- A quiet lab silhouette anchors the title to the industrial setting.
  for x=4,120,28 do
   rectfill(x,90,x+9,106,1) line(x,90,x+9,90,5)
   rectfill(x+2,94,x+6,98,9)
  end
  line(0,107,127,107,5)
  for x=0,127,8 do line(x,108,x+3,108,9) end
  line(7,30,27,30,10) line(7,30,12,35,10)
  line(100,30,120,30,10) line(120,30,115,35,10)
  line(8,73,16,73,13) line(111,73,119,73,13)
  line(63,26,63,36,13) pset(63,25,10)
  local size=min(scale,2.45)
  reverse_text(64,y,size,angle,10,false,true)
  -- Small diagonal chips read as worn, cut steel at native resolution.
  line(25,48,28,47,0) line(88,54,91,53,0)
  -- Tilted white orbit crosses the V without replacing the wordmark.
  local ox,oy
  for i=0,40 do
   local a=i/40
   local ex=cos(a)*13 local ey=sin(a)*3
   local nx=61+ex*cos(0.07)-ey*sin(0.07)
   local ny=y+ex*sin(0.07)+ey*cos(0.07)
   if ox then line(ox,oy,nx,ny,7) end
   ox=nx oy=ny
  end
  if dt>=95 then
   print("g r a v i t y  l a b",26,77,7)
   pset(16,78,10) line(13,78,19,78,10) line(16,75,16,81,10)
   pset(113,78,13) line(110,78,116,78,13)
   print("x: continue",42,117,13)
  end
 end
end
