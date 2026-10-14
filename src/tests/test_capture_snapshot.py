"""Capture preserves the live scene, moves only when Eva is offscreen and stops music at blast."""
from verify_token_cart import run

run('capturesnapshot', """
keys={} local realstat=stat local audio_busy=false
stat=function(n,k) if n==49 then return audio_busy and 60 or -1 end if n==28 then return keys[k] or false end return realstat(n,k) end
local stops=0 local fades=0 music=function(n,ms) if n==-1 then stops+=1 elseif n==7 and ms==1500 then fades+=1 end end
function shot(name)
 draw_third()
 for y=0,127 do local row="" for x=0,127 do row..=sub("0123456789abcdef",pget(x,y)+1,pget(x,y)+1) end printh(row,name..".txt",y==0) end
end
function setup(ex)
 start_third() dialog=nil cam_x=128 cam_y=0 player.x=228 player.y=32
 eva={x=ex,y=52,w=10,h=6,dir=-1}
 bombs={{x=160,y=80,w=6,h=9,vx=2,vy=-3,life=100,age=9}}
 batteries={{x=170,y=70,w=6,h=9,vx=-1,vy=2,life=70,age=8,value=1}}
 flashes={{x=160,y=100,life=4}} sparks={{x=170,y=100,vx=1,vy=1,life=10}}
end
function _init()
 for ex in all({180,40}) do
  setup(ex) local clock=frame local px,py=player.x,player.y local m=movers[1].x
  draw_third() local before={} for y=0,71 do for x=0,127 do add(before,pget(x,y)) end end
  warehouse_capture() assert(cam_x==128 and cam_y==0 and dialog_line==10)
  draw_third() local n=1 for y=0,71 do for x=0,127 do assert(pget(x,y)==before[n],"Red must retain live scene pixels") n+=1 end end
  local oldstops=stops
  for i=1,30 do update_third() end
  assert(frame==clock and player.x==px and player.y==py and movers[1].x==m)
  assert(eva.x==ex and bombs[1].life==100 and bombs[1].x==160 and batteries[1].life==70 and sparks[1].life==10 and flashes[1].life==4)
  assert(stops==oldstops,"music continues throughout Red dialogue")
  keys[9]=true update_third() keys[9]=false
  local previous=cam_x local ticks=0
  repeat
   update_third() ticks+=1
   assert(player.x==px and player.y==py and frame==clock and movers[1].x==m)
   if eva then assert(stops==oldstops and cam_x<=previous and previous-cam_x<=4,"only camera moves before explosion") end
   previous=cam_x
   assert(ticks<40)
  until dialog
  assert(stops==oldstops and eva and dialog_line==7,"Eva speaks before explosion, music continues")
  if ex==180 then assert(cam_x==128 and ticks==1,"onscreen Eva explodes without reframing")
  else assert(cam_x==0 and ticks>1,"offscreen Eva requires camera pan") end
  for i=1,10 do update_third() assert(eva and dialog_line==7) end
  keys[9]=true update_third() keys[9]=false update_third()
  assert(not eva and stops==oldstops+1 and flashes[1].life==160 and flashes[1].x==ex+5 and flashes[1].y==55)
  local realblast=blast local radius=0 local bursts=0
  blast=function(x,y,r) radius=r bursts+=1 realblast(x,y,r) end
  draw_third() assert(radius==42 and bursts==5,"five overlapping original level-one explosions") blast=realblast
  local f=fades
  for i=1,99 do update_third() assert(state=="capture" and not dialog and flashes[1].life==160-i and fades==f) end
  assert(smoke[1].life==61 and #smoke>=6) shot("smokegray")
  audio_busy=true for i=1,20 do update_third() end
  assert(flashes[1].life==61 and smoke[1].life==61 and fades==f,"wait for explosion sound before blue smoke and music")
  audio_busy=false update_third()
  assert(flashes[1].life==60 and smoke[1].life==60 and fades==f+1,"music starts on gray-to-blue transition")
  local d=debris debris={} camera(cam_x,cam_y) cls(0) draw_explosion(flashes[1].y,100,8) camera() debris=d local gray,blue=0,0
  for y=0,127 do for x=0,127 do if pget(x,y)==5 then gray+=1 elseif pget(x,y)==1 then blue+=1 end end end
  assert(gray==0 and blue>0,"smoke actually turns deep blue") shot("smokeblue")
  for i=1,59 do update_third() assert(state=="capture" and #smoke>0) end
  update_third() assert(state=="choice" and fades==f+1 and flashes[1].scar and #smoke==0 and not choice,"black only after all smoke expires, no music restart")
  assert(player.x==px and player.y==py)
 end
 printh("PASS: live scene pause, conditional pan, Eva dialogue before full blast and gray/blue smoke, audio gate, music transition and black choice")
 extcmd("shutdown")
end
""", 'third')
