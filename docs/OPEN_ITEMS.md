# Atemoya 미결 작업 정리

## 현재 결정 — 2026-12-05 보관 정리 남은 항목

시작 전 preflight `verdict=ARCHIVED_OK`(예상 밖 LaunchAgent·컨테이너·리스닝 포트 없음)를 확인했다. 항목마다 Owner가 정했다.

- 원격 브랜치 — 처리함: `main` 외 20개 브랜치마다 주석 태그 `old/<브랜치>-20261205`를 만들어 GitHub에 올렸고, 원격 태그가 각 브랜치와 같은 커밋인지 확인한 뒤 원격 브랜치 20개를 지웠다. 지금 원격 브랜치는 `main`뿐이다. 이때 열려 있던 PR #4(`feat/trading-reliability-20260928`, 미병합)가 자동으로 닫혔다. 되살리려면 태그에서 브랜치를 다시 만든다. 태그까지 담은 전체 번들은 `~/Backups/banana-branches-20261205/Banana-all-20261205.bundle`이다(`git bundle verify` 통과, `SHA256SUMS.txt` 있음).
- GitHub Pages — 중단 결정: 이 변경에서 배포 워크플로 `.github/workflows/pages.yml`을 지웠다. 이제 `main`에 푸시해도 사이트를 다시 배포하지 않는다. 이미 배포된 사이트는 아직 공개 중이다(2026-12-05 HTTP 200). 사이트를 내리는 일은 Owner가 GitHub 웹 Settings → Pages에서 한다. 이 Mac은 `gh` 로그인이 안 돼 있다.
- `~/old/2026-12-05-atemoya/AtemoyaModels`(17G) — 유지 결정: 디스크 여유가 838G라 지우지 않는다. 공간이 부족해지면 삭제 후보다.
- ChatGPT — 처리함: Owner가 데이터 내보내기를 마쳤다. `~/.codex/.chatgpt-projects`는 캐시가 아니라 작업 파일 1,785개(57M)였고 12/5 백업에 없었다. 그래서 삭제하지 않고 `~/old/2026-12-05-atemoya/chatgpt-projects`로 옮겼다(이동 전후 파일 수 같음). ChatGPT 앱(Codex 포함)은 종료한 뒤 휴지통으로 옮겼다. 휴지통을 비우기 전까지 되돌릴 수 있다. 앱 설정·캐시 폴더는 건드리지 않았다.
- 원격 접속 — 안내함, 끄기는 Owner 몫(보류): Owner는 Claude 앱과 화면 공유(VNC)를 쓴다. 화면 공유·원격 관리(포트 5900·3283)는 그대로 둔다. 안 쓰는 Chrome 원격 데스크톱(설치됨, 호스트 꺼짐)은 Mac 앞에서 `/Applications/Chrome Remote Desktop Host Uninstaller.app`으로 지운다. Tailscale(현재 stopped)도 안 쓴다. Owner 승인으로 `remote-access-keepalive`에서 Tailscale 앱을 띄우는 부분(`open -gja Tailscale`)을 뺐다. 이제 `caffeinate -ims`만 실행한다. 다시 로드한 뒤 상태 running, 절전 방지 assertion 유지, Tailscale 앱 미실행, preflight `ARCHIVED_OK`를 확인했다. 원래 plist는 `~/Backups/keepalive-20261205/`에 있다. Tailscale 앱 제거는 Owner가 Mac 앞에서 한다(보류).

## 현재 결정 — 2026-12-05 Atemoya 종료·보관

- Atemoya는 개발·실험 위주로 끝났고 운영으로 이어지지 않았다. 더 운영하지 않고 보관한다. 이 저장소의 지침(`AGENTS.md`, `atemoya-operate` 스킬)은 보관 모드로 바꿨다.
- 이 저장소 밖의 예전 체크아웃·운영 폴더는 삭제 없이 `~/old/2026-12-05-atemoya/`로 옮겼다(안내: 그 폴더의 `README.md`). Docker Desktop도 종료했다.
- 개인 운영 기준(기기·세션 운영, 새 프로젝트 시작 템플릿, 전체 분류)은 LifeOS 저장소에 있다.
- Owner만 할 수 있는 일: 업비트·바이낸스 API 키 삭제 또는 비활성화, Telegram 봇 정리, 거래소 포지션 확인, iMac 전원 끄고 초기화, GitHub Pages 사이트 끄기(Settings → Pages, 중단은 위 절에서 결정함).

## 현재 결정 — 2026-12-05 매매 자동화 중지

