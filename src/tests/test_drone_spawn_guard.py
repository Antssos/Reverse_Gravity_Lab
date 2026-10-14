"""Only the lower left drone waits while WALLE is above its spawn in that tunnel."""
from verify_token_cart import run

run('leftspawnguard', """
function _init()
 checkpoint={x=228,y=32,charge=0,gravity=1} start_fourth(true) dialog=nil
 player.x=7 player.y=20 slots[3].craft=nil slots[3].age=0
 slots[4].craft=nil slots[4].age=0
 local clock=movers[3].clock
 for i=1,60 do aircraft_update() assert(not slots[3].craft,"left lower drone must wait") end
 assert(slots[1].craft and slots[2].craft and slots[4].craft,"other three drones keep spawning")
 player.x=40 aircraft_update() assert(slots[3].craft,"leaving tunnel permits spawn")
 slots[3].craft=nil slots[3].age=0 player.x=7 player.y=170
 aircraft_update() assert(slots[3].craft,"being below spawn permits spawn")
 printh("PASS: only left lower drone birth/respawn waits for WALLE above it in the tunnel")
 extcmd("shutdown")
end
""", 'third')
