from fifth_validation import cart,init
setup=init+'''
fifth_story=nil scene=nil fifth_phase_pending=false fifth_scene_wait=true
'''
step='''
player.immune=10000 test_keys[26]=test_tick<6 or test_tick==7
if test_tick==6 then assert(gravity==1,"held W consumed by scene guard") end
if test_tick==8 then assert(gravity==-1,"fresh W edge reverses gravity") printh("PASS SCENE INPUT GUARD AND FRESH REVERSE EDGE") extcmd("shutdown") end
'''
if __name__=='__main__':cart('scene-input-guard',setup,step,10)
