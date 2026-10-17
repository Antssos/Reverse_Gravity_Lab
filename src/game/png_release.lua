-- Single-cartridge edition: five compact chapters and three endings.
-- World coordinates are pixels; collision uses full rectangles at 30 fps.
chapter_names=split("THE FACTORY,THE INVITATION,THE HUNTERS,THE RETURN,DR.RED")
targets={30,45,60,75}
gifts=split("ION BATTERY|ELASTIC CASING|DEPLOYMENT MECH|COLLECTOR DRONE","|",false)
introductions={
 "WALLE|Another shift in the factory.;EVE|Catch batteries. F at the recycler.\nLet's get out of here together.",
 "EVE|The accident opened a way out.\nTake the gravity device above.;EVE|W flips gravity once you have it.\nMeet me at the upper pod.",
 "Dr.Red|Hunters, deploy. Bring him down.;EVE|I'll send supplies. Keep moving.\nWatch the bombs and moving ledges.",
 "Dr.Red|Units, take the white drone.;EVE|Don't waste this chance on me.;WALLE|I said we'd leave together.",
 "Dr.Red|Back in my lab? You brought\na scrap heap to war.;WALLE|Her name is EVE.\nI'm here to get her out."
}
ending_words={
 {"LUNA","The gate opened beneath a silent sky.\nYou carried the truth into the night,\nwhile she kept dreaming of Luna.","Wish we could go to Luna together."},
 {"TERRA","When the blast tore down the lab,\nyou rose, unchained,\ninto the free Terra.","May you find your own Terra!"},
 {"SOL","Your Sol blast unmade all. EVE stood.\nThe gift you left kept her breathing,\nand promised her freedom.","Hope you'll be my Sol."}
}
keys={}
function pressed(k)
 return keys[k]
end
function box(x,y,w,h)
 return {x=x,y=y,w=w,h=h}
end
function touching(a,b)
 return a.x<b.x+b.w and a.x+a.w>b.x and a.y<b.y+b.h and a.y+a.h>b.y
end
function nearby(a,b,r)
 return abs(a.x+a.w/2-b.x-b.w/2)<r and abs(a.y+a.h/2-b.y-b.h/2)<r
end
function say(text,action)
 pages=split(text,";",false) page=1 after=action state="talk"
end
function campaign()
 picked={} capacity=25 device=false enter_chapter(1)
end
function _init()
 poke(0x5f2d,1) poke(0x5f30,1)
 held={} load_title() state="title" frame=0
end
function enter_chapter(n,retry)
 restore_base() pal() palt() camera()
 memcpy(0xa000,0,0x2000)
 reload(0x3100,0x3100,0x1200)
 if n==3 or n==4 then load_roof() end
 if n==4 then reload(0x3100,0x3100,0x1200) end
 stage=n state="play" frame=0 charge=0 deposited=0 gravity=1
 cooldown=0 immune=0 facing=false deployed=false shot_clock=0 laser_age=nil
 cells={} bombs={} shots={} particles={} lifts={} hazards={}
 width=n==3 and 256 or n==4 and 320 or 192
 height=n==1 and 128 or n==3 and 192 or n==4 and 160 or 240
 solids={box(0,12,width,8),box(0,height-12,width,12),box(0,12,8,height),box(width-8,12,8,height)}
 player=box(n==1 and 80 or 18,height-28,16,16)
 player.vx=0 player.vy=0 player.grounded=true
 pod=box(width-38,n==1 and height-40 or 24,24,28)
 if n==1 then
  pod.x=84
  add(hazards,box(40,height-12,20,8)) add(hazards,box(132,height-12,20,8))
 elseif n==2 or n==5 then
  for i=1,6 do add(solids,box(i%2==0 and 100 or 22,height-12-i*28,56,4)) end
  add(lifts,{x=76,y=height-68,w=32,h=4,axis="y",lo=48,hi=height-68})
  pod.x=12
 elseif n==3 then
  for i=1,4 do add(solids,box(i%2==0 and 184 or 28,height-12-i*32,48,4)) end
  add(lifts,{x=88,y=116,w=40,h=4,axis="x",lo=80,hi=160})
  add(lifts,{x=104,y=52,w=40,h=4,axis="x",lo=80,hi=160})
  add(hazards,box(96,height-12,40,8))
 else
  pod.y=height-40
  for i=1,5 do add(solids,box(35+i*44,height-40-(i%2)*24,32,4)) end
  for i=1,3 do add(hazards,box(65+i*56,height-12,16,8)) end
 end
 for b in all(lifts) do add(solids,b) end
 if n==5 then
  pod.x=12 pod.y=24
  boss={x=86,y=46,w=28,h=24,hp=60,phase=1,flash=0}
  turret=box(146,23,24,16) turret.energy=0
  charge=capacity
 end
 device=device or n>=3
 camx=0 camy=height-128
 music((n==1 or n==3) and 0 or 7,350,7)
 if not retry then say(introductions[n],"play") end
