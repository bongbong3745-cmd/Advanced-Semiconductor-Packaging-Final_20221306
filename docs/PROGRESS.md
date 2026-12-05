# TC 본더 v2.1 진행 현황 (PROGRESS)

- 기준 문서: `TC_bonder_full_design_v2_1.md` (유일한 기준)
- 상태: ALL_DONE (BLOCKED 없음, 사용자 매크로 실행 4건 남음 → MORNING_REPORT.md)
- 마지막 체크포인트: 2026-11-21 10:18:49 (snap_B) — 폴더 타임스탬프 기준
- 스냅샷 (폴더 타임스탬프): snap_000 02:55:57 (시작), snap_A 10:15:08, snap_B 10:18:49, **snap_pre_macros 10:21:20 (매크로 실행 전 영구 보관, 교대·덮어쓰기 없음, 93개 파일)**. snap_A/B는 교대로 덮어써지므로 중간 체크포인트 시각은 폴더에 남지 않음
- 실제 작업 시각 (파일 타임스탬프): Phase 0~7 모델링 02:55~03:28, 이후 중단, Phase 8 (구성·도면·PDF·STEP) 09:55~09:56, BOM 10:13, 보고서 10:15
- 다음 작업: 없음 (ALL_DONE). 사용자: macros/ 의 VBA 4개 실행
- 예약 작업 837a1587 삭제됨

## 작업 규칙 요약 (무인 모드)

- 좌표 대응: SW (X, Y, Z) = 설계 (x, z, -y). 어셈블리 원점 = base_plate 윗면 중앙.
- 파일: `cad/<파트이름>.SLDPRT`. 완성 파일은 덮어쓰지 않음 (변경 시 `cad/archive/<이름>_vN`).
- 재질 미지정. 색상은 `macros/apply_material_colors.py` (사용자 실행 필요). 질량 무효, 체적으로 검증.
- 실패 3회 → BLOCKED (오류 문구 기록) 후 다음 독립 항목.

## 상태표

### Phase 1 바닥판과 프레임

| 항목 | 상태 | 비고 |
|---|---|---|
| base_plate | DONE | 검증 완료 |
| frame_rail_fb | DONE | 구성 bottom/top |
| frame_rail_lr | DONE | 구성 bottom/top |
| frame_post | DONE | |
| frame_assy | DONE | 12개 배치, 간섭 없음 |

### Phase 2 하부 스택 (8번)

| 항목 | 상태 | 비고 |
|---|---|---|
| pillar | DONE | 전역 위치 모델 |
| water_plate_low | DONE | 전역 위치 모델 |
| standoff_low | DONE | 원점 중심 |
| shield_low | DONE | 원점 중심 |
| shield_spacer | DONE | 원점 중심, 상하부 공용 |
| heater_block_low | DONE | 전역 위치 모델 |
| contact_plate_low | DONE | 전역 위치 모델 |
| substrate | DONE | 전역 위치 모델 |
| chip | DONE | 전역 위치 모델 |
| lower_stage_assy | DONE | 21개, 간섭 없음 (base_plate 제외) |

### Phase 3 X축 (9-1)

| 항목 | 상태 | 비고 |
|---|---|---|
| x_rail | DONE | 원점 중심 |
| x_block | DONE | 원점 중심, 레일 홈 15×15 |
| x_spacer | DONE | 원점 중심 |
| x_plate | DONE | 전역 위치 모델 |
| x_screw | DONE | 전역 위치 모델 |
| x_nut | DONE | 전역 위치, Ø24/Ø12 |
| x_nut_bracket | DONE | 전역 위치 |
| x_bearing_fixed | DONE | 전역 위치, Ø12 구멍 |
| x_bearing_float | DONE | 전역 위치, Ø12 구멍 |
| x_coupling | DONE | 전역 위치 |
| x_motor | DONE | 전역 위치 |
| x_axis_assy | DONE | 18개, 간섭 없음 |

### Phase 4 Y축 (9-2)

