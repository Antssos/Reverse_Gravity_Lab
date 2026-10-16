from fifth_validation import cart,init
step='''
test_keys[9]=false player.immune=10000
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then
 local solids=cell_solids()
 for mode=1,5 do
  local x=80 local y=lab.platforms[1].y-16 local g=1 local vx=0 local vy=0
  if mode==2 then x=100 y=lab.platforms[4].y+4 g=-1 end
  if mode==3 then y=80 end
  if mode==4 then x=lab.lift.x+8 y=lab.lift.y-16 end
  if mode==5 then vx=1 vy=-3 end
  player.x=x player.y=y player.vx=vx player.vy=vy player.grounded=true gravity=g stage=2
  move_on_solids(solids,false)
  local y4=player.y local v4=player.vy local ground4=player.grounded
  player.x=x player.y=y player.vx=vx player.vy=vy player.grounded=true gravity=g stage=5
  move_on_solids(solids,false)
  assert(abs(player.y-y4)<0.001) assert(abs(player.vy-v4)<0.001) assert(player.grounded==ground4)
 end
 printh("PASS STATIONARY PHYSICS EQUIVALENCE FIVE CASES") extcmd("shutdown")
end
'''
if __name__=='__main__':cart('physics',init,step,150,speed=2,strip=('robot_turn',))
