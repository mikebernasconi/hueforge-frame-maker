// =====================================================================
//  HueForge and Laser Engraving Frame Creator  -  OVAL frame
//  Design: Michael Bernasconi.  A fully oval (true ellipse) floating frame with a glue-in oval insert
//  (a HueForge print or a laser-engraved oval), a keyhole for hanging on a screw, and a
//  slide-in easel on two dovetails with a separate snap-in CROSS PIECE that clicks into a
//  notch in the bottom of the easel foot so the frame cannot tip sideways.
//  Same molding profiles and textures as the rectangular frame.  Single self-contained file.
//
//  Print: frame back face down, easel flat, cross piece flat.  NO supports, NO brim.
//  PRINT THE CROSS PIECE AT 100% INFILL.  Cross piece length = horizontal size of the glue
//  pocket (= oval length + 2 x clearance), also when the oval is taller than it is wide.
// =====================================================================

/* [Your insert] */
// Oval length = the HORIZONTAL size of your oval insert, side to side (mm)
panel_w = 133.33; // [30:0.01:400]
// Oval height = the VERTICAL size of your oval insert, top to bottom (mm)
panel_h = 200; // [30:0.01:400]
// What goes in the frame. The two Baltic birch choices set the insert thickness and a matching glue pocket for you
insert_type = "print"; // [print:HueForge print (thickness below), birch3:Laser oval - 3 mm (1/8 in) Baltic birch, birch6:Laser oval - 6 mm (1/4 in) Baltic birch, custom:Laser oval - other thickness (below)]
// Thickness of your insert (mm) - used for the HueForge print and for "other thickness"
panel_t = 2.4; // [0.6:0.1:8]
// What to make
part = "frame_with_stand"; // [frame_with_stand:Frame + easel + cross piece (one plate), frame_only:Frame only, easel_only:Easel only, xbar_only:Cross piece only]

/* [Frame style - molding profile and texture] */
// Frame face width seen from the front (mm)
border = 4; // [3:0.5:40]
// Molding profile = the cross-section of the frame face (same set as the rectangular frame)
profile = "flat"; // [flat:Flat (with outer fillet), rounded:Rounded / bullnose, bevel:Bevel (slopes down to the art), reverse:Reverse bevel (slopes up to the art), cove:Cove (concave groove), ogee:Ogee (S-curve), scoop:Scoop (raised rim and concave sweep), stepbead:Step and bead (classic)]
// How far the profile rises or dips (mm). Ignored for Flat
profile_relief = 2; // [0.5:0.25:5]
// Texture on the front face. It follows the profile surface and wraps around the oval without a seam
texture = "none"; // [none:None, wood:Wood grain, knurl:Knurl / diamond, hammered:Hammered / stipple, rope:Rope / twist, reeded:Reeded (round ridges), fluted:Fluted (concave grooves), brick:Brick / stone, basket:Basket weave, herring:Herringbone, hex:Honeycomb / hex, scales:Fish scales, beads:Beaded / pearl, bamboo:Bamboo, waves:Waves, xhatch:Crosshatch, greek:Greek key, rays:Sunburst rays, image:Custom image (upload in the app)]
// Texture depth (mm), cut INTO the face
texture_depth = 0.5; // [0.2:0.05:1]
// Size of one texture feature (mm)
texture_scale = 2.5; // [1:0.25:8]
// Draft is the fastest. Fine takes longer and makes a bigger file
texture_detail = "standard"; // [draft:Draft (fast), standard:Standard, fine:Fine (slow)]

/* [Image texture (texture = Custom image)] */
// How the image runs along the face. Tile repeats it at its own proportions. Once stretches it once around a round or oval frame (once per side on a rectangle). Count uses the number of repeats below
image_fit = "tile"; // [tile:Tile at the image's own proportions, once:Once around (once per side on a rectangle), count:Number of repeats below]
// Repeats around a round or oval frame, or along the longer side of a rectangle (only for "Number of repeats")
image_repeats = 8; // [1:1:60]
// Mirror every other repeat, so the repeats always meet without a seam even when the image's left and right edges don't match
image_mirror = true;
// Swap dark and light (light areas cut deepest)
image_invert = false;
// Image contrast (1 = as is; higher = crisper, more black and white)
image_contrast = 1; // [0.5:0.1:3]

/* [Advanced - frame] */
// Gap around the insert, PER SIDE (mm). Pocket = oval + 2 x clearance (length and height)
clearance = 0.2; // [0:0.05:1]
// Glue pocket depth (mm)
pocket_depth = 4; // [2:0.5:8]
// Glue ledge width the insert rests on (mm)
ledge_w = 3.5; // [2:0.5:6]
// Rounded fillet on the outer front edge of the Flat profile (mm, 0 = sharp)
outer_fillet = 1.5; // [0:0.25:3]
// Crossbar across the back (stiffness) - only added on big frames (oval 200 mm and up in either direction)
crossbar = true;
// Crossbar height as a fraction of the frame height (keep it above the stand slots)
crossbar_frac = 0.55; // [0.45:0.01:0.8]
// Keyhole for hanging on a screw (#6-#8 pan head)
keyhole = true;

/* [Advanced - stand] */
// Lean back angle with the stand in (degrees)
stand_lean = 10; // [5:0.5:20]
// Dovetail sliding clearance PER SIDE (mm). 0.1 mm = snug on a Bambu H2C; raise to 0.12-0.15 mm if too tight
stand_cl = 0.1; // [0.05:0.01:0.3]
// Height of the lower dovetail slot, fraction of the frame height
slot_lo_frac = 0.2; // [0.12:0.01:0.3]
// Height of the upper dovetail slot, fraction of the frame height
slot_hi_frac = 0.35; // [0.25:0.01:0.45]
// Easel thickness = its print height (mm); must stay below the frame depth to print in the bay
stand_t = 10; // [6:0.5:11]
// Foot distance behind the frame (mm, 0 = automatic, about 20% of the frame height)
stand_reach = 0; // [0:1:80]

/* [Advanced - stand in bay / tabs] */
// Print the easel inside the frame's back bay (falls back to beside the frame if it doesn't fit)
stand_in_bay = true;
// Air gap between the easel and the frame in the bay (mm)
bay_gap = 0.5; // [0.3:0.05:1]
// Breakaway tab thickness = height above the bed (mm)
tab_t = 0.6; // [0.4:0.1:1.2]
// Breakaway tab width (mm)
tab_w = 2.5; // [1.5:0.1:4]
// Width of the V-neck where the tab breaks (mm). Bigger = stronger, harder to snap
tab_neck = 0.8; // [0.4:0.1:1.6]

