import * as THREE from "three";
import { OrbitControls } from "three/examples/jsm/controls/OrbitControls.js";
import { toCreasedNormals } from "three/examples/jsm/utils/BufferGeometryUtils.js";
import { createOpenSCAD } from "../build/openscad.js";
import SCAD from "./frame.scad";
import ROUND_SCAD from "./round.scad";
import OVAL_SCAD from "./oval.scad";
import { parseCustomizer, buildArgs, cleanStl, toBinaryStl, to3mf, to3mfParts, splitBodies, meshBounds, parseEcho } from "./core.js";

const $ = s => document.querySelector(s);
const APP = "HueForge and Laser Engraving Frame Creator";
const tabs = parseCustomizer(SCAD);
// ---- shape: Rectangle (frame.scad, unchanged) or Round (round.scad). One form; each shape sends only the parameters its .scad knows.
const roundTabs = parseCustomizer(ROUND_SCAD);
const RECT_NAMES = new Set(), ROUND_NAMES = new Set(), RP = {};
tabs.forEach(t => t.params.forEach(p => RECT_NAMES.add(p.name)));
roundTabs.forEach(t => t.params.forEach(p => { ROUND_NAMES.add(p.name); RP[p.name] = p; }));
// Oval (oval.scad) reuses the width / height inputs as oval length (horizontal) / oval height (vertical)
const ovalTabs = parseCustomizer(OVAL_SCAD), OVAL_NAMES = new Set(), OP = {};
ovalTabs.forEach(t => t.params.forEach(p => { OVAL_NAMES.add(p.name); OP[p.name] = p; }));
{
  const first = tabs[0].params, wi = first.findIndex(p => p.name === "panel_w");
  first.splice(wi, 0, { name: "shape", type: "string", value: "rect", control: "select", tab: tabs[0].name,
    options: [{ value: "rect", label: "Rectangle" }, { value: "round", label: "Round" }, { value: "oval", label: "Oval" }],
    desc: "Rectangle takes a width and a height. Round takes one diameter. Oval takes a length (side to side) and a height (top to bottom). Round and Oval get an easel with a snap-in cross piece." });
  const hi = first.findIndex(p => p.name === "panel_h");
  first.splice(hi + 1, 0, Object.assign({}, RP.insert_d, { tab: tabs[0].name }));
}
const RECT_ONLY = ["panel_w", "panel_h", "corner_r", "gusset"], ROUND_ONLY = ["insert_d"];
const RECT_PART = tabs[0].params.find(p => p.name === "part").options, ROUND_PART = RP.part.options, OVAL_PART = OP.part.options;
const shapeNow = () => { const e = document.querySelector("#p_shape"); return e ? e.value : "rect"; };
const OVAL_LABEL = { panel_w: "Oval length (horizontal)", panel_h: "Oval height (vertical)" };
const types = {}, defaults = {}, P = {};
tabs.forEach(t => t.params.forEach(p => { types[p.name] = p.type; defaults[p.name] = p.value; P[p.name] = p; }));

// ---------- units: everything is stored and sent to OpenSCAD in mm; the form can show inches
const MM_PER_IN = 25.4;
const LENGTH = new Set(["panel_w", "panel_h", "insert_d", "panel_t", "border", "profile_relief", "texture_depth", "texture_scale", "clearance", "pocket_depth",
  "ledge_w", "outer_fillet", "corner_r", "gusset", "stand_cl", "stand_t", "stand_reach", "bay_gap", "tab_t", "tab_w", "tab_neck"]);
