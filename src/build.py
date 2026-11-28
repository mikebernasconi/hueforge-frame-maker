# Assembles the single-file app from the esbuild bundle. build_app.sh in this folder runs the whole pipeline (see BUILD.md); this is the same final step.
import re, subprocess
subprocess.check_call(['python3', '../shrink_wasm.py', 'bundle.js'])  # gzip the embedded WASM
b = open('bundle.js').read()
b = re.sub(r'</(script)', r'<\\/\1', b, flags=re.I)
out = open('app/template.html').read().replace('/*__BUNDLE__*/', b)
open('HueForge_and_Laser_Engraving_Frame_Creator.html', 'w').write(out)
