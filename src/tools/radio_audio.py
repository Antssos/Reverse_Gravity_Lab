"""Add a scan-synchronised electrical sweep in an unused effect slot."""
SLOT=5

def scan_row():
    # Slightly longer than 50 frames; each scan reset retriggers it without a gap.
    return '00070000'+''.join(f'{8+i:02x}641' for i in range(32))

def with_scan(audio):
    music=audio.split("__music__\n",1)[1]
    assert all(int(row.split()[1][i:i+2],16)!=SLOT for row in music.strip().splitlines() for i in range(0,8,2))
    before,body=audio.split('__sfx__\n',1)
    sounds,music=body.split('__music__\n',1)
    rows=sounds.strip().splitlines()
    rows[SLOT]=scan_row()
    return before+'__sfx__\n'+'\n'.join(rows)+'\n__music__\n'+music
