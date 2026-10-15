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
 pal() motifs_ready=nil portraits_ready=nil draw_portrait(0)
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
 turret.x=tx turret.y=ty memcpy(0x4300,0x6000,0x1000)
 for j=0,3 do
  camera(j%2*128,flr(j/2)*128) fifth_backdrop()
  memcpy(0x8000+j*0x2000,0x6000,0x2000)
 end
 boss.x=x boss.y=y cam_x=cx cam_y=cy
end


function fifth_world(s)
 fifth_scale=s or 1 fifth_left=s and (128-lab.width*s)/2 or 0
 if s then camera() else camera(flr(cam_x),flr(cam_y)) end
 palt(0,false)
 for i=0,3 do
  poke(0x5f54,0x80+i*0x20)
  sspr(0,0,128,128,fifth_left+(i%2*128)*fifth_scale,(flr(i/2)*128)*fifth_scale,(128)*fifth_scale,(128)*fifth_scale)
 end
 poke(0x5f54,0)
 local m=lab.platforms[3] sspr(16,16,8,4,fifth_left+(m.x)*fifth_scale,(m.y)*fifth_scale,(8)*fifth_scale,(4)*fifth_scale)
 local lift=lab.lift sspr(16,16,8,4,fifth_left+(lift.x)*fifth_scale,(lift.y)*fifth_scale,(8)*fifth_scale,(4)*fifth_scale)
 palt(0,false) palt(15,true)
 memcpy(0x1000,0x5300,320)
 fifth_items(batteries,nil,56)
 fifth_items(bombs,112,112)
 pal(8,8)
 memcpy(0x1000,0xc000,0x1000) memcpy(0xc000,0x4300,0x1000)
 palt(0,false) palt(15,true) poke(0x5f54,0xc0)
 sspr(96,32,32,16,fifth_left+(turret.x-12)*fifth_scale,(turret.y)*fifth_scale,(32)*fifth_scale,(16)*fifth_scale)
 if state!="boss_blast" and state!="rescue" and state!="true_end" then
  if boss.hit>0 then pal(8,10) end
  sspr(0,0,64,64,fifth_left+(boss.x-18)*fifth_scale,(boss.y-20)*fifth_scale,(64)*fifth_scale,(64)*fifth_scale) pal(8,8)
 end
 if collector then pal(8,10) pal(14,9) sspr(102,50,18,12,fifth_left+(collector.x-6)*fifth_scale,(collector.y-3)*fifth_scale,(18)*fifth_scale,(12)*fifth_scale) pal(8,8) pal(14,14) end
 if state=="rescue" then local pod=lab.pod sspr(96,0,32,32,pod.x-2,pod.y+25,24,24) end
 poke(0x5f54,0) memcpy(0xc000,0x1000,0x1000)
 palt(0,false) palt(15,true)
 local pose=robot_pose() local id=fifth_poses[pose]
 if pose=="run" then id=2+flr(player.tread)%3*2 end
 if player.immune==0 or frame%4<2 then
  local z=fifth_scale
  sspr(id%16*8,flr(id/16)*8,16,16,fifth_left+player.x*z,player.y*z,16*z,16*z,facing_left,gravity<0)
 end
 palt()
 if laser then
  local l=laser local z=fifth_scale
  if l.age>=fifth_config.laser_warn or frame%4<2 then
   line(fifth_left+l.x*z,l.y*z,fifth_left+(l.x+l.dx*320)*z,(l.y+l.dy*320)*z,l.age>=fifth_config.laser_warn and 10 or 8)
  end
 end
 if state=="boss_blast" then draw_explosion(boss.y+12,blast_age,8) end
end
function fifth_full_map() fifth_world(128/lab.height) end

function fifth_hud()
 camera() draw_charge()
 print("DR.RED",2,21,8) print(boss.hp.."/"..boss.max_hp,91,21,7)
 rect(2,15,125,18,5)
 if boss.hp>0 then rectfill(3,16,3+flr(121*boss.hp/boss.max_hp),17,boss.phase==2 and 9 or 8) end
 if run.pending==4 and state=="play" then
  local size=10+2*sin(fifth_ui_age/90)
  draw_gift(112-size/2,7-size/2,size) print("e",121,5,7)
 end
 if deployed then
  print("shells "..turret.energy.."/"..fifth_config.tank,2,112,11)
  print("space: fire   s: exit",2,121,7)
 end
end

function fifth_draw()
 camera() pal() pal(2,133,1) pal(3,134,1)
 if state=="dead" then draw_death() return end
 if state=="true_end" then
  cls(0) ui_text("TRUE END",48,32,11)
  palt(0,false) palt(15,true) spr(0,35,56,2,2) fifth_portrait(64,72,52,24) palt()
  ui_text("We leave together.",30,88,7)
  ui_text("F: Play again",38,108,6) return
 end
 if reward_open then
  cls(0) ui_text("YOUR FINAL GIFT",34,20,7)
  choice_boxes(reward_choice,"HALF BOSS HP","COLLECTOR")
  ui_text("A/D: SELECT  F: CHOOSE",20,103,7) return
 end
 if deployed then fifth_full_map() else fifth_world() end
 fifth_hud()
 if fifth_story then fifth_page_draw(fifth_pages[fifth_page]) end
end
function fifth_portrait(p,x,y,w)
 memcpy(0x1000,0xc000,0x1000) memcpy(0xc000,0x4300,0x1000)
 poke(0x5f54,0xc0) palt(0,false) palt(15,true)
 sspr(p==64 and 96 or 64,p==96 and 32 or 0,32,32,x,y,w,w)
 poke(0x5f54,0) palt() memcpy(0xc000,0x1000,0x1000)
end
function fifth_page_draw(page)
 draw_speech(page[1],page[2],page[3]) fifth_portrait(page[4],4,84,32)
 ui_text("F: Next",96,121,6)
end

function fifth_items(list,sx,sy)
 for b in all(list) do
  pal(8,b.friendly and 10 or 8)
  sspr(sx or (b.value-1)*8,sy,b.w,b.h,fifth_left+(b.x)*fifth_scale,(b.y)*fifth_scale,(b.w)*fifth_scale,(b.h)*fifth_scale)
 end
 pal(8,8)
end
