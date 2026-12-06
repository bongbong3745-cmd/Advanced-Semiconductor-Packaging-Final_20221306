# TC 본더 열변형 실험실

**UNIST 첨단 패키징 · 기말 대체 과제**  
20221306 이재봉 · 20221326 이한결

교육용 데스크톱 열압착 본더를 설계하고, 소재와 공정 조건에 따라 열변형·정렬 오차·예상 생산성이 어떻게 달라지는지 웹에서 비교할 수 있도록 구현했습니다.

## 제출 자료

| 자료 | 내용 |
| --- | --- |
| **[웹 실험실 열기](https://claude.ai/artifact/VgU7toLGFiVjwZgFdiPmwW)** | 3D 장비 동작, 소재별 정렬 결과, 생산성 추정 |
| [기술 보고서 PDF](docs/report/Report_TC_bonder_site.pdf) | 설계 목적, 해석, 웹 실험 결과와 한계 |
| [소개 영상](docs/video/TC_bonder_intro_subtitled.mp4) · [시간대별 자막](docs/video/TC_bonder_intro_subtitles_timed.md) | 장비와 사이트 사용 안내 · 7분 17초 |
| [최종 시연 영상 (4K)](https://github.com/bongbong3745-cmd/Advanced-Semiconductor-Packaging-Final_20221306/releases/download/final-demo-4k/TC_bonder_demo_4K_enhanced.mp4) | TC 본더 최종 시연 |
| [최종 SolidWorks 어셈블리](cad/addon/tc_bonder_assy_addon.SLDASM) · [파일 안내](00_START_HERE.md) | 전체 장비 모델과 부품 구조 |

## 사이트 사용 방법

1. **장비 둘러보기**에서 **재생**을 누르면 예열, 칩 픽업, 정렬, 가압·가열, 냉각 순으로 공정이 진행됩니다. 부품을 선택하면 각 부품의 동작을 볼 수 있습니다.
2. **열 실험실**에서 하부 예열 온도와 가압력을 설정하고 A·B·C 조합의 소재를 고릅니다. **정렬 재생**을 누르면 보정 후 남는 오차와 판정 등급을 확인할 수 있습니다.
3. **생산성(UPH)**에서 히터 출력, 승온 속도, 유지 시간, 냉각 방식 등을 바꾸어 시간당 양품 수와 칩당 비용을 비교합니다.

## 설계 사양과 해석 범위

| 항목 | 값 |
| --- | --- |
| 바닥판 | Invar 36 · 600 × 600 × 25 mm |
| 히터 | 상·하부 최고 400 °C |
| 본딩 하중 | 50 N |
| 정렬 오차 목표 | 1 µm 이내 |
| 최종 CAD 이동 범위 | X ±25 mm · Y ±25 mm · Z 100 mm |
| 추가 기능 | 칩 픽업 스테이션, 측면 카메라 2대, 상·하부 정렬용 듀얼뷰 카메라와 프리즘 |

장비는 SolidWorks 2025로 모델링했습니다. 웹의 오차와 생산성은 COMSOL 5.6 하부 스택 열·구조 해석을 바탕으로 보정한 근사식과 교육용 가정에서 계산됩니다. 약 0.57 µm의 RSS 오차 예산은 계산상 추정값입니다. 자세한 가정과 한계는 [보고서 6장](docs/report/Report_TC_bonder_site.pdf)을 참고하세요.

## SolidWorks 모델 열기

1. **Code → Download ZIP**을 선택하고 압축을 풉니다.
2. SolidWorks에서 [최종 어셈블리](cad/addon/tc_bonder_assy_addon.SLDASM)를 엽니다.
3. 어셈블리가 참조 부품을 찾을 수 있도록 CAD 폴더 구조와 파일명을 유지합니다.

| 추가 자료 | 내용 |
| --- | --- |
| [어셈블리 계층](00_START_HERE.md) · [CAD 폴더 안내](cad/README.md) | 기본 설계, 최종 어셈블리, 시험 모델의 위치 |
| [설계 변경 및 간섭 시험](docs/ADDON_REPORT.md) | X·Y축 ±30 mm 목표에서 발견한 간섭, 최종 ±25 mm 적용, 픽업 패드 재배치와 재시험 |
| [기본 설계 3면도](docs/drawings/tc_bonder_assy.pdf) · [STEP 파일](step/tc_bonder_assy.step) | 기본 설계 도면과 형상 파일 |
| [부품 목록과 계획 재질](docs/bom.md) | 부품별 계획 재질. 해석 재질은 COMSOL에서 지정했습니다. |
