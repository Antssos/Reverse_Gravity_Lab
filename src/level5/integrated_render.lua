fifth_poses={idle=0,land=8,launch=10,rise=12,fall=14,apex=32}
function fifth_swarm_unit(x,y)
 local a=frame/100+(x+y)/90
 x=boss.x+14+x+sin(a)*0.5 y=boss.y+12+y+cos(a)*0.5
 if x-cam_x<-10 or x-cam_x>138 or y-cam_y<-6 or y-cam_y>134 then return end
 drone={x=x,y=y} draw_drone()
end
function fifth_cache_gun()
 local x,y=turret.x,turret.y
 rectfill(x+2,y+11,x+23,y+15,5) line(x+2,y+11,x+23,y+11,6)
 rectfill(x+5,y+2,x+21,y+11,5) rect(x+5,y+2,x+21,y+11,6)
 rectfill(x+6,y+3,x+20,y+5,9)
 circfill(x+17,y+8,3,0) circ(x+17,y+8,3,10) pset(x+17,y+8,7)
 rectfill(x-10,y+4,x+14,y+8,5) line(x-10,y+4,x+14,y+4,7)
 line(x-10,y+8,x+14,y+8,0) rectfill(x-12,y+3,x-9,y+9,6)
 line(x-12,y+4,x-12,y+8,0)
 for i=0,2 do line(x+5+i*5,y+13,x+7+i*5,y+15,10) end
 if turret.flash>0 then circfill(x-14,y+6,3,10) end
end

function fifth_backdrop()
 industrial_scene(1,lab.height)
 for h in all(lab.pits) do draw_crusher(h) end
 circfill(98,40,23,0) circ(98,40,23,9)
 circfill(98,40,16,2) circ(98,40,16,10)
 line(87,40,109,40,9) line(98,29,98,51,9)
 industrial_lamp(86,98) industrial_lamp(160,10)
 fill_box(lab.walls[3],5)
 for b in all(lab.platforms) do if b!=lab.platforms[3] then industrial_slab(b,false) end end
 for i=4,5 do industrial_slab(lab.walls[i]) end
 industrial_pod(lab.pod,true)
 for j=1,2 do local port=lab.ports[j]
  draw_asset("emitter_idle",port.x-(j==1 and 13 or 2),port.y-8,j==2)
 end
end
function fifth_cache()
 pal() motifs_ready=nil warehouse_portraits=nil draw_portrait(0)
 memcpy(0x5300,0x1000,320)
 local x,y,cx,cy=boss.x,boss.y,cam_x,cam_y
 boss.x=18 boss.y=20 cam_x=0 cam_y=0 camera() cls(15)
 for i=1,60 do
  local a=i*0.618 local r=sqrt(i/60)*26
  fifth_swarm_unit(cos(a)*r,sin(a)*r)
 end
 local tx,ty=turret.x,turret.y turret.x=92 turret.y=4 fifth_cache_gun()
 poke(0x5f54,0x60) palt(0,false) palt(15,true) sspr(80,4,36,16,96,32,32,16) poke(0x5f54,0)
 drone={x=111,y=56} draw_drone()
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(0,0,32,32,64,0,32,32) sspr(32,0,32,32,96,0,32,32) sspr(64,0,32,32,64,32,32,32)
 poke(0x5f54,0) palt()
 -- The fifth-level atlas has portraits where the third-level bomb used to be.
 -- Reserve the unused 6x9 cache cell beside the collector instead.
 circfill(123,53,2,8) line(122,48,123,51,9)
 turret.x=tx turret.y=ty memcpy(0x4300,0x6000,0x1000)
 for j=0,3 do
  camera(j%2*128,flr(j/2)*128) fifth_backdrop()
  memcpy(0x8000+j*0x2000,0x6000,0x2000)
 end
 boss.x=x boss.y=y cam_x=cx cam_y=cy
end


