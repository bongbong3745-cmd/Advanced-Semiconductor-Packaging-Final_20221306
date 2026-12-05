# cad/addon: 최종 어셈블리 폴더

> [!IMPORTANT]
> 메인 파일 (MAIN): [tc_bonder_assy_addon.SLDASM](tc_bonder_assy_addon.SLDASM) - 최종 완성 장비. 이 파일부터 여세요.

이 폴더에는 장비 전체의 **최종 어셈블리**가 있습니다. 기본 설계(`cad/`)에 칩 픽업 스테이션과 광학계(카메라 3대, 조명, 프리즘)를 더한 버전입니다. 어셈블리가 `cad/`의 기본 파트를 참조하므로 `cad` 폴더 전체가 함께 있어야 열립니다.

| 항목 | 역할 |
|---|---|
| `tc_bonder_assy_addon.SLDASM` | ★ (메인) 최종 완성 장비 전체 어셈블리 |
| `z_head_assy_addon.SLDASM` | 메인에 들어가는 Z 헤드 하위 어셈블리 (heater_block_up_v2, tool_up_v2 사용) |
| 파트 15개 (`*.SLDPRT`) | 신규 파트 (pick_*, cam_side_*, dv_*, backlight_*)와 기본 파트를 수정한 `*_v2` |
| [archive/](archive/) | 대체된 이전 버전: `pick_pad_v1.SLDPRT` (이동 범위 ±25 확정 전 패드 위치) |
| [test/](test/) | 간섭 확인용 시험 어셈블리 23개 (S1~S6 상태, G_* 강체 그룹, line_* 시선 시험체). 설계 자체가 아님. `S5_*`·`S4_pick`(±30 기준)은 폐기, `S5_L25_*`·`S4_pick_L25`(±25)가 최종 |

전체 계층: [../../00_START_HERE.md](../../00_START_HERE.md) · 이름 설명: [../README.md](../README.md)