end
function hurt()
 if immune>0 then return end
 charge-=8 immune=45 burst(player.x+8,player.y+8,8,10) sfx(21,3)
 if charge<0 then charge=0 state="dead" deployed=false end
end
function burst(x,y,c,n)
 for i=1,n do
  add(particles,{x=x,y=y,vx=rnd(4)-2,vy=rnd(4)-2,life=15+rnd(15),c=c})
 end
end
function physics()
 local p=player
 local direction=(stat(28,7) and 1 or 0)-(stat(28,4) and 1 or 0)
 if direction!=0 then facing=direction<0 end
 p.vx=mid(-2.6,p.vx+direction*.65,2.6)
 if direction==0 then p.vx*=.65 end
 if deployed then p.vx=0 end
 if pressed(44) and p.grounded and not deployed then
  p.vy=-5.2*gravity p.grounded=false sfx(17,3)
 end
 if pressed(26) and device and cooldown==0 and not deployed then
  gravity=-gravity p.grounded=false cooldown=24 sfx(18,3)
  if stage==5 then for b in all(bombs) do b.counter=true end end
  burst(p.x+8,p.y+8,12,12)
 end
 if pressed(22) and picked[3] and (deployed or p.grounded) then deployed=not deployed sfx(18,3) end
 for m in all(lifts) do
  local old=m[m.axis]
  m[m.axis]=m.lo+(m.hi-m.lo)*(1+sin(frame/240))/2
  if p.grounded and p.x+p.w>m.x-3 and p.x<m.x+m.w+3 and
   (gravity==1 and abs(p.y+p.h-m.y)<3 or gravity==-1 and abs(p.y-m.y-m.h)<3) then
   p[m.axis]+=m[m.axis]-old
  end
 end
 p.grounded=false
 for step=1,4 do
  local ox=p.x local oy=p.y
  p.x+=p.vx/4
  for b in all(solids) do
   if touching(p,b) then
    if ox+p.w<=b.x+.1 then p.x=b.x-p.w elseif ox>=b.x+b.w-.1 then p.x=b.x+b.w end
   end
  end
  p.vy=mid(-6,p.vy+.36*gravity/4,6) p.y+=p.vy/4
  for b in all(solids) do
   if touching(p,b) then
    if p.vy>=0 and oy+p.h<=b.y+.1 then
     p.y=b.y-p.h p.vy=0 if gravity==1 then p.grounded=true end
    elseif p.vy<=0 and oy>=b.y+b.h-.1 then
     p.y=b.y+b.h p.vy=0 if gravity==-1 then p.grounded=true end
    end
   end
  end
 end
 p.x=mid(8,p.x,width-24) p.y=mid(20,p.y,height-28)
 for b in all(hazards) do if touching(p,box(b.x,b.y-2,b.w,b.h+2)) then hurt() p.vy=-4*gravity end end
end
function spawn_cell(x,y,vx,vy)
 local kind=flr(rnd(3))+1
 local b=box(x,y,6,9) b.vx=vx b.vy=vy b.kind=kind b.life=480
 add(cells,b)
