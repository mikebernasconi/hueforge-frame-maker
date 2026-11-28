import * as THREE from "three";
import { OrbitControls } from "three/examples/jsm/controls/OrbitControls.js";
import { toCreasedNormals } from "three/examples/jsm/utils/BufferGeometryUtils.js";
import { createOpenSCAD } from "../build/openscad.js";
import SCAD from "./frame.scad";
import { parseCustomizer, buildArgs, cleanStl, toBinaryStl, to3mf, meshBounds, parseEcho } from "./core.js";

const $ = s => document.querySelector(s);
const APP = "HueForge and Laser Engraving Frame Creator";
const tabs = parseCustomizer(SCAD);
const types = {}, defaults = {}, P = {};
tabs.forEach(t => t.params.forEach(p => { types[p.name] = p.type; defaults[p.name] = p.value; P[p.name] = p; }));

// ---------- units: everything is stored and sent to OpenSCAD in mm; the form can show inches
const MM_PER_IN = 25.4;
const LENGTH = new Set(["panel_w", "panel_h", "panel_t", "border", "profile_relief", "texture_depth", "texture_scale", "clearance", "pocket_depth",
  "ledge_w", "outer_fillet", "corner_r", "gusset", "stand_cl", "stand_t", "stand_reach", "bay_gap", "tab_t", "tab_w", "tab_neck"]);
let unit = "mm";
try { unit = localStorage.getItem("hf_unit") === "in" ? "in" : "mm"; } catch (e) {}
const isLen = n => LENGTH.has(n);
const toDisp = mm => unit === "in" ? Number((mm / MM_PER_IN).toFixed(4)) : mm;
const inchStep = p => (p.name === "panel_w" || p.name === "panel_h") ? 0.01 : p.step < 0.1 ? 0.001 : p.step < 0.5 ? 0.005 : 0.01;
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
const NICE = { panel_w: "Insert width", panel_h: "Insert height", panel_t: "Insert thickness", part: "What to make", insert_type: "Insert type",
  border: "Frame face width", profile: "Molding profile", profile_relief: "Profile relief", texture: "Face texture", texture_depth: "Texture depth",
  texture_scale: "Texture feature size", texture_detail: "Texture detail", clearance: "Clearance per side", pocket_depth: "Glue pocket depth",
  ledge_w: "Glue ledge width", outer_fillet: "Outer edge fillet (Flat only)", corner_r: "Outer corner radius", gusset: "Back corner gussets",
  stand_cl: "Stand clearance per side", stand_lean: "Stand lean (deg)", bay_gap: "Bay gap", tab_t: "Tab thickness", tab_w: "Tab width", tab_neck: "Tab neck width",
  stand_t: "Stand thickness", stand_reach: "Stand foot reach (0 = auto)" };
