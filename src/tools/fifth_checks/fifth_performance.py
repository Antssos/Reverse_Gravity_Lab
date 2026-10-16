from fifth_validation import cart,init
step='''
test_keys[9]=false player.immune=10000
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then
 collector=nil batteries=empty()
 for i=1,25 do
  local b=empty()
  b.x=32+i%8*16 b.y=70+flr(i/8)*14 b.w=6 b.h=9 b.vx=0.5 b.vy=0 b.value=1
  register_cell(b)
 end
 printh("PERF 25 CELLS READY")
end
if test_tick==180 then extcmd("screen") end
'''
hooks='''
local old_draw=_draw
function _draw()
 old_draw()
 if test_tick and test_tick%30==0 then
  printh("PERF "..test_tick.." cpu "..stat(1).." fps "..stat(7))
 end
end
'''
if __name__=='__main__':cart('performance',init,step,240,hooks)
