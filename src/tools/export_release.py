"""Export a complete PNG cart only when it fits and round-trips exactly."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--no-build', action='store_true')
    parser.add_argument('--shrinko8-dir', type=Path, default=ROOT / 'tmp/shrinko8')
    args = parser.parse_args()
    if not args.no_build:
        subprocess.run([sys.executable, str(ROOT / 'src/tools/build_game.py'),
                        '--skip-runtime-check'], cwd=ROOT, check=True)
    if not (args.shrinko8_dir / 'pico_cart.py').is_file():
        parser.error('Provide the Shrinko8 source directory with --shrinko8-dir.')
    sys.path.insert(0, str(args.shrinko8_dir.resolve()))
    from pico_cart import read_cart, write_cart, CartFormat
    from pico_compress import compress_code
    from pico_defs import k_code_size
    from utils import BinaryWriter, BytesIO

    source = ROOT / 'src/carts/practice.p8'
    target = source.with_suffix('.p8.png')
    cart = read_cart(str(source))
    output = BytesIO()
    compress_code(BinaryWriter(output), cart.code, force_compress=True,
                  fail_on_error=False)
    size = len(output.getvalue())
    report = {
        'source_commit': subprocess.check_output(
            ['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
        'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
        'requested_format': 'single BBS p8.png',
        'status': 'capacity_exceeded' if size > k_code_size else 'exporting',
        'cover': 'finished REVERSE title artwork without F Continue overlay',
        'compressed_bytes': size,
        'compressed_limit': k_code_size,
        'characters': len(cart.code),
        'runtime_tests_run': False,
        'compressor': 'Shrinko8',
        'compressor_commit': subprocess.check_output(
            ['git', '-C', str(args.shrinko8_dir), 'rev-parse', 'HEAD'],
            text=True).strip(),
    }
    manifest = ROOT / 'src/docs/release-export.json'
    if size > k_code_size:
        manifest.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
        raise SystemExit(f'PNG export blocked: {size}/{k_code_size} compressed bytes. '
                         'No release PNG was produced.')
    candidate = ROOT / 'tmp/release-candidate.p8.png'
    write_cart(str(candidate), cart, CartFormat.png)
    restored = read_cart(str(candidate))
    if restored.code != cart.code or restored.rom != cart.rom:
        raise SystemExit('PNG export rejected: code or ROM round-trip differs.')
    if restored.label.array != cart.label.array:
        raise SystemExit('PNG export rejected: title cover round-trip differs.')
    data = candidate.read_bytes()
    target.write_bytes(data)
    report.update(status='exported', output=str(target.relative_to(ROOT)),
                  output_sha256=hashlib.sha256(data).hexdigest(),
                  exact_code_rom_label_round_trip=True)
    manifest.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    print(f'Exported {target}: {size}/{k_code_size} compressed bytes.')


if __name__ == '__main__':
    main()
