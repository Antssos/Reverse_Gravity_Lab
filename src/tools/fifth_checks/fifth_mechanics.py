from fifth_validation import cart,init
step='''
test_keys[9]=false player.immune=10000
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then
 local beam=empty()
 beam.x=0 beam.y=0 beam.dx=1 beam.dy=0
 assert(fifth_beam_box(beam,10,7,2,2))
 assert(not fifth_beam_box(beam,10,10,2,2))
 assert(fifth_beam_box(beam,319,0,1,1))
 assert(not fifth_beam_box(beam,322,0,1,1))
 beam.dx=-1 assert(fifth_beam_box(beam,-10,0,2,2))
 beam.dx=0.7071 beam.dy=0.7071 assert(fifth_beam_box(beam,40,40,2,2))
 printh("PASS BEAM BOUNDS")
 bombs=empty()
 local before=boss.hp
 for i=1,2 do
  local b=empty()
  b.x=boss.x+5 b.y=boss.y+5 b.w=6 b.h=9 b.vx=0 b.vy=0 b.life=120 b.counter=false
  add(bombs,b)
 end
 gravity=1 flip_cooldown=0 third_flip()
 assert(gravity==-1) assert(bombs[1].counter) assert(bombs[2].counter)
 fifth_projectiles()
 assert(boss.hp==before-4) assert(#bombs==0)
 printh("PASS TWO COUNTERBOMBS")
 player.immune=0 player.x=80 player.y=100
 local energy=charge
 lasers=empty() fifth_laser()
 lasers[1].age=43 fifth_attacks() assert(charge==energy)
 fifth_attacks() assert(charge==energy-10)
 fifth_attacks() assert(charge==energy-10)
 lasers[1].age=56 fifth_attacks() assert(#lasers==0)
 printh("PASS LASER TIMING DAMAGE AND IMMUNITY")
 extcmd("shutdown")
end
'''
if __name__=='__main__':cart('mechanics',init,step,150,speed=2,strip=('robot_turn',))
