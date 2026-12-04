# Post-process bundle.js: store the embedded OpenSCAD WASM gzip-compressed and gunzip it in the browser (DecompressionStream).
# Shrinks the single-file app from ~11.5 MB to ~4-5 MB. Usage: python3 shrink_wasm.py bundle.js
import re, sys, base64, gzip
p = sys.argv[1]; b = open(p).read()
m = re.search(r'[A-Za-z0-9+/=]{100000,}', b); assert m, "wasm literal not found (already shrunk?)"
raw = base64.b64decode(m.group(0)); assert raw[:4] == b'\0asm'
gz = base64.b64encode(gzip.compress(raw, 9, mtime=0)).decode()
b = b[:m.start()] + gz + b[m.end():]
pat = re.compile(r'else\{var (\w+)=globalThis\.atob\((\w+)\),(\w+)=\1\.length;(\w+)=new Uint8Array\(new ArrayBuffer\(\3\)\);for\(var (\w+)=0;\5<\3;\5\+\+\)\4\[\5\]=\1\.charCodeAt\(\5\)\}return (\w+)\(\4,(\w+)\)\}')
m2 = pat.search(b); assert m2, "decoder pattern not found"
s_, I_, K_, E_, N_, B_, g_ = m2.groups()
repl = 'else{return(async()=>{var %s=globalThis.atob(%s),%s=%s.length,U=new Uint8Array(%s);for(var %s=0;%s<%s;%s++)U[%s]=%s.charCodeAt(%s);var R=new Response(new Blob([U]).stream().pipeThrough(new DecompressionStream("gzip")));return %s(new Uint8Array(await R.arrayBuffer()),%s)})()}return %s(%s,%s)}' % (s_, I_, K_, s_, K_, N_, N_, K_, N_, N_, s_, N_, B_, g_, B_, E_, g_)
b = b[:m2.start()] + repl + b[m2.end():]
open(p, 'w').write(b); print("wasm raw", len(raw), "-> gz b64", len(gz), "bundle", len(b))
