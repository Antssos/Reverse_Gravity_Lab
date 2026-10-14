"""Native lamp mounts, staggered broken seams and shared black death screen."""
from verify_token_cart import run
run('lablightmount','''
function _init()
 start_lab() brief_page=nil cam_x=0 cam_y=64 draw_lab() camera()
 assert(pget(86,32)==0 and pget(86,34)==10)
 cam_x=64 cam_y=0 draw_lab() camera()
 assert(pget(96,8)==0 and pget(96,10)==10)
 printh("PASS: laboratory lights attach to platform underside and ceiling") extcmd("shutdown")
end
''','first')
run('warehousejoints','''
function _init()
 checkpoint={x=144,y=168,charge=0,gravity=1} start_fourth(true) dialog=nil flashes={} slots={} bombs={} sparks={}
 for i=0,767 do fog[i]=true end
 cam_x=0 cam_y=64 draw_third() camera()
 assert(pget(40,88)==10)
 cam_x=128 cam_y=0 draw_third() camera() assert(pget(104,97)==10 and pget(104,94)==5)
 camera(0,64) palt(0,false) map(48,0,0,0,32,24) palt() camera()
 assert(pget(22,88)==5 and pget(30,88)==5 and pget(20,118)!=5)
 local blue=0 local purple=0
 for y=112,117 do for x=76,79 do local c=pget(x,y) if c==1 then blue+=1 elseif c==2 then purple+=1 end end end
 assert(blue>0 and purple>0,"staggered boundary must expose both materials")
 for stage_id=3,4 do
  if stage_id==3 then start_third() else checkpoint={x=228,y=28,charge=0,gravity=1} start_fourth(true) end
  third_fail("test") assert(state=="dead" and death_line)
  draw_death() local expected={} for y=0,127 do for x=0,127 do add(expected,pget(x,y)) end end
  cam_x=128 cam_y=64 draw_third() local n=1
  for y=0,127 do for x=0,127 do assert(pget(x,y)==expected[n]) n+=1 end end
  assert(pget(0,0)==0 and pget(64,100)==0 and pget(127,127)==0)
 end
 printh("PASS: marked lights, aligned grout, staggered seam and shared black death screens") extcmd("shutdown")
end
''','third')