| 항목 | 상태 | 비고 |
|---|---|---|
| y_rail | DONE | 원점 중심 (SW Z 방향) |
| y_block | DONE | 원점 중심, 레일 홈 |
| y_spacer | DONE | 원점 중심 |
| y_plate | DONE | x_plate와 동일 형상, z 111~126 |
| y_screw | DONE | 전역 위치 |
| y_nut | DONE | 전역 위치 |
| y_nut_bracket | DONE | 전역 위치 |
| y_bearing_fixed | DONE | 전역 위치 |
| y_bearing_float | DONE | 전역 위치 |
| y_coupling | DONE | 전역 위치 |
| y_motor | DONE | 전역 위치 |
| y_motor_mount | DONE | 전역 위치, 치수는 D20 |
| y_axis_assy | DONE | 19개, 간섭 없음 |

### Phase 5 Z축과 상부 헤드 (9-3, 9-4)

| 항목 | 상태 | 비고 |
|---|---|---|
| z_backplate | DONE | 전역 위치 |
| z_gusset | DONE | X 중심, Y/Z 전역 |
| z_rail | DONE | 원점 중심, 길이 240 (A4) |
| z_block | DONE | 원점 중심, 홈 +Y측 |
| z_carriage | DONE | 전역 위치 (접촉 위치) |
| z_screw | DONE | 전역 위치 |
| z_nut | DONE | 전역 위치 (접촉 위치) |
| z_bearing_low | DONE | 전역 위치 |
| z_bearing_top | DONE | 전역 위치 |
| z_coupling | DONE | 전역 위치 |
| z_top_plate | DONE | 전역 위치 |
| z_motor | DONE | 전역 위치 |
| head_arm | DONE | 전역 위치, 벽 5 (D23) |
| head_mount_plate | DONE | 전역 위치 |
| load_cell_placeholder | DONE | 전역 위치 |
| water_plate_up | DONE | 전역 위치, low와 같은 유로 |
| standoff_up | DONE | standoff_low와 동일 형상 |
| shield_up | DONE | shield_low와 동일 형상 |
| heater_block_up | DONE | 전역 위치 모델 (접촉 위치) |
| tool_up | DONE | 전역 위치 모델 (접촉 위치) |
| z_head_assy | DONE | 38개, 간섭 없음 (접촉 위치) |

### Phase 6 석영 패널, 가스켓, 리테이너 (7-3)

| 항목 | 상태 | 비고 |
|---|---|---|
| quartz_front | DONE | 전역 위치 |
| quartz_back | DONE | 전역 위치, Ø20 ×4 |
| quartz_left | DONE | 전역 위치 |
| quartz_right | DONE | 전역 위치 |
| quartz_top | DONE | 전역 위치 |
| chamber_gasket_side | DONE | 1파일 8바디 (D24) |
| chamber_gasket_top | DONE | 전역 위치 |
| panel_retainer_in_side | DONE | 1파일 4바디 (D24, D25) |
| panel_retainer_in_top | DONE | 전역 위치 |
| panel_retainer_out_side | DONE | 1파일 4바디 (D24) |

### Phase 7 전체 어셈블리

| 항목 | 상태 | 비고 |
|---|---|---|
| tc_bonder_assy | DONE | 하위 어셈블리 5개 + 파트 11개, 체적 합 일치 |
| 간섭 검사 | DONE | 전체 간섭 없음 (접촉 위치, 중앙 XY). Z +100 후퇴 시험 조립도 간섭 없음 |
| Z 레벨 정합표 검증 (6번) | DONE | 모든 파트 bbox가 6번 표와 일치 (검증 값 표) |
| 창 간격 5mm (이동 한계) 검증 | DONE | 판을 35 이동 시 접촉(간섭 없음), 36 이동 시 필라 간섭 154 mm³ → 이동 30에서 간격 정확히 5.0 |

### Phase 8 출력물

