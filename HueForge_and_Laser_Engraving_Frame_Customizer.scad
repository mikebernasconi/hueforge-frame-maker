// =====================================================================
//  HueForge and Laser Engraving Frame Creator  -  Customizer / MakerWorld edition  (v4)
//  Design: Michael Bernasconi.  A floating frame with a flat bottom, open back, glue-in
//  insert (a HueForge print OR a laser-engraved panel such as 3 mm Baltic birch) and a
//  slide-in stand on two dovetails printed in the frame's lower bay with breakaway tabs.
//  v4 adds MOLDING PROFILES (the cross-section of the frame face, like picture-frame
//  moldings), a wider frame face (3-40 mm) and TEXTURES on the front face.
//  Single self-contained file, no includes, no fonts.
//
//  Enter your insert's width and height (mm).  Pick a part, render, export STL/3MF.
//  Print exactly as exported: frame back face down, stand lying flat.  NO supports,
//  NO brim (a brim would weld the stand in).  Snap the stand out of its bay, slide it
//  into the two dovetails on the back of the spine from the right (seen from the back)
//  -> 10 deg lean.  Slide it out to hang the frame on the keyhole.
//  With "Flat" profile and no texture the output is identical to v3.2.
// =====================================================================

/* [Your insert] */
// Width of your insert: the HueForge print or the laser-engraved panel (mm)
panel_w = 133.33; // [30:0.01:400]
// Height of your insert (mm)
panel_h = 200; // [30:0.01:400]
// What goes in the frame. The two Baltic birch choices set the insert thickness and a matching glue pocket for you
insert_type = "print"; // [print:HueForge print (thickness below), birch3:Laser panel - 3 mm (1/8 in) Baltic birch, birch6:Laser panel - 6 mm (1/4 in) Baltic birch, custom:Laser panel - other thickness (below)]
// Thickness of your insert (mm) - used for the HueForge print and for "other thickness". For a print the glue pocket stays pocket_depth deep. For other laser panels the pocket becomes thickness + 1 mm
panel_t = 2.4; // [0.6:0.1:8]
// What to make
part = "frame_with_stand"; // [frame_with_stand:Frame + stand in its bay (one print), frame_only:Frame only, stand_only:Stand only]

/* [Frame style - molding profile and texture] */
// Frame face width seen from the front (mm). 4 mm is the classic thin floating edge; go wider to give a molding profile room
border = 4; // [3:0.5:40]
// Molding profile = the cross-section of the frame face. Flat is the classic frame. All profiles end at the same height at the art, so the pocket and the insert fit never change. The raised ones make the frame a little thicker
profile = "flat"; // [flat:Flat (with outer fillet), rounded:Rounded / bullnose, bevel:Bevel (slopes down to the art), reverse:Reverse bevel (slopes up to the art), cove:Cove (concave groove), ogee:Ogee (S-curve), scoop:Scoop (raised rim and concave sweep), stepbead:Step and bead (classic)]
// How far the profile rises or dips (mm). Ignored for Flat
profile_relief = 2; // [0.5:0.25:5]
// Texture on the front face. It follows the profile surface
texture = "none"; // [none:None, wood:Wood grain, knurl:Knurl / diamond, hammered:Hammered / stipple, rope:Rope / twist, reeded:Reeded (round ridges), fluted:Fluted (concave grooves), brick:Brick / stone, basket:Basket weave, herring:Herringbone, hex:Honeycomb / hex, scales:Fish scales, beads:Beaded / pearl, bamboo:Bamboo, waves:Waves, xhatch:Crosshatch, greek:Greek key, rays:Sunburst rays, image:Custom image (upload in the app)]
// Texture depth (mm). It is cut INTO the face, so the frame never gets taller. A clean lip is left next to the art and at the outer edge
texture_depth = 0.5; // [0.2:0.05:1]
// Size of one texture feature (mm): grain spacing, diamond, dimple, rope strand, ridge, brick course height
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
// Gap around the insert, PER SIDE (mm). Pocket = insert + 2 x clearance
clearance = 0.2; // [0:0.05:1]
// Glue pocket depth, frame front down to the glue ledge (mm)
pocket_depth = 4; // [2:0.5:8]
// Glue ledge width the insert rests on (mm)
ledge_w = 3.5; // [2:0.5:6]
// Rounded fillet on the outer front edge of the Flat profile (mm, 0 = sharp)
outer_fillet = 1.5; // [0:0.25:3]
// Rounding of the 4 outer corners (mm, 0 = square)
corner_r = 2; // [0:0.5:6]
// Crossbar across the back (stiffness)
crossbar = true;
// Crossbar height as a fraction of the frame height (keep it above the stand slots)
crossbar_frac = 0.55; // [0.45:0.01:0.8]
// Size of the triangular corner gussets on the back (mm, 0 = none)
gusset = 14; // [0:1:25]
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
// Stand thickness = its print height (mm); must stay below the frame depth to print in the bay
stand_t = 10; // [6:0.5:11]
// Foot distance behind the frame (mm, 0 = automatic, about 20% of the frame height)
stand_reach = 0; // [0:1:80]

