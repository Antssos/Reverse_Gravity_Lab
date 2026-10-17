"""Build a local-use single EXE containing the full PICO-8 runtime and cart."""
from pathlib import Path
import hashlib
import os
import subprocess
import sys
import zipfile

ROOT = Path(__file__).resolve().parents[2]


def main():
    subprocess.run([sys.executable, str(ROOT / 'src/tools/build_game.py'),
                    '--skip-runtime-check'], cwd=ROOT, check=True)
    runtime = Path(os.environ.get('PICO8_EXE', ROOT / 'pico-8/pico8.exe')).resolve().parent
    staging = ROOT / 'tmp/windows-package'
    staging.mkdir(parents=True, exist_ok=True)
    payload = staging / 'payload.zip'
    with zipfile.ZipFile(payload, 'w', zipfile.ZIP_DEFLATED) as archive:
        for name in ('pico8.exe', 'pico8.dat', 'SDL2.dll', 'license.txt'):
            archive.write(runtime / name, name)
        archive.write(ROOT / 'src/carts/practice.p8', 'game.p8')
    version = hashlib.sha256(payload.read_bytes()).hexdigest()[:20]
    source = staging / 'Launcher.cs'
    source.write_text(r'''
using System;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Reflection;
using System.Windows.Forms;
class Launcher {
    [STAThread] static int Main() {
        try {
            string root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "ReverseGravityLab", "VERSION");
            string ready = Path.Combine(root, "ready");
            using (var gate = new System.Threading.Mutex(false, "Local\\ReverseGravityLab_VERSION")) {
                try { gate.WaitOne(); } catch (System.Threading.AbandonedMutexException) {}
                try {
                    if (!File.Exists(ready)) {
                        Directory.CreateDirectory(root);
                        using (var stream = Assembly.GetExecutingAssembly().GetManifestResourceStream("payload"))
                        using (var zip = new ZipArchive(stream, ZipArchiveMode.Read)) {
                            foreach (var entry in zip.Entries) {
                                using (var input = entry.Open())
                                using (var output = File.Create(Path.Combine(root, entry.Name))) input.CopyTo(output);
                            }
                        }
                        File.WriteAllText(ready, "VERSION");
                    }
                } finally { gate.ReleaseMutex(); }
            }
            var start = new ProcessStartInfo(Path.Combine(root, "pico8.exe"), "-windowed 1 -width 640 -height 640 -run game.p8");
            start.WorkingDirectory = root;
            start.UseShellExecute = false;
            using (var game = Process.Start(start)) { game.WaitForExit(); return game.ExitCode; }
        } catch (Exception error) {
            MessageBox.Show(error.Message, "Reverse Gravity Lab", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }
}
'''.replace('VERSION', version), encoding='utf-8')
    output = ROOT / 'dist/ReverseGravityLab.exe'
    output.parent.mkdir(exist_ok=True)
    compiler = Path(os.environ['WINDIR']) / 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
    subprocess.run([str(compiler), '/nologo', '/target:winexe', '/optimize+',
                    '/reference:System.IO.Compression.dll', '/reference:System.Windows.Forms.dll',
                    f'/resource:{payload},payload', f'/out:{output}', str(source)], check=True)
    print(f'Packaged: {output} ({output.stat().st_size:,} bytes)')


if __name__ == '__main__':
    main()