function fifth_world(s)
 fifth_scale=s or 1 fifth_left=s and (deployed and 127-lab.width*s or (128-lab.width*s)/2) or 0
 if s then camera() else camera(flr(cam_x),flr(cam_y)) end
 cls(0)
 palt(0,false)
 for i=0,3 do
  poke(0x5f54,0x80+i*0x20)
  fifth_sprite(0,0,128,128,i%2*128,flr(i/2)*128)
 end
 poke(0x5f54,0)
 local m=lab.platforms[3] sspr(16,16,8,4,fifth_left+(m.x)*fifth_scale,(m.y)*fifth_scale,(m.w)*fifth_scale,(m.h)*fifth_scale)
 local lift=lab.lift sspr(16,16,8,4,fifth_left+(lift.x)*fifth_scale,(lift.y)*fifth_scale,(lift.w)*fifth_scale,(lift.h)*fifth_scale)
 palt(0,false) palt(15,true)
 memcpy(0x1000,0x5300,320)
 fifth_items(batteries,nil,56)
 pal(8,8)
 memcpy(0x1000,0xc000,0x1000) memcpy(0xc000,0x4300,0x1000)
 palt(0,false) palt(15,true) poke(0x5f54,0xc0)
 fifth_items(bombs,120,48) pal(8,8)
 fifth_sprite(96,32,32,16,turret.x-12,turret.y)
 if not scene or scene.step!="blast" then
  if boss.hit>0 then pal(8,10) end
  fifth_sprite(0,0,64,64,boss.x-18,boss.y-20) pal(8,8)
 end
 if collector then pal(8,10) pal(14,9) fifth_sprite(102,50,18,12,collector.x-6,collector.y-3) pal(8,8) pal(14,14) end
 poke(0x5f54,0) memcpy(0xc000,0x1000,0x1000)
 palt(0,false) palt(15,true)
 local pose=robot_pose() local id=fifth_poses[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 if not (scene and scene.kind=="finale" and scene.ending=="Sol" and scene.step!="speech") and (scene or player.immune==0 or frame%4<2) then
  local z=fifth_scale
  if scene and scene.rotation then robot_turn(player,scene.rotation,z,fifth_left)
  else sspr(id%16*8,flr(id/16)*8,16,16,fifth_left+player.x*z,player.y*z,16*z,16*z,facing_left,gravity<0) end
 end
 palt()
 for l in all(lasers) do fifth_beam_draw(l) end
 if not scene and not fifth_story and not deployed then
  local pod=lab.pod
  camera()
  local py=(pod.y+pod.h)*fifth_scale+4-(s and 0 or cam_y)
  if s then py=max(30,py) end
  if player.grounded and gravity<0 and touch(player,pod) and charge>0 and turret.energy<fifth_config.tank then
   key_hint("F","Deliver",max(1,fifth_left+(pod.x+pod.w/2)*fifth_scale-cam_x-20),py+7)
  end
 end
end

function fifth_hud()
 if state!="play" or fifth_story then return end
 camera()
 if not scene then draw_charge() end
 local colors={11,13,8} local c=colors[boss.phase]
 if deployed then rectfill(0,27,15,127,0) rect(3,28,14,89,10) end
 fifth_portrait(96,4,14,10,deployed) rect(3,13,14,24,8)
 rectfill(17,13,125,24,5)
 if boss.hp>0 then rectfill(19,15,18+105*boss.hp/boss.max_hp,22,c) end
 local hp=tostr(boss.hp) print(hp,71-#hp*2,17,7)
 if deployed then
  fifth_gravity()
  key_hint("F","",5,92)
  ui_text("Fire",1,102,7)
  key_hint("S","",5,110) ui_text("Exit",1,120,7)
 elseif run.deploy and player.grounded and not scene then key_hint("S","Deploy",2,118) end
end

function fifth_draw()
 camera() pal() pal(2,133,1) pal(3,134,1)
 if state=="dead" then draw_death() return end
 fifth_world(deployed and 128/lab.height)
 fifth_hud()
 if fifth_story then fifth_page_draw(fifth_pages[fifth_page]) end
 if reward_open then draw_reward() end
end
function fifth_portrait(p,x,y,w,ammo)
 memcpy(0x1000,0xc000,0x1000) memcpy(0xc000,0x4300,0x1000)
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(p==64 and 96 or 64,p==96 and 32 or 0,32,32,x,y,w,w)
 if ammo then
  pal(8,10)
  for i=1,10 do
   local row=88-i*6
   rectfill(5,row+2,12,row+5,5)
   if i<=turret.energy/5 then sspr(120,48,6,9,5,row+2,8,4) end
  end
  pal(8,8)
 end
 poke(0x5f54,0) palt() memcpy(0xc000,0x1000,0x1000)
end
function fifth_page_draw(page)
 camera()
 draw_speech(page[1],page[2],page[3]) fifth_portrait(page[4],4,84,32)
 key_hint("F","Next",96,118)
end

function fifth_items(list,sx,sy)
 for b in all(list) do
  pal(8,b.friendly and 10 or 8)
  fifth_sprite(sx or (b.value-1)*8,sy,b.w,b.h,b.x,b.y)
 end
end

function fifth_sprite(sx,sy,w,h,x,y,flip)
 sspr(sx,sy,w,h,fifth_left+x*fifth_scale,y*fifth_scale,w*fifth_scale,h*fifth_scale,flip)
end

function fifth_beam_draw(l)
 if l.age<fifth_config.laser_warn and frame%4>=2 then return end
 local z=fifth_scale local x=fifth_left+l.x*z local y=l.y*z
 local width=fifth_config.laser_width*z local count=ceil(width)
 local c=l.age>=fifth_config.laser_warn and 10 or 8
 if l.age<fifth_config.laser_warn then fillp(0x5a5a) end
 for i=0,count-1 do
  local o=(i+0.5)*width/count-width/2
  line(x-l.dy*o,y+l.dx*o,x+l.dx*320*z-l.dy*o,y+l.dy*320*z+l.dx*o,c)
 end
 fillp()
end

-- Tile-space projection expands the world view without enlarging fog cells.
function bridge_world(z)
 cls(2) palt(0,false)
 for y=flr(cam_y/8)*8,cam_y+128/z,8 do
  local row=y>=0 and y/8 or 4+(y/8)%12
  for x=flr(cam_x/8)*8,cam_x+128/z,8 do
   local column=48+x/8
   if x<0 or x>=32 and y<0 then column=52+(x/8-4)%20 end
   if x==24 then column=48 end
   local id=mget(column,row)
   fifth_sprite(id%16*8,flr(id/16)*8,8,8,x,y,x==24)
  end
 end
 palt()
 bridge_ruins(z)
 if scene.radius<6/z then bridge_fog(z) end
end

function bridge_backdrop()
 local s=scene local z=s.zoom or 1
 fifth_scale=z fifth_left=0
 if s.step=="exit" then cls(0)
 else
  if s.step=="reveal" and s.age>=420 and s.age<570 then
   if not s.saved then bridge_world(z) memcpy(0xe000,0x6000,0x2000) s.saved=true end
   memcpy(0x6000,0xe000,0x2000)
  else bridge_world(z) end
  bridge_drones(s,z)
 end
 if s.step=="reveal" and s.age>=660 then
  camera() bridge_fog(1,true)
  camera(cam_x*z,cam_y*z)
 end
 robot_turn(player,s.rotation,z)
end


function bridge_drones(s,z)
 if s.age>=540 then return end
 palt(0,false) palt(15,true)
 for d in all(s.army) do
  if d.x>=cam_x-24 and d.x<=cam_x+128/z and d.y>=cam_y-24 and d.y<=cam_y+128/z then
   bridge_drone(d,s,z)
  end
 end
 palt()
end

function bridge_drone(d,s,z)
 local x=(d.x+6)*z local y=(d.y+3)*z
 if not d.hit then
  local dx=(d.x-player.x-2)/16 local dy=(d.y-player.y-5)/16
  if s.age>=508 or dx*dx+dy*dy<=s.clear*s.clear then
   d.hit=s.age d.r=s.age>=508 and 32 or 12
   if s.age<508 and s.age-s.sound>=4 then sfx(17,3) s.sound=s.age end
  end
 end
 if d.hit then
  if s.age-d.hit<d.r then
   local r=(d.r-s.age+d.hit)*z
   circfill(x,y,r,9) circfill(x,y,r/2,10)
  end
 else
  if z<=0.3 then rectfill(x-2,y-1,x+1,y,6) rectfill(x-1,y-1,x,y,8)
  else fifth_sprite(64,s.wing,18,12,d.x-3,d.y-3) end
  fifth_sprite(112,112,6,9,d.x+3,d.y+3+min(54,(s.age-d.born)*0.5)*mid(0,(508-s.age)/328,1))
 end
end

-- Reuse the same scar sprite left by the fourth-level corridor explosions.
function bridge_ruins(z)
 palt(0,false) palt(15,true)
 for y=flr(cam_y/96)*96,min(0,cam_y+128/z),96 do
  industrial_truss(-192*z,y*z,184,z) industrial_truss(40*z,y*z,216,z)
  fifth_sprite(32,96,32,16,-40,y-4,true) fifth_sprite(32,96,32,16,32,y-4)
  fifth_sprite(32,96,32,16,-40,y+32) fifth_sprite(32,96,32,16,48,y+48,true)
 end
 palt()
end

function bridge_fog(z,vanish)
 local s=scene local size=16*z
 camera() memcpy(0xc000,0x6000,0x2000) poke(0x5f54,0xc0)
 for by=0,ceil(8/z)-(vanish and 1 or 0) do
  local wy=(vanish and cam_y or flr(cam_y/16)*16)+by*16
  local y=(wy-cam_y)*z
  for bx=0,ceil(8/z)-(vanish and 1 or 0) do
   local wx=(vanish and cam_x or flr(cam_x/16)*16)+bx*16
   local x=(wx-cam_x)*z local n=by*8+bx
   local f=0
   if vanish then
    local delay=n%11==0 and 6 or 0
    f=mid(0,6+flr((s.age-660-(n+1)*113/64-delay)/3),6)
   else
    local shaft=wx>=0 and wx<32
    if not shaft and (wy<0 or wx<0) then
     local dx=(wx-player.x)/16 local dy=(wy-player.y)/16
     f=mid(0,ceil((sqrt(dx*dx+dy*dy)-s.radius)*2),6)
    end
   end
   if f>0 and x<128 and y<128 then bridge_tint(max(0,ceil(x)),max(0,ceil(y)),min(127,ceil(x+size)-1),min(127,ceil(y+size)-1),f) end
  end
 end
 poke(0x5f54,0) pal() pal(2,133,1) pal(3,134,1)
 camera(cam_x*z,cam_y*z)
end


function scene_draw()
 if ending then return ending_present_draw() end
 if not scene then return false end
 local s=scene
 camera() pal() pal(2,133,1) pal(3,134,1)
 if s.step=="black" then cls(0) return true end
 if stage==5 then fifth_world(s.scale) fifth_hud()
 else
  camera(cam_x*(s.zoom or 1),cam_y*(s.zoom or 1))
  if s.step=="rise" or s.step=="reveal" or s.step=="exit" then bridge_backdrop()
  else third_art_world() industrial_truss(32,0,224)
   industrial_slab({x=28,y=0,w=4,h=192}) end
  camera()
 end
 if s.step=="signal" then
  radio_draw(s.age)
 end
 if s.beam then
  local beam=s.beam
  camera() rectfill(beam.x-32,0,beam.x+31,127,8)
  rectfill(beam.x-30,0,beam.x+29,127,7)
 end
 if s.actor then
  local a=s.actor local z=s.scale
  fifth_portrait(s.ending=="Sol" and 0 or 64,fifth_left+(a.x-8)*z,(a.y-8)*z,16*z)
 end
 if s.step=="blast" then
  if s.ending=="Terra" then pal(9,12) pal(10,7) pal(5,6) pal(1,12)
  else pal(9,5) pal(10,0) pal(1,0) end
  camera(flr(cam_x),flr(cam_y))
  draw_explosion(s.blast_y,s.age,8)
  camera()
  pal() pal(2,133,1) pal(3,134,1)
 end
 if s.page then
  if stage==5 then fifth_page_draw(s.page) else dialogue_page(s.page) end
 end
 return true
end


function fifth_gravity(x,y)
 x=x or fifth_left+lab.width*fifth_scale/2
 y=y or 64
 local points="<2D2DCLC@O4C<C<2"
 line()
 for i=1,16,2 do
  line(x+ord(points,i)-64,y+(ord(points,i+1)-64)*gravity,6)
 end
end


-- Both directions use the opening workshop's exact palette stages.
function bridge_tint(x,y,right,bottom,f)
 if f>=6 then rectfill(x,y,right,bottom,0) return end
 dim_workshop(f)
 sspr(x,y,right-x+1,bottom-y+1,x,y)
 pal()
end