/* [Advanced - stand in bay / tabs] */
// Print the stand inside the frame's lower bay (falls back to beside the frame if it doesn't fit)
stand_in_bay = true;
// Air gap between the stand and the frame in the bay (mm)
bay_gap = 0.5; // [0.3:0.05:1]
// Breakaway tab thickness = height above the bed (mm)
tab_t = 0.6; // [0.4:0.1:1.2]
// Breakaway tab width (mm)
tab_w = 2.5; // [1.5:0.1:4]
// Width of the V-neck where the tab breaks (mm). Bigger = stronger, harder to snap
tab_neck = 0.8; // [0.4:0.1:1.6]

/* [Hidden] */
pocket_fillet = 0; ledge_t = 1.2; reveal = 0; corner_relief = 0; fillet_steps = 10; back_depth = 7.4;
spine_w = 0; crossbar_w = 8;
key_head_d = 9.0; key_slot_w = 4.5; key_slot_len = 10; key_lip_t = 2.0; key_head_room = 3.2; key_roof = 1.0;
key_from_top = 12; key_double_over = 220;
slot_fracs = [slot_lo_frac, slot_hi_frac];
dt_neck = 6; dt_wide = 9; dt_depth = 4; recv_wall = 3.5; mouth_chamfer = 0.4;
stand_top_pad = 8; stand_top_d = 10; stand_lift = 1.0; foot_len = 8; foot_h = 6; stand_web = 6; tongue_chamfer = 0.4;
frame_g_est = 0; panel_fill = 1.0;
tab_taper = 1.2;
stand_slide = 0; show_panel = false; section = ""; section_at = 0;

bed_x = 325;  bed_y = 320;

$fn = 48;
part_ = part == "frame_with_stand" ? "print" : part == "frame_only" ? "frame" : part == "stand_only" ? "stand" : part;
eps = 0.01;

// ---------------------------------------------------------------- derived
gap = clearance + reveal;
pw = panel_w + 2*gap;
ph = panel_h + 2*gap;
OW = pw + 2*border;
OH = ph + 2*border;
x_in = pw/2 - ledge_w;
y_in0 = border + ledge_w;
y_in1 = border + ph - ledge_w;

z_need_key  = keyhole ? key_lip_t + 1 + key_head_room + key_roof : 0;
z_need_slot = dt_depth + 2;
z_seat = back_depth > 0 ? back_depth : max(z_need_key, z_need_slot, ledge_t + 2);
pt_  = insert_type == "birch3" ? 3 : insert_type == "birch6" ? 6 : panel_t;    // insert thickness actually used
pd   = insert_type == "print" ? pocket_depth : max(pocket_depth, pt_ + 1);        // glue pocket depth actually used
D = z_seat + pd;                                    // height of the frame at the art (all profiles end here)
panel_recess = pd - pt_;

SWk = key_head_d + 9;
SWr = stand_t + 2*stand_cl + 2*recv_wall;
SW  = spine_w > 0 ? spine_w : max(SWk, SWr);
two_keys = OW > key_double_over;
key_xs   = two_keys ? [-OW*0.3, OW*0.3] : [0];

y_lo_  = max(slot_lo_frac * OH, border + ledge_w + 2 + dt_wide/2);   // keep clear of the bottom rail
yss    = [y_lo_, max(slot_hi_frac * OH, y_lo_ + dt_wide + 6)];          // slot centres, >= dt_wide + 6 mm apart (small frames)
ys     = max(yss);                               // top slot (sets the stand height)
ys_lo  = min(yss);
x_stop = stand_t/2 + stand_cl;                    // stop wall face (slot is open toward -x)
yc     = crossbar_frac * OH;
F      = stand_reach > 0 ? stand_reach : max(30, 0.2*OH);
y_top  = ys + dt_wide/2 + stand_top_pad;
L      = stand_lean;

// stand 2D profile, points are [z, y] in frame coordinates (z<0 = behind the frame)
function tab(z) = [z, -z*tan(L)];                 // point on the table line through the frame's back-bottom edge
upv  = [sin(L), cos(L)];                          // world "up" in [z, y]
B1 = tab(-(F - foot_len));
B2 = tab(-F);
B3 = B2 + foot_h*upv;
stand_pts = [[0, stand_lift], B1, B2, B3, [-stand_top_d, y_top], [0, y_top]];

function r1(v) = round(v*10)/10;
function hw(z) = dt_neck/2 + (dt_wide - dt_neck)/2 * z/dt_depth;
function slot_pts_at(y) = [[-1, y - hw(-1)], [dt_depth, y - dt_wide/2], [dt_depth, y + dt_wide/2], [-1, y + hw(-1)]];

