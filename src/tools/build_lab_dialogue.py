from pathlib import Path
import json, textwrap
src=Path(__file__).resolve().parents[1]
script=[
 ['WALLE','Alert! Gravity sensor error. Components damaged.',10,0],
 ['WALLE','Wrong location! Where am I?',10,0],
 ['Eva',"Silly robot, your gravity sensor is fine. That explosion scrambled the force field here.",12,0],
 ['WALLE','What do I do? I need to get back to work as soon as possible.',10,0],
 ['Eva',"Forget those scrap batteries. You are just one step away from escaping this junkyard!",12,0],
 ['WALLE','Escaping?',10,0],
 ['Eva','Yes. Go find...',12,0],
 ['Eva',"Oh no, he is coming. I have to cut the connection. Listen on port 42. I sent you the key.",12,0],
 ['WALLE','Radio?',10,0],
 ['SIGNAL','[Radio static]',6,3],
 ['Dr.Red','Damn it! The whole gravity lab force field is a mess.',8,0],
 ['Dr.Red','First, find the gravity sensor.',8,1],
 ['Dr.Red','Then restore the power supply.',8,2],
 ['SIGNAL','[Radio static]',6,3]]
(src/'docs/第二关开场对白.json').write_text(json.dumps(script,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
pages=[]
for speaker,text,color,kind in script:
 lines=textwrap.wrap(text,20)
 for i in range(0,len(lines),4):
  pages.append([speaker,'\n'.join(lines[i:i+4]),color,kind])
rows=[ '{'+json.dumps(p[0])+','+json.dumps(p[1])+','+str(p[2])+','+str(p[3])+','+str({'WALLE':0,'Eva':64,'Dr.Red':96,'SIGNAL':64}[p[0]])+'}' for p in pages ]
(src/'data/lab_dialogue_data.lua').write_text('lab_pages={'+',\n'.join(rows)+'}\n',encoding='utf-8')
print(f'English briefing: {len(script)} lines, {len(pages)} pages.')