/* [Hidden] */
pocket_fillet = 0; ledge_t = 1.2; fillet_steps = 10; back_depth = 7.4;
key_head_d = 9.0; key_slot_w = 4.5; key_slot_len = 10; key_lip_t = 2.0; key_head_room = 3.2; key_roof = 1.0;
key_from_top = 12; crossbar_min_d = 200;
dt_neck = 6; dt_wide = 9; dt_depth = 4; recv_wall = 3.5; mouth_chamfer = 0.4;
stand_top_pad = 8; stand_top_d = 10; stand_lift = 1.0; foot_len = 8; foot_h = 6; stand_web = 6; tongue_chamfer = 0.4;
// --- easel + snap cross piece ---
xb_notch_w = 6; xb_depth = 4; xb_cl = 0.15; xb_foot_len = 12; xb_rib = 0.3; xb_rib_w = 1.6; xb_rib_cl = 0.1;
xb_play = 0.2;
xb_wing_h = max(9, round(0.09 * max(panel_w, panel_h)));    // wing height scales with the larger oval size
xb_wing_d = max(14, round(0.13 * max(panel_w, panel_h)));   // wing depth (fore-aft)
crossbar_w = 8;
bed_x = 325; bed_y = 320;
tab_taper = 1.2;

$fn = 48;
eps = 0.01;
function r1(v) = round(v*10)/10;

// ---------------------------------------------------------------- derived
function eper(a, b) = PI*(3*(a + b) - sqrt((3*a + b)*(a + 3*b)));   // ellipse perimeter (Ramanujan)
pa    = panel_w/2 + clearance;            // pocket semi-axis, horizontal
pb    = panel_h/2 + clearance;            // pocket semi-axis, vertical
Ao    = pa + border;                      // outer semi-axes
Bo    = pb + border;
OW    = 2*Ao;                             // outer length (horizontal)
OH    = 2*Bo;                             // outer height (vertical)
Ro    = Bo;                               // height of the oval's centre (its bottom touches y = 0)
OD    = OH;                               // vertical size: slot heights, crossbar height and foot reach scale with it, as on the round frame
NP    = min(720, max(180, ceil(eper(pa, pb)/0.35)));   // facets of the pocket ellipse (fit-critical)

z_need_key  = keyhole ? key_lip_t + 1 + key_head_room + key_roof : 0;
z_need_slot = dt_depth + 2;
z_seat = back_depth > 0 ? back_depth : max(z_need_key, z_need_slot, ledge_t + 2);
pt_  = insert_type == "birch3" ? 3 : insert_type == "birch6" ? 6 : panel_t;
pd   = insert_type == "print" ? pocket_depth : max(pocket_depth, pt_ + 1);
D = z_seat + pd;
panel_recess = pd - pt_;

SWk = key_head_d + 9;
SWr = stand_t + 2*stand_cl + 2*recv_wall;
SW  = max(SWk, SWr);
use_cb = crossbar && max(panel_w, panel_h) >= crossbar_min_d;
y_lo_  = max(slot_lo_frac * OD, border + ledge_w + 2 + dt_wide/2);
yss    = [y_lo_, max(slot_hi_frac * OD, y_lo_ + dt_wide + 6)];
ys     = max(yss);
ys_lo  = min(yss);
x_stop = stand_t/2 + stand_cl;
yc     = crossbar_frac * OD;
F      = stand_reach > 0 ? stand_reach : max(30, 0.2*OD);
y_top  = ys + dt_wide/2 + stand_top_pad;
L      = stand_lean;

// ---------------------------------------------------------------- stand support geometry (easel + snap cross piece)
function tab(z) = [z, -z*tan(L)];     // point on the table line (through the frame's back-bottom edge, lowered by hb)
upv  = [sin(L), cos(L)];
is_xb = true; has_easel = true; hb = 0;
foot_len_e = is_xb ? xb_foot_len : foot_len;
B1 = tab(-(F - foot_len_e));
B2 = tab(-F);
B3 = B2 + foot_h*upv;
stand_pts = [[0, stand_lift], B1, B2, B3, [-stand_top_d, y_top], [0, y_top]];
function hw(z) = dt_neck/2 + (dt_wide - dt_neck)/2 * z/dt_depth;
function slot_pts_at(y) = [[-1, y - hw(-1)], [dt_depth, y - dt_wide/2], [dt_depth, y + dt_wide/2], [-1, y + hw(-1)]];

// ---------------------------------------------------------------- molding profile + texture on a round face
// Same height-field idea as v4: rings of constant radius, z = f(profile, texture).  The face is ONE polyhedron.
// Every profile ends at height D at the art side, so the pocket never changes.
R         = profile_relief;
W         = border + 0.03;
rf_       = min(outer_fillet, border - pocket_fillet - 1, D - 1);
flat_plain = profile == "flat" && texture == "none";
function sq(x)    = sqrt(max(0, x));
function sstep(x) = let(c = min(max(x, 0), 1)) c*c*(3 - 2*c);
function fr(x)    = x - floor(x);
function fil(u)   = rf_ > 0 && u < rf_ ? rf_ - sq(rf_*rf_ - (rf_ - u)*(rf_ - u)) : 0;
function sum(v)   = v * [for (i = v) 1];
function pg(t) =
  profile == "rounded" ? -(1 - sq(1 - (1 - t)*(1 - t))) :
  profile == "bevel"   ? (1 - t) :
  profile == "reverse" ? -(1 - t) :
  profile == "cove"    ? -sq(1 - pow(2*min(max((t - 0.12)/0.76, 0), 1) - 1, 2)) :
  profile == "ogee"    ? 0.5*(1 + cos(180*t)) :
  profile == "scoop"   ? (1 - sq(1 - (1 - t)*(1 - t))) :
  profile == "stepbead"?
      (t < 0.22 ? -0.55 + 0.55*sstep((t - 0.215)/0.02) :
       t < 0.52 ? 0 :
       t < 0.60 ? -0.35*sin(180*(t - 0.52)/0.08) :
                  0.55*sin(180*(t - 0.6)/0.4)) :
  0;
