# JIHANTEST Godot MVP V36 - Sigma LV Badge Fix

사장님 지적 반영:
- 업로드 이미지를 억지로 붙인 방식 제거
- 게임 UI 톤에 맞는 작은 LV 배지를 새로 제작
- assets/ui/lv_sigma_badge.png 추가
- 일반 레벨에서는 아이콘 미표시
- 시그마 상태에서만 작은 LV 배지 표시

## 표기 규칙
일반:
JIHANTEST
LV. 60000
⚡ 12만4700

시그마:
JIHANTEST
[작은 LV 배지] Σ 1
⚡ 12만4700

## 수정 포인트
- 기존처럼 큰 이미지가 프로필 영역을 덮지 않음
- 레벨 텍스트와 겹치지 않게 위치 조정
- 아이콘은 시그마 전용 장식으로만 사용

## 유지 기능
- 재화 4자리 한국식 표기
- HUD HP바 내부 현재 HP 표시
- HP 퍼센트 제거
- DPS 단어 제거
- 하단 EXP바
- AUTO OFF여도 기본 웨이브 진행
- AD 30m 자동 스킬
- Sigma / Anonymous 분리
- 채팅 입력