let unit = "mm";
try { unit = localStorage.getItem("hf_unit") === "in" ? "in" : "mm"; } catch (e) {}
const isLen = n => LENGTH.has(n);
const toDisp = mm => unit === "in" ? Number((mm / MM_PER_IN).toFixed(4)) : mm;
const inchStep = p => (p.name === "panel_w" || p.name === "panel_h" || p.name === "insert_d") ? 0.01 : p.step < 0.1 ? 0.001 : p.step < 0.5 ? 0.005 : 0.01;
const dispStep = p => unit === "in" ? inchStep(p) : p.step;
const rnd = (x, st) => Number((Math.round(x / st) * st).toFixed(4));
const dispMin = p => unit === "in" ? rnd(Math.floor(p.min / MM_PER_IN / inchStep(p) + 1e-9) * inchStep(p), 0.001) : p.min;
const dispMax = p => unit === "in" ? rnd(Math.ceil(p.max / MM_PER_IN / inchStep(p) - 1e-9) * inchStep(p), 0.001) : p.max;
function fracStr(inch) {          // nearest 1/64 in, e.g. 5 1/4
  if (!(inch >= 0.015)) return "";
  const n = Math.round(inch * 64); let w = Math.floor(n / 64), r = n % 64, d = 64;
  while (r && r % 2 === 0) { r /= 2; d /= 2; }
  return "≈ " + (w ? w + " " : "") + (r ? r + "/" + d : (w ? "" : "0")) + " in";
}
const fmt = mm => unit === "in" ? (mm / MM_PER_IN).toFixed(3) + " in" : Number(mm.toFixed(2)) + " mm";
function convText(t) {            // "3 mm", "(mm)" and "0.12-0.15 mm" in descriptions
  if (unit !== "in") return t;
  return t.replace(/(\d+(?:\.\d+)?)(?:-(\d+(?:\.\d+)?))?\s*mm\b/g, (_, a, b) => (b ? (a / MM_PER_IN).toFixed(3) + "-" + (b / MM_PER_IN).toFixed(3) : (a / MM_PER_IN).toFixed(3)) + " in")
          .replace(/\(mm\)/g, "(in)").replace(/\(mm,/g, "(in,").replace(/\bmm\b/g, "in");
}

// ---------- form
const NICE = { shape: "Frame shape", insert_d: "Insert diameter", panel_w: "Insert width", panel_h: "Insert height", panel_t: "Insert thickness", part: "What to make", insert_type: "Insert type",
  border: "Frame face width", profile: "Molding profile", profile_relief: "Profile relief", texture: "Face texture", texture_depth: "Texture depth",
  texture_scale: "Texture feature size", texture_detail: "Texture detail", clearance: "Clearance per side", pocket_depth: "Glue pocket depth",
  ledge_w: "Glue ledge width", outer_fillet: "Outer edge fillet (Flat only)", corner_r: "Outer corner radius", gusset: "Back corner gussets",
  stand_cl: "Stand clearance per side", stand_lean: "Stand lean (deg)", bay_gap: "Bay gap", tab_t: "Tab thickness", tab_w: "Tab width", tab_neck: "Tab neck width",
  stand_t: "Stand thickness", stand_reach: "Stand foot reach (0 = auto)",
  image_fit: "How the image runs", image_repeats: "Number of repeats", image_mirror: "Mirror every other repeat (seamless)", image_invert: "Invert (light = deep)", image_contrast: "Image contrast" };
const labelOf = p => { const l = (shapeNow() === "oval" && OVAL_LABEL[p.name]) || NICE[p.name] || p.name.replace(/_/g, " "); return isLen(p.name) ? `${l} (<span class="u">${unit}</span>)` : l; };
function buildForm() {
  const host = $("#params");
  tabs.forEach((t, ti) => {
    const sec = document.createElement("details"); if (ti <= 1) sec.open = true;
    sec.innerHTML = `<summary>${t.name}</summary>`;
    t.params.forEach(p => {
      const row = document.createElement("div"); row.className = "row"; row.id = "row_" + p.name;
      let ctl = "";
      if (p.type === "bool") ctl = `<input type="checkbox" id="p_${p.name}" ${p.value ? "checked" : ""}>`;
      else if (p.control === "select") ctl = `<select id="p_${p.name}">${p.options.map(o => `<option value="${o.value}" ${String(o.value) === String(p.value) ? "selected" : ""}>${o.label}</option>`).join("")}</select>`;
      else if (p.control === "slider") ctl = `<input type="range" id="r_${p.name}" min="${p.min}" max="${p.max}" step="${p.step}" value="${p.value}"><input type="number" id="p_${p.name}" step="any" value="${p.value}"><span class="frac" id="f_${p.name}"></span>`;
      else ctl = `<input type="${p.type === "number" ? "number" : "text"}" id="p_${p.name}" step="any" value="${p.value}">`;
      row.innerHTML = `<label for="p_${p.name}" title="${p.name}">${labelOf(p)}</label><div class="ctl">${ctl}</div><div class="desc" id="d_${p.name}"></div><div class="depnote" id="n_${p.name}"></div>`;
      sec.appendChild(row);
    });
    host.appendChild(sec);
  });
  tabs.forEach(t => t.params.forEach(p => {
    const r = $(`#r_${p.name}`), n = $(`#p_${p.name}`);
    if (r) {
      r.oninput = () => { n.value = r.value; delete n.dataset.mm; fracUpdate(p); };
      n.oninput = () => { r.value = n.value; delete n.dataset.mm; fracUpdate(p); };
    }
    if (p.control === "select" || p.type === "bool") n.onchange = updateDeps;
  }));
  setupImageBox();
  applyUnits(null); updateDeps();
}
const isRound = () => { const e = $("#p_shape"); return !!e && e.value === "round"; };
const descOf = p => { const s = shapeNow(); return s === "round" && RP[p.name] && p.name !== "insert_d" ? RP[p.name].desc : s === "oval" && OP[p.name] ? OP[p.name].desc : p.desc; };
function fracUpdate(p) { const f = $(`#f_${p.name}`); if (f) f.textContent = unit === "in" ? fracStr(getMm(p)/MM_PER_IN) : ""; }
function getMm(p) {
  const el = $(`#p_${p.name}`);
  if (el.dataset.mm !== undefined) return Number(el.dataset.mm);
  return Number((Number(el.value) * (unit === "in" ? MM_PER_IN : 1)).toFixed(4));
}
function setMm(p, mm) {
  const el = $(`#p_${p.name}`), r = $(`#r_${p.name}`);
  el.dataset.mm = String(mm); el.value = toDisp(mm); if (r) r.value = toDisp(mm); fracUpdate(p);
}
// re-label the form for the current unit; `old` holds the mm values to carry over (null = defaults/initial)
function applyUnits(old) {
  document.querySelectorAll(".u").forEach(e => e.textContent = unit);
  $("#u_mm").classList.toggle("on", unit === "mm"); $("#u_in").classList.toggle("on", unit === "in");
  tabs.forEach(t => t.params.forEach(p => {
    const d = $(`#d_${p.name}`); const ds = descOf(p); if (d) d.innerHTML = ds ? convText(ds) : "";
    if (!isLen(p.name) || p.type !== "number") return;
    const r = $(`#r_${p.name}`), n = $(`#p_${p.name}`);
    if (r) { r.min = dispMin(p); r.max = dispMax(p); r.step = dispStep(p); n.min = r.min; n.max = r.max; }
    setMm(p, old ? old[p.name] : p.value);
  }));
}
function values() {
  const v = {};
  tabs.forEach(t => t.params.forEach(p => {
    const el = $(`#p_${p.name}`);
    v[p.name] = p.type === "bool" ? el.checked : p.type === "number" ? (isLen(p.name) ? getMm(p) : Number(el.value)) : el.value;
  }));
  return v;
}
function setUnit(u) {
  if (u === unit) return;
  const old = {}; tabs.forEach(t => t.params.forEach(p => { if (isLen(p.name) && p.type === "number") old[p.name] = getMm(p); }));
  unit = u; try { localStorage.setItem("hf_unit", u); } catch (e) {}
  applyUnits(old); showInfo();
}
function resetForm() {
  tabs.forEach(t => t.params.forEach(p => {
    const el = $(`#p_${p.name}`), r = $(`#r_${p.name}`);
    if (isLen(p.name) && p.type === "number") { setMm(p, p.value); return; }
    if (p.type === "bool") el.checked = p.value; else el.value = p.value; if (r) r.value = p.value;
  }));
  updateDeps();
}
// gray out controls that do not apply, with a note
function updateDeps() {
  const g = n => $(`#p_${n}`).type === "checkbox" ? $(`#p_${n}`).checked : $(`#p_${n}`).value;
  const set = (name, off, note) => {
    const row = $("#row_" + name); if (!row) return;
    row.classList.toggle("off", off); row.querySelectorAll("input,select").forEach(e => e.disabled = off);
    $("#n_" + name).textContent = off ? note : "";
  };
  const shp = g("shape"), rnd = shp === "round", curved = shp !== "rect";
  { // "What to make" has its own list for each shape; keep the choice when it exists in both
    const sel = $("#p_part"), want = (rnd ? ROUND_PART : shp === "oval" ? OVAL_PART : RECT_PART), cur = sel.value;
    if (sel.options.length !== want.length || [...sel.options].some((o, i) => o.value !== want[i].value)) {
      sel.innerHTML = want.map(o => `<option value="${o.value}">${o.label}</option>`).join("");
      sel.value = want.some(o => o.value === cur) ? cur : "frame_with_stand";
    }
    RECT_ONLY.forEach(n => { const r = $("#row_" + n); if (r) r.style.display = rnd ? "none" : ""; });
    ROUND_ONLY.forEach(n => { const r = $("#row_" + n); if (r) r.style.display = rnd ? "" : "none"; });
    ["corner_r", "gusset"].forEach(n => { const r = $("#row_" + n); if (r) r.style.display = curved ? "none" : ""; });
    ["panel_w", "panel_h"].forEach(n => { const l = $(`#row_${n} label`); if (l) l.innerHTML = labelOf(P[n]); });
    tabs.forEach(t => t.params.forEach(p => { const d = $(`#d_${p.name}`); if (d) d.innerHTML = convText(descOf(p) || ""); }));
    const tips = $("#tips"); if (tips) tips.innerHTML = curved ? TIPS_ROUND.replace("the round HueForge print or laser disc", shp === "oval" ? "the oval HueForge print or laser-cut oval" : "the round HueForge print or laser disc") : TIPS_RECT;
    const m = $("#sectionlabel"); if (m) m.textContent = curved ? "Cross-section of the bottom of the face (front face up)" : "Cross-section of the bottom rail (front face up)";
  }
  const flat = g("profile") === "flat", tex = g("texture") !== "none", birch = /^birch/.test(g("insert_type"));
  set("profile_relief", flat, "Flat has no relief - pick another profile to use this.");
  set("outer_fillet", !flat, "Only the Flat profile uses this; the other profiles shape their own outer edge.");
  set("texture_depth", !tex, "Pick a texture first."); set("texture_scale", !tex, "Pick a texture first."); set("texture_detail", !tex, "Pick a texture first.");
  { // v6: the image texture has its own section, shown only when it is picked
    const isImg = g("texture") === "image", sec = $("#row_image_fit") && $("#row_image_fit").closest("details");
    if (sec) { sec.style.display = isImg ? "" : "none"; if (isImg && !sec.dataset.opened) { sec.open = true; sec.dataset.opened = "1"; } }
    if (isImg) set("texture_scale", true, "Not used by the image texture: the image fills the face width (use the repeats setting to stretch it).");
    if (g("texture") === "greek") set("texture_scale", true, "Not used by the Greek key: it always fills the face width.");
    set("image_repeats", g("image_fit") !== "count", "Only used with \"Number of repeats\".");
    if (isImg) drawImgPreview();
  }
  set("panel_t", g("insert_type") !== "print" && g("insert_type") !== "custom", "Set by the insert type.");
  set("crossbar", false, ""); set("stand_in_bay", false, "");
  set("pocket_depth", g("insert_type") !== "print", "Laser panels get a pocket of thickness + 1 mm automatically (at least this deep).");
  if (birch) $("#n_pocket_depth").textContent = "";
}

const TIPS_RECT = (() => { const e = document.querySelector("#tips"); return e ? e.innerHTML : ""; })();
const TIPS_ROUND = `
   <li>Print exactly as exported: frame back face down. <b>No supports, no brim</b> (a brim welds the easel in).</li>
   <li>PLA, 0.16 or 0.20 mm layers, 3 walls, 15% infill for the frame and easel. <b>Print the cross piece at 100% infill.</b></li>
   <li>Snap the easel out of its bay (or take it off the plate), then slide it into the two dovetails on the back of the spine, from the right when you look at the back. It leans the frame back 10°.</li>
   <li>Press the cross piece up from underneath into the notch in the bottom of the easel foot until it clicks. Pull it straight down to take it off. Its length equals the glue-pocket size across the bottom (the diameter, or the oval's length).</li>
   <li>Slide the easel out to hang the frame on the keyhole. Glue the round HueForge print or laser disc onto the ledge with small dots of E6000 or gel CA.</li>
   <li>Molding profiles and textures are on the front face only, so they print face-up with no supports.</li>`;
// ---------- viewer
let renderer, scene, camera, controls, meshObj, gridObj, panelObj, lastBounds = null, lastCenter = [0, 0], L = {};
function initViewer() {
  const box = $("#view");
  renderer = new THREE.WebGLRenderer({ antialias: true, preserveDrawingBuffer: true });
  renderer.setPixelRatio(window.devicePixelRatio); box.appendChild(renderer.domElement);
  scene = new THREE.Scene(); scene.background = new THREE.Color(0xf4f1ec);
  camera = new THREE.PerspectiveCamera(35, 1, 1, 5000); camera.up.set(0, 0, 1);
  controls = new OrbitControls(camera, renderer.domElement);
  scene.add(new THREE.HemisphereLight(0xffffff, 0x8a7a66, 1.3));
  L.hemi = scene.children[scene.children.length - 1]; const d = L.key = new THREE.DirectionalLight(0xffffff, 1.9); d.position.set(150, -200, 300); scene.add(d);
  const d2 = new THREE.DirectionalLight(0xffffff, 0.6); d2.position.set(-200, 150, -200); scene.add(d2);
  const grid = gridObj = new THREE.GridHelper(320, 32, 0xb9ad9c, 0xd9d0c3); grid.rotation.x = Math.PI / 2; scene.add(grid);
  const resize = () => { const w = box.clientWidth, h = box.clientHeight; renderer.setSize(w, h); camera.aspect = w / h; camera.updateProjectionMatrix(); };
  window.addEventListener("resize", resize); resize();
  (function loop() { requestAnimationFrame(loop); controls.update(); renderer.render(scene, camera); })();
}
function setView(mode) {
  if (!lastBounds) return;
  const size = lastBounds.size, r = Math.max(...size);
  let dir, target, dist;
  if (mode === "back") { dir = new THREE.Vector3(0.35, -0.9, -1.1); target = new THREE.Vector3(0, 0, size[2] / 2); dist = r * 2.1; }
  else if (mode === "corner" && lastInfo && lastInfo.round) { const RX = lastInfo.outerD / 2 - 6, RY = (lastInfo.outerH || lastInfo.outerD) / 2 - 6; dir = new THREE.Vector3(0.55, -0.75, 0.95); target = new THREE.Vector3(-lastCenter[0] - 0.72 * RX, RY + 6 - lastCenter[1] + 0.72 * RY, lastInfo.frameH); dist = 62; }
  else if (mode === "corner") { dir = new THREE.Vector3(0.55, -0.75, 0.95); target = new THREE.Vector3(-size[0] / 2 + 14, size[1] / 2 - 14, size[2]); dist = 62; }
  else { dir = new THREE.Vector3(0.45, -1.0, 1.25); target = new THREE.Vector3(0, 0, size[2] / 2); dist = r * 2.1; }
  camera.position.copy(target).add(dir.normalize().multiplyScalar(dist)); controls.target.copy(target); controls.update();
}
function showMesh(m, viewFrom) {
  if (meshObj) { scene.remove(meshObj); meshObj.geometry.dispose(); }
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.BufferAttribute(m.verts, 3)); g.setIndex(new THREE.BufferAttribute(m.idx, 1));
  const b = meshBounds(m), c = b.lo.map((l, i) => (l + b.hi[i]) / 2);
  const ni = g.toNonIndexed(); ni.translate(-c[0], -c[1], -b.lo[2]);   // (a copy: the mesh used for downloads stays untouched)
  const ng = toCreasedNormals(ni, 0.3);                      // smooth curved faces, keep sharp edges
  meshObj = new THREE.Mesh(ng, new THREE.MeshStandardMaterial({ color: 0xd2a56c, roughness: 0.6, metalness: 0.0, side: THREE.DoubleSide }));
  scene.add(meshObj);
  lastBounds = b; lastCenter = c; setView(viewFrom); showPanel();
}
// optional preview of the insert (HueForge print = blue, laser panel = birch) sitting on the glue ledge
function showPanel() {
  if (panelObj) { scene.remove(panelObj); panelObj.geometry.dispose(); panelObj = null; }
  if (!$("#showpanel").checked || !lastInfo || !meshObj) return;
  const col = new THREE.MeshStandardMaterial({ color: /^birch/.test(lastInfo.v.insert_type) ? 0xe8cf9f : 0x3f6fa8, roughness: 0.7 });
  if (lastInfo.round && lastInfo.ell) {   // oval insert: a disc stretched into the ellipse
    const [cx, cy, z0, w, h, t] = lastInfo.ell.split(",").map(Number), b0 = lastBounds;
    panelObj = new THREE.Mesh(new THREE.CylinderGeometry(1, 1, t, 160), col); panelObj.rotation.x = Math.PI / 2; panelObj.scale.set(w / 2, 1, h / 2);
    panelObj.position.set(cx - lastCenter[0], cy - lastCenter[1], z0 + t / 2 - b0.lo[2]); scene.add(panelObj); return;
  }
  if (lastInfo.round) {   // round insert: a disc
    if (!lastInfo.disc) return;
    const [cx, cy, z0, d, t] = lastInfo.disc.split(",").map(Number), b0 = lastBounds;
    panelObj = new THREE.Mesh(new THREE.CylinderGeometry(d / 2, d / 2, t, 128), col); panelObj.rotation.x = Math.PI / 2;
    panelObj.position.set(cx - lastCenter[0], cy - lastCenter[1], z0 + t / 2 - b0.lo[2]); scene.add(panelObj); return;
  }
  if (!lastInfo.panel) return;
  const [x0, y0, z0, w, h, t] = lastInfo.panel.split(",").map(Number), b = lastBounds;
  panelObj = new THREE.Mesh(new THREE.BoxGeometry(w, h, t), new THREE.MeshStandardMaterial({ color: /^birch/.test(lastInfo.v.insert_type) ? 0xe8cf9f : 0x3f6fa8, roughness: 0.7 }));
  panelObj.position.set(x0 + w / 2 - lastCenter[0], y0 + h / 2 - lastCenter[1], z0 + t / 2 - b.lo[2]); scene.add(panelObj);
}
// cross-section of the frame face: slice the mesh with the plane x = x0 and draw it (y across the face, z up)
function drawSection(m, border, unitNow, round) {
  const cv = $("#section"); if (!cv) return;
  const b = meshBounds(m), x0 = round ? 12 : (b.lo[0] + b.hi[0]) / 2 + b.size[0] * 0.28, V = m.verts, I = m.idx;
  let ymax = border + 7; const zmax = b.hi[2] + 1.5, segs = [];
  for (let t = 0; t < I.length; t += 3) {
    const a = [I[t] * 3, I[t+1] * 3, I[t+2] * 3], pts = [];
    for (let k = 0; k < 3; k++) {
      const p = a[k], q = a[(k + 1) % 3], dx = V[q] - V[p], d0 = x0 - V[p];
      if ((V[p] - x0) * (V[q] - x0) < 0) { const f = d0 / dx; pts.push([V[p+1] + f * (V[q+1] - V[p+1]), V[p+2] + f * (V[q+2] - V[p+2])]); }
    }
    if (pts.length === 2 && pts[0][0] < ymax + 1.5 && pts[1][0] < ymax + 1.5 && (!round || (pts[0][0] > -0.5 && pts[1][0] > -0.5))) segs.push(pts);
  }
  if (round && segs.length) {   // the cut is a little off-centre, so the circle's outer edge sits slightly above y = 0: shift it back
    const y0 = Math.min(...segs.flat().map(p => p[0]));
    for (const s of segs) for (const p of s) p[0] -= y0;
  }
  const W = cv.width, H = cv.height, ctx = cv.getContext("2d"), pad = 22, sc = Math.min((W - 2 * pad) / ymax, (H - 2 * pad) / zmax);
  ctx.clearRect(0, 0, W, H); ctx.fillStyle = "#fff"; ctx.fillRect(0, 0, W, H);
  ctx.strokeStyle = "#e6dfd3"; ctx.lineWidth = 1; ctx.font = "10px system-ui"; ctx.fillStyle = "#8a7e70";
  const stepmm = unitNow === "in" ? MM_PER_IN / 4 : 5;
  for (let v = 0; v <= ymax; v += stepmm) { const X = pad + v * sc; ctx.beginPath(); ctx.moveTo(X, pad); ctx.lineTo(X, H - pad); ctx.stroke(); ctx.fillText(unitNow === "in" ? (v / MM_PER_IN).toFixed(2) : String(v), X - 6, H - 8); }
  ctx.strokeStyle = "#2b2620"; ctx.lineWidth = 1.6; ctx.beginPath();
  for (const [p, q] of segs) { ctx.moveTo(pad + p[0] * sc, H - pad - p[1] * sc); ctx.lineTo(pad + q[0] * sc, H - pad - q[1] * sc); }
  ctx.stroke(); ctx.fillStyle = "#8a7e70"; ctx.fillText("outer edge", pad, 12); ctx.fillText("art side →", W - 62, 12);
}