function zprof(t) = profile == "flat" ? D - fil(W*t) : D + R*pg(t);
PM    = 240;
ptm   = [for (m = [0:PM]) (1 - cos(180*m/PM))/2];
pzm   = [for (t = ptm) zprof(t)];
pseg  = [for (m = [1:PM]) norm([W*(ptm[m] - ptm[m-1]), pzm[m] - pzm[m-1]])];
pcum  = [for (m = [0:PM]) m == 0 ? 0 : sum([for (i = [0:m-1]) pseg[i]])];
Lw    = pcum[PM];
Dtop  = flat_plain ? D : max(pzm);
function t_at(w) = let(m = min(PM - 1, max(0, len([for (c = pcum) if (c <= w) 1]) - 1)),
                       f = (w - pcum[m]) / max(pcum[m+1] - pcum[m], 1e-9)) ptm[m] + f*(ptm[m+1] - ptm[m]);

tp    = texture_scale;

// ---------------------------------------------------------------- v6 textures (basket ... rays, custom image)
// Same rules as the v4/v5 textures: a depth fraction 0..1 cut INTO the face (never above it), faded to zero over the
// clean lip at both edges, sampled on the same height-field grid, so it follows the profile and prints face-up.
// Every new pattern has a period PA6 along the face; the code fits a WHOLE number of periods around a round or oval
// frame (no seam) and along each side of a rectangle (the pattern starts and ends the same way at each miter).
image_data = [[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0,0,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,255,255,255,38,38,38,38,38,38,38,255,255,255,0,0,0,0,255],[0,255,255,255,255,255,255,255,255,255,38,38,38,38,38,255,255,255,255,255,255,255,255,255,0,0,0,0,255,255,255,255,38,38,38,38,38,38,38,38,38,255,255,255,255,0,0,0],[0,0,0,0,255,255,255,255,38,38,38,38,38,38,38,38,38,255,255,255,255,0,0,0,0,255,255,255,255,255,255,255,255,255,38,38,38,38,38,255,255,255,255,255,255,255,255,255],[255,255,0,0,0,0,255,255,255,38,38,38,38,38,38,38,255,255,255,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,0,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]];
L6ref  = eper(Ao - W/2, Bo - W/2);                                         // reference length: perimeter at mid face (round/oval) or longer side (rectangle)
T6     = ["basket", "herring", "hex", "scales", "beads", "bamboo", "waves", "xhatch", "greek", "rays", "image"];
v6     = len([for (t = T6) if (t == texture) 1]) > 0;
lip6   = min(0.8, Lw*0.12);
wl6    = Lw - 2*lip6;                                        // textured band across the face (mm)
s3     = sqrt(3);
b6_n   = max(1, round(wl6/(3*tp)));  b6_c = wl6/b6_n;        // basket: square cells of 3 strands
x6_F   = 1.8*tp;                                             // honeycomb: cell size flat to flat
f6_n   = max(1, round(wl6/(1.4*tp)));  f6_h = wl6/f6_n;            // fish scales: rows across, scale radius
e6_n   = max(1, round(wl6/(1.2*tp)));  e6_d = wl6/e6_n;      // beads: rows across, bead pitch
m6_n   = max(1, round(wl6/(2*tp)));  m6_w = wl6/m6_n;  m6_L = 4*tp;   // bamboo: culms across, node spacing
w6_n   = max(1, round(wl6/tp));  w6_p = wl6/w6_n;  w6_L = 4*tp;       // waves: crests across, wave length
g6_rows = wl6/9 >= 0.55 ? 9 : 5;  g6_c = wl6/g6_rows;        // Greek key: 5 rows of key (+ a border line each side when wide)
GK6    = [[1,0,1,1,1,1], [1,0,1,0,0,0], [1,0,1,0,1,0], [1,0,0,0,1,0], [1,1,1,1,1,0]];   // one key, row 0 = toward the outer edge
img_R  = len(image_data);  img_C = len(image_data[0]);
PA6    = texture == "basket" ? 2*b6_c : texture == "herring" ? 2*sqrt(2)*tp : texture == "hex" ? x6_F :
         texture == "scales" ? 2*f6_h : texture == "beads" ? e6_d : texture == "bamboo" ? m6_L : texture == "waves" ? w6_L :
         texture == "xhatch" ? sqrt(2)*tp : texture == "greek" ? 6*g6_c : texture == "rays" ? 3.2*tp :
         texture == "image" ? wl6*img_C/img_R : 10;
du6    = texture == "basket" ? tp/6 : texture == "herring" ? tp/7 : texture == "hex" ? x6_F/12 : texture == "scales" ? f6_h/10 :
         texture == "beads" ? e6_d/8 : texture == "bamboo" ? m6_w/8 : texture == "waves" ? w6_p/7 : texture == "xhatch" ? tp/7 :
         texture == "greek" ? g6_c/3 : texture == "rays" ? tp/4 : texture == "image" ? max(0.33, wl6/img_R) : 99;
ds6    = texture == "basket" ? tp/6 : texture == "herring" ? tp/7 : texture == "hex" ? x6_F/12 : texture == "scales" ? f6_h/10 :
         texture == "beads" ? e6_d/8 : texture == "bamboo" ? tp/6 : texture == "waves" ? w6_L/20 : texture == "xhatch" ? tp/7 :
         texture == "greek" ? g6_c/3 : texture == "rays" ? tp/5 :
         texture == "image" ? max(0.33, (image_fit == "tile" ? PA6 : image_fit == "once" ? L6ref : L6ref/max(1, image_repeats))/img_C) : 99;
// number of whole repeats along a length L (closed = round/oval ring: mirrored image tiling needs an even count there)
function nrep6(L, closed) =
  let(n0 = texture != "image" ? max(1, round(L/PA6)) :
           image_fit == "once" ? 1 : image_fit == "count" ? max(1, round(image_repeats*L/L6ref)) : max(1, round(L/PA6)))
  (texture == "image" && image_mirror && closed) ? 2*ceil(n0/2) : n0;
KD    = 5;
qf    = texture_detail == "draft" ? 1.6 : texture_detail == "fine" ? 0.7 : 1;
tex_on = texture != "none";
du0   = texture == "wood" ? tp/8 : texture == "knurl" ? tp/KD : texture == "hammered" ? tp/5 : texture == "rope" ? tp/5 :
        (texture == "reeded" || texture == "fluted") ? tp/6 : texture == "brick" ? 0.45 : v6 ? du6 : 99;
ds0   = texture == "wood" ? tp*0.75 : texture == "knurl" ? tp/KD : texture == "hammered" ? tp/5 : texture == "rope" ? tp/4 :
        (texture == "reeded" || texture == "fluted") ? 30 : texture == "brick" ? 0.45 : v6 ? ds6 : 99;
