# tc_bonder_v2

Educational desktop thermo-compression (TC) bonder: 400 °C upper and lower heaters, 50 N bond force,
≤1 µm deformation, XYZ head motion (X ±30, Y ±30, Z 100 mm).

**Single source of truth:** [TC_bonder_full_design_v2_1.md](TC_bonder_full_design_v2_1.md)
(replaces the earlier `TC_bonder_full_design.md` v2 and `TC_bonder_design_prompt.md`).

## Main dimensions

| Item | Value |
|---|---|
| Base plate | 600 × 600 × 25, Invar36 |
| Frame | 560 × 560 × 595, Invar36 20×20×2 hollow tube |
| Overall height | 620 |
| Pillar | OD60/ID50, total height 145, Invar36 |
| Bond plane (chip top) | z = 206.3 |
| Chamber panels | Fused silica 5 mm, side 518×553, top 518×518 |
| Motors | NEMA17 simplified models |

## Materials

Materials are **not assigned in SolidWorks**; they will be set in COMSOL. Each part carries its planned
material in the custom property `Material_planned` (also in `Description` and the BOM) and an appearance
colour per material group (design doc §4), applied with `macros/apply_material_colors.py`.
SolidWorks mass values are not valid until materials are assigned, so volumes are reported instead.
`materials/tc_bonder.sldmat` is kept only as a property reference.

## Folders and files

- `cad/` parts and assemblies, file name = part name (e.g. `cad/base_plate.SLDPRT`)
- `cad/archive/` earlier versions, `<name>_v<N>.SLDPRT`
- `step/` STEP / STL exports
- `macros/` VBA / Python macros for the user to run by hand
- `globals.txt` master global variables (SolidWorks equations format)

## Versions

| Date | Item | Note |
|---|---|---|
| 2026-11-21 | Design doc v2.1 | Phase 0: conflicts C1–C7 resolved, Q1–Q4 answered, assumptions A1–A7 |
| 2026-11-21 | Design doc v2.1a | Colour groups instead of materials; standoff/pocket/z ranges cleaned up (A1, A8, A9) |
| 2026-11-21 | `cad/base_plate.SLDPRT` v1 | 600×600×25, 6×Ø9 PCD80 (from +X), 4×Ø12 feet at ±290, 8×M6 tapped 15 deep; volume 8.977e6 mm³ (verified) |
| 2026-11-21 | `cad/frame_rail_fb.SLDPRT` v1 | 20×20×2 tube ×560; configs bottom (Ø11/Ø6.6 at x ±130) / top |
| 2026-11-21 | `cad/frame_rail_lr.SLDPRT` v1 | 20×20×2 tube ×520; configs bottom (Ø11/Ø6.6 at y ±130) / top |
| 2026-11-21 | `cad/frame_post.SLDPRT` v1 | 20×20×2 tube ×555 |
| 2026-11-21 | Phases 1–8 (overnight run) | All parts and sub-assemblies, `tc_bonder_assy` (no interference), drawing + PDF, STEP, `bom.md`. Details: PROGRESS.md, MORNING_REPORT.md |
| 2026-11-21 | v2 of base_plate, heater_block_low/up, tc_bonder_assy | FAB/SIM configurations added; v1 kept in `cad/archive/` |

## Phase status

| Phase | Status |
|---|---|
| 0 Setup | Done (material registration skipped, colour groups instead) |
| 1–8 | Done; some items need a user macro run (see MORNING_REPORT.md) |
- 2026-11-22 addon (pick-and-place + optics): files in `cad/addon/`, assembly `cad/addon/tc_bonder_assy_addon.SLDASM`, report `ADDON_REPORT.md`, BOM `bom_addon.md`. Usable X/Y travel is ±25 until the X/Y drive is revised (D44, D47, D49).
