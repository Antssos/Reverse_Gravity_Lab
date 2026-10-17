from pathlib import Path
import subprocess
root=Path.cwd();source=(root/'src/game/ending_presentation.lua').read_text(encoding='utf8')
helper=source[source.index('function ending_title('):source.index('function ending_reveal(')]
fixture='''
function _init()
 for name in all({"Luna","Terra","Sol"}) do
  ending=name
  for at=0,8191 do poke(0x8000+at,at%256) end
  memcpy(0x6000,0x8000,8192) ending_title(12,13) memcpy(0xa000,0x6000,8192)
  memcpy(0x6000,0x8000,8192) ending_title(12,13) memcpy(0x8000,0x6000,8192)
  cls(0) memcpy(0x6000,0x8000,8192)
  for at=0,8191 do assert(peek(0x6000+at)==peek(0xa000+at),"ending title pixels changed") end
 end
 printh("PASS cached titles identical for Luna Terra Sol") extcmd("shutdown")
end
'''
path=root/'tmp/audit-ending-cache.p8';path.write_text('pico-8 cartridge // http://www.pico-8.com\nversion 43\n__lua__\n'+helper+fixture,encoding='utf8')
r=subprocess.run([str(root/'pico-8/pico8.exe'),'-x',str(path)],capture_output=True,timeout=30,creationflags=0x08000000)
log=(r.stdout+r.stderr).decode(errors='replace');print(log)
(root/'tmp/audit-ending-cache.log').write_text(log,encoding='utf8');assert 'PASS cached titles identical' in log