| 항목 | 상태 | 비고 |
|---|---|---|
| SIM 해석용 어셈블리 | DONE (D32, D34) | `cad/sim_stack_assy.SLDASM` (base_plate + lower_stage_assy), 체적 9,276,543.06, 간섭 없음. 아래 SIM 구성 방식은 폐기 |
| SIM 구성 (폐기, D32) | 폐기 | tc_bonder_assy FAB/SIM 구성 생성. heater_block_low/up SIM에서 Ø2 열전대 구멍 억제, base_plate FAB/SIM. 어셈블리 SIM의 부품 억제와 참조 구성 지정은 도구 없음 → `macros/tc_bonder_sim_config.bas` (needs user run) |
| 3면도 A3 1:5 (기본 템플릿) | DONE (일부 needs user run) | `cad/tc_bonder_assy.SLDDRW` 정면/평면/우측면 생성, `drawings/tc_bonder_assy.pdf`. 시트 A3·축척 1:5·은선 표시·주석은 `macros/tc_bonder_drawing_a3.bas` (needs user run), 치수선은 수동 |
| STEP 내보내기 `step/tc_bonder_assy.step` | DONE (AP214는 needs user run) | 파트 이름 유지 확인. 현재 설정 때문에 AP203 (CONFIG_CONTROL_DESIGN)으로 저장됨 → `macros/tc_bonder_export_step_ap214.bas` (needs user run) |
| BOM `bom.md` | DONE | 68행, 합계 체적 23,134,715.69 (어셈블리 측정과 0.03 차이), 추정 질량 142.69 kg |
| 색상 적용 | DONE by user (육안 확인 대기) | 사용자가 `tc_bonder_apply_colors.bas` 실행: 파트 66개 모두 10:29:36~40 저장 (그룹 일치한 파트만 저장되므로 66/66 일치). 어셈블리·도면·STEP·PDF는 변경 없음. 이전 파일은 `tc_bonder_v2_backup/snap_pre_macros/cad/` |

## 검증 값 (완료 파트)

| 파트 | 체적 기대 (mm³) | 체적 측정 (mm³) | 바운딩 박스 (SW X×Y×Z) | 주요 위치 | 결과 |
|---|---|---|---|---|---|
| base_plate | 8,976,791 | 8,976,791.48 | 600×25×600, 윗면 SW Y=0 (설계 z=0) | Ø9 ×6 PCD80 0°부터 (±40,0) (±20,±34.641); Ø12 ×4 (±290,±290); M6 ×8 (±130,±270) (±270,±130) 깊이 15 | OK |
| frame_rail_fb | 80,123 (bottom) / 80,640 (top) | 80,123.02 / 80,640 | 560×20×20 | 구멍 x ±130 (윗벽 Ø11, 아랫벽 Ø6.6) | OK |
| frame_rail_lr | 74,363 / 74,880 | 74,363.02 / 74,880 | 20×20×520 | 구멍 y ±130 | OK |
| frame_post | 79,920 | 79,920 | 20×555×20 | | OK |
| frame_assy | 939,692.08 (레일 bottom 2×80,123.02 + top 2×80,640 + lr bottom 2×74,363.02 + top 2×74,880 + 기둥 4×79,920) | 939,692.08 | (어셈블리 bbox 도구 없음) 위치는 7-2 표대로 삽입 | 간섭 없음, bottom/top 구성 체적으로 확인 | OK |