// ---------------------------------------------------------------- v4: molding profile + texture on the front face
// The front face is a height field z(u, s) over the frame ring, built as ONE polyhedron: u = distance in from the
// outer edge (0..border), s = distance along the side.  Rings of constant u are offsets of the rounded outer rectangle
// (mitered corners).  Every profile ends at height D (the art side), so the pocket never changes.
// Because it is a height field (never undercut) it prints face-up with no supports.
R         = profile_relief;
W         = border + 0.03;       // profile ends 0.03 mm inside the pocket wall, so the cut never lands exactly on a mesh edge
flat_plain = profile == "flat" && texture == "none";   // exactly the v3.2 geometry
rf_       = min(outer_fillet, border - pocket_fillet - 1, D - 1);
function sq(x)    = sqrt(max(0, x));
function sstep(x) = let(c = min(max(x, 0), 1)) c*c*(3 - 2*c);
function fr(x)    = x - floor(x);
function fil(u)   = rf_ > 0 && u < rf_ ? rf_ - sq(rf_*rf_ - (rf_ - u)*(rf_ - u)) : 0;
function sum(v)   = v * [for (i = v) 1];
// profile shape g(t), t = 0 (outer edge) .. 1 (art), in units of "relief": z = D + R*g
function pg(t) =
  profile == "rounded" ? -(1 - sq(1 - (1 - t)*(1 - t))) :
  profile == "bevel"   ? (1 - t) :
  profile == "reverse" ? -(1 - t) :
  profile == "cove"    ? -sq(1 - pow(2*min(max((t - 0.12)/0.76, 0), 1) - 1, 2)) :
  profile == "ogee"    ? 0.5*(1 + cos(180*t)) :
  profile == "scoop"   ? (1 - sq(1 - (1 - t)*(1 - t))) :
  profile == "stepbead"?
      (t < 0.22 ? -0.55*(1 - sstep((t - 0.22)/0.01 + 1)) * 0 - 0.55 + 0.55*sstep((t - 0.215)/0.02) :   // low outer step, short riser at t=0.22
       t < 0.52 ? 0 :
       t < 0.60 ? -0.35*sin(180*(t - 0.52)/0.08) :                                                       // small groove
                  0.55*sin(180*(t - 0.6)/0.4)) :                                                    // bead beside the art (half-sine, so it meets the art edge at a gentle angle)
  0;
function zprof(t) = profile == "flat" ? D - fil(W*t) : D + R*pg(t);
// arclength table of the profile (so rings are evenly spaced ALONG the surface and the texture follows it)
PM    = 240;
ptm   = [for (m = [0:PM]) (1 - cos(180*m/PM))/2];
pzm   = [for (t = ptm) zprof(t)];
pseg  = [for (m = [1:PM]) norm([W*(ptm[m] - ptm[m-1]), pzm[m] - pzm[m-1]])];
pcum  = [for (m = [0:PM]) m == 0 ? 0 : sum([for (i = [0:m-1]) pseg[i]])];
Lw    = pcum[PM];                                   // length of the face cross-section (mm)
Dtop  = flat_plain ? D : max(pzm);                  // highest point of the frame
function t_at(w) = let(m = min(PM - 1, max(0, len([for (c = pcum) if (c <= w) 1]) - 1)),
                       f = (w - pcum[m]) / max(pcum[m+1] - pcum[m], 1e-9)) ptm[m] + f*(ptm[m+1] - ptm[m]);

// ----- texture sampling grid
tp    = texture_scale;

// ---------------------------------------------------------------- v6 textures (basket ... rays, custom image)
// Same rules as the v4/v5 textures: a depth fraction 0..1 cut INTO the face (never above it), faded to zero over the
// clean lip at both edges, sampled on the same height-field grid, so it follows the profile and prints face-up.
// Every new pattern has a period PA6 along the face; the code fits a WHOLE number of periods around a round or oval
// frame (no seam) and along each side of a rectangle (the pattern starts and ends the same way at each miter).
image_data = [[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0,0,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,255,255,255,38,38,38,38,38,38,38,255,255,255,0,0,0,0,255],[0,255,255,255,255,255,255,255,255,255,38,38,38,38,38,255,255,255,255,255,255,255,255,255,0,0,0,0,255,255,255,255,38,38,38,38,38,38,38,38,38,255,255,255,255,0,0,0],[0,0,0,0,255,255,255,255,38,38,38,38,38,38,38,38,38,255,255,255,255,0,0,0,0,255,255,255,255,255,255,255,255,255,38,38,38,38,38,255,255,255,255,255,255,255,255,255],[255,255,0,0,0,0,255,255,255,38,38,38,38,38,38,38,255,255,255,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,0,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255],[255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]];
L6ref  = max(OW, OH);                                         // reference length: perimeter at mid face (round/oval) or longer side (rectangle)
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
KD = 5;
qf    = texture_detail == "draft" ? 1.6 : texture_detail == "fine" ? 0.7 : 1;
tex_on = texture != "none";
du0   = texture == "wood" ? tp/8 : texture == "knurl" ? tp/KD : texture == "hammered" ? tp/5 : texture == "rope" ? tp/5 :
        (texture == "reeded" || texture == "fluted") ? tp/6 : texture == "brick" ? 0.45 : v6 ? du6 : 99;
ds0   = texture == "wood" ? tp*0.75 : texture == "knurl" ? tp/KD : texture == "hammered" ? tp/5 : texture == "rope" ? tp/4 :
        (texture == "reeded" || texture == "fluted") ? 30 : texture == "brick" ? 0.45 : v6 ? ds6 : 99;
