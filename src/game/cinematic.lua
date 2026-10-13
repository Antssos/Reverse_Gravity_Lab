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

function reverse_angle(t)
 local u=max(0,t-270)
 if u<60 then return 0.5*(u/60) end
 if u<120 then return 0.5 end
 return 0.5+0.5*min(1,(u-120)/60)
end

function accident_dialog()
 local t=accident_age
 if t<270 then
  local a,b
  if t<90 then a="god, there's a fucking" b="bomb here"
  elseif t<180 then a="oh no!" b="the gravity lab!"
  else a="reverse!" end
  if t<90 then b=b.."--" end
  if t>=180 then
   local x,y=speaker_box(a,b,true)
   reverse_text(x+20,y+11,0.7,0,8,true)
  else speaker_box(a,b) end
 else
  local u=t-270 local blend=min(1,u/30)
  local wx=(reverse_origin_x or player.x+8)*(1-blend)+(player.x+8)*blend
  local wy=(reverse_origin_y or player.y-25)*(1-blend)+(player.y-25)*blend
  local c=u<10 and 8 or (u<20 and 9 or 10)
  reverse_text(wx-cam_x,wy-cam_y,0.7+0.3*blend,reverse_angle(t),c,true)
 end
end

-- Native scanline polygons give the wordmark real diagonal cuts.
function title_poly(points,ox,oy,c)
 if not points.spans then
  points.spans={}
  for y=0,22 do
   local hits={}
   for i=1,#points do
    local a=points[i] local b=points[i%#points+1]
    if (a[2]<=y and b[2]>y) or (b[2]<=y and a[2]>y) then
     add(hits,a[1]+(y-a[2])*(b[1]-a[1])/(b[2]-a[2]))
    end
   end
   for i=1,#hits do for j=i+1,#hits do
    if hits[j]<hits[i] then hits[i],hits[j]=hits[j],hits[i] end
   end end
   for i=1,#hits-1,2 do add(points.spans,{hits[i],y,hits[i+1]}) end
  end
 end
 for span in all(points.spans) do line(ox+span[1],oy+span[2],ox+span[3],oy+span[2],c) end
end

function industrial_wordmark()
 if not title_shapes then title_shapes={
 r={{3,0},{14,0},{16,4},{13,11},{9,13},{14,22},{8,22},{4,15},{1,22},{-3,22}},
 e={{3,0},{16,0},{14,5},{6,5},{5,8},{13,8},{11,13},{3,13},{2,17},{12,17},{10,22},{-3,22}},
 v={{1,0},{6,0},{5,15},{14,0},{20,0},{5,22},{0,22}},
 s={{4,0},{16,0},{14,5},{6,5},{5,8},{12,8},{14,12},{10,22},{-3,22},{-1,17},{7,17},{8,14},{1,14},{-1,10}}}
 title_hole={{7,5},{11,5},{10,8},{6,8}}
 end
 local shapes=title_shapes
 for i=1,7 do
  local x=8+(i-1)*16
  local ch=sub("reverse",i,i)
  title_poly(shapes[ch],x+1,16,13)
  title_poly(shapes[ch],x,14,10)
  if ch=="r" then
   title_poly(title_hole,x,14,0)
  end
  -- Worn diagonal breaks, kept small enough for readable lettering.
  line(x+1,33,x+4,31,0)
  pset(x+10,16,9)
 end
end

function title_lab()
 -- Wall bays and luminous laboratory windows, behind all machinery.
 rectfill(0,55,127,110,2)
 for x=2,122,24 do
  rectfill(x,58,x+20,100,1)
  rectfill(x+2,61,x+18,97,9)
  rectfill(x+5,63,x+16,94,10)
  line(x+7,63,x+7,94,7)
  rectfill(x,58,x+20,60,0)
  line(x,99,x+20,99,5)
 end
 -- The observation bay has its own violet skyline and glass reflections.
 rectfill(101,59,125,99,13)
 rectfill(103,61,123,97,1)
 for x=104,120,5 do
  local h=7+(x%3)*4
  rectfill(x,96-h,x+3,97,2)
  line(x+1,95-h,x+1,97,5)
  pset(x+1,94-h,13)
 end
 line(105,62,109,66,6) line(105,66,108,69,5)
 print("02",108,72,6)
 -- Overhead girder, bolted columns and conduits.
 rectfill(0,53,127,57,0) line(0,54,127,54,5)
 for x=0,127,8 do line(x,56,x+3,56,9) end
 for x in all({0,20,43,83,98,125}) do
  rectfill(x,58,x+2,101,0) line(x+1,58,x+1,101,5)
  for y=61,97,12 do rectfill(x-1,y,x+3,y+2,9) pset(x,y+1,10) end
 end
 line(6,59,6,81,5) line(6,81,16,81,5)
 line(87,59,87,75,5) line(87,75,96,75,5)
 rectfill(85,66,89,69,0) line(85,67,89,67,9)
 -- Suspended magnetic ring, cables and the central gravity core.
 for x in all({48,56,72,80}) do line(x,57,x,64,0) end
 ovalfill(44,62,84,70,0) oval(44,62,84,70,9)
 oval(47,64,81,68,10) line(51,68,77,68,7)
 rectfill(61,67,66,72,0)
 circfill(64,82,12,0) circ(64,82,12,5) circ(64,82,10,9)
 circfill(64,82,8,2) circ(64,82,8,5)
 line(64,70,64,93,10) line(53,82,75,82,9)
 rectfill(62,80,66,84,0) pset(64,82,7)
 for a=0,0.99,0.125 do
  local x=64+cos(a)*11 local y=82+sin(a)*11
  rectfill(x-1,y-1,x+1,y+1,6)
 end
 rectfill(59,94,69,98,0) line(60,94,68,94,10)
 rectfill(54,98,74,101,0) line(56,98,72,98,9)
 -- Left staircase and the familiar tracked robot, facing the gravity core.
 for i=0,10 do
  rectfill(7+i*3,76+i*2,12+i*3,80+i*2,0)
  line(8+i*3,76+i*2,11+i*3,76+i*2,5)
 end
 line(5,69,39,92,0) line(5,68,39,91,5)
 for i=0,5 do line(6+i*6,70+i*4,6+i*6,77+i*4,0) end
 -- WALL-E arrives at the left staircase, facing the gravity core.
 palt(0,false) palt(15,true) spr(0,16,66,2,2) palt()
 rectfill(30,88,40,94,0) rectfill(31,89,38,92,13)
 line(32,90,36,90,7) line(35,94,35,100,0)
 -- Right manipulator arm and storage crates.
 rectfill(91,80,96,99,0) circfill(94,80,3,5)
 line(94,79,88,75,0) line(94,80,88,76,0)
 line(88,75,81,76,0) rectfill(78,75,82,80,0)
 for x in all({84,91,111,118}) do
  rectfill(x,94,x+6,100,0) rect(x+1,95,x+5,99,5)
  line(x+1,95,x+5,99,9) line(x+5,95,x+1,99,5)
 end
 -- Foreground catwalk: continuous handrails, posts and hazard edge.
 line(0,96,127,96,0) line(0,97,127,97,5)
 line(0,100,127,100,0)
 for x=1,127,7 do line(x,96,x,104,0) end
 rectfill(0,103,127,107,0)
 for x=0,127,6 do line(x,104,x+3,104,10) line(x-1,105,x+2,105,9) end
 -- Lower structural bays continue beneath the walkway, not a blank band.
 rectfill(0,108,127,127,2)
 for x=1,127,22 do
  rectfill(x,110,x+18,124,0) rect(x+1,111,x+17,124,5)
  line(x+2,123,x+16,112,1)
  rectfill(x+5,114,x+13,117,9) line(x+6,114,x+12,114,10)
  line(x+19,108,x+19,127,5)
 end
 rectfill(39,117,91,126,0) rect(39,117,91,126,13)
 print("x: continue",44,120,7)
end

function cache_titles()
 title_building=true
 reverse_title(515) memcpy(0x8000,0x6000,0x2000)
 reverse_title(545) memcpy(0xa000,0x6000,0x2000)
 title_building=false
end

function title_robot_position(t)
 local dt=max(0,t-450)
 -- Settle at stair height first, then glide left after the turn is complete.
 local settle=min(1,dt/20)
 local left=min(1,max(0,(dt-20)/45))
 local sx=robot_entry_x or 56
 local sy=robot_entry_y or 70
 return sx+(16-sx)*left,sy+(66-sy)*settle,left
end

function reverse_title(t)
 if t>=515 and not title_building then
  memcpy(0x6000,t>=545 and 0xa000 or 0x8000,0x2000)
  return
 end
 cls(0)
 local dt=max(0,t-450)
 local angle=1+min(1,dt/65)
 local scale=1+min(1,dt/65)*1.65
 local blend=min(1,dt/65)
 local cy=(title_entry_y or 45)*(1-blend)+26*blend
 local cx=(title_entry_x or 64)*(1-blend)+64*blend
 if dt<65 then
  reverse_text(cx,cy,scale,angle,10,false)
  -- The moving robot settles precisely onto its counterpart in the title.
  local rx,ry=title_robot_position(t)
  palt(0,false) palt(15,true) spr(0,rx,ry,2,2) palt()
 else
  title_lab()
  -- The upper logo lives in its own dark machinery header.
  rectfill(0,0,127,52,0)
  line(3,11,25,11,9) line(3,11,9,17,10)
  line(102,11,124,11,9) line(124,11,118,17,10)
  industrial_wordmark()
  -- Tilted orbit crosses the central V, purple axis supplies the cyber accent.
  line(63,3,63,42,13) pset(63,8,10) pset(63,39,10)
  local ox,oy
  for i=0,40 do
   local a=i/40 local ex=cos(a)*14 local ey=sin(a)*3
   local nx=64+ex*cos(0.07)-ey*sin(0.07)
   local ny=26+ex*sin(0.07)+ey*cos(0.07)
   if ox then line(ox,oy,nx,ny,7) end
   ox=nx oy=ny
  end
  line(5,41,13,34,10) line(115,34,123,41,13)
  if dt>=95 then
   print("g r a v i t y  l a b",26,45,7)
   line(4,47,21,47,5) line(106,47,123,47,5)
   line(13,44,13,49,10) line(114,44,114,49,13)
  end
 end
end