end
function items_step()
 if frame%24==0 and #cells<24 then
  local left=frame%48==0
  local x=left and 16 or width-22
  local y=stage==1 and 30 or mid(32,player.y-35,height-55)
  spawn_cell(x,y,left and 1.5 or -1.5,0)
 end
 for b in all(cells) do
  b.life-=1 b.vy+=.08*gravity b.x+=b.vx b.y+=b.vy
  if b.x<9 or b.x>width-15 then b.vx=-b.vx b.x=mid(9,b.x,width-15) end
  for s in all(solids) do
   if touching(b,s) and abs(b.vy)>.1 then
    b.y=b.vy>0 and s.y-b.h or s.y+s.h b.vy=-b.vy*(picked[2] and .98 or .75)
   end
  end
  local catch=touching(player,b) or picked[4] and nearby(player,b,30)
  if catch and charge<capacity then
   charge=min(capacity,charge+b.kind*2) sfx(16,3) burst(b.x,b.y,10,4) del(cells,b)
  elseif b.life<=0 then del(cells,b) end
 end
 if stage>=3 and frame%(stage==5 and 60 or 90)==0 and #bombs<10 and (stage!=5 or boss.phase<3) then
  local b=box(mid(12,player.x+player.vx*14,width-20),camy+16,8,8)
  b.vy=.5 b.vx=0 add(bombs,b)
 end
 for b in all(bombs) do
  b.vy+=.07*(b.counter and gravity or 1) b.y+=b.vy b.x+=b.vx
  if stage==5 and b.counter and touching(b,boss) and boss.phase<3 then
   boss.hp=max(1,boss.hp-6) burst(b.x,b.y,10,10) del(bombs,b)
  elseif touching(player,b) then hurt() burst(b.x,b.y,8,12) del(bombs,b)
  elseif b.y>height-20 or b.y<18 then burst(b.x,b.y,9,8) del(bombs,b) end
 end
end
function finish_chapter()
 if stage==1 then
  burst(player.x,player.y,9,30)
  say("WALLE|Something is wrong...;EVE|The reactor! WALLE, hold on!", "accident")
 elseif stage==2 then
  say("EVE|Will you come with me?\nWe could go to Luna together.;WALLE|Together. I promise.","gift")
 elseif stage==3 then
  say("Dr.Red|You found the exit.\nUnits, take the white drone.;EVE|WALLE, go! Take the device!;WALLE|I said we'd leave together.","invite")
 else
  say("EVE|You came back...\nI thought this might be my way out.;WALLE|I'm not leaving you here.","gift")
 end
end
function gift_begin()
 selection=1 state="gift"
end
function gift_take()
 picked[stage]=selection==1
 if picked[1] then capacity=50 end
 if stage==3 and not picked[3] then
  say("EVE|WALLE... I'm hurt.\nYou need that mech to reach me.\nPlease. Take it. Now.","retry_gift")
 else enter_chapter(stage+1) end
end
function do_after()
 state="play"
 if after=="gift" or after=="retry_gift" then gift_begin()
 elseif after=="accident" then state="accident" ending_age=0 music(-1,500)
 elseif after=="invite" then selection=1 state="invite"
 elseif after=="ending" then
  local n=2 for i=1,4 do if not picked[i] then n=3 end end
  ending=n ending_age=0 state="finale" deployed=false music(-1,500)
 end
