"""Shorten internal names consistently in Lua and generated expression records."""
import re,collections,string,itertools
RESERVED=set('and break do else elseif end false for function goto if in local nil not or repeat return then true until while _ENV _init _update _draw self all pairs ipairs add del deli foreach type tostr tonum sub split ord chr printh print assert select unpack setmetatable getmetatable rawget rawset next cocreate coresume costatus yield _G abs min max mid flr ceil sqrt sin cos atan2 rnd srand sgn band bor bxor bnot shl shr lshr rotl rotr btn btnp stat time t flip stop run load save reload serial extcmd camera cls clip color pal palt fillp cursor print spr sspr map mget mset fget fset sget sset pget pset rect rectfill circ circfill oval ovalfill line tline music sfx peek peek2 peek4 poke poke2 poke4 memcpy memset menuitem cartdata dget dset trace bit len set'.split())
def pack(code):
 parts=re.split(r'("(?:\\.|[^"\\])*")',code)
 counts=collections.Counter(re.findall(r'\b[A-Za-z_]\w*\b',''.join(parts[::2])))
 literal_words={text[1:-1] for text in parts[1::2] if re.fullmatch(r'"[A-Za-z_]\w*"',text)}
 used=set(counts)|RESERVED;aliases={}
 candidates=itertools.chain(string.ascii_letters,(a+b for a in string.ascii_lowercase for b in string.ascii_letters))
 for name,n in counts.most_common():
  if len(name)<=2 or name in RESERVED or name in literal_words or any(name.startswith(p) and name[len(p):].isdigit() for p in literal_words):continue
  alias=next(v for v in candidates if v not in used);used.add(alias);aliases[name]=alias
 pattern=re.compile(r'\b('+'|'.join(map(re.escape,aliases))+r')\b')
 for i,text in enumerate(parts):
  if i%2 and re.match(r'"!?[A-Za-z_]\w*:',text) and not re.match(r'"[sicrvjw]:',text):
   # Record values such as step:span mean the literal string "pan".
   # They can coincide with a Lua local name (span) and must stay unchanged.
   parts[i]=re.sub(r'(?P<prefix>^"!?|\|)(?P<key>[A-Za-z_]\w*)(?=:)',lambda m:m['prefix']+aliases.get(m['key'],m['key']),text)
  elif not i%2 or re.match(r'"(?:[0-6]\||[sicrvjw]:)',text):
   parts[i]=pattern.sub(lambda m:aliases[m[0]],text)
 return ''.join(parts),aliases
