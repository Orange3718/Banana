---
name: atemoya-operate
description: Atemoya 저장소의 보관 모드(2026-12-05~) 작업 절차. 상태 확인, 문서 정리, 보관 이동, 백업 검증에 사용한다. 수익 운영·게시·매매·자동화 재가동은 하지 않는다.
---

# Atemoya 보관 모드

## 시작 절차

1. 저장소는 `/Users/orange/Banana`(GitHub `Orange3718/Banana` main)다. 다른 체크아웃(`~/Developer/Banana`, `~/Developer/Banana-atemoya-ops`, `~/Developer/upbit-quality-*`)은 보관 대상이며 작업 기준이 아니다.
2. `scripts/preflight.sh`로 읽기 전용 상태를 확인한다. 기대값은 `verdict=ARCHIVED_OK`다: 예상 밖 LaunchAgent 없음(`remote-access-keepalive` 제외), `atemoya-*` 컨테이너 정지, Python·Ollama·Node 리스닝 포트 없음.
3. `docs/OPEN_ITEMS.md` 맨 위 "현재 결정" 절과 `references/operating-contract.md`만 먼저 읽는다.
4. `verdict=REVIEW`이면 아무것도 고치지 말고 Owner에게 무엇이 다시 살아났는지 보고한다.

## 작업 원칙

- 요청받은 일만 한다. 과거 `OPEN_ITEMS.md`의 미완료 항목을 스스로 이어가지 않는다.
- 금지·승인 항목은 저장소 루트의 `AGENTS.md`를 따른다.
- 보관 이동 순서: 현재 상태 기록 → 태그 `old/<이름>-YYYYMMDD` → `git bundle create --all` + `git bundle verify` → 이동 → `OPEN_ITEMS.md` 기록.
- 기능이 돌아간다는 것만으로 완료라고 하지 않는다. 실제 관찰값으로 확인한다.

## 보고

- 바꾼 것, 이유, 검증 방법과 결과, 남은 위험·미결을 한국어로 짧게 쓴다.
- 확인된 사실과 추정·미확인을 구분한다.
- 사용자가 결정할 것은 하나씩 구체적으로 묻는다.

## 과거 운영 절차

2026-12-05 이전의 수익 운영 절차(수집 → 근거 저장 → 로컬 추론 → QA → Telegram 승인 → 게시 → 측정)는 Git 이력(커밋 `e362dc8` 이전)에 있다. 다시 운영하려면 LifeOS 하네스의 승격 승인을 받은 뒤 새로 설계한다.
