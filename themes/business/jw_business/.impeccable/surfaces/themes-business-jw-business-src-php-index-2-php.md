---
version: 1
slug: "themes-business-jw-business-src-php-index-2-php"
primary_target: "themes/business/jw_business/src/php/index_2.php"
related_targets: ["themes/business/jw_business/src/php/index_3.php","themes/business/jw_business/src/php/index_4.php","themes/business/jw_business/src/php/index_5.php"]
---

# JW-Business 메뉴별 구현 목표

2026-09-22 사용자 승인: 메뉴별 일괄 구현, 자동 커밋·푸시. 이번 목표에 한해 기존 Ubuntu `theme.example.test` 개발 테마 반영·검증 허용. 운영 사이트·서버 설정·G5 코어는 변경하지 않습니다.

## 진행표

| 묶음 | 대상 | 상태 |
| --- | --- | --- |
| 구조 기준선 | 독립 홈·웹루트 pages·공용 메뉴·구조 검사·파일 헤더 | 구조 검사, 테마 31 tests, 루트 check 통과 |
| 메인 | index_2.php~index_5.php | 구현 중 |
| 회사소개 | 인사말·비전·연혁·조직도·인증·오시는 길 각 5종; 기존 기업개요 5종 회귀 확인 | 대기 |
| 사업분야 | 프로세스 5종; 기존 사업 목록·상세 연결 회귀 | 대기 |
| 인재채용 | 인재상·복리후생 각 5종 | 대기 |
| 고객지원 | 고객센터 안내 5종 | 대기 |
| 문의 | 연락처·문의 2~5; 1번 회귀 | 대기 |

각 묶음은 전체 하위 페이지의 본문·CSS·필요 동작·복사용 블록·문서·회귀 검사를 포함합니다. 페이지별 승인 질문은 하지 않습니다. 시각적 차이를 만들기 위해 제목만 바꾸거나 카드 개수만 조정하지 않습니다.

## 필수 검사

- 구조 gate, PHP lint, 테마 check, 영향 계약 검사, `git diff --check`.
- 실제 G5의 PC·모바일, 라이트·다크, 키보드·링크·모바일 메뉴·가로 넘침.
- 선택용 홈은 매뉴얼대로 index.php에 복사한 상태로 검사하며 검사 후 원래 기본 홈을 복원합니다. 새 dispatcher를 만들지 않습니다.
- 일반 페이지는 비회원·회원 공통 본문이며 회원 여부에 따른 공용 shell 및 문의 이동을 별도로 확인합니다.
- 구현/자동 검사/실제 화면/ZIP 설치는 다른 증거입니다. 이번 범위는 메뉴 페이지 구현이며 전체 테마 출시 승인이 아닙니다.

## Direction contract

THESIS: 기존 JW 색상·Pretendard·G5 공용 shell 안에서 Enfold 비교 보고서의 다양한 읽기 순서를 적용합니다. 동일한 히어로와 카드 목록의 제목만 바꾼 변형은 제외합니다.

OWN-WORLD: jw-light/jw-dark, 의미 색상과 기존 컨트롤 높이 48px, 절제된 사진·평면 구획·읽기 쉬운 한국어. 새 브랜드 색상이나 외부 프레임워크를 도입하지 않습니다.

STORY: 기업 사이트 방문자가 사업을 이해하고, 수행 방법과 예시 결과물을 확인하고, 필요한 상세·문의로 이동합니다. 사례·인물·연혁·인증의 시연 자료는 실제 실적으로 오인되지 않도록 표시합니다.

FIRST VIEWPORT: 메인 2는 사업 설명과 협업 사진, 3은 대표 사례 사진과 사례 목록, 4는 과정과 산출물 연결, 5는 기업 소개 사진과 내부 이동 목차로 시작합니다. 공용 헤더를 포함한 첫 화면에 주제와 다음 행동이 드러나야 합니다.

FORM: 사용자가 승인한 메뉴별 역할과 PAGE-CATALOG의 5개 레이아웃에 고정한 code-led 구현입니다. 사용자 지시대로 선택 질문·컨셉 추첨 없이 진행합니다. 대안 홈은 각각 전체 본문을 가진 독립 PHP입니다.

INTERACTION: 기존 헤더 스크롤 상태, 사례 이미지의 절제된 hover, 과정 펼침과 원페이지 앵커를 사용합니다. 기본 콘텐츠는 처음부터 표시되며 reduced-motion에서도 정보가 사라지지 않습니다.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

기존 시각 체계를 확장하는 작업이므로 전역 디자인 원본을 임의로 교체하지 않습니다. 메뉴별 검증 기록에 실제 검사 범위·남은 항목·커밋을 남깁니다.
