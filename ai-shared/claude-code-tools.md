# Claude Code 무료 도구 10종 — 공유 레퍼런스 (2026-12-11 조사)

모든 에이전트(Claude / Codex / Gemini)가 공통으로 참고하는 메모. 사용자 요청 시 설치·활용을 제안할 것. 설치는 사용자 확인 후.

| 도구 | 용도 | 설치 / 사용 |
|---|---|---|
| Claude-Mem (thedotmack/claude-mem) | 세션 간 영구 메모리. 훅으로 툴 사용 기록→Haiku로 요약→다음 세션 주입. 로컬 SQLite `~/.claude-mem`, 뷰어 localhost:37777 | `/plugin marketplace add thedotmack/claude-mem` → `/plugin install claude-mem` (npm -g 아님). 가짜 크립토 포크 주의 |
| FreeLLMAPI (tashfeenahmed/freellmapi) | 여러 무료 LLM 티어를 OpenAI 호환 엔드포인트 하나로 묶는 셀프호스트 프록시 (MIT) | clone → `npm install` → `npm run dev`, 대시보드에서 키 등록. Node 20+ |
| Claude Code Setup (공식) | 코드베이스 분석 후 맞춤 훅/스킬/MCP 자동화 추천 | `/plugin install claude-code-setup@claude-plugins-official` |
| Elephant-Goldfish Model (google/elephant-goldfish-model, egm.dev) | 긴 컨텍스트 "코끼리"가 설계, 맥락 없는 "금붕어" 세션들이 리뷰 → 코딩 전 설계 검증. 토큰 소모 큼 | `claude plugin marketplace add google/elephant-goldfish-model` → `claude plugin install egm@egm` |
| 21st.dev MCP (구 Magic) | UI 컴포넌트 생성/검색 MCP | `npx @21st-dev/cli@latest init --client claude` (키: 21st.dev/mcp) 또는 HTTP MCP `x-api-key` |
| CodeBurn ("Burn") | `~/.claude/projects` 트랜스크립트로 토큰·비용을 모델/프로젝트/작업별 분석 | `npx codeburn` |
| Serena (oraios/serena) | LSP 기반 심볼 단위 탐색/편집 MCP (find_symbol 등). 큰 코드베이스에서 효과, 신규 소규모엔 이득 적음 | Claude/Codex/Gemini CLI 모두 MCP로 연결 |
| RTK (rtk-ai/rtk) | Bash 출력 압축 프록시 (예: 로그 6,702→78토큰, 보통 20~90% 절감). Bash만 적용, 실패 시 원본 tee 저장 | `rtk init -g` 후 재시작, `rtk gain`으로 확인. crates.io의 동명 패키지 주의 |
| AnyDoc (추정: mcp-server-anydoc 등) | 문서→Markdown 변환 / 문서 검색 MCP. 정확한 원본 미확정 | `claude mcp add ... npx ...` (repo 확인 필요) |
| Code Mode (Anthropic, 실험) | Claude가 JS 스크립트로 여러 툴/MCP 호출을 한 번에 처리, 필요한 결과만 읽음 → 토큰 절감 | Claude Code v2.1.323+, `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1` |

비-Claude 에이전트 참고: Serena·21st MCP·FreeLLMAPI·CodeBurn은 Codex/Gemini에서도 사용 가능. 나머지는 Claude Code 전용 플러그인/기능.
