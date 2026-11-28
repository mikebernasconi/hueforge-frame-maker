# Rebuilding HueForge_and_Laser_Engraving_Frame_Creator.html

The page is one file: OpenSCAD 2025.01 (WASM, from npm `openscad-wasm-prebuilt@1.2.0`, Manifold backend),
three.js 0.170 + OrbitControls, the app code, and `HueForge_and_Laser_Engraving_Frame_Customizer.scad`, all bundled inline.

```bash
mkdir build_env && cd build_env && npm init -y && npm pkg set type=module
npm i openscad-wasm-prebuilt@1.2.0 three@0.170.0 esbuild@0.24.0 playwright-core
mkdir -p build && cp node_modules/openscad-wasm-prebuilt/dist/openscad.js build/openscad.js
# patch: reuse the compiled WASM module between runs (each Generate needs a fresh OpenSCAD instance)
sed -i 's/const wasmBinary = await wasm();/const wasmBinary = (globalThis.__hfWasmModule = globalThis.__hfWasmModule || await wasm());/' build/openscad.js
cd .. && ./build_app.sh       # copies the .scad to src/frame.scad, bundles with esbuild, writes the HTML
```
The page reads the Customizer parameters straight from the .scad, so changing the .scad (and rebuilding) updates the form.
Lengths that get the mm/inch switch are listed in `LENGTH` at the top of `src/app.js`.

Tests (headless Chrome, no network): `node test_headless.mjs` (needs `playwright-core` and Chrome),
and `python3 validate_v4.py NAME key=value ...` (manifold, pocket size, stand fit, overhang checks; needs `trimesh`, `rtree`, `numpy`).

`build_app.sh` also runs `shrink_wasm.py`, which stores the embedded WASM gzip-compressed (the page gunzips it with `DecompressionStream`), so the single file is about 4 MB instead of 11.5 MB.