// ---------- v6: custom image texture (decoded in the browser, never uploaded anywhere)
// The picture is turned into a small grayscale grid (rows across the face, columns along one repeat) and written into
// the .scad as image_data = [[...]] before OpenSCAD runs. Dark = deep cut, white = untouched face.
let imgSrc = null, imgName = "";
const clampN = (x, a, b) => Math.max(a, Math.min(b, x));
function faceWidthEst(v) { return Math.max(1, Number(v.border) + 0.03 - 1.6); }          // textured band across the face (mm), roughly
function ringLenEst(v) {                                                                // length used for "once" / "count"
  const b = Number(v.border);
  if (v.shape === "round") return Math.PI * (Number(v.insert_d) + b);
  if (v.shape === "oval") { const a = (Number(v.panel_w) + b) / 2, c = (Number(v.panel_h) + b) / 2; return Math.PI * (3 * (a + c) - Math.sqrt((3 * a + c) * (a + 3 * c))); }
  return Math.max(Number(v.panel_w), Number(v.panel_h)) + 2 * b;                        // rectangle: the longer side
}
function imageGrid(v) {
  if (!imgSrc) return null;
  const wl = faceWidthEst(v), asp = imgSrc.width / imgSrc.height;
  const R = clampN(Math.round(wl / 0.33), 6, Math.min(64, imgSrc.height));   // about one sample per 0.33 mm (the mesh is sampled the same way)
  let C;
  if (v.image_fit === "tile") C = Math.round(R * asp);
  else { const n = v.image_fit === "once" ? 1 : Math.max(1, Number(v.image_repeats)); C = Math.round(ringLenEst(v) / n / 0.33); }
  C = clampN(C, 4, Math.min(512, Math.max(4, imgSrc.width)));
  // shrink in halves for a clean average, then to C x R
  let src = imgSrc;
  while (src.width / 2 > C * 2 && src.height / 2 > R * 2) { const h = document.createElement("canvas"); h.width = Math.round(src.width / 2); h.height = Math.round(src.height / 2); const hc = h.getContext("2d"); hc.imageSmoothingQuality = "high"; hc.drawImage(src, 0, 0, h.width, h.height); src = h; }
  const cv = document.createElement("canvas"); cv.width = C; cv.height = R; const cx = cv.getContext("2d");
  cx.fillStyle = "#fff"; cx.fillRect(0, 0, C, R); cx.imageSmoothingQuality = "high"; cx.drawImage(src, 0, 0, C, R);
  { const b = document.createElement("canvas"); b.width = C; b.height = R; const bc = b.getContext("2d"); bc.filter = "blur(0.45px)"; bc.drawImage(cv, 0, 0); cx.drawImage(b, 0, 0); }   // softens stair steps on hard edges
  const px = cx.getImageData(0, 0, C, R).data, data = new Uint8Array(C * R);
  for (let i = 0; i < C * R; i++) data[i] = Math.round(0.299 * px[4 * i] + 0.587 * px[4 * i + 1] + 0.114 * px[4 * i + 2]);
  return { R, C, data };
}
function scadFor(v) {
  const base = v.shape === "oval" ? OVAL_SCAD : v.shape === "round" ? ROUND_SCAD : SCAD;
  if (v.texture !== "image" || !imgSrc) return base;
  const g = imageGrid(v), rows = [];
  for (let j = 0; j < g.R; j++) rows.push("[" + Array.from(g.data.subarray(j * g.C, (j + 1) * g.C)).join(",") + "]");
  return base.replace(/^image_data = .*;$/m, () => "image_data = [" + rows.join(",") + "];   // " + (imgName || "uploaded image").replace(/[^\w .-]/g, "_") + ", " + g.C + " x " + g.R);
}
function drawImgPreview() {
  const cv = $("#imgprev"), info = $("#imginfo"); if (!cv) return;
  const v = values(), ctx = cv.getContext("2d"); ctx.clearRect(0, 0, cv.width, cv.height);
  if (!imgSrc) { info.textContent = "No image yet - the built-in leafy vine sample is used until you pick one."; cv.style.display = "none"; return; }
  const g = imageGrid(v); cv.style.display = "";
  const tiles = v.image_fit === "tile" ? 4 : 2, W = cv.width, H = Math.round(W / (g.C * tiles / g.R)); cv.height = clampN(H, 24, 140);
  const im = ctx.createImageData(g.C * tiles, g.R), con = Number(v.image_contrast) || 1;
  for (let t = 0; t < tiles; t++) for (let j = 0; j < g.R; j++) for (let i = 0; i < g.C; i++) {
    const ii = v.image_mirror && t % 2 ? g.C - 1 - i : i;
    let x = clampN((g.data[j * g.C + ii] / 255 - 0.5) * con + 0.5, 0, 1); if (v.image_invert) x = 1 - x;   // shown as the depth: dark = deep
    const o = 4 * (j * g.C * tiles + t * g.C + i); im.data[o] = im.data[o + 1] = im.data[o + 2] = Math.round(x * 255); im.data[o + 3] = 255;
  }
  const tmp = document.createElement("canvas"); tmp.width = g.C * tiles; tmp.height = g.R; tmp.getContext("2d").putImageData(im, 0, 0);
  ctx.imageSmoothingEnabled = false; ctx.drawImage(tmp, 0, 0, cv.width, cv.height);
  info.textContent = imgName + ": " + g.C + " x " + g.R + " samples per repeat (" + tiles + " repeats shown, top = outer edge of the frame). Dark = deepest cut.";
}
async function setImageFromDataURL(url, name) {
  const im = new Image(); im.src = url; await im.decode();
  const s = Math.min(1, 1024 / Math.max(im.naturalWidth, im.naturalHeight)), cv = document.createElement("canvas");
  cv.width = Math.max(1, Math.round(im.naturalWidth * s)); cv.height = Math.max(1, Math.round(im.naturalHeight * s));
  const c = cv.getContext("2d"); c.fillStyle = "#fff"; c.fillRect(0, 0, cv.width, cv.height); c.imageSmoothingQuality = "high"; c.drawImage(im, 0, 0, cv.width, cv.height);
  imgSrc = cv; imgName = name || "image"; drawImgPreview();
}
function setupImageBox() {
  const row = $("#row_image_fit"); if (!row) return;
  const box = document.createElement("div"); box.className = "row"; box.id = "imgbox";
  box.innerHTML = '<label for="imgfile">Your image (PNG or JPG)</label><div class="ctl"><input type="file" id="imgfile" accept="image/png,image/jpeg,image/webp,image/gif,image/bmp"></div>' +
    '<div class="desc">The picture is used in grayscale: <b>dark = deeper cut</b>, white = untouched face. Its top goes to the outer edge of the frame. Simple, high-contrast patterns (vines, knots, borders) work best. It stays in your browser.</div>' +
    '<canvas id="imgprev" width="330" height="60" style="width:100%;max-width:330px;border:1px solid #e2dbd0;border-radius:6px;image-rendering:pixelated;margin-top:6px"></canvas><div class="small" id="imginfo"></div>';
  row.parentNode.insertBefore(box, row);
  $("#imgfile").onchange = async e => { const f = e.target.files && e.target.files[0]; if (!f) return;
    const url = URL.createObjectURL(f); try { await setImageFromDataURL(url, f.name); } catch (err) { setStatus("Could not read that image: " + err.message, "err"); } finally { URL.revokeObjectURL(url); } };
  ["image_contrast", "image_repeats", "border", "insert_d", "panel_w", "panel_h"].forEach(n => { const a = $("#p_" + n), b = $("#r_" + n); [a, b].forEach(el => el && el.addEventListener("input", drawImgPreview)); });
  ["image_invert", "image_mirror", "image_fit", "shape"].forEach(n => { const a = $("#p_" + n); if (a) a.addEventListener("change", drawImgPreview); });
}