// The face rings are ellipses (Ao - u, Bo - u).  Points are spaced by equal ARC LENGTH along the mid ellipse, and the texture
// angle th runs 0..360 with arc length, so the textures keep their size all the way round and still close without a seam.
Am    = Ao - W/2;  Bm = Bo - W/2;                            // mid ellipse of the face
EM    = 1440;
function eseg(i) = norm([Am*(cos(360*(i + 1)/EM) - cos(360*i/EM)), Bm*(sin(360*(i + 1)/EM) - sin(360*i/EM))]);
ecum  = [for (i = 0, c = 0; i <= EM; c = c + eseg(i), i = i + 1) c];
Cm    = ecum[EM];                                            // perimeter at mid face
function bsr(v, x, lo, hi) = hi - lo <= 1 ? lo : let(m = floor((lo + hi)/2)) v[m] <= x ? bsr(v, x, m, hi) : bsr(v, x, lo, m);
function t_of_s(c) = let(i = bsr(ecum, c, 0, EM), f = (c - ecum[i]) / max(ecum[i + 1] - ecum[i], 1e-9)) 360*(i + f)/EM;
tex_cells = tex_on ? Cm * Lw / (du0*qf * ds0*qf) : 0;
tex_scale = tex_on ? max(1, sqrt(tex_cells / 160000)) : 1;
du    = du0*qf*tex_scale;
ds    = ds0*qf*tex_scale;
KR    = tex_on ? max(ceil(Lw/du), 24) : 28;
PN    = tex_on ? max(96, ceil(eper(Ao, Bo)/ds)) : max(144, ceil(eper(Ao, Bo)/1.5));   // points per ring
ept   = [for (i = [0:PN-1]) t_of_s(Cm*i/PN)];             // ellipse parameter of each ring point
lip   = min(0.8, Lw*0.12);
wl    = Lw - 2*lip;
rw    = [for (k = [0:KR]) Lw*k/KR];
rt    = [for (w = rw) t_at(w)];
tdep  = min(texture_depth, 1.2);
noise = rands(0, 1, 1024, 7);

// --- textures in polar form: th = angle (deg, 0..360), s = th/360*Cm = arclength at mid face, w = across the face.
//     Every pattern is built from WHOLE numbers of repeats around the circle, so it closes without a seam.
function q(x)      = abs(fr(x) - 0.5)*2;
nk    = max(6, round(Cm/tp));                                // knurl diamonds around
pk    = Cm/nk;
function t_knurl(s, w) = max(q((s + w)/pk), q((s - w)/pk));
function t_reed(w)  = let(n = max(1, round(wl/tp)), x = 2*fr((w - lip)*n/wl) - 1) 1 - sq(1 - x*x);
function t_flute(w) = let(n = max(1, round(wl/tp)), x = 2*fr((w - lip)*n/wl) - 1) sq(1 - x*x);
function t_wood(th, w) =
  let(pw = tp*0.5,
      k1 = max(1, round(Cm/(2*PI*40*pw))), k2 = max(1, round(Cm/(2*PI*13*pw))), k3 = max(2, round(Cm/(2*PI*4.5*pw))), k4 = max(1, round(Cm/(2*PI*22*pw))),
      warp = pw*(1.3*sin(k1*th + 57.3*w/(25*pw)) + 0.7*sin(k2*th - 57.3*w/(9*pw) + 98) + 0.2*sin(k3*th + 57.3*w/(3.2*pw))),
      x = (w + warp)/pw, amp = 0.65 + 0.35*sin(k4*th + 57.3*2*w/(11*pw)))
  max(amp*pow(0.5 - 0.5*cos(360*x), 4), 0.5*pow(0.5 - 0.5*cos(360*(x*2.3 + 0.31)), 10));
function t_rope(th, w) =
  let(n = max(1, round(wl/(tp*1.6))), d = wl/n, x = (w - lip)/d, i = floor(x), v = 2*fr(x) - 1,
      mr = max(4, round(Cm/(d*1.15))), ph = mr*th/360 + 0.45*v + 0.5*i)
  1 - sq(1 - v*v) * (0.55 + 0.45*cos(360*ph));
ncell = max(6, round(Cm/tp));
cc    = Cm/ncell;
function dimple(s, w, i, j) =
  let(im = ((i % ncell) + ncell) % ncell, h = (im*37 + (j + 4000)*101) % 1021,
      cx = (i + 0.5 + (noise[h] - 0.5)*0.36)*cc, cy = (j + 0.5 + (noise[h + 1] - 0.5)*0.36)*cc,
      r = cc*(0.36 + 0.14*noise[h + 2]), d2 = ((s - cx)*(s - cx) + (w - cy)*(w - cy))/(r*r))
  pow(max(0, 1 - d2), 0.8) * (0.65 + 0.35*noise[h + 1]);
function t_hammer(s, w) =
  let(c = cc, i = floor(s/c), j = floor(w/c), si = fr(s/c) < 0.5 ? -1 : 1, sj = fr(w/c) < 0.5 ? -1 : 1)
  max(dimple(s, w, i, j), dimple(s, w, i + si, j), dimple(s, w, i, j + sj), dimple(s, w, i + si, j + sj));
nbr_c = max(1, round(wl/tp));
function t_brick(s, w) =
  let(h = wl/nbr_c, x = (w - lip)/h, i = floor(x), nb = max(4, round(Cm/(2.4*h))), bl = Cm/nb,
      ss = s + (i % 2)*bl/2, dv = min(fr(x), 1 - fr(x))*h, dh = min(fr(ss/bl), 1 - fr(ss/bl))*bl,
      d = min(dv, dh))
  1 - sstep(d/0.55);
function tex(th, w) = let(s = th/360*Cm)
  texture == "wood" ? t_wood(th, w) : texture == "knurl" ? t_knurl(s, w) : texture == "hammered" ? t_hammer(s, w) :
  texture == "rope" ? t_rope(th, w) : texture == "reeded" ? t_reed(w) : texture == "fluted" ? t_flute(w) :
  texture == "brick" ? t_brick(s, w) : 0;
function envel(w) = sstep(w/lip) * sstep((Lw - w)/lip);

