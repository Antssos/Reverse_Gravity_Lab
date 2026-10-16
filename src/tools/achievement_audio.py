"""Desktop Steam-style rising bell; share the delivery slot's silent tail."""
SLOT = 23
OFFSET = 8
NOTES = [(34, 0, 5, 0), (34, 0, 3, 0), (41, 0, 5, 0),
         (45, 0, 4, 0), (48, 0, 3, 0), (48, 0, 2, 0),
         (48, 0, 1, 0), (45, 0, 1, 0), (41, 0, 1, 0),
         (48, 0, 1, 5)] + [(0, 0, 0, 0)] * 6


def with_achievement(audio):
    prefix, body = audio.split('__sfx__\n', 1)
    sounds, music = body.split('__music__\n', 1)
    rows = sounds.strip().splitlines()
    assert all(int(row.split()[1][i:i+2], 16) != SLOT
               for row in music.strip().splitlines() for i in range(0, 8, 2))
    # Preserve the four-note deposit cue. Gameplay limits it to these notes.
    notes = rows[SLOT][8:28] + '00000' * 4
    notes += ''.join(f'{p:02x}{w:x}{v:x}{e:x}' for p, w, v, e in NOTES)
    rows[SLOT] = '00050000' + notes + '00000' * (32 - OFFSET - len(NOTES))
    return prefix + '__sfx__\n' + '\n'.join(rows) + '\n__music__\n' + music