per_mid = 2*(OW + OH) - 8*W;
tex_cells = tex_on ? per_mid * Lw / (du0*qf * ds0*qf) : 0;
tex_scale = tex_on ? max(1, sqrt(tex_cells / 160000)) : 1;   // coarsen automatically on huge frames to keep the mesh manageable
du    = du0*qf*tex_scale;
ds    = ds0*qf*tex_scale;
KR    = tex_on ? max(ceil(Lw/du), 24) : 28;                  // rings across the face
nxs   = tex_on ? max(1, ceil(OW/ds)) : 1;                    // samples along the horizontal sides
nys   = tex_on ? max(1, ceil(OH/ds)) : 1;                    // ... vertical sides
NA    = 6;                                                   // arc segments per corner
RMIN  = 0.1;
lip   = min(0.8, Lw*0.12);                                   // clean edge next to the art and at the outer edge
wl    = Lw - 2*lip;                                          // textured band
rw    = [for (k = [0:KR]) Lw*k/KR];                         // arclength of ring k
rt    = [for (w = rw) t_at(w)];                             // profile parameter of ring k
tdep  = min(texture_depth, 1.2);
noise = rands(0, 1, 1024, 7);

// --- texture functions: depth fraction 0 (top) .. 1 (deepest); s = along the side, w = across the face along the surface
function q(x)      = abs(fr(x) - 0.5)*2;
function t_knurl(s, w, p) = max(q((s + w)/p), q((s - w)/p));
function t_reed(w)  = let(n = max(1, round(wl/tp)), x = 2*fr((w - lip)*n/wl) - 1) 1 - sq(1 - x*x);
function t_flute(w) = let(n = max(1, round(wl/tp)), x = 2*fr((w - lip)*n/wl) - 1) sq(1 - x*x);
function t_wood(s, w) =
  let(pw = tp*0.5,
      warp = pw*(1.3*sin(57.3*(s/(40*pw) + w/(25*pw))) + 0.7*sin(57.3*(s/(13*pw) - w/(9*pw) + 1.7)) + 0.2*sin(57.3*(s/(4.5*pw) + w/(3.2*pw)))),
      x = (w + warp)/pw, amp = 0.65 + 0.35*sin(57.3*(s/(22*pw) + 2*w/(11*pw))))
  max(amp*pow(0.5 - 0.5*cos(360*x), 4), 0.5*pow(0.5 - 0.5*cos(360*(x*2.3 + 0.31)), 10));
function t_rope(s, w) =
  let(n = max(1, round(wl/(tp*1.6))), d = wl/n, x = (w - lip)/d, i = floor(x), v = 2*fr(x) - 1,
      ph = s/(d*1.15) + 0.5*v*0.9 + 0.5*i)
  1 - sq(1 - v*v) * (0.55 + 0.45*cos(360*ph));
function dimple(s, w, i, j, c) =
  let(h = ((i + 4000)*37 + (j + 4000)*101) % 1021,
      cx = (i + 0.5 + (noise[h] - 0.5)*0.36)*c, cy = (j + 0.5 + (noise[h + 1] - 0.5)*0.36)*c,
      r = c*(0.36 + 0.14*noise[h + 2]), d2 = ((s - cx)*(s - cx) + (w - cy)*(w - cy))/(r*r))
  pow(max(0, 1 - d2), 0.8) * (0.65 + 0.35*noise[h + 1]);          // reach <= 0.68 cell, so the 2 x 2 cell lookup below never cuts a dimple off
function t_hammer(s, w) =
  let(c = tp, i = floor(s/c), j = floor(w/c), si = fr(s/c) < 0.5 ? -1 : 1, sj = fr(w/c) < 0.5 ? -1 : 1)
  max(dimple(s, w, i, j, c), dimple(s, w, i + si, j, c), dimple(s, w, i, j + sj, c), dimple(s, w, i + si, j + sj, c));   // dimples are cut INTO the face
function t_brick(s, w) =
  let(n = max(1, round(wl/tp)), h = wl/n, x = (w - lip)/h, i = floor(x), bl = 2.4*h,
      ss = s + (i % 2)*bl/2, dv = min(fr(x), 1 - fr(x))*h, dh = min(fr(ss/bl), 1 - fr(ss/bl))*bl,
      d = min(dv, dh))
  1 - sstep(d/0.55);
function tex(s, w) =
  texture == "wood" ? t_wood(s, w) : texture == "knurl" ? t_knurl(s, w, tp) : texture == "hammered" ? t_hammer(s, w) :
  texture == "rope" ? t_rope(s, w) : texture == "reeded" ? t_reed(w) : texture == "fluted" ? t_flute(w) :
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

// --- one ring of the face (inset u from the outer outline); each point is [x, y, side]
function sside(side, x, y) = side == 0 ? x + OW/2 : side == 1 ? y : side == 2 ? OW/2 - x : OH - y;
function arcp(cx, cy, r, a0, s0, s1) = [for (j = [0:1:NA]) [cx + r*cos(a0 + 90*j/NA), cy + r*sin(a0 + 90*j/NA), j*2 <= NA ? s0 : s1]];
function linep(x0, y0, x1, y1, n, sd) = [for (k = [1:1:n-1]) [x0 + (x1 - x0)*k/n, y0 + (y1 - y0)*k/n, sd]];
function ring_xy(u) =
  let(a = OW/2 - u, yb = u, yt = OH - u, r = max(corner_r - u, RMIN), cx = a - r)
  concat(arcp(cx, yb + r, r, -90, 0, 1), linep(a, yb + r, a, yt - r, nys, 1),
         arcp(cx, yt - r, r, 0, 1, 2),   linep(cx, yt, -cx, yt, nxs, 2),
         arcp(-cx, yt - r, r, 90, 2, 3), linep(-a, yt - r, -a, yb + r, nys, 3),
         arcp(-cx, yb + r, r, 180, 3, 0), linep(-cx, yb, cx, yb, nxs, 0));
