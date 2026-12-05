# TC 본더 v2.1 야간 작업 보고 (MORNING REPORT)

- 작업 시간 (폴더·파일 타임스탬프 기준): 2026-11-21 02:55:57 시작 (snap_000) ~ 10:15:08 종료 (snap_A). 모델링 02:55~03:28, 이후 약 6시간 중단, Phase 8 09:55~09:56, BOM 10:13, 보고서 10:15. 추가 체크포인트 snap_B 10:18:49, 매크로 실행 전 영구 스냅샷 snap_pre_macros 10:21:20 (93개 파일)
- 기준 문서: `TC_bonder_full_design_v2_1.md` (문서 숫자는 변경하지 않음)
- 상세 기록: `PROGRESS.md` (상태표, 파트별 검증 값, 결정 D1~D30)
- 백업: `projects/tc_bonder_v2_backup/snap_000` (시작 시점), `snap_A` / `snap_B` (교대, 최신은 `last_snap.txt`), `snap_pre_macros` (매크로 실행 전 영구 보관)

## 1. 한눈에 보기

| 구분 | 결과 |
|---|---|
| 파트 | 문서의 모든 파트 완료 (파트 파일 66개, BOM 68행) |
| 어셈블리 | frame_assy, lower_stage_assy, x_axis_assy, y_axis_assy, z_head_assy, tc_bonder_assy 완료 |
| 간섭 | 전체 어셈블리 간섭 없음. Z +100 후퇴 시험 조립도 간섭 없음 |
| 창 간격 | 이동 30에서 정확히 5.0 mm (35 이동 시 접촉, 36 이동 시 간섭으로 확인) |
| 도면 | `cad/tc_bonder_assy.SLDDRW` 3면도 + `drawings/tc_bonder_assy.pdf` (A3·1:5·치수는 사용자 작업 필요) |
| STEP | `step/tc_bonder_assy.step` (파트 이름 유지). 단 AP203으로 저장됨 → AP214 매크로 실행 필요 |
| BOM | `bom.md` (계획 재질 텍스트 열, 체적, 추정 질량) |
| BLOCKED | 없음 |
| 사용자 실행 필요 | VBA 4개 (아래 4번) |

## 2. 검증 표

### 2-1. 14번 체크리스트

| 항목 | 결과 | 근거 |
|---|---|---|
| 바닥판 600×600 이내, 전체 높이 620 이내 | OK | base_plate bbox 600×25×600, 최저 z −25, 최고 z 595 (프레임) → 620. 최외곽은 외측 리테이너 ±282 (바닥판 ±300 안) |
| 인바 구조체가 수냉 플레이트 위(열원 쪽)에 없음 | OK | 하부: pillar(인바)는 water_plate_low 아래. 상부: head_mount_plate(인바)는 water_plate_up 위(냉각측). 열원측은 석영·SUS·구리·AlN만 |
| X/Y 이동 한계에서 창 간격 ≥5mm | OK (경계값) | 정확히 5.0 mm. 시험 조립: 35 이동 → 간섭 없음, 36 이동 → 필라와 154 mm³ 간섭 |
| Z 최상단에서 상부 레일과 간섭 없음 (22mm) | OK | z_motor 상단 553, 프레임 상부 레일 575 → 22. 이동부 최고점(후퇴 시) 456.3 < z_bearing_top 465 |
| 6번 Z 레벨 정합표와 위치 일치 | OK | 모든 파트 bbox가 표와 일치 (PROGRESS 검증 값 표) |
| 스탠드오프 PCD 20, 120°, 포켓이 블록 밖으로 안 나감 | OK | 0°/120°/240° (+X부터), 포켓 바깥 끝 13.5 < 15 |
| 레벨링 풋 구멍이 프레임 밖, M6 위치 일치 | OK | Ø12 (±290, ±290). 레일 볼트 구멍 Ø6.6 위치 = 바닥판 M6 (±130, ±270), (±270, ±130) |
| 스크류·베어링·카플링·모터 축방향 겹침 없음 | OK | X: −110~110 / 110~135 / 135~183, Y 대칭, Z 225~485 / 485~505 / 505~553. 간섭 검사 통과 |
| 전체 간섭 없음, 색상 지정 누락 없음 | 간섭 OK / 색상은 사용자 실행 필요 | 모든 파트에 `Material_planned`, `Color_group` 속성 지정 완료. 실제 색상 적용은 매크로 실행 필요 (4번) |

