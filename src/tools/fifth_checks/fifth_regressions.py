from fifth_validation import cart,init

reward_init=init.replace('run.collect=true','run.collect=false').replace('run.picked[i]=true','run.picked[i]=i<4').replace('assert(collector!=nil)','assert(collector==nil)')
reward_step='''
test_keys[9]=false test_keys[4]=false
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then assert(run.pending==4) test_keys[9]=true end
if test_tick==144 then test_keys[4]=true end
if test_tick==146 then test_keys[9]=true end
if test_tick==150 then
 assert(run.picked[4]) assert(run.collect) assert(collector!=nil)
 assert(boss.hp==100) printh("PASS REWARD ACCEPT")
 charge=0 fifth_fail("test death")
end
if test_tick==154 then test_keys[9]=true end
if test_tick==160 then
 assert(state=="play") assert(charge==35) assert(run.collect) assert(collector!=nil)
 assert(not ending) assert(not scene or scene.kind=="phase")
 assert(lab_solids()==cell_solids())
 printh("PASS DEATH CHECKPOINT AND REWARD INHERITANCE")
end
if test_tick==280 then assert(not scene) assert(boss.phase==1) assert(boss.hp==100) printh("PASS RETRY INTRO RESUMED") end
'''

bridge_init='''
start_round() start_lab() start_third()
checkpoint=empty() checkpoint.charge=35 checkpoint.gravity=-1
start_fourth()
run.capacity=50 run.bounce=true run.deploy=true
run.done[4]=true
fourth_complete()
'''
bridge_step='''
test_keys[9]=false
if scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick%30==0 then printh("BRIDGE "..test_tick.." "..stage.." "..tostr(scene and scene.step).." music "..stat(54)) end
if test_tick==440 then
 assert(stage==5) assert(gravity==1) assert(charge==35)
 assert(run.capacity==50) assert(run.bounce) assert(run.deploy) assert(run.pending==4)
 assert(not scene or scene.kind=="phase")
 printh("PASS BRIDGE TO FIFTH") extcmd("screen")
end
'''

if __name__=='__main__':
 import sys
 if sys.argv[1]=='reward':cart('reward-retry',reward_init,reward_step,300,speed=2)
 else:cart('bridge',bridge_init,bridge_step,450,speed=2)