const labelOf = p => { const l = NICE[p.name] || p.name.replace(/_/g, " "); return isLen(p.name) ? `${l} (<span class="u">${unit}</span>)` : l; };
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
  applyUnits(null); updateDeps();
}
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
    const d = $(`#d_${p.name}`); if (d) d.innerHTML = p.desc ? convText(p.desc) : "";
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
  const flat = g("profile") === "flat", tex = g("texture") !== "none", birch = /^birch/.test(g("insert_type"));
  set("profile_relief", flat, "Flat has no relief - pick another profile to use this.");
  set("outer_fillet", !flat, "Only the Flat profile uses this; the other profiles shape their own outer edge.");
  set("texture_depth", !tex, "Pick a texture first."); set("texture_scale", !tex, "Pick a texture first."); set("texture_detail", !tex, "Pick a texture first.");
  set("panel_t", g("insert_type") !== "print" && g("insert_type") !== "custom", "Set by the insert type.");
  set("pocket_depth", g("insert_type") !== "print", "Laser panels get a pocket of thickness + 1 mm automatically (at least this deep).");
  if (birch) $("#n_pocket_depth").textContent = "";
}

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
  if (!$("#showpanel").checked || !lastInfo || !lastInfo.panel || !meshObj) return;
  const [x0, y0, z0, w, h, t] = lastInfo.panel.split(",").map(Number), b = lastBounds;
  panelObj = new THREE.Mesh(new THREE.BoxGeometry(w, h, t), new THREE.MeshStandardMaterial({ color: /^birch/.test(lastInfo.v.insert_type) ? 0xe8cf9f : 0x3f6fa8, roughness: 0.7 }));
  panelObj.position.set(x0 + w / 2 - lastCenter[0], y0 + h / 2 - lastCenter[1], z0 + t / 2 - b.lo[2]); scene.add(panelObj);
}
// cross-section of the frame face: slice the mesh with the plane x = x0 and draw it (y across the face, z up)
function drawSection(m, border, unitNow) {
  const cv = $("#section"); if (!cv) return;
  const b = meshBounds(m), x0 = (b.lo[0] + b.hi[0]) / 2 + b.size[0] * 0.28, V = m.verts, I = m.idx;
  const ymax = border + 7, zmax = b.hi[2] + 1.5, segs = [];
  for (let t = 0; t < I.length; t += 3) {
    const a = [I[t] * 3, I[t+1] * 3, I[t+2] * 3], pts = [];
    for (let k = 0; k < 3; k++) {
      const p = a[k], q = a[(k + 1) % 3], dx = V[q] - V[p], d0 = x0 - V[p];
      if ((V[p] - x0) * (V[q] - x0) < 0) { const f = d0 / dx; pts.push([V[p+1] + f * (V[q+1] - V[p+1]), V[p+2] + f * (V[q+2] - V[p+2])]); }
    }
    if (pts.length === 2 && pts[0][0] < ymax && pts[1][0] < ymax) segs.push(pts);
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

// ---------- engine
let lastMesh = null, lastName = "HueForge_Frame", lastInfo = null;
async function generate() {
  const btn = $("#gen"); btn.disabled = true; setStatus("Generating…", "busy");
  await new Promise(r => setTimeout(r, 30));
  const v = values(), log = [];
  try {
    const t0 = performance.now();
    const o = await createOpenSCAD({ print: s => log.push(s), printErr: s => log.push(s) });
    const inst = o.getInstance();
    inst.FS.writeFile("/in.scad", SCAD);
    let rc; try { rc = inst.callMain(buildArgs(v, types)); } catch (e) { rc = e; }
    let stl = null; try { stl = inst.FS.readFile("/out.stl"); } catch (e) {}
    const tEngine = performance.now() - t0;
    const info = parseEcho(log);
    if (!stl || rc !== 0 || info.errors.length) throw new Error((info.errors.join("\n") || "OpenSCAD failed") + "\n" + log.slice(-8).join("\n"));
    const m = cleanStl(stl); lastMesh = m;
    const b = meshBounds(m);
    const tag = (v.profile !== "flat" ? "_" + v.profile : "") + (v.texture !== "none" ? "_" + v.texture : "");
    lastName = `HueForge_and_Laser_Frame_${v.panel_w}x${v.panel_h}mm${tag}_${v.part}`;
    showMesh(m, $("#viewback").checked ? "back" : "front");
    drawSection(m, v.border, unit);
    const inBay = info.bay && info.bay.includes("=true");
    lastInfo = { panel: info.panel && info.panel.replace("PANEL_BOX=", ""), size: b.size, pocket: info.pocket, inBay, v, warnings: info.warnings, tris: m.idx.length / 3, secs: (performance.now() - t0) / 1000, engine: tEngine / 1000, face: info.face };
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
  const sepNote = i.v.part === "frame_with_stand" ? (i.inBay ? "Stand printed <b>in the lower bay</b> with breakaway tabs (one piece)." :
    "<b>Stand did not fit in the bay at this size</b> - it is placed <b>beside</b> the frame instead (two pieces on one plate).") : "";
  let pocket = "";
  if (i.pocket) { const m = i.pocket.match(/POCKET_MM=([\d.]+) x ([\d.]+) x ([\d.]+)/); if (m) pocket = `${fmt(+m[1])} × ${fmt(+m[2])} × ${fmt(+m[3])} deep`; }
  $("#info").innerHTML = `<div><b>Frame size:</b> ${i.size.map(x => fmt(x).replace(/ (mm|in)$/, "")).join(" × ")} ${unit}</div>` +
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
window.__hf = { generate, values, setUnit, cam: (px, py, pz, tx, ty, tz) => { camera.position.set(px, py, pz); controls.target.set(tx, ty, tz); controls.update(); }, grid: on => { gridObj.visible = !!on; }, lights: (hemi, key, x, y, z) => { L.hemi.intensity = hemi; L.key.intensity = key; L.key.position.set(x, y, z); }, bounds: () => lastBounds, get unit() { return unit; }, setView, get stl() { return lastMesh && toBinaryStl(lastMesh); }, get threemf() { return lastMesh && to3mf(lastMesh, lastName); } };

window.addEventListener("DOMContentLoaded", async () => {
  buildForm(); initViewer();
  $("#gen").onclick = generate;
  $("#reset").onclick = resetForm;
  $("#u_mm").onclick = () => setUnit("mm"); $("#u_in").onclick = () => setUnit("in");
  $("#dl_stl").onclick = () => lastMesh && download(toBinaryStl(lastMesh), lastName + ".stl", "model/stl");
  $("#dl_3mf").onclick = async () => { if (!lastMesh) return; $("#dl_3mf").disabled = true; try { download(await to3mf(lastMesh, lastName), lastName + ".3mf", "model/3mf"); } finally { $("#dl_3mf").disabled = false; } };
  $("#dl_scad").onclick = () => download(new TextEncoder().encode(SCAD), "HueForge_and_Laser_Engraving_Frame_Customizer.scad", "text/plain");
  $("#viewback").onchange = () => setView($("#viewback").checked ? "back" : "front");
  $("#showpanel").onchange = showPanel;
  $("#viewcorner").onclick = () => { $("#viewback").checked = false; setView("corner"); };
  setStatus("Loading the OpenSCAD engine…", "busy");
  try { await createOpenSCAD({ print: () => {}, printErr: () => {} }); setStatus("Ready.", "ok"); await generate(); }
  catch (e) { setStatus("Could not start OpenSCAD: " + e.message, "err"); }
});