- 개인 매매 워커 3개를 중지하고 LaunchAgent plist를 `~/Library/LaunchAgents/Archived-Legacy-20261205-trading/`로 옮겼다: `upbit-worker`(실주문 모드였음), `binance-live`, `paper`. 재가동하지 않는다.
- 거래소의 열린 포지션·주문은 조회도 변경도 하지 않았다. 봇이 관리하지 않으므로 Owner가 거래소 앱에서 직접 확인해야 한다(미확인).
- 같은 날 나머지 서비스도 모두 종료했다(Owner 지시): 시세 수집기 2개, 대시보드 API(0.0.0.0:8766), `ops-watchdog`, `local-llm-status`, `banana-preview`(0.0.0.0:4174), `ollama`, `start-services`, `daily-backup`. plist는 `~/Library/LaunchAgents/Archived-Legacy-20261205-services/`에 있다. Docker 컨테이너 3개(`atemoya-postgres`, `atemoya-n8n`, `atemoya-webhook-proxy`)는 `docker stop`만 했고 삭제하지 않았다(데이터 보존). 남긴 것은 `remote-access-keepalive` 하나다(당시에는 Tailscale 실행 + `caffeinate`였고, 같은 날 Tailscale 실행을 빼서 지금은 `caffeinate -ims`만 실행한다 — 맨 위 절 참고): 종료하면 이 Mac이 잠들어 원격 접속이 끊길 수 있다. Docker Desktop 앱과 로그인 항목은 건드리지 않았다(미확인).
- 중지 직전 상태와 전체 백업(Git 번들, 폴더 압축본, DB 스냅샷)은 `~/Backups/migration-20261205/`에 있다. `.env`와 n8n 암호화 키는 제외했으며 별도 보관이 필요하다.
- `daily-backup`의 새벽 실패 원인은 Docker 미기동이었다. 2026-12-05에 스크립트를 고쳤다: Docker를 최대 10분 기다리고, 실패하면 불완전한 백업 폴더를 지운다. 14일 보관 정책도 `find -delete`가 내용 있는 폴더를 못 지우던 문제를 `rm -rf`로 고쳤고 14일 초과 백업 141개를 삭제했다(916MB→127MB). 수동 실행은 종료 코드 0, 체크섬 OK. 이후 같은 날 `daily-backup`도 중지했으므로(위 항목) 새벽 자동 실행은 더 없다.
- 종료한 사업의 LaunchAgent 4개(`autopilot-publisher`, `prepublish-gate`, `trend-radar`, `command-center`)를 중지(bootout)하고 plist를 `~/Library/LaunchAgents/Archived-Legacy-20261205-business/`로 옮겼다. 재가동하지 않는다. 이 시점에 실행 중이던 `banana-preview`(포트 4174, 0.0.0.0 바인딩)는 같은 날 Owner 지시로 다른 서비스와 함께 종료했다(위 항목). 남은 결정은 없다.

## 현재 결정 — 2026-11-02

쿠팡 파트너스 운영을 종료했다. 공개 사이트의 23개 과거 글에서 제휴 링크와 수수료 고지를 제거하고, 배포 설정이 링크를 재주입하지 못하도록 막았다. 글의 정보성 내용과 기존 게시 이력은 유지한다. 네이버 공개 글은 별도 계정 로그인 후 링크·고지·태그 편집과 비로그인 검증이 남아 있다. 아래 내용은 이전 시점 기록이다.

## 2026-09-28 클라우드 세션: PR #4 후속 점검

- `docs/TRADING_HANDOFF_2026-09-28.md`의 "다음 실행 순서" 5개 중 클라우드
  세션(iMac `.env`·실거래소 접근 불가)에서 검증 가능한 1번과 4번을 처리했다.
- 1번: PR #4(`feat/trading-reliability-20260928` → `main`, open, clean,
  CI 미구성) diff 94개 파일을 전수 검사해 실제 비밀값이나 런타임 산출물이
  없음을 재확인했다.
- 4번: Upbit 미가격 자산(`CFI,TIX,LUNC,SGB,LUNA2,FLR,PURSE`)으로 `equity`가
  `null`이 되는 현상은 결함이 아니라 `neural/collector.py` +
  `apps/dashboard/src/main.tsx`에 이미 구현·테스트된 의도된 정책임을
  확인했다. 위 심볼은 Upbit KRW 마켓에서 영구 상장폐지된 자산이라 이 상태가
  계속 유지된다. Owner는 현재의 보수적 표시 방식(0으로 위장하지 않고
  `priced_subtotal` + 제외 배너로 표시)을 그대로 유지하기로 했으며, 0원
  강제 반영이나 대시보드 숨김은 채택하지 않았다.
