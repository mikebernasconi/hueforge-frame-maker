import sys, trimesh, numpy as np
def load(p):
    m = trimesh.load(p, force="mesh", process=False)
    v=np.round(m.vertices.astype(np.float64),4); u,inv=np.unique(v,axis=0,return_inverse=True)
    mm=trimesh.Trimesh(u,inv.reshape(-1)[m.faces],process=False); mm.update_faces(mm.nondegenerate_faces()); mm.remove_unreferenced_vertices()
    return mm
if __name__=="__main__":
    for p in sys.argv[1:]:
        m = load(p)
        print(p.split('/')[-1], "tris", len(m.faces), "watertight", m.is_watertight, "winding", m.is_winding_consistent, "vol cm3 %.2f" % (m.volume/1000), "extents", np.round(m.extents,2), "bodies", len(m.split(only_watertight=False)))
