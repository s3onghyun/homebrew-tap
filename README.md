# s3onghyun/homebrew-tap

```bash
brew trust s3onghyun/tap        # 한 번만 (Homebrew 6.0 이상) / once (Homebrew 6.0+)
```

Cask (macOS):

```bash
brew install --cask s3onghyun/tap/bulchimbeon      # macOS 13+
brew install --cask s3onghyun/tap/token-yugong     # macOS 13+
brew install --cask s3onghyun/tap/edge-odyssey     # macOS 13+, Apple silicon
brew install --cask s3onghyun/tap/keyray           # macOS 14+, Apple silicon
brew install --cask s3onghyun/tap/wound            # macOS 14+
```

Formula:

```bash
brew install s3onghyun/tap/bulchimbeon-linux       # Linux
brew services start bulchimbeon-linux              # Linux: systemd 사용자 유닛
brew install s3onghyun/tap/agent-otel-kit          # macOS, Linux
```

`brew tap s3onghyun/tap` 은 따로 실행하지 않는다. 위 `brew install` 이 tap 을 저절로 받는다.

## 업그레이드 / Upgrade

```bash
brew update && brew upgrade --cask s3onghyun/tap/<app>
brew update && brew upgrade s3onghyun/tap/<formula>
```

Homebrew 6.0 부터 Homebrew 공식이 아닌 tap 은 trust 해야 쓸 수 있습니다. 그 전에 설치했다면 한 번만 `brew trust s3onghyun/tap` 을 실행하세요.
하지 않으면 `brew upgrade` 는 이 앱을 말없이 건너뛰고, `brew upgrade --cask <app>` 은 "untrusted tap" 에러를 냅니다.

Since Homebrew 6.0, non-official taps must be trusted. If you installed before that, run `brew trust s3onghyun/tap` once;
otherwise `brew upgrade` silently skips this app and `brew upgrade --cask <app>` fails with "untrusted tap".

| Cask | 설명 |
|------|------|
| [bulchimbeon](https://github.com/s3onghyun/bulchimbeon) | 🪖 불침번 — AI 에이전트가 일하는 동안 맥을 깨워두는 메뉴바 이등병 |
| [token-yugong](https://github.com/s3onghyun/token-yugong) | ⛰️ 우공 — Claude Code·Codex 사용 한도를 보여 주는 메뉴바 픽셀 펫 |
| [edge-odyssey](https://github.com/s3onghyun/edge-odyssey) | ⛵ 엣지 오디세이 — 화면 가장자리를 항해하는 뽀모도로, Claude Code 가 부르면 빛난다 |
| [keyray](https://github.com/s3onghyun/keyray) | ⌘ 키레이 — 키 입력·단축키를 화면에 보여 주고, AI 에이전트가 하는 일을 알리게 하는 메뉴바 앱 |
| [wound](https://github.com/s3onghyun/wound) | ⌚ 태엽을 감아야 가는 macOS 기계식 시계 |

| Formula | 설명 |
|---------|------|
| [bulchimbeon-linux](https://github.com/s3onghyun/bulchimbeon#linux) | 🪖 불침번 리눅스 데몬 — AI 에이전트가 일하는 동안 잠자기를 막는다 (systemd 사용자 서비스) |
| [agent-otel-kit](https://github.com/s3onghyun/agent-otel-kit) | 📈 Claude Code·Codex·Gemini CLI·Qwen Code 텔레메트리를 로컬 OpenTelemetry 스택으로 보내는 설정·점검 CLI |

## 새 버전 반영

`token-yugong`·`edge-odyssey`·`keyray` 는 `Bump casks` 워크플로가 매일 최신 GitHub 릴리스로 올린다
(릴리스 직후라면 Actions 탭에서 `Run workflow`). 손으로 할 때:

```bash
scripts/bump-cask.sh token-yugong          # 최신 릴리스
scripts/bump-cask.sh edge-odyssey 0.3.1    # 특정 버전
```

릴리스에 `<asset>.zip.sha256` 이 함께 올라가야 한다 (token-yugong·edge-odyssey 는 release 워크플로가 올리고, keyray 는 `Keyray-<version>.dmg.sha256` 을 손으로 올린다).
