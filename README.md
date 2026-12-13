# HueForge and Laser Engraving Frame Creator

**Live app:** https://mikebernasconi.github.io/hueforge-frame-maker/  (the address stays the same until the repo is renamed)

Design by Michael Bernasconi. A floating frame with a flat bottom and an open back. The insert is glued in from the front.
It can be a **HueForge print** or a **laser-engraved panel** (for example 3 mm Baltic birch). A stand slides into two
dovetails and leans the frame back 10°. The stand is printed in the frame's lower bay and snaps off on breakaway tabs.

**New: Rectangle, Round and Oval**
* **Frame shape** at the top of the settings: Rectangle, Round or Oval. The default is Rectangle, and the rectangular frame is unchanged from v4.
* **Round** takes one insert diameter. It comes with an easel and a separate cross piece that snaps into a notch in the bottom of the easel. The cross piece is the same length as the diameter of the glue pocket. Print the cross piece at 100% infill.
* **Oval** takes an oval length (the horizontal size, side to side) and an oval height (the vertical size, top to bottom). It uses the same easel and snap-in cross piece. The cross piece length matches the horizontal size of the oval glue pocket.

**New in v6**
* **10 new face textures** in the *Texture* menu, on Rectangle, Round and Oval: Basket weave, Herringbone, Honeycomb / hex, Fish scales,
  Beaded / pearl, Bamboo, Waves, Crosshatch, Greek key, Sunburst rays.
  They follow the same rules as the earlier textures: cut into the face, never above it, 0.2 to 1 mm deep, a clean lip next to the art
  and at the outer edge, and printed face-up with no supports. On round and oval frames each pattern fits a whole number of repeats
  around the ring, so there is no seam. Bamboo is the subtlest; try it at a deeper setting.
* **Custom image**: pick *Custom image (upload in the app)* as the texture and choose a PNG or JPG (WebP, GIF and BMP also work).
  The picture is turned into grayscale, where dark parts cut deep and white parts are left alone. It stays in your browser and is
  never uploaded anywhere. *Download .scad* includes the image, so the downloaded Customizer file keeps your picture.
  * **Your image**: the top of the picture goes toward the outer edge of the frame.
  * **Preview**: shows a few repeats of the grayscale picture as it will be cut.
  * **How the image runs**: *Tile at the image's own proportions* (default), *Once around* (stretched once around a round or oval
    frame, once per side on a rectangle), or *Number of repeats*.
  * **Number of repeats**: around a round or oval frame, or along the longer side of a rectangle (only with "Number of repeats").
  * **Mirror every other repeat**: on by default, so repeats always meet without a seam, even if the left and right edges of the
    picture don't match.
  * **Invert**: light areas cut deepest. **Image contrast**: 0.5 to 3.
  * *Texture depth* and *Texture detail* work as for the other textures. *Feature size* is not used.
  * Limits: simple, high-contrast patterns work best, like vines, braids and scrollwork. Photos and fine detail get lost, because
    the face is only a few mm wide and the picture is sampled about every 0.33 mm. On a narrow 4 mm face there is very little room;
    use a face 10 mm or wider. If no image is picked, a small built-in leafy vine sample is used.
* The OpenSCAD Customizer files have the new textures and an *Image texture* tab with the same image settings. In those files
  *Custom image* uses the built-in vine sample; use the web app to cut your own picture.

**New in v4**
* Renamed *HueForge and Laser Engraving Frame Creator*.
* **Insert type**: HueForge print, 3 mm Baltic birch, 6 mm Baltic birch, or any other thickness. The glue pocket follows the insert.
* **Molding profiles** for the frame face, like picture-frame moldings: Flat, Rounded / bullnose, Bevel, Reverse bevel, Cove,
  Ogee, Scoop, Step and bead. The face can now be 3 to 40 mm wide.
* **Face textures**: Wood grain, Knurl / diamond, Hammered / stipple, Rope / twist, Reeded, Fluted, Brick / stone, 0.2 to 1 mm deep.
  They follow the profile surface.
* **mm / inch switch** at the top of the settings panel. Every length is shown and typed in the unit you pick, and the choice is remembered.
* The preview shows the cross-section of the face, a corner close-up and an optional insert.
* With the *Flat* profile, no texture and the 4 mm default, the model is the same as v3.2.

| File | What it is |
| --- | --- |
| [`index.html`](index.html) | **The web app** served by GitHub Pages. One self-contained file (about 4 MB). Enter width and height, click Generate, then download a 3MF or STL. |
| [`HueForge_and_Laser_Engraving_Frame_Creator.html`](HueForge_and_Laser_Engraving_Frame_Creator.html) | The same app, for downloading and opening offline. Double-click it; it works with no install and no internet. |
| [`HueForge_and_Laser_Engraving_Frame_Customizer.scad`](HueForge_and_Laser_Engraving_Frame_Customizer.scad) | The rectangular frame as one OpenSCAD file, for the OpenSCAD Customizer and MakerWorld's Parametric Model Maker |
| [`HueForge_and_Laser_Engraving_Round_Frame_Customizer.scad`](HueForge_and_Laser_Engraving_Round_Frame_Customizer.scad) | The round frame, same idea, one OpenSCAD file |
| [`HueForge_and_Laser_Engraving_Oval_Frame_Customizer.scad`](HueForge_and_Laser_Engraving_Oval_Frame_Customizer.scad) | The oval frame, same idea, one OpenSCAD file |
| `src/` | Source for rebuilding the HTML (see `src/BUILD.md`) |

