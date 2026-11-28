#!/usr/bin/env python3
"""Validate the v4 HueForge and Laser Engraving Frame Creator geometry for one parameter set.
usage: validate_v4.py NAME key=value ...        (string values: profile=ogee texture=knurl part=...; numbers in mm)
Builds the print object, frame, stand-in-bay, tabs and stand with OpenSCAD-WASM (the same engine and .scad as the web app),
then checks (like validate_v3_2.py, plus the new face features):
 - the print object is ONE manifold body (or 2 when the stand does not fit the bay), outer size = FRAME_OUTER_MM
 - pocket width/height/depth = the echoed POCKET_MM, lip next to the art at the same height for every profile/texture
 - the stand fits the bay with >= bay_gap air, tabs are the only link, stand after snapping off == v3.2 stand
 - no downward-facing surface except short bridges (so no supports), steepest up-facing slope reported
 - texture never rises above the profile (frame top == highest profile point)"""
import sys, re, subprocess, time, os, numpy as np, trimesh
from check import load
HERE = os.path.dirname(os.path.abspath(__file__)); RUN = f"{HERE}/build_env/run_scad.mjs"
name = sys.argv[1]; kv = sys.argv[2:]
TMP = f"/tmp/v4val_{name}"; os.makedirs(TMP, exist_ok=True)
def defs(extra=()):
    a = []
    for s in kv:
        k, v = s.split("=", 1)
        a += ["-D", f'{k}="{v}"' if not re.match(r"^-?[\d.]+$|^(true|false)$", v) else f"{k}={v}"]
    return a
def S(scad, out, part, extra=()):
    t = time.time()
    cmd = ["node", RUN, scad, out] + defs() + ["-D", f'part="{part}"'] + list(extra)
    r = subprocess.run(cmd, capture_output=True, text=True, cwd=f"{HERE}/build_env")
    if "ok=true" not in r.stdout: print(r.stdout, r.stderr); sys.exit(2)
    return time.time() - t
tm = S(f"{HERE}/v4.scad", f"{TMP}/print.stl", "print")
print(f"== {name}: {' '.join(kv)}   [print object built in {tm:.1f} s]")
for p in ["frame", "stand_in_bay", "tabs", "stand"]: S(f"{HERE}/v4.scad", f"{TMP}/{p}.stl", p)
S(f"{HERE}/orig.scad", f"{TMP}/ref_stand.stl", "stand")      # the unchanged v3.2 stand with the same size/clearances
txt = open(f"{TMP}/print.stl.log").read()
X0, Yb, y_top, gap, tab_t = map(float, re.search(r"V32=([^\"]+)", txt).group(1).split(",")[:5])
OW, OH, DT = map(float, re.search(r"FRAME_OUTER_MM=([^\"]+)", txt).group(1).split(" x "))
pm = re.search(r"POCKET_MM=([0-9.]+) x ([0-9.]+) x ([0-9.]+) deep", txt); pw, ph, pdep = map(float, pm.groups())
border = (OW - pw) / 2
z_seat = float(re.search(r"ledge [0-9.]+ wide at z=([0-9.]+)", txt).group(1))
face = re.search(r"FACE: ([^\"]+)", txt).group(1)
in_bay = "STAND_IN_BAY=true" in txt
warns = [l for l in txt.splitlines() if "WARNING" in l]
ok = True
def chk(n, cond, msg):
    global ok; ok &= bool(cond); print(f"  [{'ok' if cond else 'FAIL'}] {n}: {msg}")
print("  face:", face); 
for w in warns: print("  note:", w.replace('ECHO: ', '').strip('"'))
pr, fr, sb, tb, st, ref = [load(f"{TMP}/{p}.stl") for p in ["print", "frame", "stand_in_bay", "tabs", "stand", "ref_stand"]]
b = pr.split(only_watertight=False)
print("== Body")
if in_bay:
    chk("print object manifold", len(b) == 1 and pr.is_watertight and pr.is_winding_consistent and pr.volume > 0,
        f"{len(b)} body, watertight={pr.is_watertight}, winding_ok={pr.is_winding_consistent}, volume {pr.volume/1000:.1f} cm3, {len(pr.faces)} triangles")
else:
    chk("separate layout manifold", len(b) == 2 and pr.is_watertight and pr.volume > 0, f"{len(b)} bodies (frame + stand side by side), watertight={pr.is_watertight}")
fx = fr.extents
chk("outer size", abs(fx[0] - OW) < 0.05 and abs(fx[1] - OH) < 0.05 and fx[2] <= DT + 0.02 and fx[2] >= DT - 0.6, f"frame {np.round(fx,2).tolist()} vs {OW} x {OH} x {DT}")
print("== Pocket (frame only)")
fb = fr.bounds
zm = z_seat + 0.3
sec = fr.section(plane_origin=[0, 0, zm], plane_normal=[0, 0, 1])
loops = sorted(sec.discrete, key=lambda l: abs(np.ptp(l[:, 0]) - pw) + abs(np.ptp(l[:, 1]) - ph))     # the loop closest to the pocket size
hw, hh = np.ptp(loops[0][:, 0]), np.ptp(loops[0][:, 1])
chk("pocket size", abs(hw - pw) < 0.03 and abs(hh - ph) < 0.03, f"{hw:.2f} x {hh:.2f} mm measured at mid-depth vs {pw:.2f} x {ph:.2f} designed")
# face height next to the art: section through x = OW/4, evaluate the top of the outline at y = border - 0.04
s2 = fr.section(plane_origin=[OW / 4, 0, 0], plane_normal=[1, 0, 0])
def zworld(y):
    best = -1e9
    for l in s2.discrete:
        for i in range(len(l) - 1):
            y0, y1 = l[i, 1], l[i+1, 1]
            if (y0 - y) * (y1 - y) <= 0 and abs(y1 - y0) > 1e-9:
                f = (y - y0) / (y1 - y0); best = max(best, l[i, 2] + f * (l[i+1, 2] - l[i, 2]))
    return best
