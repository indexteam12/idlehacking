# JIHANTEST Godot MVP V51 - Boss Error Code

사장님 요청 반영:
- 각 웨이브 10스테이지를 보스전으로 처리
- A-10 / B-10 / C-10 ... 진입 시 ERROR CODE 경고 표시
- 보스전 제한 시간 60초
- 60초 안에 HP를 전부 못 깎으면 패배
- 패배 시 해당 10스테이지 HP 복구 후 재도전
- 클리어하면 기존처럼 다음 웨이브 해금

## 보스전 규칙
- stage_index == 9 이면 보스전
- boss_timer = 60초
- current_integrity <= 0 이면 클리어
- boss_timer <= 0 이고 HP가 남아 있으면 패배

## 화면 표시
- 상단 경고: ERROR CODE 0xB055
- 웨이브 화면 내부 보스 경고 바
- LIMIT 00:60 타이머 표시
- 빨간 경고 링 연출

## 유지 기능
- V50 상단 헤더 정리
- RANK 칭호 / 채팅 랭크
- 한계돌파 Z / Σ / Ω
- AUTO OFF 기본 진행
- AD 30m 자동 스킬
