from fifth_validation import cart,init
step='''
test_keys[9]=false test_keys[22]=false test_keys[26]=false test_keys[44]=false
player.immune=10000
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if not scene and not fifth_story and not ending and test_tick>140 then
 if turret.energy==0 then
  if deployed then test_keys[22]=true
  else
   player.x=10 player.y=8 player.vx=0 player.vy=0 player.grounded=true
   if gravity>0 then test_keys[26]=true end
   charge=50 test_keys[9]=test_tick%2==0
  end
 elseif not deployed then
  player.x=100 player.y=lab.platforms[4].y+4 player.vx=0 player.vy=0 player.grounded=true
  test_keys[22]=test_tick%2==0
 else test_keys[44]=test_tick%32!=0 end
end
if test_tick%120==0 then
 printh("COMBAT "..test_tick.." phase "..boss.phase.." hp "..boss.hp.." energy "..turret.energy.." bombs "..#bombs.." dep "..tostr(deployed!=nil).." scene "..tostr(scene and scene.step))
end
if ending then
 printh("PASS ENDING "..ending.." tick "..test_tick)
 extcmd("screen") extcmd("shutdown")
end
'''
if __name__=='__main__':
 import sys
 sol=len(sys.argv)>1 and sys.argv[1]=='sol'
 setup=init.replace('run.bounce=true','run.bounce=false').replace('run.picked[i]=true','run.picked[i]=i!=2') if sol else init
 result=cart('combat-sol' if sol else 'combat','dset(30,0.5)\n'+setup,step,16000,speed=8)
 assert 'PASS ENDING '+('Sol' if sol else 'Terra') in result
