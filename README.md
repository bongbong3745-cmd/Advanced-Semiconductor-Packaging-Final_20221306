# Advanced-Semiconductor-Packaging-Final_20221306
첨단 패키징 기말 대체 과제 (20221306 이재봉, 20221326 이한결)

## 교육용 TC 본더 설계와 웹 사이트 「TC 본더 열변형 실험실」

상업용 TC 본더와 같은 조건(상부 헤드 400 °C, 가압력 50 N)에서 정렬 오차 1 µm를 지키려면 어떤 소재를 써야 하는지, 데스크톱 크기 장비 설계와 웹 실험실로 답을 찾는 과제입니다.

<table>
  <tr>
    <td align="center" width="44%">
      <h1><a href="https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW">🌐 웹 사이트 열기</a></h1>
      TC 본더 열변형 실험실
    </td>
    <td align="center" width="28%">
      <h2><a href="docs/video/TC_bonder_intro_subtitled.mp4">▶ 소개 영상</a></h2>
      7분 17초, 자막 포함
    </td>
    <td align="center" width="28%">
      <h2><a href="docs/report/Report_TC_bonder_site.pdf">📄 보고서 PDF</a></h2>
      설계 목적, 사용 방법, 배울 점
    </td>
  </tr>
</table>

**요약**
- 데스크톱 크기 교육용 TC 본더를 SolidWorks 2025로 설계(부품 133개)하고 COMSOL 5.6으로 하부 스택 열·구조 해석을 진행했습니다.
- 웹 사이트 「TC 본더 열변형 실험실」에서는 소재를 바꿔 가며 열변형·비전 정렬 결과와 5단계 판정, 시간당 생산량(UPH)까지 바로 확인할 수 있습니다.

## 영상

| 영상 | 내용 |
|---|---|
| [▶ 사이트 소개 영상 (자막 포함)](docs/video/TC_bonder_intro_subtitled.mp4) | 메인 영상. 사이트 소개 → 장비 둘러보기 → 열 실험실 → Z축 열팽창과 미션 모드 → 생산성(UPH) → 참고 자료 → 마무리 (7분 17초) |
| [자막 전체 (시간대별)](docs/video/TC_bonder_intro_subtitles_timed.md) | 소개 영상의 자막을 장면별·시간대별로 정리한 문서 |
| [▶ 최종 시연 영상](docs/video/TC_bonder_demo.mp4) | TC 본더 최종 시연 영상 |

## 사이트 사용 방법

1. **사이트 열기**: [https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW](https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW)를 엽니다. 탭은 장비 둘러보기, 열 실험실, 생산성, 참고 자료 순서입니다.
2. **장비 둘러보기**: "재생"을 누르면 칩을 붙이는 전체 과정이 9단계로 재생됩니다 (예열, 칩 픽업, 들어 올리기, 본딩 위치로 이동, 듀얼뷰 프리즘 정렬, 헤드 하강·접촉, 가압·가열 접합, 냉각하며 헤드 상승). 장비 위에 마우스를 올리면 그 부위가 보라색으로 표시되고, 누르면 오른쪽에 그 부위의 동작이 확대되어 나옵니다.
3. **열 실험실 – 조건과 조합 정하기**: 하부 예열 온도와 가압력을 슬라이더로 정하고, 조합 A·B·C마다 프레임, 챔버 외벽, 히터 블록, 단열 블록 소재를 고릅니다. "예시 불러오기"로 준비된 조합을 쓰거나 "기타"로 물성을 직접 입력할 수 있습니다.
4. **정렬 재생**: 조합을 고르고 "정렬 재생"을 누르면 준비 → 예열 → 안정화 대기 → 측정 → 보정 → 본딩 중 → 판정 순서로 진행되고, 남는 오차와 등급(최적·적절·주의·위험·불가)이 나옵니다. 예: 예열 200 °C, 50 N에서 조합 A 0.80 µm(적절), B 0.98 µm(주의), C 3.47 µm(위험).
5. **생산성 (UPH)**: 히터 출력, 승온 속도 제한, 유지 시간, 해제 온도, 냉각 방식을 바꿔 양품 UPH와 칩당 비용을 비교합니다. 이해가 막히면 "TC 본딩이란", "기초와 판정", "소재 라이브러리" 탭에서 원리와 물성을 확인합니다.

## 보고서

[📄 Report_TC_bonder_site.pdf](docs/report/Report_TC_bonder_site.pdf): 설계 조건과 장비 구성, 해석으로 바꾼 설계, 사이트 화면 구성과 사용 방법, 탭별 배울 점, 한계와 향후 과제, AI 도구 사용 표기.

---

## 제작 증빙: SolidWorks CAD

아래 SolidWorks 파일은 이 장비 설계를 직접 모델링했다는 증빙입니다 (사이트 3D 모델의 원본).

> [!IMPORTANT]
> 메인 파일 (MAIN): [cad/addon/tc_bonder_assy_addon.SLDASM](cad/addon/tc_bonder_assy_addon.SLDASM) - 최종 완성 장비. 이 파일부터 여세요.

`cad` 폴더 전체를 함께 내려받아야 합니다. 파일을 옮기거나 이름을 바꾸지 마세요 (어셈블리 참조가 끊어집니다). 계층 구조: [00_START_HERE.md](00_START_HERE.md)

재질은 SolidWorks에서 지정하지 않았습니다 (COMSOL에서 지정). 계획 재질은 각 파트의 `Material_planned` 속성과 `docs/bom.md`에 있습니다.

> **START HERE → `cad/addon/tc_bonder_assy_addon.SLDASM`** (장비 전체 최종 어셈블리)

### 폴더 구조

```
.
├── README.md                    이 파일
├── 00_START_HERE.md             사이트·영상·보고서 링크, 메인 파일 링크, 어셈블리 계층, 폴더 역할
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
└── docs/                        보고서, 영상, 설계 문서, 진행 기록, BOM
    ├── report/                  최종 보고서 PDF (Report_TC_bonder_site.pdf)
    ├── video/                   사이트 소개 영상(자막 포함), 시간대별 자막, 최종 시연 영상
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

자세한 내용: `docs/00_START_HERE.md`, `cad/README.md`, [docs/ADDON_REPORT.md](docs/ADDON_REPORT.md) (CAD 변경 내역과 간섭 시험 결과).

## 설계 목표

교육용 데스크톱 열압착(TC) 본더 (Thermo-Compression Bonder)의 설계 조건입니다.

| 항목 | 값 |
|---|---|
| 바닥판 | 600 × 600 × 25 mm (Invar36) |
| 히터 | 상·하부 최고 400 °C |
| 본딩 하중 | 50 N |
| 변형 (설계 목표) | 1 µm 이내 |
| 이동 | X ±25, Y ±25 (현재 모델 기준, 설계 목표 ±30), Z 100 mm |
| 추가 기능 (애드온) | 칩 픽업 스테이션, 측면 카메라 2대, 상하 정렬(DV) 카메라 + 프리즘 |

> 오차 1 µm 이내는 설계 목표값입니다. COMSOL 5.6으로 하부 스택 열·구조 해석을 수행했으며, 사이트의 수치는 그 결과로 보정한 근사식과 교육용 가정에 따른 값입니다 (한계는 보고서 6장). 오차 예산(약 0.57 µm RSS)은 계산상 추정입니다.
