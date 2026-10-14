"""Blade contact uses the same energy loss and immunity as a bomb."""
from verify_token_cart import run
run('packed-lab-blades','''
function _init()
 start_lab() brief_page=nil gravity=-1 charge=10 player.immune=0
 player.x=90 player.y=0 check_blades(lab.pits)
 assert(state=="lab" and charge==0 and player.immune==30 and player.y==8 and player.vy>0)
 check_blades(lab.pits) assert(charge==0)
 player.y=0 player.immune=0 charge=9 check_blades(lab.pits) assert(state=="lab_dead")
 start_lab() brief_page=nil gravity=1 charge=25 player.x=40 player.y=lab.height-16
 check_blades(lab.pits) assert(state=="lab" and charge==15 and player.vy<0)
 local energy=charge for i=1,5 do update_lab() end assert(charge==energy)
 printh("PASS: lab blade energy, immunity, upper/lower rebound") extcmd("shutdown")
end
''','first')
run('packed-third-blades','''
function _init()
 start_third() dialog=nil charge=10 player.x=100 player.y=184 gravity=1
 check_blades(blades) assert(state=="play" and charge==0 and player.y==172 and player.immune==30)
 player.y=184 check_blades(blades) assert(state=="play" and charge==0)
 player.immune=0 player.y=184 check_blades(blades) assert(state=="dead")
 start_third() dialog=nil charge=25 gravity=-1 player.x=100 player.y=-2
 check_blades(blades) assert(state=="play" and charge==15 and player.y==4 and player.vy>0)
 player.immune=0 player.x=180 player.y=156 gravity=1 check_blades(blades)
 assert(charge==5 and player.y==148 and state=="play")
 start_third() dialog=nil charge=25 gravity=1 player.x=100 player.y=0
 check_blades(blades) assert(player.y==4 and state=="play")
 player.immune=0 gravity=-1 player.y=184 check_blades(blades)
 assert(player.y==172 and state=="play")
 printh("PASS: third top, bottom and existing blades share bomb damage and safe rebound") extcmd("shutdown")
end
''','third')
