# JIHANTEST Godot MVP V37 - Sigma Level Display Fix

사장님 지적 반영:
- V36의 LV 배지가 공격력(⚡) 줄을 가리는 문제 수정
- LV 배지는 일단 숨김 처리
- 시그마 상태에서 현재 레벨도 같이 표시

## 표기 규칙

시그마 전:
JIHANTEST
LV. 60000
⚡ 12만4700

시그마 후:
JIHANTEST
Σ 1  LV. 1
⚡ 18만7050

## 의미
- Σ 1 = 시그마 1단계
- LV. 1 = 시그마 후 다시 올리는 현재 레벨

## 유지 기능
- 시그마 후 레벨 1부터 다시 성장
- 재화 4자리 한국식 표기
- HUD HP바 내부 현재 HP 표시
- HP 퍼센트 제거
- DPS 단어 제거
- 하단 EXP바
- AUTO OFF여도 기본 웨이브 진행
- AD 30m 자동 스킬
- Sigma / Anonymous 분리
- 채팅 입력
