from pathlib import Path
import json, textwrap
src=Path(__file__).resolve().parents[1]
script=[
 ['WALLE',"My gravity sensor's going crazy. Where am I?",10,0],
 ['CHANNEL 42','SIGNAL INTERFERENCE',12,3],
 ['EVE',"You're in the Gravity Lab. The blast messed up the field.",12,0],
 ['WALLE','How do I get back to work?',10,0],
 ['EVE','Forget work, WALLE. You can get out of there.',12,0],
 ['EVE',"Wait. He's picking up the signal.",12,0],
 ['EVE','Switch to channel 42. I sent you the key.',12,0],
 ['CHANNEL 42','SIGNAL INTERFERENCE',12,3],
 ['Dr.Red','What the hell happened to my lab?',8,0],
 ['Dr.Red',"Half my systems are down, and I can't get a clear reading on anything!",8,0],
 ['Dr.Red','WALLE, find the gravity sensor. Then get the power back on.',8,0],
 ['Dr.Red',"I don't care what broke. Just get this place running again!",8,0],
 ['CHANNEL 42','SIGNAL INTERFERENCE',12,3]]
(src/'docs/第二关开场对白.json').write_text(json.dumps(script,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
pages=[]
for speaker,text,color,kind in script:
 lines=textwrap.wrap(text,20)
 for i in range(0,len(lines),4):
  pages.append([speaker,'\n'.join(lines[i:i+4]),color,kind])
rows=[ '{'+json.dumps(p[0])+','+json.dumps(p[1])+','+str(p[2])+','+str(p[3])+','+str({'WALLE':0,'EVE':64,'Dr.Red':96,'CHANNEL 42':0}[p[0]])+'}' for p in pages ]
(src/'data/lab_dialogue_data.lua').write_text('lab_pages={'+',\n'.join(rows)+'}\n',encoding='utf-8')
print(f'English briefing: {len(script)} lines, {len(pages)} pages.')
