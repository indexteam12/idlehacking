# JIHANTEST Godot MVP V80 - Node Composed Visual

사용자 지적 반영:
이미지 한 장 통짜 / draw_* 중심 방식 폐기.
Godot 노드로 직접 조립.

## WaveVisual 구조
- TextureRect: 배경
- ColorRect: 어두운 오버레이
- Panel: 전투 프레임
- Panel + Label: 제목 영역
- TextureRect: 중앙 목표물
- Panel + Label: TRACE/AUTO/SYSTEM 카드
- Panel + Label: ERROR / LIMIT / BREACH
- ProgressBar + Label: HP HUD

## 핵심
1. ProgressBar로 HP 표시
2. StyleBoxFlat으로 네온 패널/HP바 처리
3. Label로 텍스트 갱신
4. TextureRect로 목표물 배치
5. wave_letter에 따라 목표물 텍스처 선택
6. HP current_integrity 연결 유지
7. HP 슬래시 없음
8. 이미지 생성 없음
