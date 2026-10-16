from fifth_validation import cart,init
step='''
test_keys[9]=false player.immune=10000
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then fifth_phase_begin(2) end
if test_tick==280 then
 assert(not scene) assert(boss.phase==2) assert(boss.hp==100)
 collector=nil batteries=empty()
 for i=1,25 do
  local b=empty()
  b.x=32+i%8*16 b.y=70+flr(i/8)*14 b.w=6 b.h=9 b.vx=0.5 b.vy=0 b.value=1 b.safe=10000
  register_cell(b) b.safe=10000
 end
 fifth_laser(1) fifth_laser(2) fifth_laser()
 for beam in all(lasers) do beam.age=44 end
 printh("PASS PHASE2 ENTRY")
end
'''
hooks='''
local old_draw=_draw
function _draw()
 old_draw()
 if test_tick and test_tick>=282 and test_tick<=291 then
  printh("PHASE2 PERF "..test_tick.." cpu "..stat(1).." fps "..stat(7).." cells "..#BATTERIES.." lasers "..#LASERS)
 end
end
'''.replace('BATTERIES','batteries').replace('LASERS','lasers')
if __name__=='__main__':
 import sys
 two=len(sys.argv)>1 and sys.argv[1]=='two'
 sample=step.replace('fifth_laser(1) fifth_laser(2) fifth_laser()','fifth_laser(1) fifth_laser()') if two else step
 cart('phase2-two-beams' if two else 'phase2-performance',init,sample,420,hooks)