// ---------- engine
let lastMesh = null, lastName = "HueForge_Frame", lastInfo = null, lastParts = null;
// name the bodies of a round plate like the approved print file: frame / easel_with_notch / cross_piece_matches_recess
function namePlateParts(bodies, info) {
  const xb = info.xbar ? info.xbar.replace("XBAR_BOX=", "").split(",").map(Number) : null;
  const meta = bodies.map(mesh => { const b = meshBounds(mesh); return { mesh, b, area: b.size[0] * b.size[1] }; });
  let bar = null;
  if (xb) bar = meta.find(o => Math.abs(o.b.size[0] - xb[0]) < 0.1 && Math.abs(o.b.size[2] - xb[2]) < 0.1 && Math.abs(o.b.size[1] - xb[1]) < 0.1);
  const rest = meta.filter(o => o !== bar).sort((p, q) => q.area - p.area);
  const parts = [];
  if (rest[0]) parts.push({ name: rest.length === 1 ? "frame_with_easel_in_bay_tabs" : "frame", mesh: rest[0].mesh });
  if (rest[1]) parts.push({ name: "easel_with_notch", mesh: rest[1].mesh });
  rest.slice(2).forEach((o, i) => parts.push({ name: "part_" + (i + 3), mesh: o.mesh }));
  if (bar) parts.push({ name: "cross_piece_matches_recess", mesh: bar.mesh });
  return parts;
}
const make3mf = () => lastParts && lastParts.length > 1 ? to3mfParts(lastMesh, lastParts, lastName) : to3mf(lastMesh, lastName);
async function generate() {
  const btn = $("#gen"); btn.disabled = true; setStatus("Generating…", "busy");
  await new Promise(r => setTimeout(r, 30));
  const v = values(), log = [];
  try {
    const t0 = performance.now();
    const o = await createOpenSCAD({ print: s => log.push(s), printErr: s => log.push(s) });
    const inst = o.getInstance();
    const oval = v.shape === "oval", round = v.shape === "round" || oval;   // "round" = any curved frame (round or oval)
    const names = oval ? OVAL_NAMES : round ? ROUND_NAMES : RECT_NAMES, send = {};
    for (const k of Object.keys(v)) if (names.has(k)) send[k] = v[k];
    const scadText = scadFor(v);
    inst.FS.writeFile("/in.scad", scadText);
    let rc; try { rc = inst.callMain(buildArgs(send, types)); } catch (e) { rc = e; }
    let stl = null; try { stl = inst.FS.readFile("/out.stl"); } catch (e) {}
    const tEngine = performance.now() - t0;
    const info = parseEcho(log);
    if (!stl || rc !== 0 || info.errors.length) throw new Error((info.errors.join("\n") || "OpenSCAD failed") + "\n" + log.slice(-8).join("\n"));
    const m = cleanStl(stl); lastMesh = m;
    const b = meshBounds(m);
    const tag = (v.profile !== "flat" ? "_" + v.profile : "") + (v.texture !== "none" ? "_" + v.texture : "");
    lastName = oval ? `HueForge_and_Laser_Oval_Frame_${v.panel_w}x${v.panel_h}mm${tag}_${v.part}` : round ? `HueForge_and_Laser_Round_Frame_${v.insert_d}mm${tag}_${v.part}` : `HueForge_and_Laser_Frame_${v.panel_w}x${v.panel_h}mm${tag}_${v.part}`;
    lastParts = null;
    if (round && v.part === "frame_with_stand") lastParts = namePlateParts(splitBodies(m), info);
    showMesh(m, $("#viewback").checked ? "back" : "front");
    drawSection(m, v.border, unit, round);
    const inBay = info.bay && info.bay.includes("=true");
    lastInfo = { panel: info.panel && info.panel.replace("PANEL_BOX=", ""), size: b.size, pocket: info.pocket, inBay, v, round, oval, disc: info.disc && info.disc.replace("PANEL_DISC=", ""), ell: info.ell && info.ell.replace("PANEL_ELLIPSE=", ""), outerH: oval && info.outer ? Number(info.outer.split("x")[1]) : 0, outerD: round && info.outer ? Number(info.outer.match(/=([\d.]+)/)[1]) : 0, frameH: round && info.outer ? Number(info.outer.split("x").pop()) : 0, xbar: info.xbar && info.xbar.replace("XBAR_BOX=", "").split(",").map(Number), nParts: lastParts ? lastParts.length : 1, warnings: info.warnings, tris: m.idx.length / 3, secs: (performance.now() - t0) / 1000, engine: tEngine / 1000, face: info.face };
    showPanel(); showInfo();
    setStatus("Done - download below.", "ok");
    $("#dl_stl").disabled = $("#dl_3mf").disabled = false;
    window.__lastResult = { ok: true, triangles: m.idx.length / 3, size: b.size, inBay, warnings: info.warnings, seconds: lastInfo.secs, engineSeconds: lastInfo.engine };
  } catch (e) {
    setStatus("Error: " + e.message, "err"); window.__lastResult = { ok: false, error: String(e.message) };
  } finally { btn.disabled = false; }
}
function showInfo() {
  const i = lastInfo; if (!i) return;
  const sepNote = i.round && i.v.part === "frame_with_stand" ? (i.inBay ? "Easel printed <b>in the back bay</b> with breakaway tabs (one piece with the frame); the cross piece is a separate part below it." : "Easel and cross piece are separate parts on the plate, beside the frame.") : i.v.part === "frame_with_stand" ? (i.inBay ? "Stand printed <b>in the lower bay</b> with breakaway tabs (one piece)." :
    "<b>Stand did not fit in the bay at this size</b> - it is placed <b>beside</b> the frame instead (two pieces on one plate).") : "";
  let pocket = "";
  if (i.pocket && i.oval) { const m = i.pocket.match(/POCKET_MM=([\d.]+) x ([\d.]+) x ([\d.]+)/); if (m) pocket = `oval ${fmt(+m[1])} long × ${fmt(+m[2])} high × ${fmt(+m[3])} deep`; }
  else if (i.pocket && i.round) { const m = i.pocket.match(/POCKET_MM=([\d.]+) x [\d.]+ x ([\d.]+)/); if (m) pocket = `⌀ ${fmt(+m[1])} × ${fmt(+m[2])} deep`; }
  else if (i.pocket) { const m = i.pocket.match(/POCKET_MM=([\d.]+) x ([\d.]+) x ([\d.]+)/); if (m) pocket = `${fmt(+m[1])} × ${fmt(+m[2])} × ${fmt(+m[3])} deep`; }
  const inf = $("#infill"), hasBar = i.round && (i.v.part === "frame_with_stand" || i.v.part === "xbar_only") && i.xbar;
  inf.style.display = hasBar ? "" : "none";
  if (hasBar) inf.innerHTML = `<b>Print the cross piece at 100% infill.</b> It is ${fmt(i.xbar[0])} long, the same as ${i.oval ? "the oval glue pocket's horizontal size" : "the glue-pocket diameter"}, ${fmt(i.xbar[1])} deep and ${fmt(i.xbar[2])} tall.` +
    (i.v.part === "frame_with_stand" ? (lastParts && lastParts.length > 1 ? ` The 3MF holds ${lastParts.length} separate objects (${lastParts.map(p => p.name).join(", ")}), so you can give the cross piece its own infill setting in the slicer.` : " In the 3MF the frame, easel and cross piece are separate solids; to set 100% infill on the cross piece alone, use \"Cross piece only\" or set it for that object in your slicer.") : "");
  $("#info").innerHTML = (i.oval ? `<div><b>Frame:</b> oval ${fmt(i.outerD)} × ${fmt(i.outerH)} outside, ${fmt(i.frameH)} thick. <b>Plate:</b> ${i.size.map(x => fmt(x).replace(/ (mm|in)$/, "")).join(" × ")} ${unit}</div>` : i.round ? `<div><b>Frame:</b> ⌀ ${fmt(i.outerD)} outside, ${fmt(i.frameH)} thick. <b>Plate:</b> ${i.size.map(x => fmt(x).replace(/ (mm|in)$/, "")).join(" × ")} ${unit}</div>` : `<div><b>Frame size:</b> ${i.size.map(x => fmt(x).replace(/ (mm|in)$/, "")).join(" × ")} ${unit}</div>`) +
    (pocket ? `<div><b>Pocket:</b> ${pocket}</div>` : "") +
    `<div><b>Face:</b> ${i.v.profile}${i.v.texture !== "none" ? " + " + i.v.texture : ""}, ${fmt(i.v.border)} wide</div>` +
    (sepNote ? `<div>${sepNote}</div>` : "") +
    (i.warnings.length ? `<div class="warn">${i.warnings.map(convText).join("<br>")}</div>` : "") +
    `<div class="small">${i.tris} triangles, ${i.secs.toFixed(1)} s total (${i.engine.toFixed(1)} s in the OpenSCAD engine)</div>`;
}
function setStatus(t, cls) { const s = $("#status"); s.textContent = t; s.className = cls || ""; }
function download(bytes, name, mime) {
  const a = document.createElement("a"); a.href = URL.createObjectURL(new Blob([bytes], { type: mime })); a.download = name;
  document.body.appendChild(a); a.click(); setTimeout(() => { URL.revokeObjectURL(a.href); a.remove(); }, 1000);
}
window.__hf = { generate, values, imageGrid: () => { const g = imageGrid(values()); return g && { R: g.R, C: g.C }; }, setImageFromDataURL, setUnit, cam: (px, py, pz, tx, ty, tz) => { camera.position.set(px, py, pz); controls.target.set(tx, ty, tz); controls.update(); }, grid: on => { gridObj.visible = !!on; }, lights: (hemi, key, x, y, z) => { L.hemi.intensity = hemi; L.key.intensity = key; L.key.position.set(x, y, z); }, bounds: () => lastBounds, get unit() { return unit; }, setView, get stl() { return lastMesh && toBinaryStl(lastMesh); }, get threemf() { return lastMesh && make3mf(); }, get parts() { return lastParts ? lastParts.map(p => ({ name: p.name, size: meshBounds(p.mesh).size, tris: p.mesh.idx.length / 3 })) : null; } };

