from pathlib import Path

def build_small_robot():
    path=Path(__file__).with_name("art.p8data")
    text=path.read_text(encoding="utf-8")
    before,gfx=text.split("__gfx__\n",1)
    pixels,after=gfx.split("\n__",1)
    rows=[list(r) for r in pixels.splitlines()]
    base=["fff9aaa9","f559a0a9","f5590009","ffff090f","f449999f","f44a05af","00599900","050f0550"]
    frames=[]
    for i in range(9):
        tile=base.copy()
        if i in (1,2,3):
            tile[7]=["05500550","05055050","00550550"][i-1]
        if i==4:
            tile=["ffffffff"]+base[:3]+["ffff090f","f44999af","00599900","05500550"]
        if i==5:tile[6]="f059990f";tile[7]="05fff550"
        if i==6:tile[6]="f059990f";tile[7]="50fff055"
        if i==7:tile[6]="f059990f";tile[7]="055fff50"
        if i==8:tile[6]="f059990f";tile[7]="050ff550"
        frames.append(tile)
    for number,tile in zip([42,43,44,45,46,47,58,59,60],frames):
        x=number%16*8;y=number//16*8
        for dy,row in enumerate(tile):rows[y+dy][x:x+8]=list(row)
    path.write_text(before+"__gfx__\n"+"\n".join("".join(r) for r in rows)+"\n__"+after,encoding="utf-8")

if __name__=="__main__":build_small_robot()
