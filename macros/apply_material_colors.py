"""Apply TC bonder material-group colours (design doc v2.1, section 4).

Run it yourself:  python apply_material_colors.py [--save]   (needs: pip install pywin32)
Easiest: open cad/tc_bonder_assy.SLDASM first (this loads every part), then run with --save.
SolidWorks must be running. The script colours every loaded PART document whose custom property
"Material_planned" names one of the groups below, at part level, so that STEP/COMSOL can select
by colour. It does not save: save the parts afterwards (or ask Claude to).
"""
import pythoncom
import win32com.client
from win32com.client import VARIANT

# name: (R, G, B 0-255, transparency 0-1)
GROUPS = {
    "Invar36":      (64, 64, 64, 0.0),
    "FusedSilica":  (173, 216, 242, 0.6),
    "Copper_C1100": (242, 128, 26, 0.0),
    "Al6061":       (209, 209, 217, 0.0),
    "AlN":          (255, 255, 255, 0.0),
    "SUS304":       (128, 128, 128, 0.0),
    "Steel_STD":    (13, 13, 13, 0.0),
    "Si":           (13, 26, 115, 0.0),
    "GlassFiber":   (240, 225, 150, 0.0),
}
SW_DOC_PART = 1


def main():
    import sys
    save = "--save" in sys.argv   # python apply_material_colors.py --save  -> also saves each coloured part
    sw = win32com.client.Dispatch("SldWorks.Application")
    docs = sw.GetDocuments or []
    done, skipped = [], []
    for doc in docs:
        if doc.GetType != SW_DOC_PART:
            continue
        title = doc.GetTitle
        mat = (doc.GetCustomInfoValue("", "Material_planned") or "").strip()
        if mat not in GROUPS:
            skipped.append(f"{title} (Material_planned='{mat}')")
            continue
        r, g, b, t = GROUPS[mat]
        # [R, G, B, Ambient, Diffuse, Specular, Shininess, Transparency, Emission]
        vals = [r / 255, g / 255, b / 255, 1.0, 1.0, 0.5, 0.3, t, 0.0]
        doc.MaterialPropertyValues = VARIANT(pythoncom.VT_ARRAY | pythoncom.VT_R8, vals)
        doc.GraphicsRedraw2()
        if save:
            doc.Save()
        done.append(f"{title} -> {mat}")
    print("Coloured:", *done, sep="\n  ") if done else print("Coloured: none")
    if skipped:
        print("Skipped:", *skipped, sep="\n  ")


if __name__ == "__main__":
    main()
