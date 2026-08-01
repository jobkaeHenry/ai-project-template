#!/usr/bin/env bash
# setup.sh — 프로젝트 전체 최적화 스택 설치
# 실행: bash setup.sh
# 각 섹션은 독립적입니다. 필요 없는 섹션은 주석 처리하고 실행하세요.

set -e

echo "=== 1. 기본 의존성 설치 (Biome, Ponytail 포함) ==="
pnpm install || npm install

echo ""
echo "=== 2. Claude Code 플러그인 스택 설치 ==="
echo "(claude 명령어가 없으면 이 섹션은 건너뜁니다)"
if command -v claude &> /dev/null; then

  echo "--- 워크플로우: Superpowers (계획-스펙-테스트 전체 워크플로우) ---"
  claude plugin install superpowers@claude-plugins-community || true

  echo "--- 문서 참조: Context7 (최신 라이브러리 문서 실시간 조회) ---"
  claude plugin install context7@claude-plugins-official || true

  echo "--- 지속 메모리: Claude Mem (세션 간 컨텍스트 유지) ---"
  claude plugin install claude-mem@claude-plugins-community || true

  echo "--- 코드 인텔리전스: TypeScript LSP (Anthropic 공식) ---"
  claude plugin install typescript-lsp@claude-plugins-official || true

  echo "--- UI 품질: Frontend Design (Anthropic 공식) ---"
  claude plugin install frontend-design@claude-plugins-official || true

  echo "--- 보안: Security Guidance (Anthropic 공식) ---"
  claude plugin install security-guidance@claude-plugins-official || true

  echo "--- 정적분석/보안스캔: Semgrep ---"
  claude plugin install semgrep@claude-plugins-community || true

  echo "--- E2E 테스트: Playwright ---"
  claude plugin install playwright@claude-plugins-community || true

  echo "--- 브라우저 디버깅: Chrome DevTools MCP ---"
  claude plugin install chrome-devtools@claude-plugins-official || true

  echo "--- 리포지토리 통합: GitHub ---"
  claude plugin install github@claude-plugins-official || true

  echo "--- 코드리뷰: Code Review ---"
  claude plugin install code-review@claude-plugins-official || true

  echo "--- 토큰 최적화: token-optimizer-mcp (95%+ 절감 목표) ---"
  claude plugin marketplace add ooples/token-optimizer-mcp || true
  claude plugin install token-optimizer@token-optimizer || true

  echo "--- Ponytail 플러그인 방식 (package.json으로 이미 설치했다면 생략 가능) ---"
  claude plugin marketplace add DietrichGebert/ponytail || true
  claude plugin install ponytail@ponytail || true

  echo ""
  echo "설치 완료. Claude Code에서 /plugin 으로 목록 확인하세요."
else
  echo "claude CLI가 설치돼 있지 않습니다. https://claude.com/claude-code 에서 먼저 설치하세요."
fi

echo ""
echo "=== 3. 선택 설치: Oxlint (린트 속도가 병목일 때만) ==="
# npm install -D oxlint

echo ""
echo "=== 완료 ==="
echo "SETUP-GUIDE.md에서 각 도구가 뭘 하는지, 언제 켜고 꺼야 하는지 확인하세요."
