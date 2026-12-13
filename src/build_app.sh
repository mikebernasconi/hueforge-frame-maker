#!/bin/bash
# builds (v6: Rectangle + Round + Oval) HueForge_and_Laser_Engraving_Frame_Creator.html from src/ (needs build_env/node_modules, see src/BUILD.md)
set -e
cd "$(dirname "$0")"; [ -f src/frame.scad ] || cd ..   # works from the repo root or from src/
# src/frame.scad, round.scad and oval.scad = the rectangle, round and oval models (v6 adds the new textures)
cd build_env
rm -rf app && mkdir app && cp ../src/app.js ../src/core.js ../src/template.html ../src/frame.scad ../src/round.scad ../src/oval.scad app/
npx esbuild app/app.js --bundle --format=iife --loader:.scad=text --minify --outfile=bundle.js --log-level=warning
python3 ../src/shrink_wasm.py bundle.js
python3 - <<'PY'
import re
b=open('bundle.js').read()
n=len(re.findall(r'</script', b, re.I)); b=re.sub(r'</(script)', r'<\\/\1', b, flags=re.I)
t=open('app/template.html').read()
out=t.replace('/*__BUNDLE__*/', b)
open('../HueForge_and_Laser_Engraving_Frame_Creator.html','w').write(out)
print('escaped', n, 'size MB', round(len(out)/1e6,2))
PY
