"""Fill four unused game-effect slots; preserve all BGM and existing effects."""
from pathlib import Path
path = Path(__file__).resolve().parents[1] / 'data/audio.p8data'
text = path.read_text(encoding='utf-8')
prefix, rest = text.split('__sfx__\n', 1)
sounds, music = rest.split('__music__\n', 1)
rows = sounds.strip().splitlines()
effects = {
    4: (8, [(pitch, 6, volume, 0) for pitch, volume in [(9,5),(31,2),(14,5),(40,3),(7,4),(24,2),(12,3),(36,1)]] * 3),
    18: (3, [(12, 2, 5, 1), (19, 2, 5, 1), (26, 2, 6, 1), (33, 2, 5, 1), (40, 2, 3, 1)]),
    19: (2, [(25, 0, 4, 0), (32, 0, 3, 0), (25, 0, 2, 0)]),
    22: (2, [(36, 0, 4, 0), (29, 0, 3, 0), (36, 0, 2, 0)]),
    23: (5, [(24, 3, 5, 0), (28, 3, 5, 0), (31, 3, 5, 0), (36, 3, 4, 0)]),
}
for slot, (speed, notes) in effects.items():
    rows[slot] = f'00{speed:02x}0000' + ''.join(
        f'{pitch:02x}{wave:x}{volume:x}{effect:x}' for pitch, wave, volume, effect in notes
    ) + '00000' * (32 - len(notes))
path.write_text(prefix + '__sfx__\n' + '\n'.join(rows) + '\n__music__\n' + music,
                encoding='utf-8', newline='\n')
print('Lab SFX: 4 radio static, 18 reverse, 19 left port, 22 right port, 23 delivery; channel 3.')
