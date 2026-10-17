"""Measure the full cart and attribute its existing PXA bitstream by source region."""
from pathlib import Path
from collections import Counter, defaultdict
import hashlib
import json
import math
import re
import subprocess
import sys
import argparse

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tmp/shrinko8'))
from pico_cart import read_cart
from pico_compress import compress_code, Lz77Entry
from pico_defs import k_code_size, k_rom_size
from utils import BinaryWriter, BytesIO

LITERAL = re.compile(r'"(?:\\.|[^"\\])*"|\[(=*)\[(.*?)\]\1\]', re.S)


def value(match):
    if match[1] is not None:
        return match[2].removeprefix('\n')
    try:
        return json.loads(match[0])
    except json.JSONDecodeError:
        # PICO-8 also accepts display-control escapes such as \^.
        return match[0][1:-1]


def expand_lz(data):
    parts = data.split('~')
    result = parts[0]
    for part in parts[1:]:
        start = len(result) - int(part[:3], 16)
        for i in range(int(part[3:5], 16)):
            result += result[start + i]
        result += part[5:]
    return result


def expand_rle(data):
    data = expand_lz(data)
    return ''.join(data[i + 1] * (int(data[i], 16) + 1) for i in range(0, len(data), 2))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cart',type=Path,default=ROOT/'src/carts/Gravity Lab.p8')
    parser.add_argument('--snapshot-dir',type=Path,default=ROOT/'tmp')
    parser.add_argument('--output',type=Path,default=ROOT/'src/docs/full-cart-byte-breakdown.json')
    args=parser.parse_args()
    source=args.cart.resolve()
    snapshot=args.snapshot_dir.resolve()
    digest = hashlib.sha256(source.read_bytes()).hexdigest()
    cart = read_cart(str(source))
    built=read_cart(str(snapshot/'game-build.p8'))
    if cart.code!=built.code or cart.rom!=built.rom or cart.label.array!=built.label.array:
        raise SystemExit('Cart snapshot differs; select its matching build directory.')
    code = cart.code
    ids = json.loads((snapshot/'game-identifiers.json').read_text())
    literals = list(LITERAL.finditer(code))
    masked = LITERAL.sub(lambda m: ' ' * len(m[0]), code)
    labels = ['native_lua'] * len(code)

    def mark(match, category):
        labels[match.start():match.end()] = [category] * len(match[0])

    for match in literals:
        decoded = value(match)
        category = ('other_packed_programs' if decoded.startswith('$') else
                    'inline_image_streams' if decoded.startswith('!!') else 'other_literals')
        mark(match, category)

    def assignment(name):
        matches = list(re.finditer(r'\b' + re.escape(name) + r'=(?!=)', masked))
        if len(matches) != 1:
            raise ValueError('Ambiguous full-cart assignment: ' + name)
        match = next(m for m in literals if m.start() >= matches[0].end())
        if match.start() - matches[0].end() > 30:
            raise ValueError('Literal assignment changed: ' + name)
        return match

    for name in ('_sb', '_sd'):
        mark(assignment(name), 'script_dictionary')
    for name in ('pixel_alphabet', 'pixel_pairs'):
        mark(assignment(ids.get(name, name)), 'pixel_dictionary')
    mark(assignment(ids.get('calculation_literals', 'calculation_literals')), 'shared_literal_pool')
    forwarding = re.search(r'\bfor d in \w+\(\{', masked)
    if not forwarding:
        raise ValueError('Forwarding payload not found')
    end = masked.index('})', forwarding.end())
    for match in literals:
        if forwarding.end() <= match.start() < end:
            mark(match, 'forwarding_programs')

    class Trace:
        def __init__(self):
            self.costs = defaultdict(float)
            self.position = 0

        def init(self, writer, kind):
            self.writer = writer
            self.previous = writer.bit_position

        def update(self, item):
            current = self.writer.bit_position
            count = item.count if isinstance(item, Lz77Entry) else len(item)
            for category, n in Counter(labels[self.position:self.position + count]).items():
                self.costs[category] += (current - self.previous) * n / count / 8
            self.position += count
            self.previous = current

        def end(self):
            if self.position != len(code):
                raise ValueError('PXA trace did not cover the full code')

    trace = Trace()
    output = BytesIO()
    compress_code(BinaryWriter(output), code, force_compress=True, fail_on_error=False,
                  debug_handler=trace)
    compressed = len(output.getvalue())
    trace.costs['header_and_alignment'] = compressed - sum(trace.costs.values())
    rounded = {key: math.floor(cost) for key, cost in trace.costs.items()}
    for key in sorted(rounded, key=lambda k: trace.costs[k] - rounded[k], reverse=True)[
            :compressed - sum(rounded.values())]:
        rounded[key] += 1
    counts = Counter(labels)
    breakdown = [dict(category=key, source_bytes=counts[key], compressed_attributed_bytes=rounded[key],
                      compressed_share_percent=round(rounded[key] / compressed * 100, 2))
                 for key in sorted(rounded, key=lambda k: rounded[k], reverse=True)]

    alphabet = value(assignment(ids.get('pixel_alphabet', 'pixel_alphabet')))
    pairs = value(assignment(ids.get('pixel_pairs', 'pixel_pairs')))
    lookup = {c: i for i, c in enumerate(alphabet)}
    vocabulary = list('0123456789abcdef~')
    for i in range(0, len(pairs), 2):
        vocabulary.append(vocabulary[lookup[pairs[i]]] + vocabulary[lookup[pairs[i + 1]]])

    def section(text, name):
        return text.split('__' + name + '__\n', 1)[1].split('\n__', 1)[0].strip().splitlines()

    artwork = (ROOT / 'src/data/art.p8data').read_text(encoding='utf-8')
    pixels = {'base_sprites': ''.join(section(artwork, 'gfx'))}
    third_art = (ROOT / 'src/data/level3_art.p8data').read_text(encoding='utf-8')
    pixels['level3_sprites'] = ''.join(section(third_art, 'gfx'))
    third_baked = (ROOT / 'tmp/level3-resources.p8').read_text(encoding='utf-8')
    pixels['level3_baked_sprites'] = ''.join(section(third_baked, 'gfx'))
    full_intermediate = (snapshot/'before-cold.lua').read_text(encoding='utf-8')
    third_runtime = re.search(r'if not third_resources_ready then decode_frame\("([0-9a-f~]+)"',
                              full_intermediate)
    if third_runtime:
        pixels['level3_runtime_sprites'] = expand_rle(third_runtime[1])
    map_bytes = bytes.fromhex(''.join(section(artwork, 'map')[:32])).ljust(4096, b'\0')
    pixels['base_map'] = ''.join(f'{b & 15:x}{b >> 4:x}' for b in map_bytes)
    ending = (ROOT / 'src/carts/walle_eva_creation.p8').read_text(encoding='utf-8')
    pixels['ending_cg'] = ''.join(section(ending, 'gfx')).replace('e', 'f')
    title_data = (ROOT / 'src/data/title_frames.lua').read_text(encoding='utf-8')
    frames = [expand_rle(s) for s in re.findall(r'"([^"\n]+)"', title_data)]
    pixels['title_frame_1'] = frames[0]
    pixels['title_frame_2_delta'] = ''.join(f'{int(a, 16) ^ int(b, 16):x}'
                                           for a, b in zip(*frames))
    achievements = (ROOT / 'src/game/achievements.lua').read_text(encoding='utf-8').splitlines()[1]
    for i, data in enumerate(re.findall(r'"([^"\n]+)"', achievements), 1):
        pixels['achievement_icon_' + str(i)] = expand_rle(data)
    hashes = {hashlib.sha256(data.encode()).hexdigest(): key for key, data in pixels.items()}
    resource_manifest = json.loads((snapshot/'rom-resources.json').read_text())
    streams = []
    for stream in resource_manifest['streams']:
        offset, size = stream['offset'], stream['bytes']
        encoded = ''.join(alphabet[b] for b in cart.rom[offset:offset + size])
        decoded = expand_rle(''.join(vocabulary[lookup[c]] for c in encoded))
        decoded_hash = hashlib.sha256(decoded.encode()).hexdigest()
        streams.append(dict(offset=offset, stored_bytes=size,
                            kind=hashes.get(decoded_hash, 'other_image_stream'),
                            decoded_nibbles=len(decoded), decoded_sha256=decoded_hash))
    allocation = [dict(category='packed_image_map_resources', bytes=0x3100),
                  dict(category='sfx', bytes=0x1100), dict(category='music_patterns', bytes=0x100)]
    for row in allocation:
        row['rom_share_percent'] = round(row['bytes'] / k_rom_size * 100, 2)
    profiles = json.loads((ROOT / 'src/docs/release-export.json').read_text()).get('profiles',[])
    for profile in profiles:
        profile['full_share_percent'] = round(profile['compressed_bytes'] / compressed * 100, 2)
        profile['saved_vs_full'] = compressed - profile['compressed_bytes']
    report = dict(full_cart=str(source.relative_to(ROOT)), full_cart_sha256=digest,
                  pico8_code_bytes=len(code), utf8_p8_file_bytes=source.stat().st_size,
                  compressed_code_bytes=compressed, compressed_code_limit=k_code_size,
                  compressed_over_limit=compressed - k_code_size,
                  compressed_source_breakdown=breakdown,
                  attribution_method='PXA emitted-bit cost allocated over the source positions covered '
                                     'by each literal or match; rounded category totals sum to the '
                                     'full stream. This is attribution, not independent deletion savings.',
                  rom_allocated_bytes=k_rom_size, rom_allocation=allocation,
                  packed_resources_used_bytes=resource_manifest['bytes'], rom_streams=streams,
                  cart_format_capacity=0x8000, label_code_bytes=0,
                  profiles_vs_full=profiles, runtime_tests_run=False)
    if sum(row['source_bytes'] for row in breakdown) != len(code):
        raise ValueError('Source attribution total differs')
    if sum(row['compressed_attributed_bytes'] for row in breakdown) != compressed:
        raise ValueError('Compressed attribution total differs')
    target = args.output
    target.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