- 2·3·5번(거래 원장 대조, Upbit 손실 원인 분석, Binance 포지션 대조)은
  실거래소 원장과 iMac `.env`가 필요해 클라우드 세션에서는 수행하지 않았다.
  iMac 로컬 세션에서 이어서 진행해야 한다.
- 이 세션에서 iMac 실운영 워커·포지션·설정은 조회하지도 변경하지도 않았다.

## 2026-09-28 Upbit·Binance 거래 시스템 PR 인수인계

- 최신 `origin/main`에서 `feat/trading-reliability-20260928` 브랜치를 만들고
  거래 시스템, 실주문 위험 제한, 대시보드, 전략 검증 문서와 5분 외부 연결
  Watchdog을 한 PR로 정리했다.
- 실제 `.env`, API 키, `trade_history.jsonl`, SQLite 원장, 로그와 런타임 상태는
  포함하지 않는다.
- 거래 테스트 43개, Watchdog 테스트 13개, Python 컴파일, diff 검사와
  React/TypeScript/Vite 프로덕션 빌드가 통과했다.
- iMac 실운영 워커와 수집기는 계속 실행 중이며 PR 준비 과정에서 주문 크기,
  레버리지, 포지션 또는 실행 상태를 변경하지 않았다.
- 다음 작업과 원격 재개 절차는
  `docs/TRADING_HANDOFF_2026-09-28.md`를 단일 기준점으로 사용한다.

기준일: 2026-08-23

## 2026-08-30 수익 운영 복구 배포 완료

