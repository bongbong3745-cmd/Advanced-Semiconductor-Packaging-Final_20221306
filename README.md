# Advanced-Semiconductor-Packaging-Final_20221306
첨단 패키징 기말 대체 과제 (20221306 이재봉, 20221326 이한결)

> [!IMPORTANT]
> 메인 파일 (MAIN): [cad/addon/tc_bonder_assy_addon.SLDASM](cad/addon/tc_bonder_assy_addon.SLDASM) - 최종 완성 장비. 이 파일부터 여세요.

`cad` 폴더 전체를 함께 내려받아야 합니다. 파일을 옮기거나 이름을 바꾸지 마세요 (어셈블리 참조가 끊어집니다). 계층 구조: [00_START_HERE.md](00_START_HERE.md)

## 교육용 데스크톱 TC 본더 (Thermo-Compression Bonder) 3D CAD

교육용 데스크톱 열압착(TC) 본더의 SolidWorks 모델입니다.

| 항목 | 값 |
|---|---|
| 바닥판 | 600 × 600 × 25 mm (Invar36) |
| 히터 | 상·하부 최고 400 °C |
| 본딩 하중 | 50 N |
| 변형 | 1 µm 이내 |
| 이동 | X ±25, Y ±25 (현재 모델 기준, 설계 목표 ±30), Z 100 mm |
| 추가 기능 (애드온) | 칩 픽업 스테이션, 측면 카메라 2대, 상하 정렬(DV) 카메라 + 프리즘 |

재질은 SolidWorks에서 지정하지 않았습니다 (COMSOL에서 지정). 계획 재질은 각 파트의 `Material_planned` 속성과 `docs/bom.md`에 있습니다.

> **START HERE → `cad/addon/tc_bonder_assy_addon.SLDASM`** (장비 전체 최종 어셈블리)

### 폴더 구조

```
.
├── README.md                    이 파일
├── 00_START_HERE.md             메인 파일 링크, 어셈블리 계층, 폴더 역할
├── cad/                         SolidWorks 파트·어셈블리·도면 (폴더 구조 그대로 유지)
│   ├── *.SLDPRT / *.SLDASM      기본 설계 파트와 하위 어셈블리 (frame, lower_stage, x/y 축)
│   ├── tc_bonder_assy.SLDASM    메인 아님: addon 이전 기본 설계 버전
│   ├── z_head_assy.SLDASM       메인 아님: addon 이전 Z 헤드
│   ├── tc_bonder_assy.SLDDRW    기본 설계 3면도
│   ├── sim_stack_assy.SLDASM    메인 아님: 열해석용 단순화 모델, 최종 장비 아님
│   ├── archive/                 기본 설계 파트의 이전 버전 (*_v1)
│   └── addon/                   칩 픽업 + 광학계 애드온, 최종 어셈블리 포함
│       ├── tc_bonder_assy_addon.SLDASM   ★ (메인) 최종 완성 장비 전체 어셈블리
│       ├── z_head_assy_addon.SLDASM      애드온 반영 Z 헤드
│       ├── archive/             대체된 이전 버전 (pick_pad_v1)
│       └── test/                간섭 시험용 어셈블리 (S1~S6, 강체 그룹, 시선 시험체)
├── step/                        STEP 내보내기 (기본 설계 tc_bonder_assy)
├── macros/                      사용자가 직접 실행하는 매크로 (.bas VBA, .py Python, .ps1 PowerShell)
└── docs/                        설계 문서, 진행 기록, 보고서, BOM
    ├── 00_START_HERE.md         어셈블리 계층 (최종 어셈블리 → 하위 어셈블리 → 파트)
    ├── TC_bonder_full_design_v2_1.md        기본 설계 문서 (기준 문서)
    ├── TC_bonder_pickplace_optics_addon.md  애드온 (칩 픽업 + 광학계) 설계 지시문
    ├── project_README.md        원래 프로젝트 README (영문, 버전 기록)
    ├── globals.txt              전역 변수 원본 값 (SolidWorks Equations 형식, 참고용)
    ├── drawings/                3면도 PDF (tc_bonder_assy.pdf)
    └── materials/               재질 속성 참고용 라이브러리 (tc_bonder.sldmat)
```

### 여는 방법

1. **`cad` 폴더 전체를 함께 내려받으세요** (저장소 전체를 Download ZIP 또는 `git clone`). 어셈블리는 다른 폴더의 파트를 참조하므로 파일 하나만 받으면 열리지 않습니다.
2. SolidWorks에서 `cad/addon/tc_bonder_assy_addon.SLDASM`을 엽니다.
3. **파일 이름을 바꾸거나 옮기지 마세요.** 참조가 끊어집니다. "파일을 찾을 수 없음" 창이 뜨면 `cad` 폴더 구조가 그대로인지 확인하세요.

### 애드온 이름의 의미

| 이름 | 의미 |
|---|---|
| `*_v2` (tool_up_v2, heater_block_up_v2, quartz_*_v2) | 기본 설계 파트를 복사해 애드온용으로 수정한 것. 원본(`cad/tool_up.SLDPRT` 등)은 그대로 둠 |
| `*_addon.SLDASM` | 애드온이 반영된 어셈블리 |
| `addon/archive/` | 대체된 이전 버전 (`pick_pad_v1`: 이동 범위 ±25로 바꾸며 패드 위치를 옮기기 전 버전) |
| `addon/test/` | 간섭 확인용 시험 어셈블리 (설계 자체가 아님) |
| `test/G_*` | 강체 그룹: 함께 움직이는 부품 묶음 (FIX 고정부, X, Y, Z, DV 프리즘) |
| `test/S1~S6_*` | 간섭 시험 상태: S1 홈, S2 Z +100 프리즘 OUT, S3 Z +100 프리즘 IN, S4 픽업, S5 X/Y 네 모서리, S6 시선 |
| `test/line_*` | 카메라 시선 시험용 원통 (d1 = Ø1, d04 = Ø0.4) |
| `test/S5_*` (L25 없음), `test/S4_pick` | 이동 ±30 기준의 이전 시험, 폐기 |
| `test/S5_L25_*`, `test/S4_pick_L25` | 최종 이동 ±25 기준 시험 (xp/xm = X +/−, yp/ym = Y +/−) |

자세한 내용: `docs/00_START_HERE.md`, `cad/README.md`, `docs/ADDON_REPORT.md`.


## 기말 시연 및 검증 자료

- [TC 본더 웹 시뮬레이터](https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW) — 장비 공정과 소재 조합별 정렬 잔류 오차를 확인할 수 있습니다.
- [기말 과제 시연 영상](%EC%B2%A8%EB%8B%A8%2B%ED%8C%A8%ED%82%A4%EC%A7%95%2B%EA%B8%B0%EB%A7%90%2B%EA%B3%BC%EC%A0%9C%20%281%29.mp4)
- [CAD 변경 및 간섭 검증](docs/ADDON_REPORT.md) — 칩 픽업과 광학계 추가, X·Y 이동 범위 조정, 간섭 재시험 결과를 정리했습니다.
