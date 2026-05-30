# JIHANTEST Godot MVP V54 - Power Multiplier Feel

사장님 피드백 반영:
- Anonymous Mask가 최고등급인데 강해지는 게 눈에 보여야 함
- 제타 / 시그마 / 오메가도 강해지는 게 수치로 보여야 함

## 공격력 배율
아바타:
- 기본 아바타: x1.0
- Anonymous Mask: x2.0

한계돌파:
- 일반 LV: x1.0
- Z 제타: x1.5
- Σ 시그마: x2.5
- Ω 오메가: x4.0
- ???: x7.0

## 표시
상단 공격력 줄:
⚡ 99만7600  x4.0

Anonymous 장착 시:
Anonymous Mask x2.0

## 수정 내용
- _get_dps()에 아바타 배율 + 한계돌파 배율 적용
- Anonymous Mask 장착 시 실제 데미지 2배
- Z / Σ / Ω 단계에 따라 실제 데미지 증가
- 한계돌파 시 피드에 공격력 배율 표시
- 기존 base_dps 직접 증가 방식은 제거하고 배율 계산으로 통일