- Owner의 Telegram `/승인 6 게시`를 반영해 작업 `6660`을 게시했다. PR
  [#1](https://github.com/Orange3718/Banana/pull/1)은 merge commit
  `61260569889461a911d691d9bb34b85d3d7b1351`로 `main`에 병합됐다.
- 공개 결과는
  `https://orange3718.github.io/Banana/autopilot/amazon-youtube-shopping-affiliate-programme-expansion-cnbc-2024.html`이며,
  HTTP 200과 제목·근거 링크를 확인했다. PostgreSQL의 job `6660`과 content
  `5`도 `published` 및 동일 URL로 기록됐다.
- 동일 Telegram 봇을 사용하던 두 수신 워크플로의 웹훅 충돌을 제거했다.
  `AtemoyaTelegramMemory01`만 수신기로 활성화하고 승인·보류·거절과
  GOOD/BAD/수정을 함께 처리한다. 중복 승인 명령은 현재 상태를 회신한다.
- DB 백업 `/Users/orange/Atemoya/backups/20260830T073715Z` 생성 뒤 migration
  010·011, Revenue Autopilot, Ops Guardian, Revenue Reconciler를 실제 적용했다.
- Guardian은 게시 0건을 `REVIEW`로 판정하고 Telegram 전송 완료 시각을
  `system_incidents.last_notified_at`에 기록했다.
- 과거 넓은 필터 후보 93건은 삭제하지 않고 `rejected`로 격리했다.
- 국내외 5개 소스 30건을 수집하고 로컬 Qwen이 Amazon/YouTube Shopping
  제휴 후보를 처리했다. 작업 `6660`은 QA 실패 0건, 1,133자, 근거 URL 확인으로
  승인요청 `#6`과 공개 게시까지 완료했다.

## 2026-08-30 수익 운영 정체 복구 설계

- Guardian은 이제 서버 상태뿐 아니라 7일 게시, 후보 정체, 승인 대기,
  feature branch 병합 대기를 판정한다. 후보가 있는데 게시가 없으면 더 이상
  `GOOD`이 아니다.
- `com.atemoya.revenue-reconciler`가 15분마다 승인·Autopilot 상태를 맞추고
  승인 완료 Publisher 실행과 비활성 후보 재처리를 자동으로 시작한다.
- 실제 수집은 한국·해외 쇼핑, 제품 비교, 제휴, creator commerce, social
  shopping 검색으로 확대하며 로컬 작업은 수익 의도 점수 20점 이상만 처리한다.
- 유입·클릭·전환·수익 저장 구조와 대시보드 표시는 준비했다. GA4 Data API와
  네이버/Blogger 게시 OAuth는 계정 인증이 있어야 실제 수집·게시를 시작한다.
- 실제 iMac 적용 순서: 백업 → migration 010 → n8n 두 workflow 재import/publish
  → Reconciler LaunchAgent 등록 → 전체 검증 → feature branch push → PR 병합.
- 채널별 공식 지원 범위와 활성화 검증 조건은
  `docs/EXTERNAL_REVENUE_CHANNELS.md`에 기록했다. 브라우저에 로그인된 것만으로
  Blogger/GA4 연결 완료로 판정하지 않으며, 현재 네이버 공식 API 목록에는
  네이버 블로그 무인 글쓰기 API가 없다.

## 2026-08-28 수익 Autopilot 상시 운영

- 공개 근거 수집과 로컬 분석 뒤 n8n `AtemoyaRevenueAutopilot01`이 30분마다
  수익 후보를 선별하고 하루 최대 한 건을 장문 초안·자동 QA·Telegram 승인
  요청까지 진행한다.
- 승인된 콘텐츠는 `com.atemoya.autopilot-publisher`가 15분마다 확인해 HTML,
  sitemap, 사이트 검사를 수행하고 feature branch에만 커밋·push한다.
- `main` 직접 변경은 금지되어 있어 GitHub 비교 링크에서 PR 병합은 현재 남은
  사람 단계다. 병합 뒤 Pages URL 공개는 Publisher가 자동 감지·기록·보고한다.
- 상세 운영·복구·중복 방지는 `ops/REVENUE_AUTOPILOT.md`에 기록했다.

## 2026-08-28 일일 운영 점검 Guardian

- 외부 `com.atemoya.ops-watchdog`가 15분마다 n8n 밖에서 인프라·예약·수집
  신선도·정체 작업·디스크·현재 메모리 압력을 규칙 기반으로 검사한다.
- 자동복구는 기존 컨테이너 시작, n8n 제한 재시작, 소스 수집 재실행,
  만료 로컬 작업 정리로 제한하며 같은 조치는 1시간 안에 반복하지 않는다.
- n8n `AtemoyaOpsGuardian01`은 매일 03:10 KST 규칙 판정을 저장한 뒤 로컬
  `qwen3.5:4b`로만 설명하고 Telegram에 하루 한 번 보고한다.
- 같은 사건은 최초 발생과 복구 전환 때만 알리며, 게시·결제·삭제·인증
  변경은 수행하지 않는다.

## 2026-08-27 로컬 주제 반복 방지

- 매시간 실행되던 로컬 LLM 작업에서 LED 마스크와 여행용 보조배터리
  프롬프트를 제거했다.
- `source-scout-latest.json`의 실제 수집 제목과 URL에서 신규 주제를
  선정하고, 최근 7일간 사용한 `topic_key`는 다시 선택하지 않는다.
- 연구와 콘텐츠 작업은 서로 다른 근거를 사용하며, 16GB 통합 메모리에서
  Ollama가 경쟁하지 않도록 순차 실행한다.
- Telegram 중복 판단은 매번 달라지는 답변 문장이 아니라
  `작업 유형 + topic_key + 날짜`를 사용한다.
- 서로 다른 URL로 재배포된 같은 뉴스는 제목 토큰 유사도로 묶어 한 주제로
  처리하며, 최근 7일 주제와 유사한 제목도 다시 선택하지 않는다.
- 두 번째 작업은 가능한 경우 첫 번째와 다른 수집 채널을 선택해 한 피드나
  한 산업 주제가 매시간 두 자리를 모두 차지하지 못하게 한다.
- 새 근거가 없거나 수집 파일이 4시간보다 오래되면 추론과 Telegram 알림을
  생략한다. 결과에는 수집 채널과 근거 URL을 반드시 포함한다.

## 2026-08-24 외부 n8n 접속 복구

- Tailscale HTTPS 주소 `https://orange-imac.tail14202a.ts.net/`에서 n8n
  편집기 HTML과 `/healthz` HTTP 200을 확인했다.
- 원인은 webhook proxy가 `/webhook/`과 `/webhook-test/`만 전달하고 루트
  경로를 404로 반환하던 설정이었다.
- 기존 webhook 우선 경로는 유지하고 루트 경로만 n8n `5678`로 프록시했다.
- n8n과 PostgreSQL 데이터 및 워크플로는 변경하지 않았다.

## 2026-08-23 현재 상태

최근 자동 점검: 2026-08-23 09:25 KST

운영 대시보드: `http://127.0.0.1:8765/atemoya-dashboard.html` (iMac), Tailscale 연결 시 `http://100.102.120.59:8765/atemoya-dashboard.html`. 메모리·예약 작업·현재/최근 로컬 실행·최근 수집 근거를 5초마다 읽는다. `GET /api/status`가 라이브 원천이며, PostgreSQL과 macOS 상태를 함께 표시한다.

- Git worktree: clean, branch `feat/atemoya-ops-baseline`
- n8n health: `{"status":"ok"}`
- Ollama: `qwen3.5:4b` 응답 가능
- 최근 로컬 LLM 실행: 09:25 종료, 최근 24시간 완료 49건·정리 오류 5건
- 최근 소스 수집: 3채널·20항목·로컬 분석 완료

### 실제 상시 운영

- `com.atemoya.local-llm`: 매시간 로컬 `qwen3.5:4b` 조사·콘텐츠 보조 2개 실행, PostgreSQL 기록, 중복 Telegram 억제
- `com.atemoya.source-scout`: 매시간 Hacker News·Reddit·Google News 공개 자료 수집, `source_observations` 저장, 로컬 분석
- `com.atemoya.nightly-reflection`: 매일 03:00 KST 최근 24시간 반추와 Telegram 보고
- `com.atemoya.local-llm-status`: 로컬 상태판 상시 제공
- n8n·PostgreSQL·Ollama: 2026-08-23 사전 점검 정상

예약 작업은 실행 사이에 `launchctl state = not running`으로 보이는 것이 정상이다. 등록 여부, `runs`, 최근 로그와 DB 실행시각을 함께 확인한다.

### 계정·채널 상태

- Telegram: n8n credential 연결 및 로컬 완료 Webhook 동작
- Coupang Partners: 로그인 세션 확인, LED 마스크 추적 링크 `https://link.coupang.com/a/grbrDLnnlA` 생성
- Gemini: n8n 암호화 credential 보존, 무료 범위 보조
- 네이버 블로그: 초안은 있으나 정식 자동 게시·성과 회수는 미완료
- Google Blogger/YouTube/GA4: 게시·측정 OAuth 전체 흐름 미완료

### 다음 우선순위

1. Telegram `GOOD / BAD / 수정` 답장을 최신 로컬 결과의 `metadata.owner_review`에 연결 완료 (`AtemoyaLocalLLMReviewGate01`)
2. 근거 URL이 포함된 초안만 승인 요청하도록 QA 강화
3. GOOD 승인 후 GitHub Pages 게시와 게시 URL 저장을 먼저 완성
4. 네이버·Blogger OAuth 게시를 각각 연결하고 실제 게시 URL까지 검증
5. GA4·제휴 클릭·구매 신호를 콘텐츠별로 회수
6. 로컬 이미지 모델은 MLX 런타임만 설치됨. FLUX/SDXL 가중치·썸네일 생성·품질 검증은 미완료

### 반복 질문 방지

- 저장소의 `AGENTS.md`가 `.codex/skills/atemoya-operate/SKILL.md` 사용을 강제한다.
- 새 작업은 스킬의 preflight와 이 문서를 먼저 읽고 실제 다음 미결 작업을 진행한다.
- 백그라운드에 등록하지 않은 작업을 `진행 중`이라고 말하지 않는다.

## 최우선 운영 기준

자동화 구축보다 실제 수익화를 우선한다. 사례 조사 → 유입 → 페이지 체류 → 제휴 클릭 → 구매 가능성의 순서로 판단하고, 자동화는 이 과정을 반복·기록하는 보조 수단으로만 유지한다.

## 자동 진행 중

- **유입·수익화 운영**: 6시간마다 소셜 후보 조사, 검색형 페이지 개선, 성과 확인
- **제휴 페이지 건강 점검**: 매일 09:30 KST, 페이지·고지·제휴 링크·GA4 확인
- **커머스 스카우트**: 매주 월요일, 로컬 Qwen 3.5 4B로 후보 조사 후 PostgreSQL·Telegram 기록
- **GA4 데이터 축적**: 인위적인 방문·클릭 없이 실제 유입을 7일 이상 수집

## 현재 산출물

- LED 마스크 비교 페이지 공개
- LED 마스크 매일 사용 질문 페이지 공개
- Coupang Partners 추적 링크 연결
- 로컬 생성 세로 MP4 2종 보관

## 미결·차단

1. **Search Console 색인 요청** — Atemoya 소유 Google 계정 권한 필요
2. **실제 유입 데이터 확보** — 검색·SNS 배포 후 7일 관찰 필요
3. **두 번째 상품군 선정** — 소셜 신호와 클릭 데이터를 비교해 자동 선정
4. **Coupang 정산 정보** — 누적 수익 기준 충족 후 사용자 직접 입력

## 보류

- 첫 유료 n8n 번들: 범위·지원 제외 승인 전
- Mac Studio 구매·비용 기준: 실제 구매 계획 확정 전
- 위탁 공급사 연동: 공급·재고·배송 데이터 형식 확보 전

## 운영 원칙

사용자에게 매번 진행 승인을 묻지 않는다. 비밀번호·2FA·결제·법적 동의처럼 직접 입력이 필요한 항목만 알린다. 나머지는 자동화가 수행하고 결과만 보고한다.
