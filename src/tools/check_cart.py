"""Ask native PICO-8 for the token count of the exact complete cartridge."""
from pathlib import Path
import re, subprocess

ROOT=Path(__file__).resolve().parents[2]

def token_count(path,workdir=None):
    text=Path(path).read_text(encoding='utf-8-sig')
    lua=text.split('__lua__\n',1)[1].split('\n__gfx__',1)[0]
    # String contents do not affect tokens; stripping them prevents the separate
    # 65535-character limit from masking the native token-limit diagnostic.
    probe=re.sub(r'\[(=*)\[.*?\]\1\]|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'', '""', lua, flags=re.S)
    probe+='\n'+'q=0\n'*3000  # Always exceeds the limit: 9000 native tokens.
    workdir=Path(workdir) if workdir else ROOT/'tmp'
    workdir.mkdir(parents=True,exist_ok=True)
    cart=workdir/'token-count.p8'
    cart.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+probe,encoding='utf-8')
    proc=subprocess.Popen([str(ROOT/'pico-8/pico8.exe'),'-x',str(cart)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    try:
        out=proc.communicate(timeout=2)[0]
    except subprocess.TimeoutExpired:
        proc.kill(); out=proc.communicate()[0]
    log=out.decode(errors='replace')
    (workdir/'token-count-output.txt').write_text(log,encoding='utf-8')
    match=re.search(r'(\d+)\s*/\s*8192\s+tokens',log)
    if not match:raise RuntimeError('Native token count unavailable: '+log)
    return int(match[1])-9000, len(lua)

if __name__=='__main__':
    import sys
    path=Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'src/carts/practice.p8'
    count,chars=token_count(path)
    print(f'{path.name}: {count}/8192 tokens, {chars}/65535 characters')
    if count>8192 or chars>65535:raise SystemExit(1)