wall = np.vstack([l for l in s2.discrete]); wall = wall[np.abs(wall[:, 1] - border) < 0.006]
lip = wall[:, 2].max() if len(wall) else zworld(border - 0.01); D_art = z_seat + pdep
chk("art-side lip height", abs(lip - D_art) < 0.06, f"face at the art edge z={lip:.2f}, expected {D_art:.2f} (pocket depth {pdep} mm, insert recess = lip - ledge)")
tdepth = float(re.search(r"depth=([0-9.]+)", face).group(1)) if "texture=none" not in face else 0
chk("highest point", fb[1][2] <= DT + 0.02 and fb[1][2] >= DT - tdepth - 0.15, f"frame top z={fb[1][2]:.2f}; profile peak {DT:.2f} (texture cuts INTO the face by up to {tdepth} mm, never above the profile)")
if in_bay:
    print("== Stand vs bay (tabs removed)")
    chk("no collision", not fr.contains(sb.vertices).any() and not sb.contains(fr.vertices).any(), "stand and frame do not overlap")
    p, _ = trimesh.sample.sample_surface_even(sb, 60000); p = np.vstack([p, sb.vertices])
    d = np.abs(trimesh.proximity.signed_distance(fr, p))
    chk("air gap", d.min() >= gap - 0.02, f"min stand->frame gap {d.min():.3f} mm (design {gap})")
    comps = tb.split(only_watertight=False)
    chk("tab count", 2 <= len(comps) <= 4, f"{len(comps)} tabs")
    for i, t in enumerate(comps):
        tp, _ = trimesh.sample.sample_surface_even(t, 4000); tp = np.vstack([tp, t.vertices])
        inF = fr.contains(tp).any(); inS = sb.contains(tp).any()
        far = (tp[:, 1] >= border - 0.31).all() and (np.abs(tp[:, 0]) <= OW/2 - border + 0.31).all()
        chk(f"tab {i+1}", inF and inS and t.bounds[1][2] <= tab_t + 0.01 and far, f"joins frame={inF}, stand={inS}, top z={t.bounds[1][2]:.2f}, away from the outer edge={far}")
    sep = trimesh.util.concatenate([fr, sb]).split(only_watertight=False)
    chk("tabs are the only link", len(sep) == 2, "frame + stand without tabs = 2 separate bodies")
print("== Stand after snapping off")
same = abs(st.volume - ref.volume) < 0.002 * ref.volume and np.abs(st.extents - ref.extents).max() < 0.01
chk("stand unchanged", same, f"volume {st.volume/1000:.3f} vs v3.2 {ref.volume/1000:.3f} cm3, same extents -> same dovetails, same fit")
chk("stand manifold", st.is_watertight and st.is_winding_consistent and len(st.split(only_watertight=False)) == 1, "one watertight body")
print("== Overhangs (print orientation, back face down)")
n, c, a = pr.face_normals, pr.triangles_center, pr.area_faces
sel = np.where((n[:, 2] < -0.72) & (c[:, 2] > 0.05))[0]
adj = pr.face_adjacency; keep = np.isin(adj[:, 0], sel) & np.isin(adj[:, 1], sel)
nb = 0
for ids in (trimesh.graph.connected_components(adj[keep], nodes=sel) if len(sel) else []):
    ids = np.array(list(ids)); v = pr.triangles[ids].reshape(-1, 3); ar = a[ids].sum()
    if ar < 0.3: continue
    nb += 1; sx, sy = np.ptp(v[:, 0]), np.ptp(v[:, 1])
    chk("bridge", min(sx, sy) <= 30 and max(sx, sy) <= 60, f"z={c[ids,2].mean():.2f} at x={v[:,0].mean():.1f} y={v[:,1].mean():.1f}: {sx:.1f} x {sy:.1f} mm")
anyd = (n[:, 2] < -0.05) & (c[:, 2] > 0.05)
face_zone = c[:, 2] > z_seat + 0.5                      # everything above the ledge level = the front face
chk("front face has no downward-facing surface", not (anyd & face_zone).any(), f"{int((anyd & face_zone).sum())} downward triangles above z={z_seat + 0.5:.1f} (front face is an un-undercut height field = prints without supports)")
up = (n[:, 2] > 0.02) & face_zone
ang = np.degrees(np.arccos(np.clip(n[up, 2], -1, 1)))
big = a[up] > 0.01
print(f"  info: up-facing front-face slopes: max {ang.max():.0f} deg from horizontal; {100*a[up][ang>50].sum()/a[up].sum():.1f}% of the face area is steeper than 50 deg (steep = stepped surface, still no support needed)")
print("RESULT:", "PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
