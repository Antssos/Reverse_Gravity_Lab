"""Embed the ending theme in free base-bank slots, restored only at the ending."""
from pathlib import Path


def with_ending_theme(audio):
    source = Path(__file__).resolve().parents[2] / 'music/stay-house/stay_house_theme_3ch.p8'
    theme = source.read_text(encoding='utf-8-sig')
    prefix, body = audio.split('__sfx__\n', 1)
    sounds, patterns = body.split('__music__\n', 1)
    sounds = sounds.strip().splitlines()
    patterns = patterns.strip().splitlines()
    incoming = theme.split('__sfx__\n', 1)[1].split('__music__\n', 1)
    notes = incoming[0].strip().splitlines()
    song = incoming[1].strip().splitlines()
    slots = [3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
    used = {int(row.split()[1][i:i+2], 16) for row in patterns for i in range(0, 8, 2)}
    # Waveforms 8..15 indirectly use SFX 0..7 as custom instruments.
    instruments = {int(row[8 + n * 5 + 2], 16) - 8
                   for row in sounds for n in range(32)
                   if int(row[8 + n * 5 + 2], 16) >= 8}
    assert not (used | instruments).intersection(slots)
    assert len(notes) == len(slots) and len(patterns) == 19
    for index, row in zip(slots, notes):
        sounds[index] = row
    for row in song:
        flag, channels = row.split()
        ids = [int(channels[i:i+2], 16) for i in range(0, 8, 2)]
        channels = ''.join(f'{slots[n]:02x}' if n < 64 else f'{n:02x}' for n in ids)
        patterns.append(flag + ' ' + channels)
    return prefix + '__sfx__\n' + '\n'.join(sounds) + '\n__music__\n' + '\n'.join(patterns) + '\n'
