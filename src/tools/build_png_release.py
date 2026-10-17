"""Build the compact five-chapter edition without launching gameplay."""
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys

from audit_resources import audit
from cart_capacity import load_codec, measure
from check_cart import token_count
from pack_pixels import helpers, compact
from rom_resources import bootstrap, pack
from pack_level3_resources import rle, compress
from radio_audio import with_scan
from ending_audio import with_ending_theme

ROOT = Path(__file__).resolve().parents[2]
HEADER = 'pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'

DECODER = '''
function unpack_text(data)
 local pieces=split(data,"~",false) data=pieces[1]
 for i=2,#pieces do
  local p=pieces[i] local start=#data-tonum("0x"..sub(p,1,3))+1
  local count=tonum("0x"..sub(p,4,5)) local piece=sub(data,start)
  while count>0 do data..=sub(piece,1,min(count,#piece)) count-=#piece end
  data..=sub(p,6)
 end
 return data
end
function decode_frame(data,dest,size)
 if sub(data,1,4)=="ROM:" then data=resource_data(data) end
 if sub(data,1,2)=="!!" then data=unpack_pixels(data) end
 data=unpack_text(data) memset(dest,0,size)
 local pos=0
 for i=1,#data,2 do
  local byte=tonum("0x"..sub(data,i,i+1))
  local count,c=flr(byte/16)+1,byte%16
  for j=1,count do
   local addr=dest+flr(pos/2)
   poke(addr,bxor(peek(addr),shl(c,pos%2*4))) pos+=1
  end
 end
end
'''


