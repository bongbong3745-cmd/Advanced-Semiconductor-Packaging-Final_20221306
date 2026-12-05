# TC 본더 v2.1 BOM

- 기준: `TC_bonder_full_design_v2_1.md`, 어셈블리 `cad/tc_bonder_assy.SLDASM` (FAB)
- **재질은 SolidWorks에서 지정하지 않음** (COMSOL에서 지정). "계획 재질"은 텍스트이며 각 파트의 `Material_planned` 속성과 같다.
- SolidWorks 질량 열은 **무효** (재질 미지정). "추정 질량"은 계획 재질의 밀도(문서 4번) × 체적으로 계산한 참고값이다. GlassFiber는 밀도 미정.
- 체적은 SolidWorks mass properties 측정값 (mm³, 1개당).

| No | 파트 이름 | 수량 | 계획 재질 (텍스트) | 색상 그룹 | 치수 | 체적/개 (mm³) | SW 질량 | 추정 질량 합계 (kg) | 소속 |
|---|---|---|---|---|---|---|---|---|---|
| 1 | base_plate | 1 | Invar36 | 진회색 | 600×600×25, Ø9×6 (PCD80), Ø12×4, M6×8 | 8,976,791.48 | 무효 | 72.263 | top |
| 2 | frame_rail_fb (bottom) | 2 | Invar36 | 진회색 | □20×2 ×560, Ø11/Ø6.6 ×2 | 80,123.02 | 무효 | 1.290 | frame_assy |
| 3 | frame_rail_fb (top) | 2 | Invar36 | 진회색 | □20×2 ×560 | 80,640.00 | 무효 | 1.298 | frame_assy |
| 4 | frame_rail_lr (bottom) | 2 | Invar36 | 진회색 | □20×2 ×520, Ø11/Ø6.6 ×2 | 74,363.02 | 무효 | 1.197 | frame_assy |
| 5 | frame_rail_lr (top) | 2 | Invar36 | 진회색 | □20×2 ×520 | 74,880.00 | 무효 | 1.206 | frame_assy |
| 6 | frame_post | 4 | Invar36 | 진회색 | □20×2 ×555 | 79,920.00 | 무효 | 2.573 | frame_assy |
| 7 | pillar | 1 | Invar36 | 진회색 | OD60/ID50×120, 플랜지 Ø100×15 + Ø80×10, M8×6, M5×4 | 238,583.48 | 무효 | 1.921 | lower_stage_assy |
| 8 | water_plate_low | 1 | Al6061 | 밝은 은색 | 50×50×15, Ø5 서펜타인 유로 | 35,508.70 | 무효 | 0.096 | lower_stage_assy |
| 9 | standoff_low | 3 | FusedSilica | 연하늘 투명 | Ø6×22 | 622.04 | 무효 | 0.004 | lower_stage_assy |
| 10 | shield_low | 3 | SUS304 | 중간 회색 | Ø40×0.3, Ø6.4×3 | 348.04 | 무효 | 0.008 | lower_stage_assy |
| 11 | shield_spacer | 18 | SUS304 | 중간 회색 | Ø8/Ø6.2×4 (하부 9 + 상부 9) | 80.30 | 무효 | 0.012 | lower_stage_assy / z_head_assy |
| 12 | heater_block_low | 1 | Copper_C1100 | 주황 | 30×30×20, 히터 Ø6×20, 열전대 Ø2×15, 포켓 Ø7×2 ×3 | 17,156.48 | 무효 | 0.154 | lower_stage_assy |
| 13 | contact_plate_low | 1 | AlN | 흰색 | 30×30×5 | 4,500.00 | 무효 | 0.015 | lower_stage_assy |
| 14 | substrate | 1 | Si | 진청색 | 20×20×0.8 | 320.00 | 무효 | 0.001 | lower_stage_assy |
| 15 | chip | 1 | Si | 진청색 | 10×10×0.5 | 50.00 | 무효 | 0.000 | lower_stage_assy |
| 16 | x_rail | 2 | Steel_STD | 검정 | 15×15×240 | 54,000.00 | 무효 | 0.842 | x_axis_assy |
| 17 | x_block | 4 | Steel_STD | 검정 | 40×34×28, 홈 15×15 | 29,080.00 | 무효 | 0.907 | x_axis_assy |
| 18 | x_spacer | 4 | Invar36 | 진회색 | 40×34×20 | 27,200.00 | 무효 | 0.876 | x_axis_assy |
| 19 | x_plate | 1 | Invar36 | 진회색 | 300×300×15, 창 130×130 | 1,096,500.00 | 무효 | 8.827 | x_axis_assy |
| 20 | x_screw | 1 | Steel_STD | 검정 | Ø12×220 | 24,881.41 | 무효 | 0.194 | x_axis_assy |
| 21 | x_nut | 1 | Steel_STD | 검정 | Ø24/Ø12×40 | 13,571.68 | 무효 | 0.106 | x_axis_assy |
| 22 | x_nut_bracket | 1 | Invar36 | 진회색 | 40×30×14 | 16,800.00 | 무효 | 0.135 | x_axis_assy |
| 23 | x_bearing_fixed | 1 | Steel_STD | 검정 | 15×40×44, Ø12 | 24,703.54 | 무효 | 0.193 | x_axis_assy |
| 24 | x_bearing_float | 1 | Steel_STD | 검정 | 15×40×44, Ø12 | 24,703.54 | 무효 | 0.193 | x_axis_assy |
| 25 | x_coupling | 1 | Steel_STD | 검정 | Ø20×25 | 7,853.98 | 무효 | 0.061 | x_axis_assy |
| 26 | x_motor | 1 | Steel_STD | 검정 | NEMA17 42×42×48 | 84,672.00 | 무효 | 0.660 | x_axis_assy |
| 27 | y_rail | 2 | Steel_STD | 검정 | 15×15×240 | 54,000.00 | 무효 | 0.842 | y_axis_assy |
| 28 | y_block | 4 | Steel_STD | 검정 | 34×40×28, 홈 15×15 | 29,080.00 | 무효 | 0.907 | y_axis_assy |
| 29 | y_spacer | 4 | Invar36 | 진회색 | 34×40×20 | 27,200.00 | 무효 | 0.876 | y_axis_assy |
| 30 | y_plate | 1 | Invar36 | 진회색 | 300×300×15, 창 130×130 | 1,096,500.00 | 무효 | 8.827 | y_axis_assy |
| 31 | y_screw | 1 | Steel_STD | 검정 | Ø12×220 | 24,881.41 | 무효 | 0.194 | y_axis_assy |
| 32 | y_nut | 1 | Steel_STD | 검정 | Ø24/Ø12×40 | 13,571.68 | 무효 | 0.106 | y_axis_assy |
| 33 | y_nut_bracket | 1 | Invar36 | 진회색 | 30×40×14 | 16,800.00 | 무효 | 0.135 | y_axis_assy |
| 34 | y_bearing_fixed | 1 | Steel_STD | 검정 | 40×15×44, Ø12 | 24,703.54 | 무효 | 0.193 | y_axis_assy |
| 35 | y_bearing_float | 1 | Steel_STD | 검정 | 40×15×44, Ø12 | 24,703.54 | 무효 | 0.193 | y_axis_assy |
| 36 | y_coupling | 1 | Steel_STD | 검정 | Ø20×25 | 7,853.98 | 무효 | 0.061 | y_axis_assy |
| 37 | y_motor | 1 | Steel_STD | 검정 | NEMA17 42×42×48 | 84,672.00 | 무효 | 0.660 | y_axis_assy |
| 38 | y_motor_mount | 1 | Invar36 | 진회색 | L브래킷 50×43×5 + 50×20×5, Ø22 | 13,849.34 | 무효 | 0.111 | y_axis_assy |
| 39 | z_backplate | 1 | Invar36 | 진회색 | 150×15×364 | 819,000.00 | 무효 | 6.593 | z_head_assy |
| 40 | z_gusset | 2 | Invar36 | 진회색 | 삼각 35×80, t15 | 21,000.00 | 무효 | 0.338 | z_head_assy |
| 41 | z_rail | 2 | Steel_STD | 검정 | 15×15×240 | 54,000.00 | 무효 | 0.842 | z_head_assy |
| 42 | z_block | 4 | Steel_STD | 검정 | 34×28×40, 홈 15×15 | 29,080.00 | 무효 | 0.907 | z_head_assy |
| 43 | z_carriage | 1 | Invar36 | 진회색 | 130×15×110 | 214,500.00 | 무효 | 1.727 | z_head_assy |
| 44 | z_screw | 1 | Steel_STD | 검정 | Ø12×260 | 29,405.31 | 무효 | 0.229 | z_head_assy |
| 45 | z_nut | 1 | Steel_STD | 검정 | Ø24/Ø12×40 | 13,571.68 | 무효 | 0.106 | z_head_assy |
| 46 | z_bearing_low | 1 | Steel_STD | 검정 | 40×28×20, Ø12 | 20,138.05 | 무효 | 0.157 | z_head_assy |
| 47 | z_bearing_top | 1 | Steel_STD | 검정 | 40×28×20, Ø12 | 20,138.05 | 무효 | 0.157 | z_head_assy |
| 48 | z_coupling | 1 | Steel_STD | 검정 | Ø20×20 | 6,283.19 | 무효 | 0.049 | z_head_assy |
| 49 | z_top_plate | 1 | Invar36 | 진회색 | 100×60×15, Ø22 | 84,298.01 | 무효 | 0.679 | z_head_assy |
| 50 | z_motor | 1 | Steel_STD | 검정 | NEMA17 42×42×48 | 84,672.00 | 무효 | 0.660 | z_head_assy |
| 51 | head_arm | 1 | Invar36 | 진회색 | 60×102×50 중공, 벽 5 | 102,000.00 | 무효 | 0.821 | z_head_assy |
| 52 | head_mount_plate | 1 | Invar36 | 진회색 | 80×80×15 | 96,000.00 | 무효 | 0.773 | z_head_assy |
| 53 | load_cell_placeholder | 1 | SUS304 | 중간 회색 | Ø30×20 | 14,137.17 | 무효 | 0.113 | z_head_assy |
| 54 | water_plate_up | 1 | Al6061 | 밝은 은색 | 50×50×15, Ø5 서펜타인 유로 | 35,508.70 | 무효 | 0.096 | z_head_assy |
| 55 | standoff_up | 3 | FusedSilica | 연하늘 투명 | Ø6×22 | 622.04 | 무효 | 0.004 | z_head_assy |
| 56 | shield_up | 3 | SUS304 | 중간 회색 | Ø40×0.3, Ø6.4×3 | 348.04 | 무효 | 0.008 | z_head_assy |
| 57 | heater_block_up | 1 | Copper_C1100 | 주황 | 30×30×20, 히터 Ø6×20, 열전대 Ø2×15, 포켓 Ø7×2 ×3 | 17,156.48 | 무효 | 0.154 | z_head_assy |
| 58 | tool_up | 1 | AlN | 흰색 | 15×15×5 | 1,125.00 | 무효 | 0.004 | z_head_assy |
| 59 | quartz_front | 1 | FusedSilica | 연하늘 투명 | 518×553×5 | 1,432,270.00 | 무효 | 3.151 | top |
| 60 | quartz_back | 1 | FusedSilica | 연하늘 투명 | 518×553×5, Ø20×4 | 1,425,986.81 | 무효 | 3.137 | top |
| 61 | quartz_left | 1 | FusedSilica | 연하늘 투명 | 518×553×5 | 1,432,270.00 | 무효 | 3.151 | top |
| 62 | quartz_right | 1 | FusedSilica | 연하늘 투명 | 518×553×5 | 1,432,270.00 | 무효 | 3.151 | top |
| 63 | quartz_top | 1 | FusedSilica | 연하늘 투명 | 518×518×5 | 1,341,620.00 | 무효 | 2.952 | top |
| 64 | chamber_gasket_side | 1 | GlassFiber | 연노랑 | 링 518×553/498×533 ×1, 8바디 | 168,160.00 | 무효 | - | top |
| 65 | chamber_gasket_top | 1 | GlassFiber | 연노랑 | 링 518×518/498×498 ×1 | 20,320.00 | 무효 | - | top |
| 66 | panel_retainer_out_side | 1 | Invar36 | 진회색 | 링 540×575/508×543 ×2, 4바디 | 277,248.00 | 무효 | 2.232 | top |
| 67 | panel_retainer_in_side | 1 | Invar36 | 진회색 | L링 520×555 (1.5×10, 10×1.5), 4바디 | 235,944.00 | 무효 | 1.899 | top |
| 68 | panel_retainer_in_top | 1 | Invar36 | 진회색 | L링 520×520 (1.5×10, 10×1.5) | 57,043.50 | 무효 | 0.459 | top |

**합계 체적: 23,134,715.69 mm³** (tc_bonder_assy 측정 23,134,715.66 mm³와 비교 → 차이 0.03 mm³)

**추정 총 질량: 142.69 kg** (GlassFiber 제외)

## 재질 그룹별 합계

| 계획 재질 | 색상 그룹 | 체적 (mm³) | 추정 질량 (kg) |
|---|---|---|---|
| Al6061 | 밝은 은색 | 71,017.40 | 0.192 |
| AlN | 흰색 | 5,625.00 | 0.018 |
| Copper_C1100 | 주황 | 34,312.96 | 0.307 |
| FusedSilica | 연하늘 투명 | 7,068,149.05 | 15.550 |
| GlassFiber | 연노랑 | 188,480.00 | - |
| Invar36 | 진회색 | 14,541,149.89 | 117.056 |
| Si | 진청색 | 370.00 | 0.001 |
| Steel_STD | 검정 | 1,207,940.58 | 9.422 |
| SUS304 | 중간 회색 | 17,670.81 | 0.141 |