### 2-2. 주요 체적 검증 (기대값 = 손계산, 측정 = SolidWorks)

| 대상 | 기대 (mm³) | 측정 (mm³) |
|---|---|---|
| base_plate | 8,976,791 | 8,976,791.48 |
| pillar | 238,583.1 | 238,583.48 |
| lower_stage_assy | 299,751.6 | 299,751.58 |
| x_axis_assy | 1,626,806.15 | 1,626,806.16 |
| y_axis_assy | 1,640,655.49 | 1,640,655.49 |
| z_head_assy | 1,827,886.58 | 1,827,886.55 |
| tc_bonder_assy | 23,134,715.65 (BOM 합 23,134,715.69) | 23,134,715.66 |

파트별 전체 표는 `PROGRESS.md` "검증 값" 절. measure 도구가 고장이라 위치는 bbox와 list_faces(원통 축)로 확인했다.

## 3. 결정 사항 (Decisions) 요약

전체 목록과 근거는 `PROGRESS.md` D1~D30.

| No | 내용 |
|---|---|
| D1 | 좌표 대응 SW (X, Y, Z) = 설계 (x, z, −y), 어셈블리 원점 = base_plate 윗면 중앙 |
| D9, D14 | insert_component는 회전·구속 불가 → 파트를 최종 방향·위치로 모델하고 좌표로 배치 (mate 없음, 부품은 "떠 있음") |
| D10 | 프레임 레일 bottom/top은 구성으로 구분 (STEP 이름: frame_rail_fb_bottom/top 등) |
| D13 | pillar 상단 플랜지는 막힘, 내경은 하단에서 135 깊이 |
| D15 | 수냉 유로: Ø5, 3패스, 코너 R5, 입출구 −X 측면 |
| D16 | 히터 블록 열전대 구멍을 접촉면 쪽 5mm로 이동 (히터 구멍과 교차 방지) |
| D17 | lower_stage_assy에 base_plate는 넣지 않음 (중복 방지) |
| D18 | 가이드 블록에 15×15 레일 홈, 너트·베어링에 Ø12 구멍 |
| D20 | y_motor_mount 치수 (문서에 없음): 인바 L브래킷 50×43×5 + 발판 50×20×5, Ø22 구멍 |
| D22 | z_nut–z_carriage 연결 브래킷 미모델 (문서에 파트 이름 없음, 간격 2mm) |
| D23 | head_arm 벽 두께 5mm, 양끝 개방 |
| D24 | 4면 공용 파트 (가스켓·리테이너)는 1파일 다중 바디 (면별 별도 바디) |
| D25 | 스케치 사각형 스냅 문제 발견·우회 (panel_retainer_in_side 재작성) |
| D26 | SIM 구성 = base_plate + lower_stage_assy, Ø3 미만 구멍 억제 |
| D27 | 변경된 완성 파일 v1을 `cad/archive/`에 보관 (base_plate, pillar, heater_block_low/up, tc_bonder_assy) |
| D29 | STEP AP214는 설정 변경이 필요해 매크로로 넘김 |
| D30 | 마지막에 열린 72개 문서가 "수정됨"으로 표시되었으나 (어셈블리 로드/내보내기 표시), 모델 변경이 없으므로 완성 파일을 덮어쓰지 않고 저장 없이 닫음. 재열기로 tc_bonder_assy 무결성 확인 |

## 4. 사용자가 직접 할 일