// --- v6 texture functions: x = along the face (mm, period PA6), y = across from the outer lip (mm, 0..wl6); 0 = top .. 1 = deepest
function pm6(a, n) = ((a % n) + n) % n;
function t6_basket(x, y) =                                  // checkerboard of 3-strand cells, strands turn 90 deg cell to cell
  let(c = b6_c, i = floor(x/c), j = floor(y/c), fx = fr(x/c), fy = fr(y/c), al = pm6(i + j, 2) == 0,
      t = 3*(al ? fy : fx), v = 2*fr(t) - 1, strand = 1 - sq(1 - v*v),
      e = al ? min(fx, 1 - fx) : min(fy, 1 - fy))
  max(0.85*strand, 0.9*(1 - sstep(e/0.16)));
function t6_herring(x, y) =                                  // 2:1 planks in true herringbone staircases, V joints
  let(b = tp, u = (x + y)/sqrt(2)/b, v = (y - x)/sqrt(2)/b, i = floor(u), j = floor(v), fu = u - i, fv = v - j,
      dd = pm6(i - j, 4),
      e = dd == 0 ? min(fu, fv, 1 - fv) : dd == 1 ? min(1 - fu, fv, 1 - fv) : dd == 3 ? min(fv, fu, 1 - fu) : min(1 - fv, fu, 1 - fu),
      g = max(0.22, 0.09*b)/b)
  1 - sstep(e/g) * (0.92 + 0.08*sstep(e/0.5));
function hexd6(px, py) = max(abs(px), abs(px/2 + py*s3/2), abs(px/2 - py*s3/2));
function t6_hex(x, y) =                                      // recessed hex cells with printable walls between them
  let(Fh = x6_F, H = s3*Fh,
      ax = x - Fh*round(x/Fh), ay = y - H*round(y/H),
      bx = x - Fh/2 - Fh*round((x - Fh/2)/Fh), by = y - H/2 - H*round((y - H/2)/H),
      useA = ax*ax + ay*ay <= bx*bx + by*by,
      e = Fh/2 - (useA ? hexd6(ax, ay) : hexd6(bx, by)),       // mm from the cell wall centre line
      wt = max(0.25, 0.07*Fh), g = max(0.4, 0.18*Fh))
  sstep((e - wt)/g);                                         // dished cells with rounded shoulders (sharp creases would alias on the grid)
function scale6(x, y, j) = let(r = f6_h, off = pm6(j, 2)*r, cx = off + 2*r*round((x - off)/(2*r)), cy = j*r) [norm([x - cx, y - cy])/r, j];
function t6_scales(x, y) =                                   // overlapping fish scales: each scale is highest at its free rounded edge
  let(r = f6_h, j0 = floor(y/r), c0 = scale6(x, y, j0), c1 = scale6(x, y, j0 + 1),   // lower row lies on top; only rows j0, j0+1 reach here
      d = c0[0] < 1 ? c0[0] : min(1, c1[0]), gw = max(0.2, 0.28*r)/r)
  0.3*d + 0.7*sstep((d - (1 - gw))/gw);                      // gently dished scale, deep outline groove where the next scale overlaps
function t6_beads(x, y) =                                    // rows of round pearls (alternate rows offset half a bead)
  let(p = e6_d, j = floor(y/p), off = pm6(j, 2)*p/2, cx = off + p*round((x - off)/p), cy = (j + 0.5)*p,
      rb = 0.46*p, d = norm([x - cx, y - cy])/rb)
  d < 1 ? 1 - sq(1 - d*d) : 1;
function t6_bamboo(x, y) =                                   // rounded culms with staggered nodes (ring + groove)
  let(j = floor(y/m6_w), v = 2*fr(y/m6_w) - 1, culm = 0.75*(1 - sq(1 - v*v)),
      ph = x/m6_L + 0.5*pm6(j, 2), dn = min(fr(ph), 1 - fr(ph))*m6_L,
      gw = max(0.22, 0.09*tp), rw = gw + max(0.45, 0.25*tp))
  dn < gw ? 1 : dn < rw ? 0.35*culm : culm + 0.18*sstep((dn - rw)/(0.3*m6_L));
function t6_waves(x, y) = let(t = (y - 0.45*w6_p*cos(360*x/w6_L))/w6_p) 0.5 - 0.5*cos(360*t);
function t6_xhatch(x, y) =                                   // two sets of crossing V grooves at 45 deg with flat lands
  let(p = tp, t1 = (x + y)/(sqrt(2)*p), t2 = (y - x)/(sqrt(2)*p),
      d1 = min(fr(t1), 1 - fr(t1))*p, d2 = min(fr(t2), 1 - fr(t2))*p, g = max(0.3, 0.2*p))
  max(0, 1 - min(d1, d2)/g);                                 // straight V grooves
function gk6(i, r) = let(o = g6_rows == 9 ? 2 : 0, rr = r - o)
  (g6_rows == 9 && (r == 0 || r == 8)) ? 1 : (rr < 0 || rr > 4) ? 0 : GK6[rr][pm6(i, 6)];
function t6_greek(x, y) =                                    // a running Greek key (meander) cut as grooves
  let(c = g6_c, i = floor(x/c), r = floor(y/c), fx = fr(x/c), fy = fr(y/c))
  gk6(i, r) == 0 ? 0 :
  let(hw = 0.42,                                              // wall slope width (fraction of a cell); neighbours are only looked up near a wall
      e = min(fx < hw && gk6(i - 1, r) == 0 ? fx : 9, fx > 1 - hw && gk6(i + 1, r) == 0 ? 1 - fx : 9,
              fy < hw && gk6(i, r - 1) == 0 ? fy : 9, fy > 1 - hw && gk6(i, r + 1) == 0 ? 1 - fy : 9))
  sstep(e/hw);
function t6_rays(a, y) =                                     // a = rays (whole numbers = long rays, halves = short rays)
  let(f = fr(a), dm = min(f, 1 - f), dn = abs(f - 0.5), tt = min(1, max(0, y/max(wl6, 0.01))),   // tt: 0 outer edge .. 1 art
      hm = 0.04 + 0.22*(1 - tt), lm = max(0, 1 - dm/hm),       // long rays: wedges, a point at the art, wide at the outer edge
      hs = 0.12*(1 - tt)/0.45, sn = tt < 0.55 ? max(0, 1 - dn/max(hs, 0.001)) : 0)   // short rays: outer 45% only
  max(lm, 0.8*sn);
