# T3 Code 환경 세팅 (공유용)

T3 Code와 그 안에서 돌아가는 에이전트(Claude Code, Codex, Antigravity)를 **제 PC와 같은 설정으로** 맞추는 저장소입니다.
기준: T3 Code Beta 0.1.15 / Windows x64 / 2026-12-11

> 로그인 토큰, 키, 대화 기록은 들어 있지 않습니다. 로그인은 각자 해야 합니다.

## 빠른 설치

1. 먼저 설치·로그인할 것
   - T3 Code 데스크톱 앱
   - Claude Code (`claude` 명령이 되어야 함)
   - Codex (Codex 앱 또는 `npm i -g @openai/codex`)
   - Antigravity (`agy`)
   - (권장) [RTK](https://github.com/rtk-ai/rtk): 명령 출력 압축으로 토큰 절약
2. T3 Code, Claude Code, Codex를 **모두 종료**
3. 이 저장소를 받고 PowerShell에서:
   ```powershell
   git clone https://github.com/actorgunmin-cmd/t3-config.git
   cd t3-config
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```
4. T3 Code 다시 실행

기존 파일은 전부 `파일명.bak-날짜시간`으로 백업한 뒤 덮어씁니다.

## 설치 스크립트가 하는 일

| 단계 | 대상 | 내용 |
|---|---|---|
| 1 | `~/.t3/userdata/` | T3 `settings.json`, `client-settings.json`, `keybindings.json` 설치. 내 PC의 `claude.exe`, `codex.exe` 경로를 찾아 자동으로 채움 |
| 2 | `~/.ai-shared/` | 모든 에이전트가 같이 보는 도구 레퍼런스 |
| 3 | `~/.claude/` | `settings.json`, `CLAUDE.md`, `RTK.md` 설치 + 플러그인 3개 설치 (claude-mem, egm, claude-code-setup) |
| 4 | `~/.codex/` | `AGENTS.md`, 스킬, `config.toml` 병합 (PC마다 다른 mcp/notify 항목은 그대로 두고 모델·플러그인·샌드박스 설정만 덮어씀) |
| 5 | `~/.gemini/` | Antigravity 규칙 `GEMINI.md` + `rtk init -g` / `rtk init -g --gemini`로 RTK 훅 설정 |

## 설정 내용 요약

### T3 Code
- **프로바이더**: Antigravity, Claude, Codex. 세 개 모두 켜져 있고 사용량 조회 허용
- **즐겨찾기 모델 (순서대로)**
  1. Antigravity · `gemini-4-neon`
  2. Claude · `claude-opus-5-5`
  3. Claude · `claude-fable-5-2`
  4. Codex · `gpt-6.2-astra`
  5. Antigravity · `claude-opus-5-5`
  6. Codex · `gpt-6.2-sol`
- 언어 한국어, 디바이스 지원과 에이전트의 디바이스 접근 켬, 유휴 컴팩션은 돌아왔을 때(`onReturn`)
- 글꼴 크기: 인터페이스 16 / 프롬프트 14 / 코드 13 / 터미널 12
- 알림 끔, 패널 애니메이션 0ms, 채팅 폭 `comfortable`
- `Enter`로 전송, 진행 중에 추가 입력하면 `steer`, 툴 호출은 전부 표시
- Diff: red-green, stacked 배치, 공백 무시
- 사이드바: 저장소별로 묶고 최근 업데이트 순으로 정렬
- 테마는 기본 `t3-code`

**T3 환경 설정** (설정 화면에서 직접 맞춰야 함, 파일로 옮겨지지 않음)
- 새 워크트리를 origin에서 시작: 켬
- 프로바이더 업데이트 확인: 켬
- 백그라운드 활동: `balanced`
- 커밋/PR 작성 스타일: 저장소 규칙 따름, PR 템플릿 따름

### Claude Code
- 플러그인: `claude-mem`(세션 간 기억), `egm`(설계 리뷰), `claude-code-setup`(자동화 추천)
- 자동 업데이트 `latest`, 워크플로 사용량 경고 끔, 입력 대기 알림 끔, 에이전트 푸시 알림 켬
- 전역 규칙: `CLAUDE.md` → `RTK.md`(명령 출력 압축 안내) + 공유 도구 레퍼런스

### Codex
- 모델 `gpt-6.2-astra`, 추론 강도 `high`, `priority` 티어
- 번들 플러그인 전부 켬: 브라우저, 크롬, 컴퓨터 사용, 시각화, 문서, PDF, 스프레드시트, 프레젠테이션, 템플릿, 플랜
- Windows 샌드박스 `elevated`, 다크 테마
- 스킬: `blender-walk-review`

### Antigravity
- 전역 규칙 `GEMINI.md`(RTK 안내, Claude 쪽과 같은 내용), RTK 셸 훅

### 단축키 (`mod` = Ctrl)
| 키 | 동작 |
|---|---|
| `Ctrl+N` | 새 채팅 |
| `Ctrl+K` | 커맨드 팔레트 |
| `Ctrl+P` | 파일 선택 |
| `Ctrl+B` | 사이드바 |
| `Ctrl+J` | 터미널 |
| `Ctrl+Shift+M` | 모델 선택 |
| `Ctrl+Shift+E` | 추론 강도 |
| `Ctrl+Shift+D` | 받아쓰기 |
| `Ctrl+D` | Diff |
| `Ctrl+U` | 사용량 |
| `Ctrl+1~9` | 스레드 이동 |

전체는 `t3/keybindings.json` 참고.

## 저장소 구조
```
t3/          T3 Code 설정 (settings, client-settings, keybindings)
claude/      Claude Code 설정 + 전역 규칙
codex/       Codex config.toml, AGENTS.md, skills/
antigravity/ GEMINI.md
ai-shared/   에이전트 공용 도구 레퍼런스
install.ps1  일괄 설치 스크립트
```

## 넣지 않은 것
- 로그인 정보와 키 (`~/.t3/userdata/secrets`, `clerk`, `~/.codex/auth.json`, Antigravity OAuth 토큰)
- 대화 기록과 사용량 DB (`*.sqlite`), 로그, 캐시
- 내 PC에만 있는 것: 프로젝트 목록, 창 위치, 마이크 장치, 실행 파일 절대경로
