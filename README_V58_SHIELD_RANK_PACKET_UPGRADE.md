# JIHANTEST Godot MVP V58 - Shield Rank + Packet Upgrade

사장님 요청 반영:
- 기존 RANK 박스 배지 삭제
- 방패 아이콘 + RANK 이름 + 닉네임 구조 적용
- 채팅에도 방패 랭크 칭호 적용
- 재화로 패킷 공격력 강화 기능 추가

## RANK 표시
상단:
[황금방패] RANK 1 JIHANTEST
[빨간방패] RANK 2 JIHANTEST
[파란방패] RANK 3 JIHANTEST
[하얀방패] TOP10 JIHANTEST

채팅:
🛡 RANK 1 JIHANTEST 메시지

## 방패 에셋
assets/rank/rank1_gold.png
assets/rank/rank2_red.png
assets/rank/rank3_blue.png
assets/rank/top10_white.png

## 패킷 공격력 강화
- 우측 기능 버튼 첫 칸에 ⚡ 강화 추가
- 비트코인을 사용해서 패킷 공격력 강화
- 강화할수록 실제 DPS 증가
- 비용은 점점 상승
- 웨이브 보상 → 강화 → 보스 돌파 루프 생성

## 강화 공식
- 패킷 강화 배율: 1.0 + 강화레벨 * 0.075
- 강화 시 base_dps도 소폭 증가
- 비용: 1800 * 1.17^강화레벨 + 노이즈
