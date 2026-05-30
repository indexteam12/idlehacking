# JIHANTEST Godot MVP V25 - Auto Skill

사장님 요청 반영:
- AUTO 시간이 흐르는 동안 스킬도 자동으로 사용되게 변경
- READY 상태인 스킬을 자동으로 사용
- 사용된 스킬은 기존처럼 쿨타임 표시
- AUTO 시간이 끝나면 자동 공격과 자동 스킬 모두 정지

## 자동 스킬 우선순위
- FIREWALL: DDOS 우선
- ENCRYPTION: SQLi 우선
- SECURITY PROCESS / AI: Malware 우선
- TRACE / IDS / IPS: Rootkit 우선
- HONEYPOT / CORE: Backdoor 우선

## 구조
AUTO OFF:
- 자동 공격 정지
- 자동 스킬 정지
- 스킬 직접 터치 가능

AUTO ON:
- 자동 공격 실행
- READY 스킬 자동 사용
- 쿨타임 버튼에 표시
