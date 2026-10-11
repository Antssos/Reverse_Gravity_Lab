pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function _init()
 cartdata("gamejam_ants_star90_v1")
 best={dget(0),dget(1),dget(2)}
 poke(0x5f2d,1)
 cleared_frames=0
 r_was_down=false
 start_round()
end

function start_round()
 x=60
 y=60
 color=8
 speed=2
 size=12
 vy=0
 gravity=0.2
 floor_y=100
 grounded=false
 jump_speed=-5
 maxfall=3
 down_speed=2
 round_seconds=60
 elapsed_frames=0
 state="play"
 end_reason=""
 result_valid=false
 exit={x=112,y=84,w=12,h=16}
 ground={{x=0,w=24},{x=44,w=36},{x=100,w=28}}
 cloud={x=18,y=62,w=36}
 on_cloud=false
 drop_frames=0

 score="0"
 stars={}
 star_size=6
 spawn_every=60
 spawn_timer=0
 spawn_index=1
 spawn_x={}
 for i=1,16 do
  add(spawn_x,flr(rnd(129-star_size)))
 end
end

function clear_best()
 best={0,0,0}
 for i=0,2 do dset(i,0) end
 cleared_frames=90
end

function ground_under(px,width)
 for piece in all(ground) do
  if px<piece.x+piece.w
   and px+width>piece.x then
   return true
  end
 end
 return false
end

function draw_ground()
 for piece in all(ground) do
  rectfill(piece.x,floor_y,
   piece.x+piece.w-1,127,3)
  line(piece.x,floor_y,
   piece.x+piece.w-1,floor_y,11)
 end
 -- cloud is a one-way platform with its top at cloud.y
 rectfill(cloud.x,cloud.y+4,
  cloud.x+cloud.w-1,cloud.y+8,7)
 circfill(cloud.x+5,cloud.y+4,4,7)
 circfill(cloud.x+14,cloud.y+6,6,7)
 circfill(cloud.x+24,cloud.y+6,6,7)
 circfill(cloud.x+31,cloud.y+4,4,7)
end

function finish_round(reason,valid)
 if state!="play" then return end
 state="result"
 end_reason=reason
 result_valid=valid
 if not result_valid then return end
 -- Only successful exits enter the leaderboard.
 local current=tonum(score)
 for i=1,3 do
  if current>=best[i] then
   for j=3,i+1,-1 do
    best[j]=best[j-1]
   end
   best[i]=current
   break
  end
 end
 for i=1,3 do dset(i-1,best[i]) end
end

-- decimal text keeps the score from wrapping
function add_score()
 local result=""
 local carry=1
 for i=#score,1,-1 do
  local digit=tonum(sub(score,i,i))+carry
  if digit>=10 then
   digit=0
   carry=1
  else
   carry=0
  end
  result=tostr(digit)..result
 end
 if carry==1 then result="1"..result end
 score=result
end

function spawn_star()
 add(stars,{
  x=spawn_x[spawn_index],
  y=-star_size,
  size=star_size,
  vy=0
 })
 spawn_index=spawn_index+1
 if spawn_index>#spawn_x then
  spawn_index=1
 end
end

function _update()
 -- R uses its physical key state, independent of text input.
 local r_down=stat(28,21)
 if state=="result" and r_down and not r_was_down then
  clear_best()
 end
 r_was_down=r_down
 if cleared_frames>0 then cleared_frames=cleared_frames-1 end
 if btnp(5) then
  start_round()
  return
 end
 if state!="play" then return end
 elapsed_frames=elapsed_frames+1
 -- x-axis: elapsed seconds; y-axis: spawn interval in frames
 spawn_every=60-0.75*min(elapsed_frames/30,60)
 if elapsed_frames>=round_seconds*30 then
  finish_round("time up",false)
  return
 end

 local previous_x=x
 if btn(0) then x=x-speed end
 if btn(1) then x=x+speed end
 if x<0 then x=0 end
 if x>128-size then x=128-size end
 -- prevent moving through a pit's solid side walls
 if y+size>floor_y and ground_under(x,size) then
  x=previous_x
 end
 if btnp(2) and grounded then
  vy=jump_speed
  grounded=false
 end
 if btnp(3) then
  vy=down_speed
  grounded=false
  if on_cloud then drop_frames=8 end
 end

 local previous_bottom=y+size
 vy=vy+gravity
 if vy>maxfall then vy=maxfall end
 y=y+vy
 grounded=false
 on_cloud=false
 if drop_frames>0 then drop_frames=drop_frames-1 end
 if vy>=0 then
  if drop_frames==0
   and x<cloud.x+cloud.w and x+size>cloud.x
   and previous_bottom<=cloud.y
   and y+size>=cloud.y then
   y=cloud.y-size
   vy=0
   grounded=true
   on_cloud=true
  elseif previous_bottom<=floor_y
   and y+size>=floor_y
   and ground_under(x,size) then
   y=floor_y-size
   vy=0
   grounded=true
  end
 end
 if y<0 then
  y=0
  if vy<0 then vy=0 end
 end
 if y>=128 then
  finish_round("fell in pit",false)
  return
 end

 spawn_timer=spawn_timer+1
 if spawn_timer>=spawn_every then
  spawn_timer=0
  spawn_star()
 end

 for star in all(stars) do
  star.vy=star.vy+gravity*0.1
  star.y=star.y+star.vy

  if star.y>=128
   or (star.y+star.size>=floor_y
    and ground_under(star.x,star.size)) then
   del(stars,star)
  elseif x<=star.x+star.size
   and x+size>=star.x
   and y<=star.y+star.size
   and y+size>=star.y then
   add_score()
   del(stars,star)
  end
 end

 if x<=exit.x+exit.w
  and x+size>=exit.x
  and y<=exit.y+exit.h
  and y+size>=exit.y then
  finish_round("exit reached",true)
 end
end

function _draw()
 cls(0)
 if state=="result" then
  rectfill(12,12,115,115,1)
  print("round finished",24,20,7)
  print(end_reason,24,30,6)
  if result_valid then
   print("this: "..score,24,40,10)
   print("valid score",24,48,11)
  else
   print("collected: "..score,24,40,6)
   print("score invalid",24,48,8)
  end
  print("best 3 runs",24,58,7)
  for i=1,3 do
   print(i..". "..best[i],24,66+(i-1)*8,10)
  end
  rect(26,98,101,109,7)
  print("x: restart",43,102,7)
  return
 end
 draw_ground()
 rectfill(exit.x,exit.y,
  exit.x+exit.w-1,exit.y+exit.h-1,11)
 print("exit",exit.x-2,exit.y-7,11)
 for star in all(stars) do
  rectfill(star.x,star.y,
   star.x+star.size-1,
   star.y+star.size-1,10)
 end
 rectfill(x,y,x+size-1,y+size-1,color)
 print("score: "..score,4,4,7)
 local left=max(0,round_seconds-flr(elapsed_frames/30))
 if elapsed_frames>=(round_seconds-10)*30 then
  local tint=8
  if flr(elapsed_frames/6)%2==1 then tint=2 end
  local label=left.."s"
  local bounce=sin(elapsed_frames/15)*4
  print("\^w\^t"..label,
   96-#label*4,24+bounce,tint)
  print("reach exit!",72,42,8)
 else
  print("time: "..left.."s",4,12,7)
 end
 for i=1,3 do
  print("best "..i..": "..best[i],4,20+(i-1)*8,6)
 end
 print("x: restart",72,4,6)
end
