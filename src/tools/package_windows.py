"""Build a local-use single EXE containing the full PICO-8 runtime and cart."""
from pathlib import Path
import argparse
import hashlib
import os
import subprocess
import sys
import zipfile
import uuid

ROOT = Path(__file__).resolve().parents[2]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--fresh', action='store_true', help='Use a new empty local save directory')
    parser.add_argument('--cart', type=Path)
    parser.add_argument('--runtime', type=Path)
    parser.add_argument('--output', type=Path, default=ROOT / 'dist/ReverseGravityLab.exe')
    args = parser.parse_args()
    if args.cart is None:
        subprocess.run([sys.executable, str(ROOT / 'src/tools/build_game.py'),
                    '--skip-runtime-check'], cwd=ROOT, check=True)
    runtime = Path(os.environ.get('PICO8_EXE', ROOT / 'pico-8/pico8.exe')).resolve().parent
    if args.runtime:
        runtime = args.runtime.resolve()
    cart = (args.cart or ROOT / 'src/carts/Gravity Lab.p8').resolve()
    staging = ROOT / 'tmp/windows-package'
    staging.mkdir(parents=True, exist_ok=True)
    payload = staging / 'payload.zip'
    with zipfile.ZipFile(payload, 'w', zipfile.ZIP_DEFLATED) as archive:
        if args.fresh:
            archive.comment = uuid.uuid4().hex.encode('ascii')
        for name in ('pico8.exe', 'pico8.dat', 'SDL2.dll', 'license.txt'):
            archive.write(runtime / name, name)
        archive.write(cart, 'game.p8')
        archive.writestr('ants_directory.p8', 'pico-8 cartridge // http://www.pico-8.com\nversion 43\n__gfx__\n' + '0' * 128 + '\n')
    version = hashlib.sha256(payload.read_bytes()).hexdigest()[:20]
    source = staging / 'Launcher.cs'
    source.write_text(r'''
using System;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Windows.Forms;
class Launcher {
    [StructLayout(LayoutKind.Sequential)] struct Pad {
        public ushort buttons; public byte leftTrigger, rightTrigger;
        public short lx, ly, rx, ry;
    }
    [StructLayout(LayoutKind.Sequential)] struct PadState { public uint packet; public Pad pad; }
    [DllImport("xinput1_4.dll", EntryPoint="XInputGetState")] static extern uint ReadPad(uint index, out PadState state);
    [DllImport("xinput9_1_0.dll", EntryPoint="XInputGetState")] static extern uint ReadLegacyPad(uint index, out PadState state);
    [StructLayout(LayoutKind.Sequential)] struct MouseInput {
        public int x,y; public uint data,flags,time; public UIntPtr extra;
    }
    [StructLayout(LayoutKind.Sequential)] struct KeyInput {
        public ushort key,scan; public uint flags,time; public UIntPtr extra;
    }
    [StructLayout(LayoutKind.Explicit)] struct InputUnion {
        [FieldOffset(0)] public MouseInput mouse;
        [FieldOffset(0)] public KeyInput keyboard;
    }
    [StructLayout(LayoutKind.Sequential)] struct Input { public uint type; public InputUnion data; }
    [DllImport("user32.dll", SetLastError=true)] static extern uint SendInput(uint count, Input[] inputs, int size);
    [DllImport("user32.dll")] static extern uint MapVirtualKey(uint code, uint type);
    static byte[] mappedKeys = { 0x41, 0x44, 0x57, 0x53, 0x20, 0x46, 0x50 };
    static bool[] heldKeys = new bool[7];
    static bool legacyPad;
    static void ReleasePad() { SetPad(new bool[7]); }
    static void SetPad(bool[] down) {
        for (int i=0; i<down.Length; i++) if (down[i]!=heldKeys[i]) {
            var input = new Input();
            input.type=1;
            input.data.keyboard.scan=(ushort)MapVirtualKey(mappedKeys[i], 0);
            input.data.keyboard.flags=8u | (down[i] ? 0u : 2u);
            if (SendInput(1, new Input[] { input }, Marshal.SizeOf(typeof(Input)))==1)
                heldKeys[i]=down[i];
        }
    }
    static void PollPad() {
        uint foreground;
        GetWindowThreadProcessId(GetForegroundWindow(), out foreground);
        if (foreground!=gameId) { ReleasePad(); return; }
        PadState state = new PadState();
        bool connected=false;
        for (uint i=0; i<4; i++) {
            uint result;
            try { result=legacyPad ? ReadLegacyPad(i, out state) : ReadPad(i, out state); }
            catch (DllNotFoundException) { legacyPad=true; result=ReadLegacyPad(i, out state); }
            if (result==0) { connected=true; break; }
        }
        if (!connected) { ReleasePad(); return; }
        ushort b=state.pad.buttons;
        SetPad(new bool[] {
            (b&4)!=0 || state.pad.lx < -16000,
            (b&8)!=0 || state.pad.lx > 16000,
            (b&(1|0x2000))!=0 || state.pad.ly > 16000,
            (b&(2|0x8000))!=0 || state.pad.ly < -16000,
            (b&0x1000)!=0, (b&0x4000)!=0, (b&0x10)!=0
        });
    }
    delegate IntPtr KeyboardHook(int code, IntPtr message, IntPtr data);
    static KeyboardHook callback = FilterEscape;
    static IntPtr hook;
    static uint gameId;
    [DllImport("user32.dll", SetLastError=true)] static extern IntPtr SetWindowsHookEx(int id, KeyboardHook callback, IntPtr module, uint thread);
    [DllImport("user32.dll")] static extern bool UnhookWindowsHookEx(IntPtr value);
    [DllImport("user32.dll")] static extern IntPtr CallNextHookEx(IntPtr value, int code, IntPtr message, IntPtr data);
    [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr window, out uint process);
    [DllImport("kernel32.dll", CharSet=CharSet.Auto)] static extern IntPtr GetModuleHandle(string name);
    static IntPtr FilterEscape(int code, IntPtr message, IntPtr data) {
        if (code >= 0 && Marshal.ReadInt32(data) == 0x1b) {
            uint foreground;
            GetWindowThreadProcessId(GetForegroundWindow(), out foreground);
            if (foreground == gameId) return new IntPtr(1);
        }
        return CallNextHookEx(hook, code, message, data);
    }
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
            string home = Path.Combine(root, "userdata");
            Directory.CreateDirectory(home);
            var start = new ProcessStartInfo(Path.Combine(root, "pico8.exe"), "-windowed 0 -home \"" + home + "\" -root_path \"" + root + "\" -run game.p8");
            start.WorkingDirectory = root;
            start.UseShellExecute = false;
            using (var game = Process.Start(start)) {
                gameId = (uint)game.Id;
                hook = SetWindowsHookEx(13, callback, GetModuleHandle(null), 0);
                if (hook == IntPtr.Zero) {
                    game.Kill();
                    throw new System.ComponentModel.Win32Exception(Marshal.GetLastWin32Error(), "Cannot disable Escape in the game window.");
                }
                try {
                    while (!game.HasExited) { Application.DoEvents(); PollPad(); System.Threading.Thread.Sleep(10); }
                    return game.ExitCode;
                } finally { ReleasePad(); UnhookWindowsHookEx(hook); }
            }
        } catch (Exception error) {
            MessageBox.Show(error.Message, "Reverse Gravity Lab", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }
}
'''.replace('VERSION', version), encoding='utf-8')
    from PIL import Image
    palette = ['000000','1d2b53','7e2553','008751','ab5236','5f574f','c2c3c7','fff1e8',
               'ff004d','ffa300','ffec27','00e436','29adff','83769c','ff77a8','ffccaa']
    rows = cart.read_text(encoding='utf-8-sig').split('__label__\n')[1].split('__')[0].strip().splitlines()
    cover = Image.new('RGB', (128, 128))
    cover.putdata([tuple(bytes.fromhex(palette[int(pixel, 16)])) for row in rows for pixel in row])
    icon = staging / 'game.ico'
    cover.resize((256, 256), Image.Resampling.NEAREST).save(icon, sizes=[(16,16),(32,32),(48,48),(128,128),(256,256)])
    cover.resize((512,512), Image.Resampling.NEAREST).save(ROOT / 'dist/game-icon.png')
    output = args.output.resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    compiler = Path(os.environ['WINDIR']) / 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
    subprocess.run([str(compiler), '/nologo', '/target:winexe', '/optimize+', f'/win32icon:{icon}',
                    '/reference:System.IO.Compression.dll', '/reference:System.Windows.Forms.dll',
                    f'/resource:{payload},payload', f'/out:{output}', str(source)], check=True)
    print(f'Packaged: {output} ({output.stat().st_size:,} bytes)')


if __name__ == '__main__':
    main()
