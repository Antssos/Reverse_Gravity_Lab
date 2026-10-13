-- Native input-only route: sheltered lower collection, ramp deliveries, high gate.
function bot_goal(x)
 local d=x-player.x
 if abs(d)>2+player.vx*player.vx/(2*level.accel) or d*player.vx<0 then keys[d>0 and 7 or 4]=true end
end
function bot_tick()
 keys={}
 if dialog then keys[9]=not f_before return end
 if phase==0 then
  bot_goal(72)
  if abs(player.x-72)<3 and player.grounded and player.y==third.height-player.h then phase=1 end
 elseif phase==1 then
  bot_goal(118)
  if player.x>108 then keys[26]=true phase=2 end
 elseif phase==2 then
  local goal=118
  if eva and eva.y>170 then goal=mid(102,eva.x-3,150) end
  bot_goal(goal)
  if charge==20 then phase=3 end
 elseif phase==3 then
  bot_goal(72)
  if player.x<77 then keys[26]=true phase=4 end
 elseif phase==4 then
  bot_goal(72)
  if player.grounded and player.y==third.height-player.h then phase=5 end
 elseif phase==5 then
  bot_goal(106)
  if player.grounded and player.y==third.height-player.h then keys[44]=true end
  if player.grounded and player.y==148 then phase=6 end
 elseif phase==6 then
  bot_goal(182)
  if near(charger) and player.grounded then keys[9]=not f_before end
  if charge<20 then phase=deposited>=200 and 8 or 0 end
 elseif phase==8 then
  bot_goal(184)
  if gravity==1 and flip_cooldown==0 then keys[26]=true end
  if gravity==-1 and player.grounded and near(gate) then keys[9]=not f_before end
 elseif phase==9 then
  bot_goal(184)
  if player.grounded and player.y>50 then keys[44]=true end
  if player.grounded and player.y==36 then phase=10 end
 elseif phase==10 then bot_goal(184) if near(gate) then keys[9]=not f_before end
 end
end
function _init()
 start_third(31415) phase=0
 for i=1,24000 do
  bot_tick() update_third()
  if i%900==0 then printh("progress "..frame.." phase "..phase.." charge "..charge.." delivered "..deposited.." player "..player.x..","..player.y) end
  if state=="dead" then printh("FAIL: natural "..frame.." "..fail_reason.." delivered "..deposited) extcmd("shutdown") return end
  if state=="end" then printh("PASS: natural 200 + gate seed 31415 frame "..frame) extcmd("shutdown") return end
 end
 printh("FAIL: natural timeout") extcmd("shutdown")
end
