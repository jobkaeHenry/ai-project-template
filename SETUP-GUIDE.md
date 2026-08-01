# SETUP-GUIDE.md — 2026년 7월 기준 AI 코딩 프로젝트 최적화 스택

`bash setup.sh` 한 번으로 아래 전부를 시도 설치합니다.
플러그인 마켓 이름/가용성은 자주 바뀌므로, 실패하는 항목은 무시하고
아래 표의 공식 링크에서 최신 설치법을 직접 확인하세요.

## 왜 이렇게 나눴는가
플러그인을 무작정 다 켜면 오히려 느려지고 토큰을 더 씁니다 (Hook은 매 세션 백그라운드로 돕니다).
아래는 "카테고리당 1~2개"만 고르는 걸 전제로 정리했습니다 — 각 카테고리에서 필요한 것만 켜세요.

| 카테고리 | 도구 | 하는 일 | 언제 켜나 |
|---|---|---|---|
| 코드 미니멀리즘 | **Ponytail** (설치됨) | 코드 짜기 전 6단계 질문으로 과설계 방지 | 항상 켜둠 |
| 워크플로우 | **Superpowers** | 계획→스펙→테스트 전 과정을 구조화, 서브에이전트 지원 | 기능 단위로 작업할 때 |
| 최신 문서 | **Context7** | 학습데이터 대신 실시간 최신 API 문서로 검증 | 라이브러리 버전이 자주 바뀌는 스택 |
| 지속 메모리 | **Claude Mem** | 세션 끝나도 컨텍스트 유지, 다음 세션에 재주입 | 여러 세션 걸친 장기 프로젝트 |
| 코드 인텔리전스 | **TypeScript LSP** | 타입 인식 기반 정확한 코드 탐색/편집 | TS 프로젝트 항상 |
| UI 품질 | **Frontend Design** | AI가 만드는 UI가 뻔해 보이지 않게 디자인 규칙 강제 | 프론트엔드 작업 시 |
| 브라우저 디버깅 | **Chrome DevTools MCP** | 실제 브라우저에서 콘솔/네트워크 확인 | UI 버그 잡을 때 |
| E2E 테스트 | **Playwright** | Claude가 직접 앱 클릭/입력/스크린샷으로 검증 | 기능 완료 후 검증 단계 |
| 보안 | **Security Guidance + Semgrep** | 정적분석, 취약점 스캔 | 항상 켜둠 (가벼움) |
| 코드리뷰 | **Code Review** | PR 올리기 전 자동 리뷰 | 머지 전 |
| 토큰 최적화 | **token-optimizer-mcp** | 파일 재읽기 차단, diff만 반환, 95%+ 절감 | 장시간 세션 자주 할 때 |
| 저장소 통합 | **GitHub** | 이슈/PR 컨텍스트 직접 조회 | 항상 |

## 카테고리별로 안 켜면 안 되는 것 vs 선택
**항상 켜두는 게 이득**: Ponytail, TypeScript LSP, GitHub, Security Guidance
(가볍고, 매번 도움이 됨)

**작업 유형별로 켜고 끄는 게 이득**: Playwright, Chrome DevTools MCP, Frontend Design
(해당 작업 아닐 때 켜두면 컨텍스트만 낭비)

**장기 프로젝트에서만 이득**: Claude Mem, token-optimizer-mcp
(짧은 일회성 스크립트 작업엔 오버헤드가 더 큼)

## 설치 확인 방법
```bash
claude
/plugin
```
Claude Code 안에서 `/plugin` 치면 현재 설치된 목록이 나옵니다.

## 참고: 공식 마켓플레이스 규모
Anthropic 공식 마켓플레이스에만 200개 이상의 플러그인이 있습니다.
이 문서는 "가장 많이 쓰이고 검증된" 12개만 추린 것이고, 전체 목록은
Claude Code 안에서 `/plugin marketplace browse`로 확인할 수 있습니다.

## 설치 전 항상 확인할 것 (보안)
- 메인테이너가 누구인지
- 어떤 권한(파일 접근/쉘 실행/외부 연결)을 요구하는지
- 특히 쉘 명령을 실행하거나 외부 서비스에 연결하는 서드파티 플러그인은
  설치 전 소스를 직접 열어보고 확인하는 걸 권장합니다.

## 이 zip에 실제로 포함된 것 vs 설치 명령만 있는 것
| 상태 | 대상 |
|---|---|
| 실제 파일 포함 (즉시 작동) | Ponytail (`.claude/skills/`), Biome (`biome.json`) |
| 설치 스크립트만 포함 (`setup.sh`) | Superpowers, Context7, Claude Mem, LSP, Frontend Design, Security Guidance, Semgrep, Playwright, Chrome DevTools MCP, GitHub, Code Review, token-optimizer-mcp |

나머지를 실제 파일로 미리 넣지 않은 이유: 대부분 API 키/외부 서비스 연결이 필요하거나
Claude Code의 자체 플러그인 매니저를 통해서만 정상 설치되는 구조라, 파일만 복사해 넣으면
오히려 깨진 상태로 들어갑니다. `setup.sh`가 그 설치 명령을 순서대로 실행해줍니다.