def build():
    work_arg = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--candidate-dir=')), '')
    work = Path(work_arg).resolve() if work_arg else ROOT / 'tmp/png-release'
    if not work.is_relative_to(ROOT / 'tmp'):
        raise SystemExit('Candidate directory must be inside workspace tmp/')
    work.mkdir(parents=True, exist_ok=True)
    for name, flags in (('build_industrial.py', []), ('build_ending_assets.py', []), ('bake_titles.py', []),
                        ('build_level3.py', ['--resources-only'])):
        subprocess.run([sys.executable, str(ROOT / 'src/tools' / name), *flags], cwd=ROOT, check=True)
    codec_dir = Path(os.environ.get('SHRINKO8_DIR', ROOT / 'tmp/shrinko8')).resolve()
    read_cart, _, _ = load_codec(codec_dir)
    roof = read_cart(str(ROOT / 'tmp/level3-resources.p8'))
    art = (ROOT / 'src/data/art.p8data').read_text(encoding='utf-8')
    # Match the normal builder's baked map while retaining its editable assets.
    before, body = art.split('__map__\n')
    rows, label = body.split('__label__\n')
    rows = rows.strip().splitlines()
    roof_rows = (ROOT / 'src/data/level3_art.p8data').read_text().split('__map__\n')[1].split('\n__')[0].strip().splitlines()
    for i in range(24):
        rows[i] = rows[i][:96] + roof_rows[i][:64] + rows[i][160:]
    art = before + '__map__\n' + '\n'.join(rows) + '\n__label__\n' + label
    (ROOT / 'src/data/art.p8data').write_text(art, encoding='utf-8')
    source = (ROOT / 'src/game/png_release.lua').read_text(encoding='utf-8')
    source += '\n' + bootstrap(art) + '\n' + DECODER
    source += '\n' + (ROOT / 'src/data/ending_assets.lua').read_text(encoding='utf-8')
    title_frames = re.findall(r'"([0-9a-f~]+)"', (ROOT / 'src/data/title_frames.lua').read_text())
    source += '\nfunction load_title()\n decode_frame('+json.dumps(compress(title_frames[0]))+',0x8000,0x2000)\nend\n'
    roof_streams = {}
    title = title_frames[0]
    extra_sources = {'title_frame': ''.join(title[i+1]*(int(title[i],16)+1) for i in range(0,len(title),2))}
    source += '\nfunction load_roof()\n'
    for name, address, size in (('roof_sprites', 0, 0x2000), ('roof_map', 0x2000, 0x1000),
                                ('roof_audio', 0x3100, 0x1200)):
        data = bytes(roof.rom[address:address+size])
        pixels = ''.join(f'{b & 15:x}{b >> 4:x}' for b in data)
        extra_sources[name] = pixels
        roof_streams[name] = {'bytes': size, 'sha256': hashlib.sha256(data).hexdigest()}
        source += f' decode_frame({json.dumps(rle(pixels))},{address},{size})\n'
    source += 'end\n'
    source = helpers(source) + '\n' + source
    source = compact(source, 'decode_frame')
    source, art, resources = pack(source, art)
    audio = with_ending_theme(with_scan((ROOT / 'src/data/audio.p8data').read_text()))
    raw = work / 'compact-source.p8'
    raw.write_text(HEADER + source + '\n' + art + '\n' + audio, encoding='utf-8')
    candidate = work / 'game-build.p8'
    # Retain global names and record keys. No string-based VM or external cart.
    subprocess.run([sys.executable, str(codec_dir / 'shrinko8.py'), str(raw), str(candidate),
                    '--minify-safe-only', '--no-minify-rename'], cwd=ROOT, check=True)
    ids = work / 'compact-identifiers.json'
    ids.write_text('{}', encoding='utf-8')
    resource_audit = audit(candidate, ids, include_menu=False, extra_sources=extra_sources)
    before, after = read_cart(str(raw)), read_cart(str(candidate))
    if before.rom != after.rom or before.label.array != after.label.array:
        raise ValueError('Minification changed ROM or cover')
    tokens, _ = token_count(candidate, work)
    capacity = measure(candidate, codec_dir)
    capacity.update(tokens=tokens, token_limit=8192)
    fits = tokens <= 8192 and capacity['characters'] <= 65535 and not capacity['compressed_over_limit']
    report = {
        'candidate': str(candidate.relative_to(ROOT)),
        'source_sha256': hashlib.sha256(candidate.read_bytes()).hexdigest(),
        'implementation_sha256': {name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in
                                  ('src/game/png_release.lua', 'src/tools/build_png_release.py',
                                   'src/tools/build_game.py', 'src/tools/audit_resources.py')},
        'release_profile': 'png', 'edition': 'compact-five-chapter',
        'capacity': capacity, 'persistent_save': False,
        'program_reference_audit': {'mode': 'native_lua', 'packed_programs': 0},
        'source_resource_round_trip': resource_audit, 'rom_resources': resources,
        'roof_resources': roof_streams,
        'codecs': {'scripts': 'native_lua', 'images': 'lossless_rom_dictionary', 'minifier': 'safe_no_rename'},
        'removed_features': ['custom_menu', 'achievement_ui', 'persistent_save', 'full_size_level_layouts',
                             'long_cinematics', 'full_dialogue', 'original_fifth_phase_choreography'],
        'retained_features': ['five_chapters', 'three_endings', 'battery_collection', 'gravity_flip',
                              'gift_choices', 'capacity_upgrade', 'elastic_casing', 'deployment_mech',
                              'collector_drone', 'two_boss_combat_phases', 'moving_platforms',
                              'bombs', 'warning_laser', 'original_base_art', 'original_roof_art', 'original_title',
                              'original_portraits', 'original_ending_cg', 'original_base_audio', 'original_roof_audio', 'credits'],
        'runtime_tests_run': False, 'gameplay_launched': False,
        'status': 'built' if fits else 'capacity_exceeded',
    }
    (work / 'build-report.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    print(f"Compact PNG capacity: {tokens}/8192 tokens, {capacity['characters']}/65535 characters, "
          f"{capacity['compressed_bytes']}/15616 compressed bytes.", flush=True)
    if not fits:
        raise SystemExit('Compact PNG capacity exceeded; previous releases preserved.')
    return report


if __name__ == '__main__':
    build()
