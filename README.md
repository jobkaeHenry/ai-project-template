# AI 코딩 프로젝트 템플릿 (2026년 최신 구조)

Claude Code / Cursor / Codex 등 AI 코딩 에이전트와 함께 쓰기 좋은
2026년 기준 최신 폴더 구조 + 설정 파일 모음입니다.

## 포함된 것

| 파일/폴더 | 역할 |
|---|---|
| `AGENTS.md` | 업계 표준 AI 에이전트 지시서 (Claude Code, Codex, Cursor 등이 자동으로 읽음) |
| `.claude/SKILL.md` | 프로젝트 특화 조건부 로딩 스킬 예시 |
| `agents/prompts/` | 프롬프트를 코드에서 분리해서 관리하는 폴더 |
| `docs/architecture/` | 구조적 결정 기록 (에이전트가 추측하지 않도록) |
| `docs/project/spec.md` | 프로젝트 스펙 + 제약조건 + 결정 로그 |
| `ops/` | 배포/인프라 관련 (필요시 채우세요) |
| `src/` | 실제 코드 |
| `PICKUP.md` | 세션 간 인수인계 문서 (오늘 뭐했는지 기록) |
| `biome.json` | 린트+포맷 통합 설정 |

## 폴더 구조

```
.
├── AGENTS.md              ← AI 에이전트가 자동으로 읽는 규칙 파일
├── PICKUP.md               ← 세션 핸드오프 로그
├── biome.json
├── package.json
├── .claude/
│   └── SKILL.md
├── agents/
│   └── prompts/            ← 프롬프트는 여기서만 관리
├── docs/
│   ├── architecture/       ← "왜 이렇게 짜여있나" 기록
│   └── project/
│       └── spec.md
├── ops/                     ← 인프라/배포 스크립트
└── src/                     ← 실제 애플리케이션 코드
```

## 다음 단계: 실용적인 도구 설치

이 템플릿 자체는 구조와 설정 파일만 포함합니다.
아래 도구들은 각자 공식 저장소에서 직접 설치하세요 (제3자 코드라 여기 미리 넣지 않았습니다).

### 1. Biome (린트+포맷 통합, 이미 설정됨)
```bash
pnpm install
pnpm lint
```

### 2. Oxlint (린트 속도가 병목일 때 추가)
```bash
npm install -D oxlint
npx oxlint
```

### 3. Ponytail (AI 에이전트 코드 미니멀리즘 스킬)
Claude Code 기준:
```bash
claude plugin marketplace add DietrichGebert/ponytail
claude plugin install ponytail@ponytail
```
Codex/Copilot CLI 등도 지원합니다. 설치 전 반드시 공식 저장소
(https://github.com/DietrichGebert/ponytail) 에서 최신 설치법과 소스를 직접 확인하세요.

### 4. Supermemory 계열 (세션 간 컨텍스트 유지)
공식 저장소에서 설치 방법 확인 후 진행하세요. Claude Code, Codex, Gemini 등과 호환됩니다.

## 사용 팁

1. `AGENTS.md`의 Project Overview, Tech Stack 섹션부터 채우세요.
2. 기능을 만들 때마다 `docs/architecture/`에 짧은 결정 기록을 남기세요.
3. 세션을 마칠 때 `PICKUP.md`에 오늘 한 일을 3줄만 남기세요 — 다음 세션(사람이든 AI든)이 바로 이어받을 수 있습니다.
4. 제3자 플러그인(Ponytail 등)은 설치 전 반드시 소스를 직접 확인하세요 — 이 템플릿은 참고용 구조만 제공합니다.