end
function boss_step()
 local b=boss
 if b.phase<3 then
  b.x=82+sin(frame/180)*40 b.y=48+cos(frame/180)*18
  b.flash=max(0,b.flash-1)
  if deployed and stat(28,44) and shot_clock==0 and charge>0 then
   charge-=1 shot_clock=9
   local dx=b.x+14-player.x-8 local dy=b.y+12-player.y-8
   local d=max(1,sqrt(dx*dx+dy*dy))
   add(shots,{x=player.x+8,y=player.y+8,vx=dx/d*5,vy=dy/d*5,life=90,damage=b.phase==1 and 3 or 1}) sfx(19,3)
  end
  if b.phase==2 then
   if pressed(9) and gravity<0 and nearby(player,turret,32) then
    local amount=min(charge,50-turret.energy)
    turret.energy+=amount charge-=amount sfx(20,3)
   end
   if turret.energy>=5 and frame%30==0 then
    turret.energy-=5
    local dx=b.x+14-turret.x-12 local dy=b.y+12-turret.y-8
    local d=max(1,sqrt(dx*dx+dy*dy))
    add(shots,{x=turret.x+12,y=turret.y+8,vx=dx/d*5,vy=dy/d*5,life=90,damage=6}) sfx(19,3)
   end
  end
  if b.phase==2 and frame%150==0 then laser_x=player.x+8 laser_age=0 end
  if laser_age then
   laser_age+=1
   if laser_age>=40 and laser_age<=52 and abs(player.x+8-laser_x)<12 then hurt() end
   if laser_age>65 then laser_age=nil end
  end
  for s in all(shots) do
   s.x+=s.vx s.y+=s.vy s.life-=1
   if s.x>b.x and s.x<b.x+b.w and s.y>b.y and s.y<b.y+b.h then
    b.hp-=s.damage b.flash=4 burst(s.x,s.y,10,5) del(shots,s)
    if b.hp<=0 then
     b.phase+=1 b.hp=60 charge=capacity laser_age=nil bombs={} shots={}
     burst(b.x+14,b.y+12,8,32)
     if b.phase==2 then say("Dr.Red|You won't take her from me!\nTry dodging this.;EVE|His armor blocks the mech.\nW to the ceiling. F feeds\nthe upper-right turret!", "play")
     else say("EVE|The shield is down!\nCome to the upper pod, WALLE.","play") end
    end
   elseif s.life<=0 then del(shots,s) end
  end
 elseif nearby(player,pod,28) and pressed(9) then
  say("WALLE|EVE. Let's go.;EVE|You gave up everything for me.\nNow let me choose my own sky.","ending")
 end
end
function begin_ending(n)
 ending=n state="ending" ending_age=0 letter=false
 camera() pal() ending_image_load() reload(0x3100,0x3100,0x1200) music(19,500,7)
end
function _update()
 poke(0x5f30,1)
 for k in all({4,7,9,22,26,21,44}) do
  local down=stat(28,k) keys[k]=down and not held[k] held[k]=down
 end
 -- Consume buffered F taps without losing a quick press between updates.
 while stat(30) do
   local ch=stat(31) if (ch=="f" or ch=="F") and not held[9] then keys[9]=true end
 end
 if state=="title" then
  frame=(frame+1)%30000
  if pressed(9) or btnp(4) then campaign() end
  return
 end
 if pressed(21) and state!="ending" and state!="finale" then enter_chapter(stage,true) return end
 if state=="talk" then
  if pressed(9) or btnp(4) then page+=1 if page>#pages then do_after() end end
  return
 elseif state=="gift" or state=="invite" then
  if pressed(4) or btnp(0) then selection=1 end
  if pressed(7) or btnp(1) then selection=2 end
  if pressed(9) or btnp(4) then
   if state=="gift" then gift_take()
   elseif selection==2 then begin_ending(1) else gift_begin() end
  end
  return
 elseif state=="dead" then
  if pressed(9) or btnp(4) then enter_chapter(stage,true) end
  return
 elseif state=="ending" then
  ending_age=min(30000,ending_age+1)
  if pressed(9) or btnp(4) then
   if ending_age<150 then ending_age=150 elseif not letter then letter=true else campaign() end
  end
  return
 elseif state=="finale" then
  ending_age+=1
  if ending_age>150 or pressed(9) then begin_ending(ending) end
  return
 elseif state=="accident" then
  ending_age+=1
  if ending_age>120 or pressed(9) then gift_begin() end
  return
 end
 frame=(frame+1)%30000 cooldown=max(0,cooldown-1) immune=max(0,immune-1) shot_clock=max(0,shot_clock-1)
 physics()
 if state!="play" then return end
 items_step()
 if stage==2 and not device and nearby(player,box(108,94,8,10),22) then
  device=true burst(112,98,12,20) say("EVE|That's it! W reverses gravity.\nTry walking on the ceiling.","play")
 end
 if stage==5 then boss_step()
 elseif pressed(9) and nearby(player,pod,30) then
  if charge>0 then
   deposited+=charge burst(pod.x+12,pod.y+8,11,16) charge=0 sfx(20,3)
  end
  if deposited>=targets[stage] then finish_chapter() end
 end
 camx=flr(mid(0,player.x-56,width-128)) camy=flr(mid(0,player.y-64,height-128))
 for p in all(particles) do
  p.x+=p.vx p.y+=p.vy p.vy+=.08 p.life-=1
  if p.life<=0 then del(particles,p) end
 end