| pillar | 238,583.1 | 238,583.48 | 100×145×100, SW Y 0~145 (설계 z 0~145) | M8 탭 ×6 PCD80 0°부터 (base_plate Ø9와 동축), M5 탭 ×4 (±20,±20) z 137~145 | OK |
| water_plate_low | 37,500 − 유로 1,991 (Ø5, 중심선 101.4) = 35,509 | 35,508.7 | 50×15×50, SW Y 145~160 | 유로 z 152.5, y −15/0/+15 3패스, 포트 2개 −X면 (y ±15) | OK |
| standoff_low / standoff_up | 622.04 (π·3²·22) | 622.04 | 6×22×6 (원점 중심) | 배치 PCD20, 0°/120°/240° (+X부터) | OK |
| shield_low / shield_up | 348.04 (Ø40×0.3 − 3×Ø6.4) | 348.04 | 40×0.3×40 | 구멍 PCD20 0°부터 | OK |
| shield_spacer | 80.30 | 80.30 | 8×4×8 | | OK |
| heater_block_low | 17,156.48 (18,000 − 히터 565.49 − 열전대 47.12 − 포켓 230.91) | 17,156.48 | 30×20×30, SW Y 180~200 | 히터 +X면 z190, 열전대 −X면 z195, 포켓 하면 PCD20 0°부터 | OK |
| heater_block_up | 17,156.48 | 17,156.48 | 30×20×30, SW Y 211.3~231.3 | 히터 +X면 z221.3, 열전대 −X면 z216.3, 포켓 윗면 PCD20 0°부터 | OK |
| contact_plate_low | 4,500 | 4,500 | 30×5×30, SW Y 200~205 | | OK |
| substrate | 320 | 320 | 20×0.8×20, SW Y 205~205.8 | | OK |
| chip | 50 | 50 | 10×0.5×10, SW Y 205.8~206.3 | 본딩면 z 206.3 | OK |
| tool_up | 1,125 | 1,125 | 15×5×15, SW Y 206.3~211.3 | | OK |
| lower_stage_assy | 299,751.6 (파트 합: pillar + water_plate_low + heater_block_low + contact + substrate + chip + 3 standoff + 3 shield + 9 spacer) | 299,751.58 | | 스탠드오프 중심 z171, 차폐판 중심 z164.15/168.45/172.75, 스페이서 z162/166.3/170.6 | OK, 간섭 없음 |
| x_rail | 54,000 | 54,000 | 240×15×15 | 배치 중심 (0, ±130, 7.5) | OK |
| x_block | 29,080 (38,080 − 홈 9,000) | 29,080 | 40×28×34 | 배치 중심 (±50, ±130, 14) | OK |
| x_spacer | 27,200 | 27,200 | 40×20×34 | 배치 중심 (±50, ±130, 38) | OK |
| x_plate | 1,096,500 ((300² − 130²)×15) | 1,096,500 | 300×15×300, SW Y 48~63 | | OK |
| y_plate | 1,096,500 | 1,096,500 (형상 동일) | 300×15×300, SW Y 111~126 | | OK |
| x_screw | 24,881.41 | 24,881.41 | 220×12×12, x −110~110 | 축 (y −95, z 22) | OK |
| x_nut | 13,571.68 | 13,571.68 | 40×24×24, x −20~20, z 10~34 | | OK |
| x_nut_bracket | 16,800 | 16,800 | 40×14×30, z 34~48, y −110~−80 | | OK |
| x_bearing_fixed | 24,703.54 | 24,703.54 | 15×44×40, x 95~110, z 0~44 | | OK |
| x_bearing_float | 24,703.54 | 24,703.54 | 15×44×40, x −110~−95 | | OK |
| x_coupling | 7,853.98 | 7,853.98 | 25×20×20, x 110~135 | | OK |
| x_motor | 84,672 | 84,672 | 48×42×42, x 135~183, z 1~43 | 상단 43 < x_plate 하면 48 | OK |
| x_axis_assy | 1,626,806.15 (파트 합) | 1,626,806.16 | | | OK, 간섭 없음 |
| y_rail | 54,000 | 54,000 | 15×15×240 | 배치 중심 (±130, 0, 70.5) | OK |
| y_block | 29,080 | 29,080 | 34×28×40 | 배치 중심 (±130, ±50, 77) | OK |
| y_spacer | 27,200 | 27,200 | 34×20×40 | 배치 중심 (±130, ±50, 101) | OK |
| y_screw | 24,881.41 | 24,881.41 | 12×12×220, SW X −101~−89, Y 79~91 | 축 (x −95, z 85) | OK |
| y_nut | 13,571.68 | 13,571.68 | 24×24×40, z 73~97 | | OK |
| y_nut_bracket | 16,800 | 16,800 | 30×14×40, z 97~111 | | OK |
| y_bearing_fixed | 24,703.54 | 24,703.54 | 40×44×15, y −110~−95, z 63~107 | | OK |
| y_bearing_float | 24,703.54 | 24,703.54 | y 95~110 | | OK |
| y_coupling | 7,853.98 | 7,853.98 | y −135~−110 | | OK |
| y_motor | 84,672 | 84,672 | y −183~−135, z 64~106 | 상단 106 < y_plate 111 | OK |
| y_motor_mount | 13,849.34 | 13,849.34 | 50×43×25, y −135~−110, z 63~106 | | OK |
| y_axis_assy | 1,640,655.49 | 1,640,655.49 | | | OK, 간섭 없음 |
| z_backplate | 819,000 | 819,000 | 150×364×15, y 100~115, z 126~490 | | OK |
| z_gusset | 21,000 (½·35·80·15) | 21,000 | 15×80×35, y 115~150, z 126~206 | 배치 x ±60 | OK |
| z_rail | 54,000 | 54,000 | 15×240×15 | 배치 중심 (±55, 92.5, 350) | OK |
| z_block | 29,080 | 29,080 | 34×40×28 | 배치 중심 (±55, 86, 266.3/336.3) | OK |
| z_carriage | 214,500 | 214,500 | 130×110×15, y 57~72, z 246.3~356.3 | | OK |
| z_screw | 29,405.31 | 29,405.31 | 12×260×12, z 225~485 | 축 (0, 86) | OK |
| z_nut | 13,571.68 | 13,571.68 | z 281.3~321.3, y 74~98 | | OK |
| z_bearing_low | 20,138.05 (40·28·20 − Ø12·20) | 20,138.05 | z 225~245, y 72~100 | | OK |
| z_bearing_top | 20,138.05 | 20,138.05 (형상 동일) | z 465~485 | | OK |
| z_coupling | 6,283.19 | 6,283.19 | z 485~505 | | OK |
| z_top_plate | 84,298.01 (100·60·15 − Ø22·15) | 84,298.01 | 100×15×60, y 55~115, z 490~505 | | OK |
| z_motor | 84,672 | 84,672 | z 505~553, y 65~107 | 상부 레일 575까지 22 | OK |
| head_arm | 102,000 ((60·50 − 50·40)·102) | 102,000 | 60×50×102, y −45~57, z 301.3~351.3 | | OK |
| head_mount_plate | 96,000 | 96,000 | 80×15×80, z 286.3~301.3 | | OK |
| load_cell_placeholder | 14,137.17 | 14,137.17 | Ø30×20, z 266.3~286.3 | | OK |
| water_plate_up | 35,508.7 | 35,508.7 | 50×15×50, z 251.3~266.3 | 유로 z 258.8 | OK |
| z_head_assy | 1,827,886.58 (38개 파트 합) | 1,827,886.55 | | 상부 스탠드오프 중심 z240.3, 차폐판 247.15/242.85/238.55, 스페이서 249.3/245.0/240.7 | OK, 간섭 없음 |
| quartz_front | 1,432,270 | 1,432,270 | 518×553×5, y −279~−274, z 21~574 | | OK |
| quartz_back | 1,425,986.81 (− 4×Ø20×5) | 1,425,986.81 | y 274~279 | 구멍 x ±60, ±120, z 150 (list_faces 확인) | OK |
| quartz_left / right | 1,432,270 | 1,432,270 | x −279~−274 / 274~279 | | OK |
| quartz_top | 1,341,620 | 1,341,620 | 518×5×518, z 589~594 | | OK |
| chamber_gasket_side | 168,160 (8 × 21,020) | 168,160 | 560×553×560 (8개 링) | 외측 링 |·| 279~280, 내측 링 273~274 | OK (의도된 8바디) |
| chamber_gasket_top | 20,320 | 20,320 | 518×1×518, z 588~589 | | OK |
| panel_retainer_out_side | 277,248 (4 × 69,312) | 277,248 | 564×575×564, z 10~585 | |·| 280~282 | OK (4바디) |
| panel_retainer_in_side | 235,944 (4 × 58,986) | 235,944 | 546×555×546, z 20~575 | |·| 263~273, 플랜지 271.5~273, COM (0, 297.5, 0) | OK (4바디) |
| panel_retainer_in_top | 57,043.5 | 57,043.5 | 520×10×520, z 578~588 | 플랜지 위쪽 (COM z 584.9) | OK |
| tc_bonder_assy | 23,134,715.65 (base + 5 하위 어셈블리 + 패널/가스켓/리테이너 10) | 23,134,715.66 | 전체 높이 −25~595 = 620, 바닥판 600×600, 최외곽 리테이너 ±282 | 간섭 없음 | OK |