function imgv6(r, c, wrap) = image_data[min(img_R - 1, max(0, r))][wrap ? pm6(c, img_C) : min(img_C - 1, max(0, c))] / 255;
function t6_image(a, y) =                                    // custom image: dark = deep, top of the image toward the outer edge
  let(k = floor(a), f = a - k, u0 = image_mirror && pm6(k, 2) == 1 ? 1 - f : f, u = 1 - u0,   // left-to-right runs clockwise, so it reads unmirrored
      g = imgv6(floor(y/max(wl6, 0.01)*img_R), floor(u*img_C), false),   // nearest pixel: the mesh is sampled about one point per pixel and smooths between them
      gc = min(1, max(0, (g - 0.5)*image_contrast + 0.5)))
  image_invert ? gc : 1 - gc;
function t6(a, w) = let(y = w - lip6, x = a*PA6,
  v = texture == "basket" ? t6_basket(x, y) : texture == "herring" ? t6_herring(x, y) : texture == "hex" ? t6_hex(x, y) :
      texture == "scales" ? t6_scales(x, y) : texture == "beads" ? t6_beads(x, y) : texture == "bamboo" ? t6_bamboo(x, y) :
      texture == "waves" ? t6_waves(x, y) : texture == "xhatch" ? t6_xhatch(x, y) : texture == "greek" ? t6_greek(x, y) :
      texture == "rays" ? t6_rays(a, y) : texture == "image" ? t6_image(a, y) : 0)
  min(1, max(0, v));

function ring_xy(u) = let(ra = max(Ao - u, 0.1), rb_ = max(Bo - u, 0.1)) [for (i = [0:PN-1]) let(t = ept[i]) [ra*cos(t), Bo + rb_*sin(t), 360*i/PN]];
n6 = nrep6(Cm, true);       // v6: whole repeats around the ring -> no seam
function face_ring(k) =
  let(u = W*rt[k], zp = zprof(rt[k]), e = tex_on ? envel(rw[k])*tdep : 0)
  [for (p = ring_xy(u)) [p[0], p[1], e > 0 ? zp - e*(v6 ? t6(p[2]/360*n6, rw[k]) : tex(p[2], rw[k])) : zp]];
function flat_ring(u, z) = [for (p = ring_xy(u)) [p[0], p[1], z]];
module face_solid() {
  rings = concat([flat_ring(0, 0)], [for (k = [0:KR]) face_ring(k)], [flat_ring(W + 0.5, D)]);
  NR  = len(rings);
  pts = concat([for (r = rings) each r], [[0, Ro, 0], [0, Ro, D]]);
  cb  = NR*PN; ct = NR*PN + 1;
  tris = concat(
    [for (r = [0:NR-2]) for (i = [0:PN-1]) let(a = r*PN + i, b = (r+1)*PN + i, c = (r+1)*PN + (i+1)%PN, d = r*PN + (i+1)%PN) each [[a, b, c], [a, c, d]]],
    [for (i = [0:PN-1]) [cb, i, (i+1)%PN]],
    [for (i = [0:PN-1]) [ct, (NR-1)*PN + (i+1)%PN, (NR-1)*PN + i]]);
  polyhedron(pts, tris, convexity = 6);
}
if (v6) echo(str("TEX6: ", texture, " period ", r1(PA6), " mm, repeats around ", n6, (texture == "image" ? str(", image ", img_C, " x ", img_R) : "")));
echo(str("FACE: profile=", profile, " relief=", R, " width=", W, " texture=", texture, " depth=", tdep, " scale=", tp,
         " rings=", KR + 1, " pts/ring=", PN, " -> ", (KR + 3)*PN, " vertices; frame top z=", Dtop, " (art side z=", D, ")"));