end
function label(text,x,y,c)
 print(text,x,y+1,0) print(text,x,y,c or 7)
end
function centered(text,y,c)
 label(text,64-#text*2,y,c)
end
function wrapped(text,y,c,width,center)
 width=width or 27 center=center or 64
 for paragraph in all(split(text,"\n",false)) do
  local row=""
  for word in all(split(paragraph," ",false)) do
   if #row+#word+1>width then label(row,center-#row*2,y,c) y+=8 row="" end
   row..=(#row>0 and " " or "")..word
  end
  label(row,center-#row*2,y,c) y+=8
 end
 return y
end
function panel(y,h)
 rectfill(3,y,124,y+h,1) rect(3,y,124,y+h,12)
 line(7,y+3,25,y+3,7) line(102,y+h-3,120,y+h-3,12)
end
function robot_draw()
 local p=player local id=0
 if not p.grounded then id=gravity*p.vy<0 and 12 or 14
 elseif abs(p.vx)>.3 then id=2+(flr(frame/4)%3)*2 end
 palt(0,false) palt(15,true)
 if immune%6<3 then spr(id,p.x,p.y,2,2,facing,gravity<0) end
 palt()
 if deployed then
  rect(p.x-3,p.y-3,p.x+18,p.y+17,12)
  line(p.x-5,p.y+18,p.x+20,p.y+18,10)
 end
 if picked[4] then
  local x=p.x+(facing and 24 or -12) local y=p.y-10+sin(frame/60)*3
  circfill(x,y,3,7) rectfill(x-2,y-1,x+2,y,12)
 end
end
function swarm_draw()
 local b=boss
 for i=1,28 do
  local a=i*.618 local r=sqrt(i/28)*24
  local x=b.x+14+cos(a)*r local y=b.y+12+sin(a)*r
  local wing=sin(frame/8+i)*3
  line(x-3,y-1,x-7,y+wing,6) line(x+3,y-1,x+7,y+wing,6)
  circfill(x,y,3,b.flash>0 and 10 or 2) circfill(x,y-1,2,8)
  rectfill(x-1,y-1,x+1,y,0) pset(x,y-1,7)
 end
end
function background()
 cls(stage>=3 and 1 or 0)
 camera(camx,camy)
 if stage==1 then map(0,0,0,-16,24,16)
 elseif stage==2 or stage==5 then map(24,0,0,height-256,24,32)
 else
  pal(2,133,1) pal(3,134,1)
  palt(0,false) map(0,0,0,0,32,24) palt()
  if width>256 then palt(0,false) map(0,0,256,0,8,24) palt() end
 end
 for b in all(solids) do
  if b.y>20 or b.h>12 then
   rectfill(b.x,b.y,b.x+b.w-1,b.y+b.h-1,5)
   line(b.x,b.y,b.x+b.w-1,b.y,stage>=3 and 10 or 12)
   for x=b.x+2,b.x+b.w-4,8 do pset(x,b.y+2,6) end
  end
 end
 for h in all(hazards) do
  rectfill(h.x,h.y,h.x+h.w-1,h.y+7,0)
  for x=h.x,h.x+h.w-4,4 do
   local y=h.y-2+sin(frame/12+x)*2 line(x,y,x+2,y+4,8) line(x+2,y+4,x+4,y,6)
  end
 end
end
function draw_game()
 background()
 palt(0,false) palt(15,true)
 if stage<5 then
  if stage==1 then sspr(0,96,24,28,pod.x,pod.y)
  else spr(deposited>=targets[stage] and 146 or 144,pod.x,pod.y,2,3) end
  label(deposited.."/"..targets[stage],pod.x-2,pod.y-9,11)
  if nearby(player,pod,30) then label("F",pod.x+9,pod.y-18,10) end
 else
  local b=boss
  if b.phase<3 then
   swarm_draw()
   rectfill(b.x,b.y-5,b.x+27,b.y-3,1) rectfill(b.x,b.y-5,b.x+b.hp*27/60,b.y-3,8)
  end
  spr(146,pod.x,pod.y,2,3)
  if b.phase==2 then
   rectfill(turret.x,turret.y,turret.x+23,turret.y+15,5)
   rect(turret.x,turret.y,turret.x+23,turret.y+15,12)
   line(turret.x+12,turret.y+8,b.x+14,b.y+12,1)
   label(turret.energy.."/50",turret.x-3,turret.y+18,10)
   if nearby(player,turret,32) then label("F FEED",turret.x-1,turret.y+27,12) end
  end
  if b.phase==3 then label("EVE / F",pod.x,pod.y-8,12) end
  for s in all(shots) do circfill(s.x,s.y,2,10) end
  if laser_age then
   if laser_age<40 then line(laser_x,20,laser_x,height-12,8)
   elseif laser_age<=52 then rectfill(laser_x-5,20,laser_x+5,height-12,7) line(laser_x,20,laser_x,height-12,8) end
  end
 end
 if stage==2 and not device then spr(116,108,94) label("W",108,84,12) end
 for b in all(cells) do spr(111+b.kind,b.x,b.y,1,2) end
 for b in all(bombs) do circfill(b.x+4,b.y+4,4,0) circ(b.x+4,b.y+4,4,8) pset(b.x+4,b.y+3,10) end
 if stage>=3 and stage<5 then
  local x=(frame*.8)%width
  palt(0,false) palt(15,true)
  sspr(64,frame%4<2 and 96 or 112,18,12,x-9,camy+18)
  palt()
 end
 if stage==3 then
  palt(0,false) palt(15,true)
  sspr(96,96,24,16,mid(10,player.x+30,width-34),player.y-24+sin(frame/90)*4)
  palt()
 end
 robot_draw()
 for p in all(particles) do pset(p.x,p.y,p.c) end
 if stage==4 then
  fillp(0xa5a5) rectfill(camx,camy+105+sin(frame/150)*6,camx+127,camy+127,13) fillp()
 end
 camera()
 rectfill(0,0,127,13,0) label(stage.." "..chapter_names[stage],3,2,12)
 rectfill(2,9,53,12,5) rectfill(3,10,3+charge*49/capacity,11,10)
 label(charge.."/"..capacity,58,7,10)
 if device then label(gravity==1 and "G v" or "G ^",106,7,12) end
 if stage==5 and boss.phase<3 then
  rectfill(1,15,126,24,0)
  label("RED "..boss.phase,3,17,8) rectfill(33,17,123,21,5)
  rectfill(34,18,34+boss.hp*88/60,20,boss.phase==1 and 11 or 8)
 end
 rectfill(0,119,127,127,0)
 local hint="A D  SPACE  F SEND"
 if stage>1 then hint=device and "W FLIP  F SEND  R RETRY" or "F SEND  FIND DEVICE" end
 if stage==5 then
  hint=boss.phase==1 and "S MECH  SPACE FIRE  W FLIP" or boss.phase==2 and "W TO CEILING / F FEED TURRET" or "REACH EVE / F"
 end
 label(hint,2,121,6)
end
function _draw()
 if state=="title" then
  camera() pal() memcpy(0x6000,0x8000,0x2000)
  rectfill(0,99,127,127,0)
  centered("SINGLE CARTRIDGE EDITION",102,12)
  if frame%60<45 then centered("F  BEGIN",113,7) end
  return
 end
 if state=="ending" then
  camera() cls(0)
  for i=1,16 do pal(i-1,ending_palette[i],1) end
  memcpy(0x6000,0x8000,0x2000)
  local e=ending_words[ending]
  rectfill(0,3,127,16,0) centered(e[1],6,12)
  panel(83,42)
  if letter then wrapped(e[3],91,12) centered("F  RESTART",116,7)
  else
   wrapped(e[2],88,12)
   if ending_age>=150 then centered("F  EVE'S LETTER",116,7) end
   local credits=split("BY ANTS|THANKS TO OUR TESTERS|A Program Duck|Rhynic Studio|1ul1aby|Sagittarius. X|kimiraikkeon|Maggie|yyf","|",false)
   rectfill(0,71,127,80,0) centered(credits[flr(ending_age/90)%#credits+1],73,12)
  end
  pal(0) return
 end
 pal() draw_game()
 if state=="accident" then
  local t=ending_age
  for i=1,8 do circ(64,64,t+i*7,i%2==0 and 9 or 10) end
  local a=t/120 local ca,sa=cos(a),sin(a)
  for y=-11,11 do for x=-11,11 do
   local sx=flr(x*ca+y*sa+8) local sy=flr(-x*sa+y*ca+8)
   if sx>=0 and sx<16 and sy>=0 and sy<16 then
    local c=sget(sx,sy) if c!=15 then pset(64+x,60+y,c) end
   end
  end end
  centered("R E V E R S E",88,12)
 elseif state=="finale" then
  local t=ending_age
  for i=1,8 do
   circfill(64+sin(i*.17+t/100)*40,64+cos(i*.21+t/100)*36,t/5+i,ending==2 and 12 or 9)
  end
  panel(80,37)
  wrapped(ending==2 and "EVE: You came back for me.\nNow it's my turn." or "WALLE: EVE. Keep going.\nEVE: WALLE...?",86,7)
 elseif state=="talk" then
  local p=split(pages[page],"|",false)
  panel(43,73) label(p[1],9,48,p[1]=="Dr.Red" and 8 or 12)
  memcpy(0xc000,0,0x2000) memcpy(0,0xa000,0x2000)
  local x=p[1]=="Dr.Red" and 96 or p[1]=="EVE" and 64 or 0
  local size=x==0 and 16 or 32
  palt(0,false) palt(15,true)
  sspr(x,x==0 and 0 or 96,size,size,7,68,24,24) palt()
  memcpy(0,0xc000,0x2000)
  wrapped(p[2],63,7,21,78) label("F  "..page.."/"..#pages,86,111,10)
 elseif state=="gift" or state=="invite" then
  panel(37,76)
  centered(state=="gift" and "A GIFT FROM EVE" or "THE LAST CROSSROADS",44,12)
  wrapped(state=="gift" and gifts[stage] or "Return for EVE, or escape alone?",59,7)
  centered(state=="gift" and "She needs it too. Your choice." or "She dreams of Luna.",82,6)
  rectfill(selection==1 and 9 or 68,94,selection==1 and 60 or 119,105,12)
  label(state=="gift" and "ACCEPT" or "RETURN",13,97,selection==1 and 1 or 7)
  label(state=="gift" and "REJECT" or "LEAVE",73,97,selection==2 and 1 or 7)
  centered("A D SELECT / F CONFIRM",117,10)
 elseif state=="dead" then
  panel(42,50) centered("WALLE WAS DESTROYED",51,8)
  centered("F  RETRY THIS CHAPTER",70,7)
 end
end
