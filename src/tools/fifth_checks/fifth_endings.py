from fifth_validation import cart,init
from pathlib import Path
import sys,re
name=sys.argv[1] if len(sys.argv)>1 else 'Terra'
setup=init+'\nending_enter("'+name+'")'
step='''
test_keys[9]=false test_keys[19]=false
if test_tick==60 then assert(ending_card.age==-1) printh("PASS BLACKOUT") end
if test_tick==61 then assert(ending_card.age==0) end
if test_tick==961 then assert(ending_card.age==900) printh("PASS CAPTION CLOCK") end
if test_tick==1261 then assert(ending_card.age==1200) printh("PASS CREDIT BEFORE MENU") end
if test_tick==1561 then assert(ending_card.age==1500) printh("PASS LETTER DELAY") end
if test_tick==1562 or test_tick==1565 then test_keys[9]=true end
if test_tick==1604 then test_keys[19]=true end
if test_tick==1563 then assert(ending_card.mail==1) printh("PASS LETTER OPEN") end
if test_tick==1566 then assert(ending_card.mail==2) printh("PASS CONFIRM") end
if test_tick==1600 then assert(ending_card.mail==32) printh("PASS BELL DISSOLVED") end
if test_tick==1606 then assert(main_menu==1) printh("PASS RETURN MENU") extcmd("shutdown") end
'''
hooks='''
local old_draw=_draw
function _draw()
 old_draw()
 if test_tick==1563 then
  for i=0,15 do printh("PAL:"..peek(0x5f10+i)) end
  for y=0,127 do
   local row=""
   for x=0,127 do local c=pget(x,y) row..=sub("0123456789abcdef",c+1,c+1) end
   printh("PIX:"..row)
  end
 end
end
'''
out=cart('ending-'+name.lower(),setup,step,1620,hooks,speed=8,strip=('robot_turn',))
rows=re.findall(r'PIX:([0-9a-f]{128})',out)
if len(rows)==128:
 from PIL import Image
 palette=['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8','ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
 extended={128:'291814',129:'111d35',130:'422136',131:'125359',132:'742f29',133:'493b40',134:'a28879',135:'f3ef7d'}
 colors=[int(n) for n in re.findall(r'PAL:(\d+)',out)]
 rgb=[tuple(bytes.fromhex(extended[c] if c>=128 else palette[c])) for c in colors]
 im=Image.new('RGB',(128,128));im.putdata([rgb[int(c,16)] for row in rows for c in row])
 im.resize((768,768),Image.Resampling.NEAREST).save('tmp/fifth-ending-'+name.lower()+'.png')
 print('CAPTURE',name)
