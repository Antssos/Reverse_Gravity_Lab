"""Export an explicitly selected release after all capacity and round-trip checks."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
import sys
from cart_capacity import load_codec, measure
from check_cart import token_count

ROOT = Path(__file__).resolve().parents[2]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--no-build', action='store_true')
    parser.add_argument('--shrinko8-dir', type=Path, default=ROOT / 'tmp/shrinko8')
    parser.add_argument('--require-ancestor')
    parser.add_argument('--profile', choices=('full', 'png'), required=True)
    args = parser.parse_args()
    read_cart, write_cart, CartFormat = load_codec(args.shrinko8_dir)
    baseline = ROOT / 'src/carts/Gravity Lab.p8'
    work = ROOT / 'tmp' / ('png-release' if args.profile == 'png' else 'png-release-full')
    work.mkdir(parents=True, exist_ok=True)
    build_report_path = work / 'build-report.json'
    if not args.no_build:
        build_report_path.unlink(missing_ok=True)
        command = [sys.executable, str(ROOT / 'src/tools/build_game.py'),
                   '--skip-runtime-check', '--candidate-only', '--candidate-dir=' + str(work)]
        if args.profile == 'png': command.append('--png-release')
        result = subprocess.run(command, cwd=ROOT,env={**os.environ,'SHRINKO8_DIR':str(args.shrinko8_dir.resolve())})
        if result.returncode:
            rejected=json.loads(build_report_path.read_text(encoding='utf-8')) if build_report_path.exists() else {}
            if rejected.get('status')!='capacity_exceeded':
                raise SystemExit('Candidate build failed before completing its static audits.')
    source = work / 'game-build.p8'
    if not source.is_file() or not build_report_path.is_file():
        raise SystemExit('Build the selected profile before using --no-build.')
    build_report = json.loads(build_report_path.read_text(encoding='utf-8'))
    if args.profile=='png' and (build_report.get('edition')!='original-core-pruned' or
                               not build_report.get('preservation',{}).get('protected_functions_exact')):
        raise SystemExit('PNG candidate rejected: original maps, mechanics and UI preservation report required.')
    if args.profile=='png' and build_report.get('ordered_removals')!=['menu','save','achievements','level4_to_5_scene','martius','dialogue_story','all_presentations_and_level1_drone']:
        raise SystemExit('PNG candidate rejected: the requested removals and complete cinematic removal must be applied in order.')
    digest = hashlib.sha256(source.read_bytes()).hexdigest()
    if build_report.get('source_sha256') != digest or build_report.get('release_profile') != args.profile:
        raise SystemExit('Candidate differs from its build report or selected profile.')
    required = args.require_ancestor
    if required:
        required = subprocess.check_output(['git','rev-parse','--verify',required+'^{commit}'],cwd=ROOT,text=True).strip()
        subprocess.run(['git','merge-base','--is-ancestor',required,'HEAD'],cwd=ROOT,check=True)
    capacity = measure(source, args.shrinko8_dir)
    tokens, _ = token_count(source, work)
    capacity.update(tokens=tokens, token_limit=8192)
    fits = tokens <= 8192 and capacity['characters'] <= 65535 and not capacity['compressed_over_limit']
    report = {
        'source_commit': subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip(),
        'source_sha256': digest, 'baseline_cart_sha256': hashlib.sha256(baseline.read_bytes()).hexdigest(),
        'source': str(source.relative_to(ROOT)), 'release_profile': args.profile,
        'requested_format': 'single BBS p8.png', 'status': 'exporting' if fits else 'capacity_exceeded',
        **capacity, 'runtime_tests_run': build_report.get('runtime_tests_run',False),
        'gameplay_launched': build_report.get('gameplay_launched',False),
        'persistent_save': build_report['persistent_save'],
        'removed_features': build_report['removed_features'], 'codecs': build_report['codecs'],
        'program_reference_audit': build_report['program_reference_audit'],
        'source_resource_round_trip': build_report['source_resource_round_trip'],
    }
    for field in ('edition', 'retained_features', 'roof_resources', 'implementation_sha256', 'preservation', 'ending_cg_resolution','ordered_removals','construction_checks','graphics_reduction','startup_validation'):
        if field in build_report: report[field] = build_report[field]
    report['source_tree_dirty'] = bool(subprocess.check_output(['git','status','--porcelain'],cwd=ROOT,text=True).strip())
    if required: report.update(required_ancestor=required, required_ancestor_verified=True)
    manifest = ROOT / 'src/docs/release-export.json'
    def write_report():
        manifest.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    if not fits:
        if args.profile=='png' and tokens<=8192 and capacity['characters']<=65535:
            review=ROOT/'src/carts/archive/png-original-preserved.p8'
            review.write_bytes(source.read_bytes())
            report.update(review_candidate=str(review.relative_to(ROOT)),review_candidate_sha256=digest,
                          review_candidate_is_png=False)
        write_report()
        raise SystemExit(f"PNG export blocked: {capacity['compressed_bytes']}/{capacity['compressed_limit']} compressed bytes, "
                         f"{tokens}/8192 tokens, {capacity['characters']}/65535 characters. Previous releases preserved.")
    cart = read_cart(str(source))
    candidate = work / 'Gravity Lab.p8.png'
    write_cart(str(candidate), cart, CartFormat.png)
    restored = read_cart(str(candidate))
    if restored.code != cart.code or restored.rom != cart.rom or restored.label.array != cart.label.array:
        report['status'] = 'round_trip_failed'
        write_report()
        raise SystemExit('PNG export rejected: code, ROM or cover round-trip differs.')
    target = ROOT / 'src/carts/Gravity Lab.p8.png'
    data = candidate.read_bytes()
    staged = target.with_suffix('.png.building')
    staged.write_bytes(data)
    staged.replace(target)
    report.update(status='exported', output=str(target.relative_to(ROOT)),
                  output_sha256=hashlib.sha256(data).hexdigest(), exact_code_rom_label_round_trip=True)
    write_report()
    print(f"Exported {target}: {capacity['compressed_bytes']}/{capacity['compressed_limit']} compressed bytes.")


if __name__ == '__main__':
    main()
