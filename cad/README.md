# cad 폴더

**메인 파일은 [cad/addon/tc_bonder_assy_addon.SLDASM](addon/tc_bonder_assy_addon.SLDASM)** (최종 완성 장비)

SolidWorks 파트(`.SLDPRT`), 어셈블리(`.SLDASM`), 도면(`.SLDDRW`)입니다. 파일 이름 = 파트 이름 (COMSOL 선택 이름과 같음).

> **어셈블리는 `cad` 폴더 전체가 함께 있어야 열립니다.** 애드온 어셈블리는 `cad/`의 기본 파트를, 기본 어셈블리는 하위 어셈블리를 참조합니다. 파일 이름을 바꾸거나 폴더를 옮기지 마세요.

## 구조

```
cad/
├── (기본 설계) 파트 66종과 어셈블리
│   ├── tc_bonder_assy.SLDASM      기본 설계 전체 (애드온 이전)
│   ├── frame_assy / lower_stage_assy / x_axis_assy / y_axis_assy / z_head_assy .SLDASM
│   ├── sim_stack_assy.SLDASM      해석 전용 (base_plate + lower_stage_assy, 추후 열해석용 보관, 최종 장비 아님)
│   └── tc_bonder_assy.SLDDRW      3면도
├── archive/                       기본 설계 이전 버전 (base_plate, heater_block_low/up, pillar, tc_bonder_assy 의 _v1)
└── addon/                         칩 픽업 + 광학계 애드온
    ├── tc_bonder_assy_addon.SLDASM   ★ 최종 전체 어셈블리 (먼저 열 파일)
    ├── z_head_assy_addon.SLDASM      애드온 Z 헤드
    ├── 파트 15개                      pick_*, cam_side_*, dv_*, backlight_*, *_v2
    ├── archive/                      pick_pad_v1.SLDPRT
    └── test/                         간섭 시험 어셈블리 23개
```

계층 전체는 `docs/00_START_HERE.md`를 보세요.

## addon 이름의 의미

- **`*_v2`**: 기본 파트(`cad/` 의 같은 이름)를 복사해 수정한 애드온 버전. heater_block_up_v2 (진공 유로·M5 포트), tool_up_v2 (Ø1 진공 구멍), quartz_front/left/right_v2 (카메라용 Ø64 구멍).
- **`archive/pick_pad_v1.SLDPRT`**: 대체된 이전 버전. 이동 범위를 ±25로 정하면서 (결정 D47) 패드 포켓 중심을 x −28 → −24로 옮겼고, 옮기기 전 파일을 보관.
- **`test/`**: 간섭 확인용 시험 어셈블리. 설계 자체가 아니며 참고용.
  - `G_FIX`, `G_X`, `G_Y`, `G_Z`, `G_DV`: 함께 움직이는 부품 묶음 (강체 그룹, D43).
  - `S1_home` 홈 (프리즘 OUT), `S2_z100_out` Z +100 프리즘 OUT, `S3_z100_in` Z +100 프리즘 IN, `S4_pick_L25` 픽업 위치, `S5_L25_*` X/Y 네 모서리, `S6_sightlines` 카메라 시선.
  - `line_front_d1`, `line_front_d04`, `line_right_d1`, `line_right_d04`: 시선 시험용 원통 (d1 = Ø1, d04 = Ø0.4; Ø1이 칩 두께 0.5보다 굵어 Ø0.4 추가, D45).
  - **`S5_xp_yp`, `S5_xp_ym`, `S5_xm_yp`, `S5_xm_ym`**: 이동 ±30 기준의 이전 시험. 기존 설계에서 X/Y 블록과 베어링이 2 mm 겹쳐 (D44) 폐기되었고 (D48), ±25 기준의 **`S5_L25_*`**로 대체. `S4_pick`도 같은 이유로 `S4_pick_L25`로 대체.
  - 접미사: `xp`/`xm` = X +/−, `yp`/`ym` = Y +/−, `L25` = 이동 ±25, `z100` = Z +100.

## 주의

- 재질은 SolidWorks에서 지정하지 않았습니다 (질량 값 무효). 계획 재질은 `Material_planned` 속성.
- 현재 X/Y 이동은 ±25입니다. ±30으로 되돌리려면 X/Y 구동부를 10 mm 이상 바깥으로 옮기는 개정이 필요합니다 (D49, 미실시).
