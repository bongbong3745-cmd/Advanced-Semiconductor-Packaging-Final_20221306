# START HERE

먼저 보세요:

| | 링크 |
|---|---|
| 🌐 **웹 사이트** | **[TC 본더 열변형 실험실 열기](https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW)** |
| ▶ 소개 영상 | [사이트 소개 영상 (자막 포함, 7분 17초)](docs/video/TC_bonder_intro_subtitled.mp4) · [자막 전체 (시간대별)](docs/video/TC_bonder_intro_subtitles_timed.md) · [최종 시연 영상 (4K)](https://github.com/bongbong3745-cmd/Advanced-Semiconductor-Packaging-Final_20221306/releases/download/final-demo-4k/TC_bonder_demo_4K_enhanced.mp4) |
| 📄 보고서 | [Report_TC_bonder_site.pdf](docs/report/Report_TC_bonder_site.pdf) |

사이트 사용 방법은 [README.md의 "사이트 사용 방법"](README.md#%EC%82%AC%EC%9D%B4%ED%8A%B8-%EC%82%AC%EC%9A%A9-%EB%B0%A9%EB%B2%95)을 보세요.

---

## 제작 증빙: SolidWorks CAD

아래 SolidWorks 파일은 이 장비 설계를 직접 모델링했다는 증빙입니다 (사이트 3D 모델의 원본).

> [!IMPORTANT]
> 메인 파일 (MAIN): [cad/addon/tc_bonder_assy_addon.SLDASM](cad/addon/tc_bonder_assy_addon.SLDASM) - 최종 완성 장비. 이 파일부터 여세요.

`cad` 폴더 전체를 함께 내려받아야 합니다. 파일을 옮기거나 이름을 바꾸지 마세요.

## 어셈블리 계층 (메인 → 하위 어셈블리 → 파트)
출처: `docs/`의 `PROGRESS.md`, `bom.md`, `bom_addon.md`, `ADDON_REPORT.md`. 파일 이름은 디스크와 같습니다. 괄호 안은 수량입니다.

```
cad/addon/tc_bonder_assy_addon.SLDASM          ★ 최종 전체 어셈블리
├── cad/base_plate.SLDPRT
├── cad/frame_assy.SLDASM                      프레임 (12)
│   ├── frame_rail_fb.SLDPRT      ×4  (구성 bottom 2, top 2)
│   ├── frame_rail_lr.SLDPRT      ×4  (구성 bottom 2, top 2)
│   └── frame_post.SLDPRT         ×4
├── cad/lower_stage_assy.SLDASM                하부 스테이지 (21)
│   ├── pillar.SLDPRT
│   ├── water_plate_low.SLDPRT
│   ├── standoff_low.SLDPRT       ×3
│   ├── shield_low.SLDPRT         ×3
│   ├── shield_spacer.SLDPRT      ×9
│   ├── heater_block_low.SLDPRT
│   ├── contact_plate_low.SLDPRT
│   ├── substrate.SLDPRT
│   └── chip.SLDPRT
├── cad/x_axis_assy.SLDASM                     X축 (18)
│   ├── x_rail.SLDPRT ×2, x_block.SLDPRT ×4, x_spacer.SLDPRT ×4
│   ├── x_plate.SLDPRT, x_screw.SLDPRT, x_nut.SLDPRT, x_nut_bracket.SLDPRT
│   └── x_bearing_fixed.SLDPRT, x_bearing_float.SLDPRT, x_coupling.SLDPRT, x_motor.SLDPRT
├── cad/y_axis_assy.SLDASM                     Y축 (19)
│   ├── y_rail.SLDPRT ×2, y_block.SLDPRT ×4, y_spacer.SLDPRT ×4
│   ├── y_plate.SLDPRT, y_screw.SLDPRT, y_nut.SLDPRT, y_nut_bracket.SLDPRT
│   └── y_bearing_fixed.SLDPRT, y_bearing_float.SLDPRT, y_coupling.SLDPRT, y_motor.SLDPRT, y_motor_mount.SLDPRT
├── cad/addon/z_head_assy_addon.SLDASM         Z 헤드, 애드온 반영 (38)
│   ├── cad/ 의 파트: z_backplate, z_gusset ×2, z_rail ×2, z_block ×4, z_carriage,
│   │   z_screw, z_nut, z_bearing_low, z_bearing_top, z_coupling, z_top_plate, z_motor,
│   │   head_arm, head_mount_plate, load_cell_placeholder, water_plate_up,
│   │   standoff_up ×3, shield_up ×3, shield_spacer ×9   (모두 .SLDPRT)
│   └── cad/addon/ 의 파트: heater_block_up_v2.SLDPRT, tool_up_v2.SLDPRT
├── 챔버 (최상위 파트 10)
│   ├── cad/addon/quartz_front_v2.SLDPRT, cad/addon/quartz_left_v2.SLDPRT, cad/addon/quartz_right_v2.SLDPRT
│   ├── cad/quartz_back.SLDPRT, cad/quartz_top.SLDPRT
│   ├── cad/chamber_gasket_side.SLDPRT, cad/chamber_gasket_top.SLDPRT
│   └── cad/panel_retainer_out_side.SLDPRT, cad/panel_retainer_in_side.SLDPRT, cad/panel_retainer_in_top.SLDPRT
└── 애드온 신규 파트 (최상위 파트 10, 모두 cad/addon/)
    ├── 픽업: pick_post.SLDPRT, pick_pad.SLDPRT
    ├── 카메라: cam_side_front.SLDPRT, cam_side_right.SLDPRT, dv_camera.SLDPRT
    ├── 조명: backlight_front.SLDPRT, backlight_pole.SLDPRT, backlight_right.SLDPRT
    └── 상하 정렬: dv_prism.SLDPRT, dv_arm.SLDPRT   (홈 상태에서 프리즘 OUT)
```

### 그 밖의 어셈블리 (최종 어셈블리가 아님)

| 파일 | 용도 |
|---|---|
| `cad/tc_bonder_assy.SLDASM` | 애드온 이전 기본 설계 전체 (z_head_assy, 원본 석영·히터·툴 사용) |
| `cad/z_head_assy.SLDASM` | 기본 설계 Z 헤드 (heater_block_up, tool_up) |
| `cad/sim_stack_assy.SLDASM` | 해석 전용: base_plate + lower_stage_assy. 추후 열해석용으로 보관, 최종 장비의 일부가 아님 |
| `cad/tc_bonder_assy.SLDDRW` | 기본 설계 3면도 |
| `cad/archive/*_v1` | 기본 설계 이전 버전 (base_plate, heater_block_low/up, pillar, tc_bonder_assy) |
| `cad/addon/archive/pick_pad_v1.SLDPRT` | pick_pad 이전 위치 버전 |
| `cad/addon/test/*` | 간섭 시험용 (`cad/README.md` 참조) |

### 대체 관계 (원본 → 애드온)

| 원본 (`cad/`) | 애드온 (`cad/addon/`) |
|---|---|
| z_head_assy.SLDASM | z_head_assy_addon.SLDASM |
| heater_block_up.SLDPRT | heater_block_up_v2.SLDPRT (진공 유로, M5 포트) |
| tool_up.SLDPRT | tool_up_v2.SLDPRT (중앙 Ø1 진공 구멍) |
| quartz_front / left / right.SLDPRT | quartz_front_v2 / left_v2 / right_v2.SLDPRT (카메라용 Ø64 구멍) |
| tc_bonder_assy.SLDASM | tc_bonder_assy_addon.SLDASM |

## 폴더 역할

| 폴더 | 역할 |
|---|---|
| [cad/](cad/) | 기본 설계 파트·하위 어셈블리·도면. 메인이 참조하므로 함께 있어야 함 ([cad/README.md](cad/README.md)) |
| [cad/addon/](cad/addon/) | ★ 메인 어셈블리와 애드온 파트 ([cad/addon/README.md](cad/addon/README.md)) |
| [cad/archive/](cad/archive/) | 기본 설계 이전 버전 (*_v1) |
| [cad/addon/archive/](cad/addon/archive/) | 애드온 이전 버전 (pick_pad_v1) |
| [cad/addon/test/](cad/addon/test/) | 간섭 시험 어셈블리 (설계 아님) |
| [step/](step/) | STEP 내보내기 (기본 설계) |
| [macros/](macros/) | 사용자가 직접 실행하는 매크로 (.bas, .py, .ps1) |
| [docs/report/](docs/report/) | 최종 보고서 PDF |
| [docs/video/](docs/video/) | 사이트 소개 영상(자막 포함), 시간대별 자막, 최종 시연 영상 |
| [docs/](docs/) | 설계 문서, 진행 기록, 보고서, BOM, 도면 PDF, 재질 참고 |

## 설계 목표

변형(정렬 오차) 1 µm 이내는 설계 목표값입니다. COMSOL 5.6으로 하부 스택 열·구조 해석을 수행했으며, 사이트의 수치는 그 결과로 보정한 근사식과 교육용 가정에 따른 값입니다 (한계는 보고서 6장). 오차 예산(약 0.57 µm RSS)은 계산상 추정입니다.