PN    = 4*(NA + 1) + 2*(nxs - 1) + 2*(nys - 1);              // points per ring
// v6: whole repeats per side (sides 0/2 = OW long, 1/3 = OH); sunburst rays fan out from the centre of the art
n6_x = nrep6(OW, false);  n6_y = nrep6(OH, false);  n6_ray = max(8, round(per_mid/(2*tp)));
function tex6_rect(side, x, y, w) = texture == "rays" ? t6(atan2(y - OH/2, x)/360*n6_ray, w) :
  t6(sside(side, x, y)/(side % 2 == 0 ? OW : OH)*(side % 2 == 0 ? n6_x : n6_y), w);
function face_ring(k) =                                      // ring k = 0..KR at height z(profile, texture)
  let(u = W*rt[k], zp = zprof(rt[k]), e = tex_on ? envel(rw[k])*tdep : 0)
  [for (p = ring_xy(u)) [p[0], p[1], e > 0 ? zp - e*(v6 ? tex6_rect(p[2], p[0], p[1], rw[k]) : tex(sside(p[2], p[0], p[1]), rw[k])) : zp]];
function flat_ring(u, z) = [for (p = ring_xy(u)) [p[0], p[1], z]];
module face_solid() {
  // ring 0: bottom (z=0) | rings 1..KR+1: the face from the outer edge to the art | ring KR+2: flat cap just inside the art edge
  rings = concat([flat_ring(0, 0)], [for (k = [0:KR]) face_ring(k)], [flat_ring(W + 0.5, D)]);
  NR  = len(rings);
  pts = concat([for (r = rings) each r], [[0, OH/2, 0], [0, OH/2, D]]);
  cb  = NR*PN; ct = NR*PN + 1;
  tris = concat(
    [for (r = [0:NR-2]) for (i = [0:PN-1]) let(a = r*PN + i, b = (r+1)*PN + i, c = (r+1)*PN + (i+1)%PN, d = r*PN + (i+1)%PN) each [[a, b, c], [a, c, d]]],
    [for (i = [0:PN-1]) [cb, i, (i+1)%PN]],
    [for (i = [0:PN-1]) [ct, (NR-1)*PN + (i+1)%PN, (NR-1)*PN + i]]);
  polyhedron(pts, tris, convexity = 6);
}
module outer_shape() { if (flat_plain) outer_shape_flat(); else face_solid(); }
if (v6) echo(str("TEX6: ", texture, " period ", r1(PA6), " mm, repeats per side ", n6_x, " x ", n6_y, (texture == "image" ? str(", image ", img_C, " x ", img_R) : "")));
echo(str("FACE: profile=", profile, " relief=", R, " width=", W, " texture=", texture, " depth=", tdep, " scale=", tp,
         " rings=", KR + 1, " pts/ring=", PN, " -> ", (KR + 3)*PN, " vertices; frame top z=", Dtop, " (art side z=", D, ")"));

// balance (frame + panel), table contacts: frame back-bottom edge (0,0) and foot (B2..B1)
frame_g = frame_g_est > 0 ? frame_g_est : 55*(OW + OH)/350.13;
panel_g = panel_w*panel_h*pt_/1000*1.24*panel_fill;
zc      = (frame_g*D*0.4 + panel_g*(z_seat + pt_/2)) / (frame_g + panel_g);
function back_of(p) = p[1]*sin(L) - p[0]*cos(L);    // horizontal distance behind the frame's edge contact
function up_of(p)   = p[1]*cos(L) + p[0]*sin(L);
cm      = [zc, OH/2];
x_cm    = back_of(cm);
x_foot  = back_of(B2);
x_foot1 = back_of(B1);
z_flat  = flat_plain ? D - min(outer_fillet, border - 1) : zprof(0);   // flat part of the bottom face (front fillet excluded)
tip_fwd = L + atan((z_flat - zc)/(OH/2));            // nudge (deg) at the top to tip it onto its face
tip_back= atan((x_foot - x_cm)/up_of(cm));

echo(str("FRAME_OUTER_MM=", OW, " x ", OH, " x ", Dtop));
echo(str("POCKET_MM=", pw, " x ", ph, " x ", pd, " deep, ledge ", ledge_w, " wide at z=", z_seat));
echo(str("PANEL_BOX=", -panel_w/2, ",", border + gap, ",", z_seat, ",", panel_w, ",", panel_h, ",", pt_));
echo(str("V3SECT=", OW, ",", OH, ",", Dtop, ",", ys, ",", L, ",", x_stop, ",", SW));
echo(str("SLOTS_Y=", yss));
echo(str("PANEL: face sits ", panel_recess, " mm below the frame front at the art (", pt_, " mm insert, ", insert_type, ")"));
echo(str("SPINE: ", SW, " mm wide, unbroken y=0..", OH, "; crossbar at y=", yc));
echo(str("SLOT: dovetail ", dt_neck, "->", dt_wide, " mm x ", dt_depth, " deep, ", len(yss), " slots at y=", yss,
         ", open toward -x (right side seen from the back), stop wall at x=", x_stop,
         ", roof under panel ", z_seat - dt_depth, " mm"));
