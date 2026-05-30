# JIHANTEST Godot MVP V78 - Full UI Reference Rebuild

V78 목표:
- 중앙창만 수정하는 방식 중단
- WaveVisual + GameManager UI 표기를 같이 정리
- B/C/D 웨이브 목표물 분기 적용
- 한계돌파 배지는 전투화면에서 제거
- 능력치 영역을 카드형 텍스트로 변경
- 하단 메뉴/스킬 버튼 텍스트 강화
- 스킬/채팅/능력치 침범 방지 유지

## 변경
1. WaveVisual이 wave_letter에 따라 target texture 선택
   A = personal PC
   B = security/server
   C = finance/mainframe
   D = public network
2. 전투 화면 오른쪽 Z/Σ/Ω 배지 제거
3. HP HUD 하단 정리
4. 능력치 2x3 버튼을 카드형 텍스트로 변경
5. 하단 메뉴에 아이콘형 텍스트 추가
6. Button.icon 침범 방지 유지
7. HP current_integrity 연결 유지
8. HP 슬래시 없음