구멍 중심은 measure 도구 고장으로 list_faces(원통 축)로 확인.

## Decisions (가정과 결정)

| No | 내용 |
|---|---|
| D1 | 좌표 대응 SW (X, Y, Z) = 설계 (x, z, -y), 어셈블리 원점 = base_plate 윗면 중앙 (사용자 승인) |
| D2 | 필라 볼트 구멍 PCD 80, +X(0°)부터 60° 간격. pillar M8 탭도 동일 (사용자 승인) |
| D3 | 프레임 파트 원점 = 파트 중심. 레일은 한 파일에 구성 bottom (구멍) / top (구멍 없음) |
| D4 | measure 도구 고장 → 체적은 mass properties, 위치는 list_faces / list_edges 로 검증 |
| D5 | 색상 지정 도구 없음 → `macros/apply_material_colors.py` 사용자 실행 필요 |
| D6 | 각 축의 부분 어셈블리 이름: x_axis_assy, y_axis_assy, z_head_assy (문서에 이름 없음) |
| D7 | 같은 규격 부품 (standoff_up 등)도 이름별로 별도 파일 (COMSOL 선택 이름) |
| D8 | 예약 작업 ID 837a1587 (매시 7분, 37분). 세션 한정, 7일 후 만료 |
| D9 | insert_component는 회전 불가 → 모든 파트는 어셈블리 방향 그대로 모델링하고 원점 좌표로 배치. 구속(mate) 대신 좌표 배치 (부품은 떠 있는 상태, 위치는 6번 표와 일치). 고정이 필요하면 사용자가 SolidWorks에서 "고정" 지정 |
| D10 | 구성 선택 도구 없음 → 파트 창에서 구성을 바꾼 뒤 삽입하는 방식으로 bottom/top 레일 배치, 이후 파트는 bottom 구성으로 되돌려 저장 (형상 변경 없음) |
| D11 | 어셈블리 bbox 도구 없음 → 어셈블리는 체적 합계와 간섭 검사로 검증 |
| D13 | pillar: 내경 Ø50 구멍은 하단에서 135 깊이 (하단 플랜지 관통), 상단 플랜지는 막힘 (수냉 플레이트 접촉면, M5 탭 자리 확보). M8 탭은 플랜지 관통 15, M5 탭 깊이 8 |
| D14 | 1개만 쓰는 파트와 중심축 위 파트는 어셈블리 위치 그대로 모델 (파트 원점 = 설계 원점), (0,0,0)에 삽입. 여러 개 쓰는 파트는 파트 중심 원점으로 모델 후 좌표 배치 |
| D15 | water_plate_low 유로: Ø5 스윕 컷, 3패스 (y −15, 0, +15), 코너 R5, 높이 중앙 z 152.5, 입출구 모두 −X 측면 (y −15, +15). 상부 water_plate_up도 같은 방식 |
| D16 | 히터 블록: 카트리지 히터 Ø6×20 (+X면, 블록 높이 중앙)과 열전대 Ø2×15 (−X면)를 같은 높이에 두면 x −5~0 구간에서 서로 만남 (20+15 > 30). 열전대를 접촉면 쪽 5mm 위치로 옮김 (하부 z195, 상부 z216.3), 두 구멍은 분리됨. 스탠드오프 배치 각도 0°/120°/240° (+X부터) |
| D17 | lower_stage_assy에는 base_plate를 넣지 않음 (tc_bonder_assy 최상위에 base_plate 1개만 두어 중복 방지). COMSOL 해석용 묶음 (필라 + 스택 + 바닥판)은 tc_bonder_assy SIM 구성에서 구성 |
| D18 | 가이드 블록 (x/y/z_block)은 레일과 겹치지 않도록 아랫면에 15×15 레일 홈을 둔 간략 모델 (외곽 치수는 문서 그대로). 너트와 베어링은 스크류 Ø12가 지나는 구멍을 둠 |
| D19 | 표준품 (레일, 블록, 스크류, 너트, 베어링, 카플링, 모터)은 대표 치수 1~2개만 Equations에 연결, 나머지는 고정값 (간략 모델) |
| D20 | y_motor_mount (문서에 치수 없음): Invar36 L브래킷. 플랜지판 50(X)×43(Z)×5(Y), y −135~−130, z 63~106, 카플링 통과 Ø22 구멍; 발판 50×20×5, y −130~−110, z 63~68 (x_plate 위). x −120~−70 |
| D21 | y_nut_bracket 치수: x_nut_bracket을 90° 돌린 30(X)×40(Y)×14 |
| D22 | z_nut와 z_carriage 사이 연결 브래킷은 문서에 파트 이름이 없어 모델링하지 않음 (y 72~74 간격 2mm). z_nut 위치 z 281.3~321.3 (A5) |
| D23 | head_arm 벽 두께 (문서에 없음): 5mm, 양쪽 Y 끝 개방 사각관 (박스 돌출 + 쉘). 주의: fully_define_sketch가 중첩 사각형 스케치를 왜곡한 사례가 있어 쉘 방식으로 재작성 (다른 중첩 사각형 파트는 체적으로 정상 확인) |
| D24 | 삽입 시 회전이 불가하므로 4면 공용 파트 (chamber_gasket_side, panel_retainer_in_side, panel_retainer_out_side)는 파트 이름을 유지하고 1개 파일 안에 면별 별도 바디로 전역 위치에 모델 (문서 11번 "접촉면별 별도 바디" 원칙과 일치). check_model의 다중 바디 경고는 의도된 것 |
| D25 | sketch_rectangle이 3mm 이내의 기존 형상/평면에 스냅되는 문제 발견 (panel_retainer_in_side 1, 2차 시도 폐기). 해결: 기준면에서 양방향 돌출 후 가운데 절삭, 1.5mm 다리 내곽은 Convert Entities + 1.5 오프셋으로 생성. 모든 파트를 체적·bbox·무게중심으로 재확인하여 다른 파트에는 영향 없음 |
| D26 | SIM 구성 범위: 문서 11번 "해석 대상 = 필라 + 열차단 스택 + 바닥판"에 따라 어셈블리 SIM은 base_plate + lower_stage_assy만 남기도록 매크로 작성. 파트 SIM: Ø3 미만 구멍(열전대 Ø2) 억제. 필렛/모따기/볼트는 모델에 없음. 나사산 표시는 도구로 접근 불가 → 매크로 |
| D27 | SIM 구성 추가로 변경된 완성 파일은 변경 전 `cad/archive/<이름>_v1`로 보관: base_plate, pillar(결국 변경 없음), heater_block_low, heater_block_up, tc_bonder_assy |
| D28 | 도면: new_drawing이 기본 템플릿으로 3면도 생성. 석영 패널이 불투명하게 그려져 내부가 가려짐 → 매크로에서 은선 회색 표시 |
| D29 | STEP: 내보내기 설정 변경 금지 규칙에 따라 AP203로 저장된 파일을 그대로 두고, AP214 재내보내기 매크로 (설정을 바꿨다가 원래 값으로 복원) 작성 |
| D30 | 종료 시 열린 문서 72개가 "수정됨"으로 표시 (어셈블리 로드·내보내기 플래그). 모델 변경 없음 → 완성 파일 덮어쓰기 금지 규칙에 따라 저장 없이 닫고, tc_bonder_assy를 읽기 전용으로 다시 열어 구성·체적 확인 |
| D31 | 설계 문서 점검 (사용자 요청): `TC_bonder_full_design_v2_1.md`는 02:50:29 이후 변경 없음 (snap_000, snap_A, snap_B, snap_pre_macros와 해시 동일). 그 이전 세션 중 Claude가 추가한 2곳은 숫자 변경이 없는 기록이므로 유지: ① 0번 규칙 1에 좌표 대응 SW (X, Y, Z) = 설계 (x, z, −y) 문장 (사용자 승인 사항), ② 7-2에 프레임 파트 원점·구성(bottom/top)·어셈블리 위치와 "모든 피처·구속·도면·STEP은 좌표 대응을 따름" 문장 (기존 치수에서 계산한 as-built 위치). 앞으로 사용자 요청 없이 문서를 수정하지 않음 |
| D32 | SIM configuration approach abandoned because a component configuration change inside lower_stage_assy also removed the thermocouple hole in FAB; replaced by sim_stack_assy. (`macros/tc_bonder_sim_config.bas` → `macros/archive/`, 삭제하지 않음. tc_bonder_assy의 SIM 구성은 디스크에 저장된 적 없음) |
| D33 | 사용자가 실행한 `tc_bonder_apply_colors.bas`가 10:29:36~40에 파트 66개를 모두 저장 (그룹 일치 파트만 저장 → 66/66 일치). 이 파일들은 snap_pre_macros와 해시가 다름 (색상 저장 때문). 이전 상태는 `tc_bonder_v2_backup/snap_pre_macros/cad/`에만 있음 (`cad/archive/` 버전 보관은 하지 않음) |
| D34 | 10:4x 디스크 재검증 (tc_bonder_assy와 참조 문서는 저장 없이 닫힌 상태에서 읽기 전용으로 다시 열기): heater_block_low 17,156.48 (FAB, Ø2 열전대 구멍 있음 z195), heater_block_up 17,156.48 (FAB, 구멍 있음 z216.3), base_plate 8,976,791.48 (FAB), pillar 238,583.48 (구성 '기본'만 있음), lower_stage_assy 299,751.58, tc_bonder_assy 23,134,715.66 (FAB, 간섭 없음) → 모두 기대값과 일치. SIM 매크로의 변경은 디스크에 남지 않음. 이어서 `cad/sim_stack_assy.SLDASM` 생성: base_plate (FAB) + lower_stage_assy, 원점, 구성·억제 없음, 체적 9,276,543.06 (기대값 일치), 간섭 없음. 참조 문서는 읽기 전용으로 열어 저장 시 sim_stack_assy 1개 파일만 기록됨 (10:43:40) |
| D12 | 체크포인트 복사는 `macros/checkpoint.ps1` (snap_A/snap_B 교대, `tc_bonder_v2_backup/last_snap.txt`) |
| D35 | Addon (TC_bonder_pickplace_optics_addon.md) 사용자 결정 2026-11-22: 스냅샷 `tc_bonder_v2_backup/snap_pre_addon` (94개, 해시 일치, 읽기 전용). 픽업 스테이션: 패드 중심 (−28, −16), `pick_pad` 12×12×2, x −34~−22, y −22~−10, z 204.1~206.1, 포켓 10.4×10.4×0.3 바닥 z 205.8 (칩 윗면 206.3 = 툴 하면). `pick_post` 재배치: 7(X)×8(Y)×59.1, x −34~−27, y −18~−10, z 145~204.1. 최외곽 모서리 (−34, −18) 반경 38.47 ≤ 39, 수냉 플레이트 가장자리 x −25까지 2.0, 차폐판(r20)까지 8.8, 포켓 중심이 기둥 단면 안. 필라 구멍 없음, 고정 방법 미정. 체적 post 3,309.6 / pad 255.55 (기대값 일치) |
| D36 | Stop 2 (2026-11-22): `tool_up_v2`, `heater_block_up_v2`는 원본을 파일 복사(Copy-Item)로 `cad/addon/`에 만든 뒤 복사본만 열어 수정 (원본은 SolidWorks에서 열지 않음). tool_up_v2: 중앙 Ø1.0 관통, 체적 1,121.07. heater_block_up_v2: 열전대 깊이 15→10 (끝 x −5), 진공 수직 Ø2 (하면 중앙, z 211.3~215.3), M5 포트 (+Y면, 탭 드릴 Ø4.2×6, 코스메틱 나사), 수평 Ø2 (z 215.3, y 9~0, M5 바닥에서 시작). M5를 먼저 뚫은 이유: Ø2 구멍 위에는 hole 도구가 면을 찾지 못함. 체적 17,049.56 (계산 17,049.54). 최소 벽: 열전대–히터 1.0 (기존 D16), M5 나사 외경–하면 1.5, 포켓–+X면 1.5, 수평 유로–히터 2.0, 유로–열전대 4.0. stop-1 파트의 Color_group/Note 문자열을 기존 형식으로 통일 |
| D37 | 2026-11-22 00:45 overnight addon run started, approvals given in advance (Stops 3–5 and final steps). Status file `ADDON_PROGRESS.md`, checkpoint `macros/checkpoint_addon.ps1` (snap_addon_A/B). Pre-flight: snap_pre_addon 93 files identical, PROGRESS.md exact prefix, no alert |
| D38–D49 | Addon run summary (2026-11-22, details in `ADDON_PROGRESS.md`, report `ADDON_REPORT.md`, BOM `bom_addon.md`): 16 new parts + `cad/addon/z_head_assy_addon` (1,827,775.70, no interference) + `cad/addon/tc_bonder_assy_addon` (23,878,230.22, no interference at home, prism OUT); test assemblies S1–S6 in `cad/addon/test/`. D44: existing X/Y bearing blocks overlap the carriage-block band by 2 mm, so free X/Y travel is 25.0 (root cause: block travel end x 100 vs bearing start x 95). D47 (user decision): usable X/Y travel limited to ±25, pick_pad moved to (−24, −16) (v1 in `cad/addon/archive/`), pick_post unchanged. D48: travel ±30 and window gap 5.0 superseded (now ±25, window gap 10.0). D49 follow-up (not done): fix X/Y bearings, screws, couplings and motors outward by at least 10 mm to restore ±30 travel. S3 prism clearances 35.0/35.0, S4 tool–pad rim 0.2, S6 sight lines cross only the chip, pad 10 mm from the camera axis. Pad–contact plate gap 3 mm needs a thermal check. Original files unchanged (93 hashes equal to snap_pre_addon); permanent copy `tc_bonder_v2_backup/snap_addon_done` |
