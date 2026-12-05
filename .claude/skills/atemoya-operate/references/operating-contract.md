# Atemoya 보관 모드 계약 (2026-12-05~)

## 묻지 않고 해도 되는 일

- 읽기 전용 상태 확인(Git, `launchctl list`, `docker ps`, 로그 끝부분)
- 문서의 오탈자 수정과 현재 상태 반영(커밋은 별도로 묻는다)
- 백업 무결성 검증(체크섬, `git bundle verify`)

## 반드시 먼저 묻는 일

- 커밋, 푸시, 브랜치·태그 삭제
- 파일·폴더 이동(보관 포함), 영구 삭제
- 서비스·컨테이너·LaunchAgent의 시작·중지·복원
- 거래소·외부 서비스 호출, 외부 게시·발송
- 비용이 드는 일

## 사용자만 할 수 있는 일

- 비밀번호, OTP, 2FA, CAPTCHA, 결제, 약관 동의
- 거래소 포지션·주문 확인과 처리
- `.env`, n8n 암호화 키의 별도 암호화 보관

## 현재 상시 작업

없음. 남은 LaunchAgent는 `com.atemoya.remote-access-keepalive`(`caffeinate -ims`만 실행, 2026-12-05에 Tailscale 실행 제거) 하나이며, 원격 세션을 위한 절전 방지 용도다.

중지한 작업의 plist 위치:

- `~/Library/LaunchAgents/Archived-Legacy-20261130/` — 로컬 LLM·수집·반추 등
- `~/Library/LaunchAgents/Archived-Legacy-20261205-trading/` — 매매 워커 3개
- `~/Library/LaunchAgents/Archived-Legacy-20261205-business/` — 게시·트렌드·대시보드 4개
- `~/Library/LaunchAgents/Archived-Legacy-20261205-services/` — 수집기·API·Ollama·백업 등 9개