// ---------------------------------------------------------------- frame body
module rbox(x0, y0, x1, y1, z0, z1) translate([x0, y0, z0]) cube([x1-x0, y1-y0, z1-z0]);
// ecyl(d): elliptic prism whose semi-axes are the pocket's minus d (d = 0: pocket, d = ledge_w: inner edge of the glue ledge)
module ecyl(d, z0, z1, n = 180) translate([0, Bo, z0]) linear_extrude(z1 - z0) polygon([for (i = [0:n-1]) let(t = 360*i/n) [(pa - d)*cos(t), (pb - d)*sin(t)]]);
module pocket_cut() { ecyl(0, z_seat, Dtop + 1, NP); }
module back_window_cut() {
  zt = z_seat - ledge_t;
  zb = zt - ledge_w;
  ecyl(ledge_w, zt - eps, z_seat + eps, NP);
  hull() { ecyl(ledge_w, zt, zt + eps, NP); ecyl(0, zb, zb + eps, NP); }
  ecyl(0, -1, zb + eps, NP);
}
module back_structure() {   // unbroken spine and (big frames) a crossbar, bed up to the ledge top
  intersection() {
    ecyl(-eps, 0, z_seat, NP);
    union() {
      rbox(-SW/2, 0, SW/2, OD, 0, z_seat);
      if (use_cb) rbox(-Ao, yc - crossbar_w/2, Ao, yc + crossbar_w/2, 0, z_seat);
    }
  }
}
module keyhole_cut() {
  yt = border + 2*pb - key_from_top;
  yb = yt - key_slot_len;
  z1 = key_lip_t + 1;
  translate([0, yb, -1]) cylinder(d=key_head_d, h=z1 + 1 + eps);
  translate([-key_slot_w/2, yb, -1]) cube([key_slot_w, key_slot_len, z1 + 1 + eps]);
  translate([0, 0, z1]) hull() {
    translate([0, yb, 0]) cylinder(d=key_head_d + 0.4, h=z_seat - key_roof - z1);
    translate([0, yt, 0]) cylinder(d=key_head_d + 0.4, h=z_seat - key_roof - z1);
  }
}
module zy_extrude(x0, x1) multmatrix([[0,0,1,x0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) linear_extrude(x1 - x0) children();
module slot_cut() {
  x_open = -SW/2 - 1;
  for (y = yss) {
    zy_extrude(x_open, x_stop) polygon(slot_pts_at(y));
    zy_extrude(x_open, x_stop) hull() {
      polygon([[-1, y - dt_neck/2 - mouth_chamfer - 1], [-1, y + dt_neck/2 + mouth_chamfer + 1],
               [mouth_chamfer, y + dt_neck/2 - eps], [mouth_chamfer, y - dt_neck/2 + eps]]);
    }
  }
}
module frame_body() {
  difference() {
    union() {
      difference() { face_solid(); pocket_cut(); back_window_cut(); }
      back_structure();
    }
    if (keyhole) keyhole_cut();
    slot_cut();
  }
}

// ---------------------------------------------------------------- easel (same sliding dovetail strut as v4)
module stand_2d_body() {
  difference() {
    polygon(stand_pts);
    offset(r=stand_web/2) offset(delta=-stand_web - stand_web/2) polygon(stand_pts);
    if (is_xb) xb_notch_2d();
  }
}
module tongue_2d(y, extra=0) {
  intersection() {
    offset(delta=-stand_cl - extra) polygon(slot_pts_at(y));
    translate([-0.5, 0]) square([dt_depth + 1, OD]);
  }
}
module stand_print_local() {
  difference() {
    linear_extrude(stand_t) stand_2d_body();
    if (is_xb) xb_grooves();      // detent grooves in the notch walls, mid-thickness
  }
  for (y = yss) hull() {
    translate([0, 0, tongue_chamfer]) linear_extrude(stand_t - 2*tongue_chamfer) tongue_2d(y);
    linear_extrude(stand_t) tongue_2d(y, tongue_chamfer);
  }
}
module stand_inserted() translate([-stand_t/2, 0, 0]) multmatrix([[0,0,1,0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) stand_print_local();

// ---------------------------------------------------------------- snap cross piece (concept A + notch)
// Profile space: x = fore-aft along the table, y = up from the table, z = along the cross piece (sideways).
// JOINT: the foot of the easel gets a plain rectangular NOTCH up into its bottom (running through the 10 mm thickness).
// The cross piece is an H-bar ("dog bone"): two wings on the table either side of the foot, joined by a thin NECK that clicks up into the notch.
//   * the neck has a small vertical rib on each side that clicks into a matching groove in the notch wall (the detent / snap)
//   * the wings touch the two side faces of the foot (0.2 mm play), so the bar cannot slide sideways at all while it is clicked in
//   * remove it by pulling it straight down (off the bottom) with a little force
//   * every surface is a straight extrusion, a vertical rib or a 45 deg chamfer: prints without supports, bottoms flat on the bed.
// Length equals the glue-pocket (recess) diameter so the ends line up with the insert opening, not the outer frame.
// Print the cross piece at 100% infill (it is a small part; solid plastic moves the centre of mass and raises the tip-over margin).
// Bottoms of foot and cross piece are both on the table, so the lean does not change.
xb_C    = (B1 + B2) / 2;                                      // notch centre on the table line (easel 2D coordinates)
xb_nh   = xb_depth - xb_cl;                                   // neck height (its top clears the notch roof by xb_cl)
xb_nw   = xb_notch_w - 2*xb_cl;                               // neck width
xb_gap  = stand_t + 2*xb_play;                                // distance between the wings' inner faces
xb_W    = 2*pa;                                               // length = horizontal size of the glue pocket (recess) across the bottom
xb_wing_len = (xb_W - xb_gap)/2;                              // each dog-bone wing, along the bar
module xb_notch_2d() translate(xb_C) rotate(-L)
  polygon([[-xb_notch_w/2 - 1, -1], [xb_notch_w/2 + 1, -1], [xb_notch_w/2, 0], [xb_notch_w/2, xb_depth], [-xb_notch_w/2, xb_depth], [-xb_notch_w/2, 0]]);
module xb_rib(side, face, h, w, b1, b2) hull() for (b = [b1, b2]) {   // triangular ridge running up a vertical wall; face = half width of the wall
  af = side * face;
  for (p = [[af - side*0.05, -w/2], [af - side*0.05, w/2], [af + side*h, 0]]) translate([p[0], b, p[1]]) cube(0.01, center = true);
}
module xb_wing(sgn) {         // one wing: a block with chamfered top edges and outer end, inner face vertical
  x0 = xb_gap/2; x1 = xb_W/2; wl = max(x1 - x0, 0.8); ch = min(1.2, wl/2);
  hull() {
    translate([-xb_wing_d/2, 0, sgn > 0 ? x0 : -x1]) cube([xb_wing_d, xb_wing_h - ch, wl]);
    translate([-xb_wing_d/2 + ch, 0, sgn > 0 ? x0 : -x1 + ch]) cube([xb_wing_d - 2*ch, xb_wing_h, wl - ch]);
  }
}
module xb_bar_ps() {          // cross piece in profile space, centred on z = 0, bottom at y = 0
  xb_wing(1); xb_wing(-1);
  translate([-xb_nw/2, 0, -xb_gap/2 - 1]) cube([xb_nw, xb_nh, xb_gap + 2]);
  for (sd = [-1, 1]) xb_rib(sd, xb_nw/2, xb_rib, xb_rib_w, 0, xb_nh - 0.5);
}
module xb_grooves() translate([xb_C[0], xb_C[1], stand_t/2]) rotate(-L) {   // rotate() is about z, the z axis of this space is the sideways axis
  for (sd = [-1, 1]) xb_rib(sd, xb_notch_w/2, xb_rib + xb_rib_cl, xb_rib_w + 2*xb_rib_cl, -0.5, xb_nh - 0.2);
}
module xb_local() translate([xb_C[0], xb_C[1], stand_t/2]) rotate(-L) xb_bar_ps();      // in the easel's own (print) coordinates
module xbar_inserted() translate([-stand_t/2, 0, 0]) multmatrix([[0,0,1,0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) xb_local();
module xbar_print() multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) xb_bar_ps();   // (a,b,X) -> (X, a, b): bottom on the bed, centred on y = 0
// note: the matrix above is a pure rotation (det = +1)

// ---------------------------------------------------------------- print layout: easel printed in the frame's back bay (if it fits) or beside
ymin_s   = min([for (p = stand_pts) p[1]]);
Ai      = pa - ledge_w;  Bi = pb - ledge_w;               // inner edge of the glue ledge
bsc     = 1 - bay_gap/min(Ai, Bi);                        // the bay: that ellipse scaled down so the gap is at least bay_gap everywhere
Ab      = Ai*bsc;  Bb = Bi*bsc;
X0      = SW/2 + bay_gap + (dt_depth - stand_cl);         // frame x of the easel's front edge (pz = 0), easel rotated 180 deg, tongues to the spine
tip_pts = [for (y = yss) for (d = [-1, 1]) [dt_depth - stand_cl, y + d*(dt_wide/2 - stand_cl)]];
all_pts = concat(stand_pts, tip_pts);
function bx(p) = X0 - p[0];
function lowy(p) = let(x = bx(p)) x*x < Ab*Ab ? Bo - Bb*sqrt(1 - x*x/(Ab*Ab)) - (y_top - p[1]) : 1e6;
Yb      = max([for (p = all_pts) lowy(p)]) + 0.2;         // smallest Yb that keeps every point above the bay's lower edge
function by(p) = Yb + y_top - p[1];
bay_d   = [for (p = all_pts) norm([bx(p)/Ab, (by(p) - Bo)/Bb])];  // 1 = on the bay ellipse
fit_c   = max(bay_d) <= 1;
fit_cb  = !use_cb || max([for (p = all_pts) by(p)]) <= yc - crossbar_w/2 - bay_gap;
fit_t   = stand_t <= D - 0.4;
in_bay  = stand_in_bay && has_easel && fit_c && fit_cb && fit_t;
echo(str("STAND_IN_BAY=", in_bay, "  (bay ellipse ", r1(2*Ab), " x ", r1(2*Bb), "; easel reaches ", round(max(bay_d)*1000)/1000, " of it; crossbar ok ", fit_cb, "; thickness ok ", fit_t, " (", stand_t, " <= ", r1(D - 0.4), "))"));
module stand_in_bay_m() translate([X0, Yb + y_top, 0]) rotate([0, 0, 180]) stand_print_local();
// tabs: front-edge tabs to the spine (break at the easel side), top-end tabs to the bottom rail (break at the frame side)
module tab(a, b) {
  d = b - a; Lt = norm(d); u = d / Lt; n = [-u[1], u[0]];
  ov = 0.3;
  pa = a - ov*u;  pb = b + ov*u;
  linear_extrude(tab_t) polygon([
    pa + n*tab_neck/2, a + n*tab_neck/2, a + u*tab_taper + n*tab_w/2, pb + n*tab_w/2,
    pb - n*tab_w/2, a + u*tab_taper - n*tab_w/2, a - n*tab_neck/2, pa - n*tab_neck/2]);
}
front_tab_py = [(stand_lift + ys_lo - dt_wide/2) / 2, for (i = [0:len(yss)-2]) (yss[i] + yss[i+1]) / 2];
top_tab_pz   = [-stand_top_d*0.25, -stand_top_d*0.75];
function ring_y(x) = Bo - pb*sqrt(max(1 - x*x/(pa*pa), 0));   // lower edge of the pocket ellipse (the solid bottom rail starts here)
module tabs() {
  for (py = front_tab_py) let(sy = Yb + y_top - py) tab([X0, sy], [SW/2, sy]);
  for (pz = top_tab_pz)   let(sx = X0 - pz) tab([sx, ring_y(sx)], [sx, Yb]);
}
echo(str("TABS: ", len(front_tab_py) + len(top_tab_pz), " tabs; front-edge tabs to the spine at y=", [for (py = front_tab_py) r1(Yb + y_top - py)],
         ", top-end tabs to the bottom rail at x=", [for (pz = top_tab_pz) r1(X0 - pz)]));

plate_dx = Ao + 8 + F;
plate_dy = (OD - (y_top - ymin_s))/2 - ymin_s;
echo(str("FRAME_OUTER_MM=", OW, " x ", OH, " x ", D));
echo(str("POCKET_MM=", 2*pa, " x ", 2*pb, " x ", pd));
if (part == "frame_with_stand" || part == "frame_only") echo(str("PANEL_ELLIPSE=", 0, ",", Bo, ",", z_seat, ",", panel_w, ",", panel_h, ",", pt_));
echo(str("OVAL: outer ", OW, " x ", OH, " mm, pocket ", 2*pa, " x ", 2*pb, " mm x ", pd, " deep, ledge ", ledge_w, ", frame ", D, " mm thick (top ", Dtop, ")"));
echo(str("STAND: easel+xbar F=", F, " y_top=", r1(y_top), " easel y range ", r1(ymin_s), "..", r1(y_top)));
echo(str("XBAR_BOX=", xb_W, ",", xb_wing_d, ",", xb_wing_h));
if (is_xb) echo(str("XBAR: length ", xb_W, " mm (= horizontal size of the oval pocket / recess ", 2*pa, " mm); each wing ", r1(xb_wing_len), " mm; PRINT THE CROSS PIECE AT 100% INFILL"));
if (is_xb && xb_wing_len < 8) echo(str("WARNING: cross-piece wings are only ", r1(xb_wing_len), " mm long; the bar may be too short for a solid snap"));
echo(str("KEYHOLE: head at y=", r1(border + 2*pb - key_from_top - key_slot_len), " .. ", r1(border + 2*pb - key_from_top), "; stand top y=", r1(y_top)));
if (OW > bed_x || OH > bed_y) echo(str("WARNING: frame ", OW, " x ", OH, " exceeds H2C bed ", bed_x, " x ", bed_y));
if (panel_h > 1.6*panel_w) echo("NOTE: a tall, narrow oval: the cross piece is only as long as the oval is wide, so it is less steady sideways than a round frame");
if (border + 2*pb - key_from_top - key_slot_len - key_head_d < y_top) echo("WARNING: stand reaches the keyhole");
if (D - R*(profile == "flat" ? 0 : 1) - (texture == "none" ? 0 : texture_depth) < z_seat - 1)
  echo("WARNING: the profile and texture cut deep into the frame");
if (use_cb && abs(yc - (border + 2*pb - key_from_top - key_slot_len - key_head_d/2)) < crossbar_w/2 + key_head_d/2 + 2) echo("WARNING: crossbar close to the keyhole");

// the print plate.  Easel in the bay (tabs) if it fits, otherwise beside the frame; cross piece below the frame (bay) or beside the easel.
if (part == "frame_with_stand") {
  frame_body();
  if (in_bay) { stand_in_bay_m(); tabs(); }
  else translate([plate_dx, plate_dy, 0]) stand_print_local();
  translate([in_bay ? 0 : plate_dx + dt_depth + 6 + xb_W/2, in_bay ? -(xb_wing_d/2 + 8) : 14, 0]) xbar_print();
} else if (part == "frame_only") frame_body();
else if (part == "easel_only") stand_print_local();
else if (part == "xbar_only") xbar_print();
// ---- standing poses for the stability check (world coordinates, table at Z = 0); not offered in the app
module standing() rotate([-L, 0, 0]) rotate([90, 0, 0]) children();
module panel() translate([0, Bo, z_seat]) scale([panel_w/2, panel_h/2, 1]) cylinder(r = 1, h = pt_, $fn = 240);
if (part == "w_frame") standing() frame_body();
else if (part == "w_panel") standing() panel();
else if (part == "w_easel") standing() stand_inserted();
else if (part == "w_xbar") standing() xbar_inserted();