매크로 실행은 꺼져 있어 실행하지 않았다. 모두 `macros/` 폴더에 있다. 실행 방법: SolidWorks에서 대상 파일을 열고 Tools > Macro > New... (아무 이름의 .swp로 저장) → 생성된 코드 창에 .bas 내용 전체를 붙여넣기 → F5. 실행 전 내용을 한 번 확인할 것 (PC에서 코드를 실행함).

| 순서 | 파일 | 대상 문서 | 하는 일 |
|---|---|---|---|
| 1 | `tc_bonder_apply_colors.bas` | tc_bonder_assy.SLDASM | `Material_planned` 값에 따라 모든 파트에 색상 적용 후 저장 (Python이 이 PC에 없어 `apply_material_colors.py` 대신 사용) |
| 2 | `tc_bonder_sim_config.bas` | tc_bonder_assy.SLDASM | SIM 구성에서 base_plate·lower_stage_assy 외 억제, SIM 구성이 있는 부품은 SIM 참조. 파트 파일은 열거나 저장하지 않음. 실행 후 어셈블리를 직접 저장 |
| 3 | `tc_bonder_export_step_ap214.bas` | tc_bonder_assy.SLDASM | AP214로 `step/tc_bonder_assy_FAB.step` (전체)과 `step/tc_bonder_assy_SIM.step` (base_plate + lower_stage_assy) 2개 내보냄. 기존 `tc_bonder_assy.step`은 그대로. STEP 설정은 오류 시에도 원래대로 복원. 2번 실행·저장 후, 색상 적용 후 실행 |
| 4 | `tc_bonder_drawing_a3.bas` | tc_bonder_assy.SLDDRW | 시트 A3, 축척 1:5, 은선 회색 표시, 주요 치수·평탄도 주석 삽입. 이후 치수선(600×600, 560×560×595, 620, 145, 스택 높이, 이동량)은 Smart Dimension으로 직접 추가하고 PDF 재출력 |

## 5. 검증하지 못한 것 / 확인 필요

- VBA 4개는 작성만 했고 실행 검증은 하지 않았다 (실행 금지). 오류가 나면 오류 줄을 알려주면 고치겠다.
- COMSOL STEP 가져오기에서 색상이 유지되는지는 확인하지 않았다. 안 되면 파트 이름(제품 이름)으로 선택.
- measure 도구가 모든 호출에서 실패 (`None is not of type 'number'`). 위치 검증은 bbox, list_faces, 시험 조립 간섭으로 대체.
- 부품은 구속 없이 좌표로 배치되어 있어 SolidWorks에서 끌면 움직인다. 필요하면 각 부품 우클릭 > 고정(Fix).
- x_motor는 바닥판 위 1mm에 떠 있음 (z 1~43, 문서에 모터 마운트 없음). 실제 설계 시 마운트 필요.
- z_nut와 z_carriage 사이 연결 브래킷은 문서에 없어 미모델 (D22).
- 추정 총 질량 약 142.7 kg (인바 바닥판만 약 72 kg). 데스크톱 장비로는 무거우므로 검토 권장.
- 이동 한계 창 간격은 정확히 5.0 mm로 체크리스트의 경계값이다. 여유를 원하면 창을 140으로 늘리는 것을 검토 (문서 숫자 변경이므로 하지 않음).
- 패널 고정 상세 (A2)와 모터 마운트 등은 Claude가 정한 값이다. 검토 필요.

## 6. 폴더 안내

| 경로 | 내용 |
|---|---|
| `cad/` | 파트 66개, 어셈블리 6개, 도면 1개 |
| `cad/archive/` | v1 보관본 5개 |
| `step/tc_bonder_assy.step` | 전체 STEP (현재 AP203) |
| `drawings/tc_bonder_assy.pdf` | 3면도 PDF (기본 템플릿) |
| `bom.md` | BOM |
| `macros/` | VBA 4개, Python 색상 스크립트, 체크포인트 스크립트 |
