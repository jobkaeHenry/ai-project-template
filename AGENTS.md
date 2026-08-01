# AGENTS.md

Claude Code, Codex, Cursor, Copilot, Gemini CLI 등 AI 코딩 에이전트가 이 프로젝트를 작업할 때 따라야 하는 규칙입니다.

## Project Overview
(2~3문장으로 이 프로젝트가 뭘 하는지, 누가 쓰는지 적으세요)

## Tech Stack
- Language: (예: TypeScript 5.x)
- Runtime: (예: Node 20.x)
- Package manager: (예: pnpm 9.x)
- Framework: (예: Next.js 15.x)

## Setup Commands
```bash
pnpm install
pnpm dev
pnpm build
pnpm test
```

## Code Style
- Formatter/Linter: Biome (포매팅+린팅 통합) — `biome.json` 참고
- 함수/변수 네이밍: camelCase, 컴포넌트: PascalCase
- 파일 구조는 `docs/architecture/` 참고

## Testing Instructions
- 테스트 실행: `pnpm test`
- 커버리지 기준: (프로젝트에 맞게 채우세요)
- 새 기능에는 반드시 테스트 동반

## Architecture Notes
- 폴더 구조 원칙: `src/`, `docs/`, `ops/`가 루트에 동급으로 존재 (코드=문서=인프라)
- AI 관련 로직은 전부 `/agents` 디렉토리 안에 격리 (프롬프트, 툴 정의, 에이전트 워크플로우)
- 프롬프트는 절대 컴포넌트/라우트 핸들러에 하드코딩하지 않음 → `/agents/prompts/`에 분리

## PR and Commit Guidelines
- 커밋 메시지: Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:` 등)
- 브랜치 네이밍: `feature/`, `fix/`, `chore/` 접두사 사용
- PR 설명에는 "무엇을/왜" 반드시 포함

## Security Considerations
- API 키, 시크릿은 절대 코드에 하드코딩 금지 — `.env`만 사용, `.env`는 `.gitignore`에 포함
- 의존성 추가 전 반드시 필요성 검토 (아래 "코드 미니멀리즘 원칙" 참고)

## 코드 미니멀리즘 원칙 (Ponytail)
이 프로젝트는 Ponytail(MIT License, https://github.com/DietrichGebert/ponytail)이
실제로 설치되어 있습니다. 상세 규칙은 `.claude/ponytail-AGENTS.md`와
`.claude/skills/ponytail/` 폴더를 참고하세요. 요약하면 코드를 짜기 전에:
1. 이 기능이 정말 필요한가?
2. 표준 라이브러리로 이미 해결되는가?
3. 브라우저/플랫폼 네이티브 기능으로 되는가?
4. 기존 의존성으로 처리 가능한가?
5. 기존 코드베이스에 이미 비슷한 헬퍼가 있는가?
6. 정말 새로 짜야 한다면, 가장 적은 코드로 짤 수 있는가?

불필요한 추상화, 불필요한 npm 패키지 설치, 요청받지 않은 문서 작성을 피할 것.
