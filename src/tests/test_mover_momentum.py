"""Native ground-speed composition, airborne inertia and held-W platform shuttles."""
from verify_token_cart import run

run('momentumcases', '''
keys={} local realstat=stat
stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
function tick() third_transport() third_move() end
function setup()
 keys={} start_third() dialog=nil slots={}
 for m in all({movers[1],movers[2]}) do m.x=140 m.dir=1 m.wait=0 end
 player.x=148 player.y=4 gravity=-1 player.grounded=true player.ride=movers[1]
end
function _init()
 setup() tick() assert(abs(player.x-149)<0.01 and player.vx==1,"carry applied once")
 keys[7]=true for i=1,4 do tick() end
 assert(abs(player.vx-4.2)<0.01,"ground speed = platform + own speed")
 keys[44]=true tick() assert(not player.grounded)
 keys={} local speed=player.vx local x=player.x
 for i=1,5 do tick() assert(abs(player.vx-speed)<0.01) end
 assert(abs(player.x-x-speed*5)<0.02,"jump retains world speed without input")
 setup() player.x=163 keys[7]=true player.vx=4.2
 for i=1,4 do tick() end assert(not player.grounded,"walk off mover")
 keys={} speed=player.vx x=player.x
 for i=1,3 do tick() assert(abs(player.vx-speed)<0.01) end
 assert(abs(player.x-x-speed*3)<0.02,"walking off retains world speed")
 setup() gravity=1 player.y=104 player.vy=3 player.grounded=false player.ride=nil player.vx=1 player.carry=1
 tick() assert(player.ride==movers[2] and player.vx==1)
 for i=1,4 do tick() assert(player.vx==1,"landing must not add mover speed again") end
 setup() tick() local vx=player.vx third_flip() assert(not player.ride and player.vx==vx,"flip detaches without changing horizontal speed")
 setup() movers[1].x=184 movers[2].x=184 movers[1].dir=-1 movers[2].dir=-1
 player.x=192 player.vx=1 player.carry=1 tick()
 assert(player.x==191 and player.vx==-1,"grounded reversal follows actual platform delta")
 setup() movers[1].x=172 movers[2].x=172 player.x=180 player.vx=1 player.carry=1
 add(walls,{x=196,y=4,w=4,h=16}) rebuild_third_solids() tick()
 assert(player.x==180 and player.vx==0 and movers[1].x==172 and movers[2].x==172,"blocked carry rolls back both movers without momentum")
 printh("PASS: own+platform speed, jump/walk-off inertia, landing without accumulation, reversal and blocked carry")
 extcmd("shutdown")
end
''', 'third')

run('momentumshuttle', '''
keys={} local realstat=stat
stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
function _init()
 start_third() dialog=nil slots={}
 local top=movers[1] local low=movers[2]
 for m in all({top,low}) do m.x=140 m.dir=1 m.wait=0 end
 player.x=148 player.y=4 gravity=-1 player.grounded=true player.ride=top player.immune=30000 player.carry=1 player.vx=1
 keys[26]=true local a=0 local b=0
 for i=1,600 do
  update_third()
  if player.ride==top then a+=1 elseif player.ride==low then b+=1 end
  assert(not player.grounded or player.ride,"lost shuttle at "..i.." x="..player.x.." y="..player.y)
  assert(abs(player.vx)<=1.01,"platform velocity added twice")
 end
 assert(a>20 and b>20,"both moving platforms must be revisited")
 printh("PASS: held W alone shuttles for 600 frames without losing the movers or stacking speed; contacts "..a.."/"..b)
 extcmd("shutdown")
end
''', 'third', timeout=60)