echo(str("STAND: ", stand_t, " thick, ", y_top - stand_lift, " tall x ", F, " reach, clearance ", stand_cl,
         "/side, lean ", L, " deg"));
echo(str("BALANCE: frame ~", round(frame_g), " g + panel ~", round(panel_g), " g, CoM ", r1(x_cm),
         " mm behind the edge contact, foot pad at ", r1(x_foot1), "..", r1(x_foot), " mm (stable=", x_cm > 0 && x_cm < x_foot1,
         "), tip forward needs ", r1(tip_fwd), " deg, tip back ", r1(tip_back), " deg"));
if (keyhole && z_seat - key_roof - key_lip_t - 1 < 2.5) echo("WARNING: keyhole head room < 2.5 mm, raise back_depth");
if (z_seat - dt_depth < 2) echo("WARNING: < 2 mm roof between the stand slot and the panel");
if (SW < SWr) echo("WARNING: spine_w too narrow for the stand slot + stop wall");
for (y = yss) if (abs(yc - y) < crossbar_w/2 + dt_wide/2 + 3) echo(str("WARNING: crossbar too close to the stand slot at y=", y, " - it would block the slide-in"));
for (i = [0:len(yss)-1], j = [0:len(yss)-1]) if (i < j && abs(yss[i] - yss[j]) < dt_wide + 6) echo("WARNING: dovetail slots closer than dt_wide + 6 mm");
if (ys_lo - dt_wide/2 < border + ledge_w + 2) echo("WARNING: lowest slot runs into the bottom rail");
if (keyhole && border + ph - key_from_top - key_slot_len - key_head_d < y_top) echo("WARNING: stand reaches the keyhole");
if (panel_recess < 0.5) echo("WARNING: the insert is almost flush with the frame - raise pocket_depth");
if (D - R*(profile == "flat" ? 0 : 1) - (texture == "none" ? 0 : texture_depth) < z_seat - 1)
  echo("WARNING: the profile and texture cut deep into the frame - lower profile_relief or texture_depth");
if (!((OW <= bed_x && OH <= bed_y) || (OH <= bed_x && OW <= bed_y)))
  echo(str("WARNING: frame ", OW, " x ", OH, " exceeds H2C bed ", bed_x, " x ", bed_y));

// ---------------------------------------------------------------- frame body (v2 unchanged)
module rbox(x0, y0, x1, y1, z0, z1) translate([x0, y0, z0]) cube([x1-x0, y1-y0, z1-z0]);
module outer_2d(inset=0) {
  r = max(corner_r - inset, 0.01);
  translate([0, OH/2]) offset(r=r) square([OW - 2*inset - 2*r, OH - 2*inset - 2*r], center=true);
}
module outer_shape_flat() {   // v3.2 shape: flat front with a rounded outer edge
  rf = min(outer_fillet, border - pocket_fillet - 1, D - 1);
  n  = fillet_steps;
  hull() {
    linear_extrude(D - rf + eps) outer_2d(0);
    for (i=[1:n]) let(a = 90*i/n)
      translate([0, 0, D - rf + rf*sin(a) - eps]) linear_extrude(eps) outer_2d(rf*(1 - cos(a)));
  }
}
module pocket_2d(grow=0) { translate([0, border + ph/2]) offset(r=max(grow, 0.001)) square([pw, ph], center=true); }
module pocket_cut() {
  rbox(-pw/2, border, pw/2, border + ph, z_seat, Dtop + 1);
  if (corner_relief > 0) for (sx=[-1,1], sy=[0,1]) translate([sx*pw/2, border + sy*ph, z_seat]) cylinder(r=corner_relief, h=D);
  rp = pocket_fillet; n = fillet_steps;
  if (rp > 0) for (i=[0:n-1]) hull() {
    a0 = 90*i/n; a1 = 90*(i+1)/n;
    translate([0, 0, D - rp + rp*sin(a0)]) linear_extrude(eps) pocket_2d(rp*(1 - cos(a0)));
    translate([0, 0, D - rp + rp*sin(a1)]) linear_extrude(i == n-1 ? 1 : eps) pocket_2d(rp*(1 - cos(a1)) + (i == n-1 ? eps : 0));
  }
}
module back_window_cut() {
  zt = z_seat - ledge_t;
  zb = zt - ledge_w;
  rbox(-x_in, y_in0, x_in, y_in1, zt - eps, z_seat + eps);
  hull() {
    rbox(-x_in, y_in0, x_in, y_in1, zt, zt + eps);
    rbox(-pw/2, border, pw/2, border + ph, zb, zb + eps);
  }
  rbox(-pw/2, border, pw/2, border + ph, -1, zb + eps);
}
module back_structure() {   // unbroken spine, crossbar, gussets - bed up to the ledge top
  intersection() {
    rbox(-pw/2 - eps, border - eps, pw/2 + eps, border + ph + eps, 0, z_seat);
    union() {
      rbox(-SW/2, 0, SW/2, OH, 0, z_seat);                                         // full-height spine
      if (keyhole && two_keys) for (kx = key_xs)
        rbox(kx - SWk/2, border + ph - key_from_top - key_slot_len - key_head_d/2 - 4, kx + SWk/2, OH, 0, z_seat);
      if (crossbar) rbox(-OW/2, yc - crossbar_w/2, OW/2, yc + crossbar_w/2, 0, z_seat);
      if (gusset > 0) for (sx=[-1,1], sy=[0,1])
        translate([sx*pw/2, border + sy*ph, 0]) scale([-sx, 1 - 2*sy, 1])
          linear_extrude(z_seat) polygon([[0,0],[gusset + ledge_w, 0],[0, gusset + ledge_w]]);
    }
  }
}
module nubs() {
  if (reveal > 0) for (f=[0.25, 0.75]) {
    for (sx=[-1,1]) translate([sx*pw/2, border + f*ph, z_seat]) cylinder(r=reveal, h=pd - 0.6);
    for (sy=[0,1])  translate([(f - 0.5)*pw, border + sy*ph, z_seat]) cylinder(r=reveal, h=pd - 0.6);
  }
}
module keyhole_cut(x) {
  yt = border + ph - key_from_top;
  yb = yt - key_slot_len;
  z1 = key_lip_t + 1;
  translate([x, 0, 0]) {
    translate([0, yb, -1]) cylinder(d=key_head_d, h=z1 + 1 + eps);
    translate([-key_slot_w/2, yb, -1]) cube([key_slot_w, key_slot_len, z1 + 1 + eps]);
    translate([0, 0, z1]) hull() {
      translate([0, yb, 0]) cylinder(d=key_head_d + 0.4, h=z_seat - key_roof - z1);
      translate([0, yt, 0]) cylinder(d=key_head_d + 0.4, h=z_seat - key_roof - z1);
    }
  }
}