window.addEventListener("DOMContentLoaded", async () => {
  buildForm(); initViewer();
  $("#gen").onclick = generate;
  $("#reset").onclick = resetForm;
  $("#u_mm").onclick = () => setUnit("mm"); $("#u_in").onclick = () => setUnit("in");
  $("#dl_stl").onclick = () => lastMesh && download(toBinaryStl(lastMesh), lastName + ".stl", "model/stl");
  $("#dl_3mf").onclick = async () => { if (!lastMesh) return; $("#dl_3mf").disabled = true; try { download(await make3mf(), lastName + ".3mf", "model/3mf"); } finally { $("#dl_3mf").disabled = false; } };
  $("#dl_scad").onclick = () => { const v = values(), t = new TextEncoder().encode(scadFor(v));   // with an uploaded image texture the .scad carries the image too
    shapeNow() === "oval" ? download(t, "HueForge_and_Laser_Engraving_Oval_Frame_Customizer.scad", "text/plain") : isRound() ? download(t, "HueForge_and_Laser_Engraving_Round_Frame_Customizer.scad", "text/plain") : download(t, "HueForge_and_Laser_Engraving_Frame_Customizer.scad", "text/plain"); };
  $("#viewback").onchange = () => setView($("#viewback").checked ? "back" : "front");
  $("#showpanel").onchange = showPanel;
  $("#viewcorner").onclick = () => { $("#viewback").checked = false; setView("corner"); };
  setStatus("Loading the OpenSCAD engine…", "busy");
  try { await createOpenSCAD({ print: () => {}, printErr: () => {} }); setStatus("Ready.", "ok"); await generate(); }
  catch (e) { setStatus("Could not start OpenSCAD: " + e.message, "err"); }
});
