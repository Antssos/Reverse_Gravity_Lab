function fifth_swarm_unit(x,y)
 local a=frame/100+(x+y)/90
 x=boss.x+14+x+sin(a)*0.5 y=boss.y+12+y+cos(a)*0.5
 if x-cam_x<-10 or x-cam_x>138 or y-cam_y<-6 or y-cam_y>134 then return end
 drone={x=x,y=y} draw_drone()
end
function fifth_swarm()
 if state=="boss_blast" or state=="rescue" or state=="true_end" then return end
 local old=drone camera()
 if boss.hit>0 then pal(8,10) end
 for y=-12,12,6 do for x=-12,12,6 do
  if x*x+y*y<=190 then fifth_swarm_unit(x,y) end
 end end
 for side=-1,1,2 do
  for i=0,4 do fifth_swarm_unit(side*(18+i*6),-6-i*3) end
  for i=0,4 do fifth_swarm_unit(side*(24+i*5),-22) end
 end
 pal(8,8) drone=old camera(flr(cam_x),flr(cam_y))
end

function fifth_cannon_draw()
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

function fifth_world()
 camera(flr(cam_x),flr(cam_y))
 industrial_scene(1,lab.height)
 for h in all(lab.pits) do draw_crusher(h) end
 circfill(98,40,23,0) circ(98,40,23,9)
 circfill(98,40,16,2) circ(98,40,16,10)
 line(87,40,109,40,9) line(98,29,98,51,9)
 industrial_lamp(86,98) industrial_lamp(160,10)
 fill_box(lab.walls[3],5)
 for b in all(lab.platforms) do industrial_slab(b,b==lab.platforms[3]) end
 for i=4,5 do industrial_slab(lab.walls[i]) end
 industrial_slab(lab.lift,true)
 local pod=lab.pod industrial_pod(pod,true)
 if player.grounded and gravity<0 and touch(player,pod) then print("f: charge turret",pod.x,pod.y+pod.h+4,7) end
 if state=="rescue" then
  palt(0,false) palt(15,true) sspr(64,96,32,32,pod.x-2,pod.y+25,24,24) palt()
 end
 for i=1,2 do
  local port=lab.ports[i]
  draw_asset("emitter_idle",port.x-(i==1 and 13 or 2),port.y-8,i==2)
 end
 fifth_cannon_draw() fifth_swarm()
 if laser then
  local l=laser local live=l.age>=fifth_config.laser_warn
  if live or frame%4<2 then
   line(l.x,l.y,l.x+l.dx*320,l.y+l.dy*320,live and 10 or 8)
   if live then line(l.x+1,l.y,l.x+l.dx*320+1,l.y+l.dy*320,7) end
  end
 end
 palt(0,false) palt(15,true)
 for b in all(batteries) do sspr((b.value-1)*8,56,b.w,b.h,b.x,b.y,b.w,b.h) end
 for b in all(bombs) do
  pal(8,b.friendly and 10 or 8) sspr(112,112,6,9,b.x,b.y,6,9)
 end
 pal(8,8)
 palt()
 for b in all(sparks) do pset(b.x,b.y,b.c) end
 if player.immune==0 or frame%4<2 then lab_robot() end
 camera() draw_collector() camera(flr(cam_x),flr(cam_y))
 if state=="boss_blast" then
  draw_explosion(boss.y+12,blast_age,8)
 end
end

function fifth_full_map()
 local x,y=cam_x,cam_y
 for i=0,3 do
  cam_x=i%2*128 cam_y=flr(i/2)*128
  fifth_world() memcpy(0x8000+i*0x2000,0x6000,0x2000)
 end
 cam_x=x cam_y=y camera() cls(0) palt(0,false)
 local scale=128/lab.height local left=(128-lab.width*scale)/2
 for i=0,3 do
  local sx,sy=i%2*128,flr(i/2)*128
  local w,h=min(128,lab.width-sx),min(128,lab.height-sy)
  poke(0x5f54,0x80+i*0x20)
  sspr(0,0,w,h,left+sx*scale,sy*scale,w*scale,h*scale)
 end
 poke(0x5f54,0) palt()
end

function fifth_hud()
 camera() draw_charge()
 print("DR.RED",2,13,8) print(boss.hp.."/"..boss.max_hp,91,13,7)
 rect(2,20,125,23,5)
 if boss.hp>0 then rectfill(3,21,3+flr(121*boss.hp/boss.max_hp),22,boss.phase==2 and 9 or 8) end
 if run.pending==4 and state=="play" then
  local size=8+28*(1+sin(fifth_ui_age/45))/2
  local y=30+sin(fifth_ui_age/22)*4
  draw_gift(124-size,y,size) print("e",122-size/2,y+size+3,7)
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
  palt(0,false) palt(15,true) spr(0,35,56,2,2) sspr(64,96,32,32,72,52,24,24) palt()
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
 if fifth_story then dialogue_page(fifth_pages[fifth_page]) end
end
function _draw() fifth_draw() end
