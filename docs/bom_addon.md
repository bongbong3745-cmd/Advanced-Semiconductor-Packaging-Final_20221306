# TC 본더 애드온 BOM (칩 픽업 + 광학계)

- 기준: `TC_bonder_pickplace_optics_addon.md` + 합의된 결정 + D35~D49 (`ADDON_PROGRESS.md`)
- 파일 위치: `cad/addon/` (시험 조립은 `cad/addon/test/`, 이전 버전은 `cad/addon/archive/`)
- **재질은 SolidWorks에서 지정하지 않음** (COMSOL에서 지정). "계획 재질"은 각 파트의 `Material_planned` 속성과 같다.
- SolidWorks 질량은 **무효**. "추정 질량"은 v2.1 문서 4번 밀도 × 측정 체적 (참고값).
- 체적은 SolidWorks mass properties 측정값 (mm³, 1개당). 위치는 설계 좌표 (원점 = 바닥판 윗면 중앙).

## 파트 (cad/addon/, 16개)

| No | 파트 이름 | 수량 | 계획 재질 | 색상 그룹 | 치수 / 위치 | 체적/개 (mm³) | SW 질량 | 추정 질량 (kg) | 비고 |
|---|---|---|---|---|---|---|---|---|---|
| A1 | pick_post | 1 | FusedSilica | 연하늘 투명 | 7×8×59.1, x −34~−27, y −18~−10, z 145~204.1 | 3,309.60 | 무효 | 0.0073 | 필라 상단 플랜지 위, 고정 방법 미정 |
| A2 | pick_pad | 1 | FusedSilica | 연하늘 투명 | 12×12×2, x −30~−18, y −22~−10, z 204.1~206.1, 포켓 10.4×10.4×0.3 중심 (−24, −16) | 255.55 | 무효 | 0.0006 | D47로 (−28 → −24) 이동, v1은 archive |
| A3 | tool_up_v2 | 1 | AlN | 흰색 | 15×15×5, z 206.3~211.3, 중앙 Ø1.0 관통 | 1,121.07 | 무효 | 0.0037 | tool_up 대체 |
| A4 | heater_block_up_v2 | 1 | Copper_C1100 | 주황 | 30×30×20, z 211.3~231.3, 진공 Ø2 수직 + 수평 (z 215.3), M5 포트 (+Y), 열전대 Ø2×10 | 17,049.56 | 무효 | 0.1528 | heater_block_up 대체 |
| A5 | quartz_front_v2 | 1 | FusedSilica | 연하늘 투명 | 518×553×5 + Ø64 (x 0, z 206.05) | 1,416,185.05 | 무효 | 3.1156 | quartz_front 대체 |
| A6 | quartz_right_v2 | 1 | FusedSilica | 연하늘 투명 | 518×553×5 + Ø64 (y 0, z 206.05) | 1,416,185.05 | 무효 | 3.1156 | quartz_right 대체 |
| A7 | quartz_left_v2 | 1 | FusedSilica | 연하늘 투명 | 518×553×5 + Ø64 (y 0, z 255.8) | 1,416,185.05 | 무효 | 3.1156 | quartz_left 대체 |
| A8 | cam_side_front | 1 | Al6061 | 밝은 은색 | Ø40×190, 축 Y, x 0, z 206.05, y −285~−95 | 238,761.04 | 무효 | 0.6447 | 외형 모델 |
| A9 | cam_side_right | 1 | Al6061 | 밝은 은색 | Ø40×190, 축 X, y 0, z 206.05, x 95~285 | 238,761.04 | 무효 | 0.6447 | 외형 모델 |
| A10 | dv_camera | 1 | Al6061 | 밝은 은색 | Ø40×190, 축 X, y 0, z 255.8, x −285~−95 | 238,761.04 | 무효 | 0.6447 | 외형 모델 |
| A11 | backlight_front | 1 | Al6061 | 밝은 은색 | 100×8×32, x ±50, y 92~100, z 190~222 | 25,600.00 | 무효 | 0.0691 | z_backplate 앞면 (G_Y) |
| A12 | backlight_pole | 1 | Invar36 | 진회색 | 10×10×64, x −126~−116, y ±5, z 126~190 | 6,400.00 | 무효 | 0.0515 | y_plate 위 (G_Y) |
| A13 | backlight_right | 1 | Al6061 | 밝은 은색 | 8×80×32, x −125~−117, y ±40, z 190~222 | 20,480.00 | 무효 | 0.0553 | 폴 위 (G_Y) |
| A14 | dv_prism | 1 | FusedSilica | 연하늘 투명 | 20×20×30, 중심 (0, 0, 255.8) = IN, OUT x −83 | 12,000.00 | 무효 | 0.0264 | IN은 Z +100에서만 |
| A15 | dv_arm | 1 | SUS304 | 중간 회색 | L형, z 251.8~259.8, 막대 x −100~6 / y 22~30 + 브래킷 x −2~6 / y 10~22 (IN) | 7,552.00 | 무효 | 0.0604 | 프리즘 슬라이드 캐리지 대용 |
| | **합계 (16개)** | | | | | **5,058,606.05** | | **11.71** | 석영 3장이 대부분 |

## 어셈블리

| 어셈블리 | 구성 | 체적 (mm³) | 기대값 | 간섭 |
|---|---|---|---|---|
| `cad/addon/z_head_assy_addon.SLDASM` | z_head_assy 38개, heater_block_up → _v2, tool_up → _v2 | 1,827,775.70 | 1,827,775.68 | 없음 |
| `cad/addon/tc_bonder_assy_addon.SLDASM` | base_plate + frame_assy + lower_stage_assy + x_axis_assy + y_axis_assy + z_head_assy_addon + 챔버 10 (석영 3장 _v2) + 신규 10 (프리즘·암은 OUT, x −83) | 23,878,230.22 | 약 23,878,230 | 없음 (홈) |

체적 분해: 원본 tc_bonder_assy 23,134,715.66 − 헤드 v2 변경 110.87 − 석영 구멍 3 × 16,085 + 신규 파트 791,880.15 = 23,878,230 (pick_pad 이동은 체적 변화 없음).

## 시험 조립 (cad/addon/test/, 참고용)

G_FIX, G_X, G_Y, G_Z, G_DV (강체 그룹), S1_home, S2_z100_out, S3_z100_in, S4_pick_L25, S5_L25_xp_yp / xp_ym / xm_yp / xm_ym, S6_sightlines, 시선 시험체 line_front/right_d1, _d04. 폐기 (D48): S4_pick, S5_xp_yp / xp_ym / xm_yp / xm_ym (이동 ±30 기준).