// [z, y] profile -> frame coordinates, extruded along x from x0 to x1
module zy_extrude(x0, x1) {
  multmatrix([[0,0,1,x0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) linear_extrude(x1 - x0) children();
}
module slot_cut() {   // dovetails along x, blind at x_stop, open past the spine's -x side
  x_open = -SW/2 - 1;
  for (y = yss) {
    zy_extrude(x_open, x_stop) polygon(slot_pts_at(y));
    zy_extrude(x_open, x_stop) hull() {                  // 45 deg mouth flare at the back face
      polygon([[-1, y - dt_neck/2 - mouth_chamfer - 1], [-1, y + dt_neck/2 + mouth_chamfer + 1],
               [mouth_chamfer, y + dt_neck/2 - eps], [mouth_chamfer, y - dt_neck/2 + eps]]);
    }
  }
}

module frame_body() {
  difference() {
    union() {
      difference() { outer_shape(); pocket_cut(); back_window_cut(); }
      back_structure();
      nubs();
    }
    if (keyhole) for (kx = key_xs) keyhole_cut(kx);
    slot_cut();
  }
}

// ---------------------------------------------------------------- stand
module stand_2d_body() {   // [z, y] profile, behind the frame (z <= 0), with a window cut-out
  difference() {
    polygon(stand_pts);
    offset(r=stand_web/2) offset(delta=-stand_web - stand_web/2) polygon(stand_pts);
  }
}
module tongue_2d(y, extra=0) {
  intersection() {
    offset(delta=-stand_cl - extra) polygon(slot_pts_at(y));
    translate([-0.5, 0]) square([dt_depth + 1, OH]);
  }
}
// stand in its own print coordinates: profile in XY ([z, y] -> [X, Y]), thickness along Z from 0
module stand_print_local() {
  linear_extrude(stand_t) stand_2d_body();
  for (y = yss) hull() {
    translate([0, 0, tongue_chamfer]) linear_extrude(stand_t - 2*tongue_chamfer) tongue_2d(y);
    linear_extrude(stand_t) tongue_2d(y, tongue_chamfer);
  }
}
// stand inserted, frame coordinates (local Z -> frame x, local X -> frame z)
module stand_inserted() {
  translate([-stand_t/2 - stand_slide, 0, 0]) multmatrix([[0,0,1,0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) stand_print_local();
}

// ---------------------------------------------------------------- outputs
module panel() { translate([-panel_w/2, border + gap, z_seat]) cube([panel_w, panel_h, pt_]); }
module assembly() {
  color("BurlyWood") frame_body();
  color("SaddleBrown") stand_inserted();
  if (show_panel) color("SteelBlue") panel();
}
// print plate: frame back-down, stand flat beside it (the stand's [z,y] profile has X in [-F, dt_depth])
plate_dx = OW/2 + 8 + F;
plate_dy = (OH - y_top)/2;
echo(str("PLATE_STAND_AT=", plate_dx, ",", plate_dy));

// ---------------------------------------------------------------- v3.2: stand printed in a lower bay
// stand profile [pz, py] -> frame plan [x, y]: rotated 180 deg, tongues toward the spine, top end down
X0 = SW/2 + bay_gap + (dt_depth - stand_cl);             // frame x of the stand's front edge (pz = 0)
Yb = y_in0 + bay_gap;                                    // frame y of the stand's top end (py = y_top)
function to_bay(p) = [X0 - p[0], Yb + y_top - p[1]];
tip_pts  = [for (y = yss) for (d = [-1, 1]) [dt_depth - stand_cl, y + d*(dt_wide/2 - stand_cl)]];
bay_pts  = [for (p = concat(stand_pts, tip_pts)) to_bay(p)];
bay_x1   = x_in - bay_gap;                               // outer side of the bay (inside the ledge)
bay_y1   = (crossbar ? yc - crossbar_w/2 : y_in1) - bay_gap;
g_leg    = gusset > 0 ? gusset + ledge_w : 0;
fit_x    = max([for (p = bay_pts) p[0]]) <= bay_x1;
fit_y    = max([for (p = bay_pts) p[1]]) <= bay_y1;
fit_gus  = g_leg == 0 || min([for (p = bay_pts) (pw/2 - p[0]) + (p[1] - border)]) >= g_leg + bay_gap*sqrt(2);
fit_gus2 = g_leg == 0 || crossbar || min([for (p = bay_pts) (pw/2 - p[0]) + (border + ph - p[1])]) >= g_leg + bay_gap*sqrt(2);
fit_t    = stand_t <= D - 0.4;
fit_cb   = !crossbar || yc - crossbar_w/2 > y_in0 + 10;
in_bay   = stand_in_bay && fit_x && fit_y && fit_gus && fit_gus2 && fit_t && fit_cb;
echo(str("STAND_IN_BAY=", in_bay, "  (bay x ", SW/2, "..", r1(x_in), ", y ", y_in0, "..", r1(bay_y1 + bay_gap),
         "; stand needs x to ", r1(max([for (p = bay_pts) p[0]])), ", y to ", r1(max([for (p = bay_pts) p[1]])),
         "; fits: width ", fit_x, ", height ", fit_y, ", gusset ", fit_gus && fit_gus2, ", thickness ", fit_t, " (", stand_t, " <= ", D - 0.4, ")",
         ")"));
if (stand_in_bay && !in_bay) echo("NOTE: stand does not fit in the bay at this size - placed SEPARATELY on the plate (v3.1 layout)");

// tabs, frame plan coordinates.  tab(a, b): a = point on the face where it should BREAK (V neck), b = other face
module tab(a, b) {
  d = b - a; Lt = norm(d); u = d / Lt; n = [-u[1], u[0]];
  ov = 0.3;                                              // overlap into each part
  pa = a - ov*u;  pb = b + ov*u;
  linear_extrude(tab_t) polygon([
    pa + n*tab_neck/2, a + n*tab_neck/2, a + u*tab_taper + n*tab_w/2, pb + n*tab_w/2,
    pb - n*tab_w/2, a + u*tab_taper - n*tab_w/2, a - n*tab_neck/2, pa - n*tab_neck/2]);
}
// front-edge tabs (to the spine): break at the STAND side, so the stand's bearing face stays clean
front_tab_py = [(stand_lift + ys_lo - dt_wide/2) / 2,
                for (i = [0:len(yss)-2]) (yss[i] + yss[i+1]) / 2];
// top-end tabs (to the bottom rail, under the ledge): break at the FRAME side, frame stays clean
top_tab_pz = [-stand_top_d*0.25, -stand_top_d*0.75];
module tabs() {
  for (py = front_tab_py) let(sy = Yb + y_top - py) tab([X0, sy], [SW/2, sy]);
  for (pz = top_tab_pz)   let(sx = X0 - pz) tab([sx, border], [sx, Yb]);
}
module stand_in_bay_m() translate([X0, Yb + y_top, 0]) rotate([0, 0, 180]) stand_print_local();
echo(str("TABS: ", len(front_tab_py) + len(top_tab_pz), " tabs, ", tab_t, " thick x ", tab_w, " wide, V-neck ", tab_neck,
         " mm; front-edge tabs to the spine at frame y=", [for (py = front_tab_py) r1(Yb + y_top - py)],
         ", top-end tabs to the bottom rail at frame x=", [for (pz = top_tab_pz) r1(X0 - pz)]));
echo(str("V32=", X0, ",", Yb, ",", y_top, ",", bay_gap, ",", tab_t));

if (section == "x") {
  intersection() { assembly(); translate([section_at - 0.2, -1, -F - 5]) cube([0.4, OH + 2, D + F + 10]); }
} else if (part_ == "print") {
  if (in_bay) {
    frame_body();
    stand_in_bay_m();
    tabs();
  } else {
    frame_body();
    translate([plate_dx, plate_dy, 0]) stand_print_local();
  }
} else if (part_ == "tabs") {
  tabs();
} else if (part_ == "stand_in_bay") {
  stand_in_bay_m();
} else if (part_ == "frame") {
  frame_body();
} else if (part_ == "stand") {
  stand_print_local();
} else if (part_ == "plate") {
  frame_body();
  translate([plate_dx, plate_dy, 0]) stand_print_local();
} else if (part_ == "stand_inserted") {
  stand_inserted();
} else if (part_ == "inserted") {
  assembly();
} else if (part_ == "joint") {         // close-up crop around the slot, for previews
  intersection() {
    union() { color("BurlyWood") frame_body(); if (stand_slide < 900) color("SaddleBrown") stand_inserted(); }
    translate([-SW/2 - 14, ys_lo - 16, -14]) cube([SW + 18, ys - ys_lo + 32, D + 15]);
  }
} else if (part_ == "standing") {
  rotate([-L, 0, 0]) rotate([90, 0, 0]) assembly();
  color("LightGray") translate([-OW*0.8, -OH*0.4, -1]) cube([1.6*OW, OH*0.8, 1]);
}
