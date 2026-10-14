function fifth_swarm()
 if state=="boss_blast" or state=="rescue" or state=="true_end" then return end
 local old=drone
 camera()
 for i=1,12 do
  local a=frame/120+i*0.17
  drone={x=boss.x+14+(i*7%13-6)*2.4+cos(a)*2,y=boss.y+12+(i*i*5%17-8)*1.4+sin(a)*2}
  if boss.hit>0 then pal(8,10) end
  draw_drone() pal(8,8)
 end
 drone={x=boss.x+14,y=boss.y+12} draw_drone()
 drone=old camera(flr(cam_x),flr(cam_y))
end

function fifth_cannon_draw()
 local x,y=turret.x,turret.y
 rectfill(x,y+9,x+23,y+15,5) line(x,y+9,x+23,y+9,6)
 circfill(x+12,y+7,7,0) circ(x+12,y+7,7,turret.energy>0 and 10 or 5)
 rectfill(x-4,y+4,x+12,y+7,5) line(x-4,y+4,x+12,y+4,6)
 rectfill(x+3,y+12,x+20,y+13,0)
 rectfill(x+3,y+12,x+3+flr(17*turret.energy/fifth_config.tank),y+13,11)
 if turret.flash>0 then circfill(x-6,y+5,3,10) end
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
 local scale=96/lab.height local left=(128-lab.width*scale)/2
 for i=0,3 do
  local sx,sy=i%2*128,flr(i/2)*128
  local w,h=min(128,lab.width-sx),min(128,lab.height-sy)
  poke(0x5f54,0x80+i*0x20)
  sspr(0,0,w,h,left+sx*scale,27+sy*scale,w*scale,h*scale)
 end
 poke(0x5f54,0) palt()
 print("s: exit deployment",25,123,6)
end

function fifth_hud()
 camera()
 rectfill(0,0,127,23,0)
 print("DR.RED",2,0,8) print(boss.hp.."/"..boss.max_hp,91,0,7)
 rect(2,7,125,10,5)
 if boss.hp>0 then rectfill(3,8,3+flr(121*boss.hp/boss.max_hp),9,boss.phase==2 and 9 or 8) end
 camera(0,-12) draw_charge() camera()
 if run.pending==4 then draw_gift(113,14,7+sin(frame/30)) print("e",124,15,7) end
 if not deployed then print("turret "..turret.energy.."/"..fifth_config.tank,2,26,11) end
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
