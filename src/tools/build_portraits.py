from pathlib import Path
src=Path(__file__).resolve().parents[1]
art=(src/'data/art.p8data').read_text();head,body=art.split('__gfx__\n');gfx,tail=body.split('__gff__\n');rows=[list(r) for r in gfx.strip().splitlines()]
# A native 32x32 EVA portrait: ivory shell, black face and cyan oval eyes.
p=[list('0'*32) for _ in range(32)]
def span(y,x0,x1,c):
 for x in range(x0,x1+1): p[y][x]=c
for y,(a,b) in enumerate([(12,19),(9,22),(7,24),(6,25),(5,26),(4,27),(3,28),(3,28),(2,29),(2,29),(2,29),(2,29),(2,29),(2,29),(3,28),(3,28),(4,27),(5,26),(7,24),(10,21)],1):
 span(y,a,b,'6');span(y,a+1,b-1,'7')
for y,a,b in [(6,11,20),(7,8,23),(8,6,25),(9,5,26),(10,4,27),(11,4,27),(12,4,27),(13,4,27),(14,5,26),(15,6,25),(16,8,23),(17,11,20)]: span(y,a,b,'0')
for center in (10,21):
 for y,w in [(10,1),(11,2),(12,2),(13,2),(14,1)]:
  span(y,center-w,center+w,'c')
  if y in (11,13): span(y,center-w+1,center+w-1,'7')
span(8,22,23,'6');span(9,24,25,'5')
for y,a,b in [(21,10,21),(22,10,21),(23,11,20),(24,11,20),(25,12,19),(26,12,19),(27,13,18),(28,14,17)]:
 span(y,a,b,'6');span(y,a+1,b-1,'7')
for y in range(21,27):
 span(y,6,8,'6');p[y][6]='7';span(y,23,25,'6');p[y][25]='7'
for y in range(32): rows[y+96][64:96]=p[y]
(src/'data/art.p8data').write_text(head+'__gfx__\n'+'\n'.join(''.join(r) for r in rows)+'\n__gff__\n'+tail)
print('EVA portrait: gfx (64,96), 32x32; other sprite pixels unchanged.')