## Using the web app
1. Open the live app, or double-click `HueForge_and_Laser_Engraving_Frame_Creator.html`. It works in Chrome, Edge, Firefox and Safari with no internet.
2. Pick **mm** or **in** with the *Units* switch at the top of the settings panel.
3. Pick **Frame shape**: Rectangle, Round or Oval. Rectangle takes **width and height**. Round takes the **insert diameter**. Oval takes **oval length (horizontal)** and **oval height (vertical)**. Choose the *Insert type*.
4. Under *Frame style* pick a **molding profile**, the **face width**, and a **texture** and its depth.
5. Click **Generate**. Plain profiles take under a second. Textures take 3 to 25 s depending on size and texture (Fine detail is slower, Draft is faster).
6. Click **Download 3MF** (best for Bambu Studio) or **Download STL**.

If the stand doesn't fit in the bay (frames smaller than about 100 x 150 mm), the app says so and puts the stand **beside** the frame.

### Profiles and textures
Every profile ends at the same height next to the art, so the pocket, the ledge and the insert fit never change. Raised profiles
(Bevel, Ogee, Scoop, Step and bead) make the frame up to *relief* mm thicker. Dips (Rounded, Reverse bevel, Cove) stay within the 11.4 mm frame.
The face is a height field with no undercuts, so it prints face-up with **no supports**. Textures are cut **into** the face, never above
it, and a clean 0.8 mm lip is left next to the art and at the outer edge. Corners are mitered. Wood grain, Reeded and Fluted
are fast; Hammered and Brick are the slowest. On very large frames the app coarsens the texture grid by itself to keep the mesh manageable.

## Print settings
* Print exactly as exported: the frame back face down and the stand lying flat. **No supports. No brim.** A brim would weld
  the stand into its bay.
* PLA, 0.16 or 0.20 mm layers, 3 walls, 5 top and 4 bottom layers, 15% gyroid. Use a clean PEI plate. Fine textures look best with a 0.4 mm nozzle at 0.12-0.16 mm layers.
* After printing, snap the stand out of the bay (twist it at the tabs) and clean any whisker with a flush cutter.
  Slide it into the two dovetails on the back of the spine, from the right when you look at the back.
  If it's too tight, regenerate with *stand clearance* 0.12-0.15 mm and reprint just the stand ("Stand only").
* Glue the insert onto the ledge with small dots of E6000 or gel CA. Hang it on the keyhole with a #6-#8 pan-head screw.
* Laser panels: use 0.2 mm clearance per side for Baltic birch (0.25 mm if your panels vary or the room is humid).

## Hosting the web app on GitHub Pages
1. Create a public repo on github.com, for example `hueforge-frame-maker`.
2. Upload `HueForge_and_Laser_Engraving_Frame_Creator.html`, renamed to **`index.html`**. Uploading the licence files and the `.scad` is good practice.
3. Go to **Settings → Pages → Build and deployment → Deploy from a branch → `main` / root → Save**.
4. After a minute the app is live at `https://<user>.github.io/<repo>/`. Any static host works the same way
   (Netlify drop, Cloudflare Pages), because the file loads nothing from the internet.

This repository is already laid out that way: `index.html` at the root, plus an empty `.nojekyll` so Pages serves the file as-is.

## Posting to MakerWorld as a parametric model
1. On makerworld.com go to **Upload → Model**. In the editor, choose to create a **Parametric model** (OpenSCAD / Parametric
   Model Maker), then upload `HueForge_and_Laser_Engraving_Frame_Customizer.scad`.
2. Check that the parameter tabs show up: *Your insert*, *Frame style - molding profile and texture*, *Advanced - frame*,
   *Advanced - stand* and *Advanced - stand in bay / tabs*. Generate the default 133.33 x 200 to test it.
3. Add photos and the print settings above, and credit: *"Design by Michael Bernasconi."* Publish.

The file follows the Parametric Model Maker's known rules: one file, no `include`/`use`, no `import()`, no fonts or text, standard
Customizer syntax, a `[Hidden]` tab for internal values, and no `color()` calls. Plain profiles render in well under a second with
Manifold. The textures build a large mesh (50 to 160 thousand triangles), so on MakerWorld use *Draft* detail or the web app for textured frames.

Known MakerWorld limit: very large models can fail when the maker auto-arranges the plate (people report a ceiling of about
240 x 235 mm). Very large frames may then need the web app or desktop OpenSCAD instead.

## Credits and licences
Design by Michael Bernasconi. The web app bundles **OpenSCAD** (GPL-2.0, https://openscad.org; WASM build
https://github.com/lorenzowritescode/openscad-wasm) and **three.js** (MIT); their licence texts are included
(`LICENSE-OpenSCAD-GPL2.txt` and `LICENSE-three.js-MIT.txt`).

## Older links
`HueForge_Frame_Maker.html` now redirects to `index.html`, and `HueForge_Floating_Frame_Customizer.scad` is kept as a copy of `HueForge_and_Laser_Engraving_Frame_Customizer.scad`, so old links keep working.
