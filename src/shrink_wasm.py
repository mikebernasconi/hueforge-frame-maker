# Post-process bundle.js: store the embedded OpenSCAD WASM gzip-compressed and gunzip it in the browser (DecompressionStream).
# Shrinks the single-file app from ~11.5 MB to ~4-5 MB. Usage: python3 shrink_wasm.py bundle.js
import re, sys, base64, gzip
p = sys.argv[1]; b = open(p).read()
m = re.search(r'[A-Za-z0-9+/=]{100000,}', b); assert m, "wasm literal not found (already shrunk?)"
raw = base64.b64decode(m.group(0)); assert raw[:4] == b'\0asm'
gz = base64.b64encode(gzip.compress(raw, 9, mtime=0)).decode()
b = b[:m.start()] + gz + b[m.end():]
old = 'else{var s=globalThis.atob(I),K=s.length;E=new Uint8Array(new ArrayBuffer(K));for(var N=0;N<K;N++)E[N]=s.charCodeAt(N)}return B(E,g)}'
new = 'else{return(async()=>{var s=globalThis.atob(I),K=s.length,U=new Uint8Array(K);for(var N=0;N<K;N++)U[N]=s.charCodeAt(N);var R=new Response(new Blob([U]).stream().pipeThrough(new DecompressionStream("gzip")));return B(new Uint8Array(await R.arrayBuffer()),g)})()}return B(E,g)}'
assert old in b; b = b.replace(old, new)
open(p, 'w').write(b); print("wasm raw", len(raw), "-> gz b64", len(gz), "bundle", len(b))
