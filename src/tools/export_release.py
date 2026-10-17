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
    parser.add_argument('--require-ancestor')
    parser.add_argument('--profile', choices=('full', 'transition', 'transition-no-achievements', 'no-menu'))
    args = parser.parse_args()
    manifest = ROOT / 'src/docs/release-export.json'
    previous = json.loads(manifest.read_text(encoding='utf-8')) if manifest.exists() else {}
    profile = args.profile or previous.get('release_profile', 'full')
    required = args.require_ancestor or previous.get('required_ancestor')
    if required:
        required = subprocess.check_output(
            ['git', 'rev-parse', '--verify', required + '^{commit}'],
            cwd=ROOT, text=True).strip()
        result = subprocess.run(['git', 'merge-base', '--is-ancestor', required, 'HEAD'],
                                cwd=ROOT)
        if result.returncode:
            raise SystemExit(f'Release rejected: current branch does not include {required}.')
    if not args.no_build:
        command = [sys.executable, str(ROOT / 'src/tools/build_game.py'), '--skip-runtime-check']
        if profile != 'full':
            command.append('--release-trim-transition')
        if profile == 'transition-no-achievements':
            command.append('--release-no-achievements')
        if profile == 'no-menu':
            command.append('--release-no-menu')
        subprocess.run(command, cwd=ROOT, check=True)
    if not (args.shrinko8_dir / 'pico_cart.py').is_file():
        parser.error('Provide the Shrinko8 source directory with --shrinko8-dir.')
    sys.path.insert(0, str(args.shrinko8_dir.resolve()))
    from pico_cart import read_cart, write_cart, CartFormat
    from pico_compress import compress_code
    from pico_defs import k_code_size
    from utils import BinaryWriter, BytesIO

    baseline = ROOT / 'src/carts/practice.p8'
    source = baseline if profile == 'full' else ROOT / 'tmp' / (
        'png-release-no-menu' if profile == 'no-menu' else 'png-release-transition-no-achievements' if profile == 'transition-no-achievements'
        else 'png-release-transition') / 'game-build.p8'
    target = ROOT / 'src/carts/practice.p8.png'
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
        'release_profile': profile,
        'source': str(source.relative_to(ROOT)),
        'baseline_cart_sha256': hashlib.sha256(baseline.read_bytes()).hexdigest(),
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
    if required:
        report.update(required_ancestor=required, required_ancestor_verified=True)
    if previous.get('source_sha256') == report['source_sha256']:
        for field in ('diagnostics', 'compression_modes', 'scope_decision_required'):
            if field in previous:
                report[field] = previous[field]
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
