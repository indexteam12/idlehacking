extends Control

var player_name: String = "JIHANTEST"
var weekly_rank: int = 1 # 1,2,3,4~10 / 테스트 기본값
var level: int = 1
var sigma_level: int = 0
var avatar_grade: String = "Script Kiddie"

var base_dps: float = 127284.0
var packet_attack_level: int = 0
var attack_speed_level: int = 0
var critical_level: int = 0
var firewall_level: int = 0
var bitcoin: float = 12452841.0
var crystal: int = 8379
var token: int = 3187
var max_level: int = 60000
var current_exp: float = 0.0
var required_exp: float = 1000.0

var wave_index: int = 0
var stage_index: int = 0
var current_integrity: float = 0.0
var max_integrity: float = 1.0
var attack_tick: float = 0.25
var attack_timer: float = 0.0
var speed_multiplier: float = 1.0
var auto_enabled: bool = false
var auto_remaining: float = 0.0
var auto_skill_timer: float = 0.0
var auto_skill_interval: float = 0.55

var boss_active: bool = false
var boss_time_limit: float = 60.0
var boss_timer: float = 60.0
var boss_failed_count: int = 0

var skill_active: Dictionary = {"ddos": 0.0, "sql": 0.0, "malware": 0.0, "rootkit": 0.0, "backdoor": 0.0}
var skill_cd: Dictionary = {"ddos": 0.0, "sql": 0.0, "malware": 0.0, "rootkit": 0.0, "backdoor": 0.0}

var worlds: Array = []
var stages: Array = []
var chat_lines: Array = []
var fake_chats: Array = [
	"[ZeroDay] A구역 미는 중ㅋㅋ",
	"[BlackHat_KR] 허니팟 조심",
	"[CyberLord] AI 방어 시스템 빡세다",
	"[White_Hat] 루트 권한 가즈아"
]
var chat_timer: float = 0.0
var last_unlock_message: String = "NEXT WAVE: B LOCKED"

var top_label: Label
var rank_shield_icon: TextureRect
var rank_title_label: Label
var level_line_label: Label
var dps_line_label: Label
var resource_label: Label
var avatar_name_label: Label
var wave_label: Label
var unlock_label: Label
var boss_alert_label: Label
var wave_visual: WaveVisual
var chat_plain_label: RichTextLabel
var chat_input: LineEdit
var battle_feed: RichTextLabel
var exp_bar_bg: ColorRect
var exp_bar_fill: ColorRect
var exp_bar_label: Label
var auto_popup_panel: Panel
var auto_popup_text: RichTextLabel
var stats_popup_panel: Panel
var stats_popup_text: RichTextLabel

var btn_ddos: Button
var btn_sql: Button
var btn_malware: Button
var btn_rootkit: Button
var btn_backdoor: Button
var btn_auto_toggle: Button
var btn_ad_auto: Button
var btn_packet_upgrade: Button
var btn_stat_atk: Button
var btn_stat_speed: Button
var btn_stat_crit: Button
var btn_stat_firewall: Button
var btn_lv: Button
var btn_force_sigma: Button
var btn_next_stage: Button
var btn_next_wave: Button
var btn_speed: Button
var btn_reset: Button
var btn_anon: Button

func _ready() -> void:
	randomize()
	_build_world_data()
	_build_stage_data()
	_build_ui()
	_apply_visual_icons()
	_load_game()
	if required_exp <= 0.0:
		required_exp = _calc_required_exp(level)
	_start_stage(0)
	_push_chat("[SYSTEM] 월드 채팅에 연결되었습니다.")
	_push_chat("[ZeroDay] A구역 미는 중ㅋㅋ")
	_push_chat("[BlackHat_KR] 허니팟 조심")
	_feed("V22 클린 테스트 버전 부팅")

func _process(delta: float) -> void:
	_update_skills(delta)
	_update_auto_timer(delta)
	_update_auto_skills(delta)
	_update_boss_timer(delta)
	_update_auto_attack(delta)
	_update_fake_chat(delta)
	_refresh_ui()

func _build_world_data() -> void:
	worlds = [
		{"letter":"A", "name":"개인 PC", "core":"PERSONAL DATA CORE"},
		{"letter":"B", "name":"소규모 회사 서버", "core":"COMPANY MAIN SERVER"},
		{"letter":"C", "name":"보안회사 테스트망", "core":"SECURITY LAB CORE"},
		{"letter":"D", "name":"공공기관 행정망", "core":"ADMIN DATA CORE"},
		{"letter":"E", "name":"금융회사 거래망", "core":"TRANSACTION CORE"},
		{"letter":"F", "name":"게임회사 운영 서버", "core":"GAME WORLD CORE"},
		{"letter":"G", "name":"클라우드 데이터센터", "core":"DATA CENTER CORE"},
		{"letter":"H", "name":"군수기업 보안망", "core":"TACTICAL DATA CORE"},
		{"letter":"I", "name":"AI 연구소 코어", "core":"AI RESEARCH CORE"},
		{"letter":"J", "name":"다크웹 루트 게이트", "core":"ROOT GATEWAY"}
	]

func _build_stage_data() -> void:
	stages = [
		{"id":0, "name":"OPEN PORT", "kr":"열린 포트", "hp":260000.0, "def":0.01, "weak":"Port Hack / DDoS"},
		{"id":1, "name":"FIREWALL", "kr":"방화벽", "hp":340000.0, "def":0.06, "weak":"DDoS / Bypass"},
		{"id":2, "name":"SECURITY PROCESS", "kr":"보안 프로세스", "hp":390000.0, "def":0.07, "weak":"Malware"},
		{"id":3, "name":"ENCRYPTION LAYER", "kr":"암호화 계층", "hp":470000.0, "def":0.09, "weak":"SQLi / Decrypt"},
		{"id":4, "name":"TRACE SYSTEM", "kr":"추적 시스템", "hp":520000.0, "def":0.10, "weak":"Rootkit"},
		{"id":5, "name":"HONEYPOT", "kr":"허니팟", "hp":580000.0, "def":0.10, "weak":"Backdoor"},
		{"id":6, "name":"IDS", "kr":"침입 탐지", "hp":650000.0, "def":0.12, "weak":"Rootkit"},
		{"id":7, "name":"IPS", "kr":"침입 방지", "hp":720000.0, "def":0.14, "weak":"Layer7 / Zero-Day"},
		{"id":8, "name":"AI DEFENDER", "kr":"AI 방어 시스템", "hp":820000.0, "def":0.15, "weak":"Logic Bomb"},
		{"id":9, "name":"CORE GATEWAY", "kr":"핵심 게이트웨이", "hp":940000.0, "def":0.16, "weak":"Root Exploit / Backdoor"},

		{"id":10, "name":"PACKET FILTER", "kr":"패킷 필터", "hp":1080000.0, "def":0.17, "weak":"DDoS / Flood"},
		{"id":11, "name":"AUTH SERVER", "kr":"인증 서버", "hp":1220000.0, "def":0.18, "weak":"Credential Attack"},
		{"id":12, "name":"DATA VAULT", "kr":"데이터 금고", "hp":1380000.0, "def":0.19, "weak":"SQLi / Backdoor"},
		{"id":13, "name":"LOG WATCHER", "kr":"로그 감시자", "hp":1540000.0, "def":0.20, "weak":"Rootkit"},
		{"id":14, "name":"VIRUS SCANNER", "kr":"백신 스캐너", "hp":1720000.0, "def":0.21, "weak":"Malware"},
		{"id":15, "name":"TRACE LOCK", "kr":"추적 잠금", "hp":1920000.0, "def":0.22, "weak":"Rootkit"},
		{"id":16, "name":"BACKUP CORE", "kr":"백업 코어", "hp":2140000.0, "def":0.23, "weak":"Backdoor"},
		{"id":17, "name":"ADMIN SHELL", "kr":"관리자 쉘", "hp":2380000.0, "def":0.24, "weak":"Privilege Escalation"},
		{"id":18, "name":"ROOT GATE", "kr":"루트 게이트", "hp":2650000.0, "def":0.25, "weak":"Root Exploit"},
		{"id":19, "name":"ERROR CORE", "kr":"에러 코어", "hp":3200000.0, "def":0.28, "weak":"All Skills / Burst"}
	]

func _build_ui() -> void:
	var bg: ColorRect = ColorRect.new()
	bg.color = Color(0.006, 0.010, 0.020)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	_make_rect(Vector2(12, 6), Vector2(316, 86), Color(0.012, 0.022, 0.040, 0.94))
	top_label = _make_label(Vector2(162, 11), Vector2(150, 20), 15, Color(0.86, 0.96, 1.0))

	rank_shield_icon = TextureRect.new()
	rank_shield_icon.position = Vector2(56, 8)
	rank_shield_icon.size = Vector2(24, 24)
	rank_shield_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rank_shield_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	add_child(rank_shield_icon)

	rank_title_label = Label.new()
	rank_title_label.position = Vector2(82, 10)
	rank_title_label.size = Vector2(74, 20)
	rank_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	rank_title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	rank_title_label.add_theme_font_size_override("font_size", 12)
	add_child(rank_title_label)
	level_line_label = _make_label(Vector2(74, 35), Vector2(226, 18), 16, Color(0.86, 0.96, 1.0))
	dps_line_label = _make_label(Vector2(74, 53), Vector2(220, 18), 14, Color(0.86, 0.96, 1.0))
	var avatar_icon: Label = _make_label(Vector2(24, 18), Vector2(38, 38), 22, Color(0.0, 1.0, 0.82))
	avatar_icon.text = "◉"
	avatar_name_label = _make_label(Vector2(74, 71), Vector2(220, 14), 12, Color(0.0, 1.0, 0.8))




	_make_rect(Vector2(340, 6), Vector2(258, 86), Color(0.012, 0.022, 0.040, 0.94))
	resource_label = _make_label(Vector2(356, 15), Vector2(224, 60), 14, Color(0.95, 0.92, 0.82))
	var menu_btn: Button = _make_button("☰", Vector2(612, 6), Vector2(94, 86))
	menu_btn.add_theme_font_size_override("font_size", 26)

	wave_label = _make_label(Vector2(18, 96), Vector2(690, 22), 13, Color(0.88, 0.96, 1.0))
	unlock_label = _make_label(Vector2(18, 118), Vector2(690, 20), 12, Color(0.65, 0.25, 1.0))
	boss_alert_label = _make_label(Vector2(18, 136), Vector2(690, 20), 13, Color(1.0, 0.16, 0.22))
	boss_alert_label.text = ""
	boss_alert_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	wave_visual = preload("res://scripts/WaveVisual.gd").new()
	wave_visual.position = Vector2(14, 140)
	wave_visual.size = Vector2(692, 360)
	add_child(wave_visual)

	var skill_y: int = 506
	btn_ddos = _make_button("☠ DDOS\nREADY", Vector2(14, skill_y), Vector2(108, 48))
	btn_sql = _make_button("◆ SQLi\nREADY", Vector2(128, skill_y), Vector2(108, 48))
	btn_malware = _make_button("☣ Malware\nREADY", Vector2(242, skill_y), Vector2(108, 48))
	btn_rootkit = _make_button("⚿ Rootkit\nREADY", Vector2(356, skill_y), Vector2(108, 48))
	btn_backdoor = _make_button("▣ Backdoor\nREADY", Vector2(470, skill_y), Vector2(108, 48))
	btn_auto_toggle = _make_button("⚔ AUTO\nOFF", Vector2(584, skill_y), Vector2(122, 48))
	btn_auto_toggle.pressed.connect(_show_auto_popup)
	btn_ddos.pressed.connect(func(): _use_skill("ddos"))
	btn_sql.pressed.connect(func(): _use_skill("sql"))
	btn_malware.pressed.connect(func(): _use_skill("malware"))
	btn_rootkit.pressed.connect(func(): _use_skill("rootkit"))
	btn_backdoor.pressed.connect(func(): _use_skill("backdoor"))

	_make_rect(Vector2(14, 560), Vector2(398, 128), Color(0.010, 0.025, 0.043, 0.96))
	var chat_title: Label = _make_label(Vector2(28, 566), Vector2(360, 20), 13, Color(0.60, 0.85, 1.0))
	chat_title.text = "월드     길드     파티     시스템"
	chat_plain_label = _make_rich(Vector2(28, 588), Vector2(368, 52))
	chat_plain_label.bbcode_enabled = true
	chat_plain_label.scroll_active = false
	chat_plain_label.add_theme_font_size_override("normal_font_size", 11)

	chat_input = LineEdit.new()
	chat_input.position = Vector2(28, 648)
	chat_input.size = Vector2(292, 28)
	chat_input.placeholder_text = "메시지를 입력하세요..."
	chat_input.add_theme_font_size_override("font_size", 13)
	add_child(chat_input)
	var send_btn: Button = _make_button("전송", Vector2(326, 648), Vector2(70, 28))
	send_btn.pressed.connect(_send_player_chat)
	chat_input.text_submitted.connect(func(_text): _send_player_chat())

	var menus: Array = ["후드 해커", "🎒 인벤토리", "☠ HACK", "◎ 네트워크", "🛡 길드"]
	for i in range(menus.size()):
		var b: Button = _make_button(menus[i], Vector2(14 + i * 140, 706), Vector2(132, 42))
		if menus[i].contains("HACK"):
			b.add_theme_font_size_override("font_size", 16)

	_make_rect(Vector2(420, 554), Vector2(286, 134), Color(0.010, 0.025, 0.043, 0.92))

	var side_buttons: Array = ["⚔ 공격속도
Lv.1 +10%", "✦ 치명타
Lv.1 +12%", "🛡 방화벽
Lv.1 +15%", "⚡ 스킬증폭
Lv.1 +15%", "◆ 자원획득
Lv.1 +10%"]
	btn_packet_upgrade = _make_button("⚙ 능력치", Vector2(426, 560), Vector2(126, 36))
	btn_packet_upgrade.pressed.connect(_show_stats_popup)

	for i in range(side_buttons.size()):
		var sx: int = 562 if i % 2 == 0 else 426
		var sy: int = 560 + int((i + 1) / 2) * 42
		_make_button(side_buttons[i], Vector2(sx, sy), Vector2(126, 36))

	exp_bar_bg = _make_rect(Vector2(14, 760), Vector2(692, 8), Color(0.025, 0.025, 0.050, 0.95))
	exp_bar_fill = _make_rect(Vector2(14, 760), Vector2(0, 8), Color(0.65, 0.25, 1.0, 0.95))
	exp_bar_label = _make_label(Vector2(14, 744), Vector2(692, 16), 11, Color(0.86, 0.76, 1.0))
	exp_bar_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	btn_lv = _make_button("Lv60000", Vector2(14, 782), Vector2(82, 28))
	btn_force_sigma = _make_button("한계돌파", Vector2(102, 782), Vector2(76, 28))
	btn_anon = _make_button("ANON", Vector2(184, 782), Vector2(66, 28))
	btn_next_stage = _make_button("Next", Vector2(256, 782), Vector2(58, 28))
	btn_next_wave = _make_button("Wave+", Vector2(320, 782), Vector2(68, 28))
	btn_speed = _make_button("x5", Vector2(394, 782), Vector2(48, 28))
	btn_reset = _make_button("Reset", Vector2(448, 782), Vector2(70, 28))
	btn_ad_auto = _make_button("AD 30m", Vector2(526, 782), Vector2(78, 28))
	var dev_label: Label = _make_label(Vector2(610, 782), Vector2(100, 24), 11, Color(1.0, 0.75, 0.2))
	dev_label.text = "DEV TEST"

	btn_lv.pressed.connect(_dev_set_level_60000)
	btn_force_sigma.pressed.connect(_dev_force_sigma)
	btn_anon.pressed.connect(_equip_anonymous)
	btn_next_stage.pressed.connect(_dev_next_stage)
	btn_next_wave.pressed.connect(_dev_next_wave)
	btn_speed.pressed.connect(_dev_toggle_speed)
	btn_reset.pressed.connect(_dev_reset_level)
	if btn_ad_auto != null:
		btn_ad_auto.pressed.connect(_watch_ad_for_auto)

	
	auto_popup_panel = Panel.new()
	auto_popup_panel.position = Vector2(52, 122)
	auto_popup_panel.size = Vector2(616, 438)
	auto_popup_panel.visible = false
	add_child(auto_popup_panel)

	var popup_style: StyleBoxFlat = StyleBoxFlat.new()
	popup_style.bg_color = Color(0.010, 0.018, 0.034, 0.97)
	popup_style.border_color = Color(0.35, 0.85, 1.0, 0.85)
	popup_style.set_border_width_all(2)
	popup_style.set_corner_radius_all(8)
	auto_popup_panel.add_theme_stylebox_override("panel", popup_style)

	auto_popup_text = RichTextLabel.new()
	auto_popup_text.position = Vector2(18, 16)
	auto_popup_text.size = Vector2(580, 346)
	auto_popup_text.bbcode_enabled = true
	auto_popup_text.scroll_active = true
	auto_popup_text.add_theme_font_size_override("normal_font_size", 12)
	auto_popup_panel.add_child(auto_popup_text)

	var auto_popup_close: Button = Button.new()
	auto_popup_close.position = Vector2(400, 376)
	auto_popup_close.size = Vector2(88, 36)
	auto_popup_close.text = "닫기"
	auto_popup_close.pressed.connect(_hide_auto_popup)
	auto_popup_panel.add_child(auto_popup_close)

	var auto_popup_ad: Button = Button.new()
	auto_popup_ad.position = Vector2(498, 376)
	auto_popup_ad.size = Vector2(96, 36)
	auto_popup_ad.text = "AD 30m"
	auto_popup_ad.pressed.connect(_watch_ad_for_auto)
	auto_popup_panel.add_child(auto_popup_ad)

	stats_popup_panel = Panel.new()
	stats_popup_panel.position = Vector2(52, 132)
	stats_popup_panel.size = Vector2(616, 408)
	stats_popup_panel.visible = false
	add_child(stats_popup_panel)

	var stats_style: StyleBoxFlat = StyleBoxFlat.new()
	stats_style.bg_color = Color(0.010, 0.018, 0.034, 0.97)
	stats_style.border_color = Color(0.65, 0.25, 1.0, 0.85)
	stats_style.set_border_width_all(2)
	stats_style.set_corner_radius_all(8)
	stats_popup_panel.add_theme_stylebox_override("panel", stats_style)

	stats_popup_text = RichTextLabel.new()
	stats_popup_text.position = Vector2(18, 16)
	stats_popup_text.size = Vector2(580, 178)
	stats_popup_text.bbcode_enabled = true
	stats_popup_text.scroll_active = false
	stats_popup_text.add_theme_font_size_override("normal_font_size", 12)
	stats_popup_panel.add_child(stats_popup_text)

	btn_stat_atk = Button.new()
	btn_stat_atk.position = Vector2(22, 214)
	btn_stat_atk.size = Vector2(270, 38)
	btn_stat_atk.pressed.connect(func(): _upgrade_stat("atk"))
	stats_popup_panel.add_child(btn_stat_atk)

	btn_stat_speed = Button.new()
	btn_stat_speed.position = Vector2(322, 214)
	btn_stat_speed.size = Vector2(270, 38)
	btn_stat_speed.pressed.connect(func(): _upgrade_stat("speed"))
	stats_popup_panel.add_child(btn_stat_speed)

	btn_stat_crit = Button.new()
	btn_stat_crit.position = Vector2(22, 264)
	btn_stat_crit.size = Vector2(270, 38)
	btn_stat_crit.pressed.connect(func(): _upgrade_stat("crit"))
	stats_popup_panel.add_child(btn_stat_crit)

	btn_stat_firewall = Button.new()
	btn_stat_firewall.position = Vector2(322, 264)
	btn_stat_firewall.size = Vector2(270, 38)
	btn_stat_firewall.pressed.connect(func(): _upgrade_stat("firewall"))
	stats_popup_panel.add_child(btn_stat_firewall)

	var stats_close: Button = Button.new()
	stats_close.position = Vector2(498, 342)
	stats_close.size = Vector2(96, 36)
	stats_close.text = "닫기"
	stats_close.pressed.connect(_hide_stats_popup)
	stats_popup_panel.add_child(stats_close)


	battle_feed = _make_rich(Vector2(0, 0), Vector2(1, 1))
	battle_feed.visible = false

func _make_rect(pos: Vector2, sz: Vector2, color: Color) -> ColorRect:
	var r: ColorRect = ColorRect.new()
	r.position = pos
	r.size = sz
	r.color = color
	add_child(r)
	return r

func _make_label(pos: Vector2, sz: Vector2, font_size: int, color: Color) -> Label:
	var l: Label = Label.new()
	l.position = pos
	l.size = sz
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(l)
	return l

func _make_button(text: String, pos: Vector2, sz: Vector2) -> Button:
	var b: Button = Button.new()
	b.text = text
	b.position = pos
	b.size = sz
	b.add_theme_font_size_override("font_size", 12)
	add_child(b)
	return b

func _make_rich(pos: Vector2, sz: Vector2) -> RichTextLabel:
	var r: RichTextLabel = RichTextLabel.new()
	r.position = pos
	r.size = sz
	r.bbcode_enabled = true
	r.scroll_active = false
	add_child(r)
	return r


func _wave_hp_multiplier() -> float:
	# A/B는 보는 맛을 위해 시원하게, C부터 상승.
	if wave_index <= 0:
		return 0.70
	elif wave_index == 1:
		return 1.25
	elif wave_index == 2:
		return 2.25
	elif wave_index == 3:
		return 4.0
	return 4.0 * pow(1.62, float(wave_index - 3))


func _stage_hp_multiplier() -> float:
	var m: float = 0.85 + float(stage_index) * 0.09
	if _is_boss_stage():
		m *= 3.2
	return m


func _scaled_stage_hp(base_hp: float) -> float:
	return base_hp * _wave_hp_multiplier() * _stage_hp_multiplier()

func _start_stage(idx: int) -> void:
	stage_index = idx
	var data: Dictionary = stages[stage_index]
	var wave_mul: float = 1.0 + wave_index * 0.55
	var stage_mul: float = 1.0 + stage_index * 0.08
	max_integrity = _scaled_stage_hp(float(data["hp"]))
	current_integrity = max_integrity
	_start_boss_timer()
	_feed("Wave %s-%02d %s 침투 시작" % [_wave_letter(wave_index), stage_index + 1, data["kr"]])


	if _is_boss_stage():
		last_unlock_message = "ERROR CODE 0xB055: BOSS CORE DETECTED"

func _update_auto_timer(delta: float) -> void:
	if auto_enabled and auto_remaining > 0.0:
		auto_remaining = max(0.0, auto_remaining - delta)
		if auto_remaining <= 0.0:
			auto_enabled = false
			auto_skill_timer = 0.0
			_feed("AUTO SKILL 종료")


func _show_auto_popup() -> void:
	if auto_popup_panel == null or auto_popup_text == null:
		return

	auto_popup_panel.visible = true
	auto_popup_panel.move_to_front()

	var state_text: String = "OFF"
	if auto_enabled:
		state_text = "ON  " + _format_auto_time()

	auto_popup_text.clear()
	auto_popup_text.append_text(
		"[center][color=#66f7ff][b]AUTO HACKING / SKILL GUIDE[/b][/color][/center]
" +
		"[color=#ffd34a]현재 AUTO:[/color] " + state_text + "   [color=#9eff70]기본 공격은 OFF여도 진행[/color]

" +

		"[color=#00ff99][b]☠ DDOS[/b][/color]  공격속도형 / 지속 타격
" +
		"  - 패킷 공격량 증가, 빠르게 여러 번 깎는 안정형

" +

		"[color=#4ddcff][b]◆ SQLi[/b][/color]  방어무시형 / 약점 침투
" +
		"  - 암호화/DB 계열에 강함, 방어 높은 적에게 효율 상승

" +

		"[color=#c45cff][b]☣ Malware[/b][/color]  공격력 증폭형 / 감염
" +
		"  - 일정 시간 공격력 상승, 보안 프로세스/백신 계열에 강함

" +

		"[color=#ffd34a][b]⚿ Rootkit[/b][/color]  치명타형 / 추적 회피
" +
		"  - 순간 폭딜 확률 증가, IDS/IPS/Trace 계열에 강함

" +

		"[color=#ff8a3d][b]▣ Backdoor[/b][/color]  보스/코어 침투형
" +
		"  - 보스전과 Gateway/Core 계열에 강함, 큰 HP 대상 효율 상승

" +

		"[color=#66f7ff][b]⚔ AUTO[/b][/color]  자동 스킬 사용권
" +
		"  - 광고 보상으로 30분 ON, READY 스킬 자동 사용
"
	)

func _hide_auto_popup() -> void:
	if auto_popup_panel != null:
		auto_popup_panel.visible = false

func _toggle_auto() -> void:
	if auto_enabled:
		auto_enabled = false
		auto_skill_timer = 0.0
		_feed("AUTO SKILL OFF")
	else:
		if auto_remaining <= 0.0:
			_feed("자동 스킬은 광고 보상 필요: AD 30m")
			return
		auto_enabled = true
		auto_skill_timer = 0.0
		_feed("AUTO SKILL ON")

func _watch_ad_for_auto() -> void:
	# MVP 테스트용: 실제 광고 SDK 연동 전 임시 버튼
	auto_remaining = 30.0 * 60.0
	auto_enabled = true
	auto_skill_timer = 0.0
	_feed("광고 보상: AUTO SKILL 30분 ON")

func _format_auto_time() -> String:
	if auto_remaining <= 0.0:
		return "OFF"
	var m: int = int(auto_remaining) / 60
	var s: int = int(auto_remaining) % 60
	return "%02d:%02d" % [m, s]


func _update_auto_skills(delta: float) -> void:
	if not auto_enabled:
		return
	auto_skill_timer += delta
	if auto_skill_timer < auto_skill_interval:
		return
	auto_skill_timer = 0.0

	var skill: String = _choose_auto_skill()
	if skill != "":
		_use_skill(skill)

func _choose_auto_skill() -> String:
	var data: Dictionary = stages[stage_index]
	var sid: int = int(data["id"])

	var priority: Array = []
	match sid:
		1:
			priority = ["ddos", "sql", "malware", "rootkit", "backdoor"]
		3:
			priority = ["sql", "backdoor", "ddos", "malware", "rootkit"]
		2, 8:
			priority = ["malware", "rootkit", "sql", "ddos", "backdoor"]
		4, 6, 7:
			priority = ["rootkit", "ddos", "malware", "sql", "backdoor"]
		5, 9:
			priority = ["backdoor", "rootkit", "sql", "ddos", "malware"]
		_:
			priority = ["ddos", "sql", "malware", "rootkit", "backdoor"]

	for s in priority:
		if skill_cd[s] <= 0.0:
			return s
	return ""


func _is_boss_stage() -> bool:
	return stage_index == stages.size() - 1

func _start_boss_timer() -> void:
	if _is_boss_stage():
		boss_active = true
		boss_timer = boss_time_limit + _firewall_bonus_time()
		_feed("ERROR CODE: BOSS SECURITY CORE 출현 / 60초 제한 / FINAL NODE")
	else:
		boss_active = false
		boss_timer = boss_time_limit

func _update_boss_timer(delta: float) -> void:
	if not boss_active:
		return
	if current_integrity <= 0.0:
		return

	boss_timer = max(0.0, boss_timer - delta)
	if boss_timer <= 0.0:
		_boss_defeat()

func _boss_defeat() -> void:
	boss_failed_count += 1
	boss_active = false
	_feed("패배: 제한 시간 초과 / 보스 보안 코어 복구")
	_start_stage(stage_index)

func _format_boss_time() -> String:
	var sec: int = max(0, int(ceil(boss_timer)))
	return "%02d:%02d" % [sec / 60, sec % 60]

func _update_auto_attack(delta: float) -> void:
	# 기본 해킹 공격은 AUTO OFF여도 항상 진행됩니다.
	# AUTO는 "자동 스킬 사용" 권한으로만 사용합니다.
	attack_timer += delta * speed_multiplier * _attack_speed_multiplier()
	if attack_timer < attack_tick:
		return
	attack_timer = 0.0
	var data: Dictionary = stages[stage_index]
	var damage: float = _get_dps() * _get_skill_multiplier(data) * attack_tick
	damage *= max(0.1, 1.0 - data["def"])
	if critical_level > 0 and randf() < _critical_chance():
		damage *= _critical_damage_multiplier()
		_feed("CRITICAL HIT x%.2f" % _critical_damage_multiplier())
	current_integrity -= damage
	if current_integrity <= 0.0:
		current_integrity = 0.0
		_clear_stage()


func _stage_reward_bitcoin() -> int:
	# 초반에도 강화가 굴러가도록 보상 상향.
	var base: float = 1450.0 + float(stage_index + 1) * 393.0
	var wave_mul: float = 1.0 + float(wave_index) * 0.95
	var boss_mul: float = 7.5 if _is_boss_stage() else 1.0
	var tier_bonus: float = 1.0 + float(sigma_level) * 0.18
	var noise: int = ((wave_index + 3) * 193 + (stage_index + 5) * 89 + level * 11) % 1739
	return int(base * wave_mul * boss_mul * tier_bonus) + noise


func _stage_reward_crystal() -> int:
	var base: int = 28 + stage_index * 7 + wave_index * 13
	var boss_bonus: int = 210 if _is_boss_stage() else 0
	var noise: int = ((wave_index + 1) * 19 + (stage_index + 2) * 29 + level) % 79
	return base + boss_bonus + noise


func _stage_reward_token() -> int:
	var base: int = 12 + stage_index * 3 + wave_index * 7
	var boss_bonus: int = 84 if _is_boss_stage() else 0
	var noise: int = ((wave_index + 4) * 13 + (stage_index + 1) * 17 + level) % 37
	return base + boss_bonus + noise



func _recommended_wave_for_tier() -> int:
	# 고등급이 낮은 웨이브에서 60000까지 빨리 찍는 문제 방지.
	# 0=LV는 A부터 가능, Z는 B 이상, Sigma는 D 이상, Omega는 F 이상, ???는 H 이상 권장.
	if sigma_level <= 0:
		return 0
	elif sigma_level == 1:
		return 1
	elif sigma_level == 2:
		return 3
	elif sigma_level == 3:
		return 5
	return 7

func _exp_farm_multiplier() -> float:
	var recommended: int = _recommended_wave_for_tier()
	if wave_index >= recommended:
		return 1.0

	var diff: int = recommended - wave_index
	if diff == 1:
		return 0.35
	elif diff == 2:
		return 0.12
	return 0.04

func _stage_exp_reward() -> float:
	var base: float = 650.0 + float(stage_index + 1) * 175.0
	var wave_mul_exp: float = 1.0 + float(wave_index) * 0.42
	var boss_mul_exp: float = 4.5 if _is_boss_stage() else 1.0
	return base * wave_mul_exp * boss_mul_exp * _exp_farm_multiplier()


func _grant_stage_rewards() -> void:
	var rb: int = _stage_reward_bitcoin()
	var rc: int = _stage_reward_crystal()
	var rt: int = _stage_reward_token()

	bitcoin += rb
	crystal += rc
	token += rt

	var exp_gain: float = _stage_exp_reward()
	_gain_exp(exp_gain)

	_feed("보상 획득: ₿ %s / ◆ %s / ▣ %s / EXP %s" % [_num_detail(rb), _num_detail(rc), _num_detail(rt), _num_detail(exp_gain)])

func _clear_stage() -> void:
	_grant_stage_rewards()
	var data: Dictionary = stages[stage_index]
	_feed(data["kr"] + " 클리어")
	stage_index += 1
	if stage_index >= stages.size():
		_clear_wave()
	else:
		_start_stage(stage_index)

func _clear_wave() -> void:
	boss_active = false
	_feed("ROOT ACCESS GRANTED")
	var wave_bonus_b: int = 7200 + wave_index * 2317 + ((level + wave_index * 19) % 877)
	var wave_bonus_c: int = 260 + wave_index * 61 + ((level + 13) % 43)
	var wave_bonus_t: int = 34 + wave_index * 11 + ((level + 7) % 19)
	bitcoin += wave_bonus_b
	crystal += wave_bonus_c
	token += wave_bonus_t
	_feed("웨이브 클리어 보너스: ₿ %s / ◆ %s / ▣ %s" % [_num_detail(wave_bonus_b), _num_detail(wave_bonus_c), _num_detail(wave_bonus_t)])
	wave_index += 1
	stage_index = 0
	last_unlock_message = "NEXT WAVE %s UNLOCKED" % _wave_letter(wave_index)
	_start_stage(0)

func _gain_exp(amount: float) -> void:
	if level >= max_level:
		level = max_level
		current_exp = required_exp
		return

	current_exp += amount
	while current_exp >= required_exp and level < max_level:
		current_exp -= required_exp
		level += 1
		required_exp = _calc_required_exp(level)

	if level >= max_level:
		level = max_level
		current_exp = required_exp


func _calc_required_exp(lv: int) -> float:
	return 1000.0 + float(lv) * 12.0

func _get_exp_percent() -> float:
	if required_exp <= 0.0:
		return 0.0
	return clamp(current_exp / required_exp, 0.0, 1.0)



func _packet_upgrade_cost() -> int:
	var base_cost: float = 520.0 * pow(1.105, float(packet_attack_level))
	var noise: int = ((packet_attack_level + 5) * 71) % 337
	return int(base_cost) + noise


func _packet_attack_multiplier() -> float:
	# 방치형 핵심 성장축: 재화로 패킷 공격력 강화.
	return 1.0 + float(packet_attack_level) * 0.075

func _packet_upgrade_text() -> String:
	return "⚡ 강화\n₿ " + _num_detail(_packet_upgrade_cost())

func _upgrade_packet_attack() -> void:
	var cost: int = _packet_upgrade_cost()
	if bitcoin < cost:
		_feed("패킷 공격력 강화 실패: 비트코인 부족 / 필요 ₿ %s" % _num_detail(cost))
		return

	bitcoin -= cost
	packet_attack_level += 1
	base_dps += 1173.0 + float((packet_attack_level * 37) % 911)
	_feed("패킷 공격력 강화 +1 → Lv.%d / 공격력 x%.2f" % [packet_attack_level, _packet_attack_multiplier()])
	_save_game()


func _stat_cost(kind: String) -> int:
	var lv: int = 0
	var base: float = 520.0
	if kind == "atk":
		lv = packet_attack_level
		base = 520.0
	elif kind == "speed":
		lv = attack_speed_level
		base = 680.0
	elif kind == "crit":
		lv = critical_level
		base = 780.0
	elif kind == "firewall":
		lv = firewall_level
		base = 620.0

	# 초반 강화는 싸게, 중후반부터 상승.
	var noise: int = ((lv + 4) * 71 + kind.length() * 37) % 337
	return int(base * pow(1.105, float(lv))) + noise


func _attack_speed_multiplier() -> float:
	return 1.0 + float(attack_speed_level) * 0.025

func _critical_chance() -> float:
	return min(0.65, float(critical_level) * 0.006)

func _critical_damage_multiplier() -> float:
	return 1.5 + float(critical_level) * 0.015

func _firewall_bonus_time() -> float:
	return float(firewall_level) * 0.75

func _stat_level(kind: String) -> int:
	if kind == "atk":
		return packet_attack_level
	elif kind == "speed":
		return attack_speed_level
	elif kind == "crit":
		return critical_level
	elif kind == "firewall":
		return firewall_level
	return 0

func _show_stats_popup() -> void:
	if stats_popup_panel == null or stats_popup_text == null:
		return
	if auto_popup_panel != null:
		auto_popup_panel.visible = false

	stats_popup_panel.visible = true
	stats_popup_panel.move_to_front()
	_refresh_stats_popup()

func _hide_stats_popup() -> void:
	if stats_popup_panel != null:
		stats_popup_panel.visible = false

func _refresh_stats_popup() -> void:
	if stats_popup_text == null:
		return

	stats_popup_text.clear()
	stats_popup_text.append_text(
		"[center][color=#c45cff][b]능력치 강화[/b][/color][/center]\n\n" +
		"[color=#ffd34a]보유 비트코인:[/color] ₿ " + _num_detail(bitcoin) + "\n" +
		"[color=#66f7ff]웨이브 보상 → 능력치 강화 → 보스 돌파[/color]\n\n" +
		"공격력 강화: Lv." + str(packet_attack_level) + " / DPS x" + "%.2f" % _packet_attack_multiplier() + "\n" +
		"공격속도 강화: Lv." + str(attack_speed_level) + " / 속도 x" + "%.2f" % _attack_speed_multiplier() + "\n" +
		"치명타 강화: Lv." + str(critical_level) + " / 확률 " + "%.1f%%" % (_critical_chance() * 100.0) + "\n" +
		"방화벽 강화: Lv." + str(firewall_level) + " / 보스 제한 +" + "%.1fs" % _firewall_bonus_time() + "\n"
	)

	if btn_stat_atk != null:
		btn_stat_atk.text = "⚡ 공격력 강화 Lv.%d  ₿ %s" % [packet_attack_level, _num_detail(_stat_cost("atk"))]
	if btn_stat_speed != null:
		btn_stat_speed.text = "⏱ 공격속도 강화 Lv.%d  ₿ %s" % [attack_speed_level, _num_detail(_stat_cost("speed"))]
	if btn_stat_crit != null:
		btn_stat_crit.text = "✦ 치명타 강화 Lv.%d  ₿ %s" % [critical_level, _num_detail(_stat_cost("crit"))]
	if btn_stat_firewall != null:
		btn_stat_firewall.text = "🛡 방화벽 강화 Lv.%d  ₿ %s" % [firewall_level, _num_detail(_stat_cost("firewall"))]

func _upgrade_stat(kind: String) -> void:
	var cost: int = _stat_cost(kind)
	if bitcoin < cost:
		_feed("능력치 강화 실패: 비트코인 부족 / 필요 ₿ %s" % _num_detail(cost))
		return

	bitcoin -= cost

	if kind == "atk":
		packet_attack_level += 1
		base_dps += 1173.0 + float((packet_attack_level * 37) % 911)
		_feed("공격력 강화 +1 → Lv.%d / DPS x%.2f" % [packet_attack_level, _packet_attack_multiplier()])
	elif kind == "speed":
		attack_speed_level += 1
		_feed("공격속도 강화 +1 → Lv.%d / 속도 x%.2f" % [attack_speed_level, _attack_speed_multiplier()])
	elif kind == "crit":
		critical_level += 1
		_feed("치명타 강화 +1 → Lv.%d / 확률 %.1f%%" % [critical_level, _critical_chance() * 100.0])
	elif kind == "firewall":
		firewall_level += 1
		_feed("방화벽 강화 +1 → Lv.%d / 보스 제한 +%.1fs" % [firewall_level, _firewall_bonus_time()])

	_refresh_stats_popup()
	_save_game()

func _avatar_power_multiplier() -> float:
	if avatar_grade == "Anonymous Mask":
		return 3.0
	return 1.0


func _tier_power_multiplier() -> float:
	if sigma_level <= 0:
		return 1.0
	elif sigma_level == 1:
		return 2.0
	elif sigma_level == 2:
		return 4.0
	elif sigma_level == 3:
		return 8.0
	return 20.0


func _total_power_multiplier() -> float:
	return _avatar_power_multiplier() * _tier_power_multiplier()

func _power_tag_text() -> String:
	var total: float = _total_power_multiplier()
	if total <= 1.0:
		return ""
	return "  x%.1f" % total

func _get_dps() -> float:
	var dps: float = base_dps
	dps *= _avatar_power_multiplier()
	dps *= _tier_power_multiplier()
	return dps


func _get_skill_multiplier(data: Dictionary) -> float:
	var mul: float = 1.0
	if skill_active["ddos"] > 0.0:
		mul += 1.0
	if skill_active["sql"] > 0.0:
		mul += 0.8 if [1, 3, 9].has(int(data["id"])) else 0.25
	if skill_active["malware"] > 0.0:
		mul += 0.55 if [2, 8].has(int(data["id"])) else 0.25
	if skill_active["rootkit"] > 0.0:
		mul += 0.9 if [4, 6, 7].has(int(data["id"])) else 0.2
	if skill_active["backdoor"] > 0.0:
		mul += 0.7 if [5, 9].has(int(data["id"])) else 0.25
	return mul

func _use_skill(skill: String) -> void:
	if skill_cd[skill] > 0.0:
		return

	var auto_tag: String = "[AUTO] " if auto_enabled else ""

	if skill == "ddos":
		skill_active[skill] = 10.0
		skill_cd[skill] = 20.0
		_feed(auto_tag + "DDOS 패킷 폭주")
	elif skill == "sql":
		skill_active[skill] = 8.0
		skill_cd[skill] = 18.0
		_feed(auto_tag + "SQL Injection 실행")
	elif skill == "malware":
		skill_active[skill] = 9.0
		skill_cd[skill] = 22.0
		_feed(auto_tag + "Malware Deploy")
	elif skill == "rootkit":
		skill_active[skill] = 8.0
		skill_cd[skill] = 24.0
		_feed(auto_tag + "Rootkit 탐지 회피")
	elif skill == "backdoor":
		skill_active[skill] = 10.0
		skill_cd[skill] = 26.0
		_feed(auto_tag + "Backdoor 설치")

func _update_skills(delta: float) -> void:
	for k in skill_cd.keys():
		if skill_cd[k] > 0.0:
			skill_cd[k] = max(0.0, skill_cd[k] - delta)
		if skill_active[k] > 0.0:
			skill_active[k] = max(0.0, skill_active[k] - delta)

func _update_fake_chat(delta: float) -> void:
	chat_timer += delta
	if chat_timer >= 3.5:
		chat_timer = 0.0
		_push_chat(fake_chats[randi() % fake_chats.size()])

func _send_player_chat() -> void:
	var msg: String = chat_input.text.strip_edges()
	if msg == "":
		return
	_push_chat("[JIHANTEST] " + msg)
	chat_input.text = ""


func _bb(text: String) -> String:
	return text.replace("[", "").replace("]", "")

func _format_chat_line(msg: String) -> String:
	var rank_text: String = _rank_title_text()
	var rank_color: String = _rank_chat_color_hex()
	var shield_text: String = _rank_chat_icon_bbcode()

	# Player chat: original format is [JIHANTEST] body
	if msg.begins_with("[" + player_name + "]"):
		var body: String = msg.substr(player_name.length() + 2).strip_edges()
		body = _bb(body)
		if rank_text != "":
			return shield_text + "[color=" + rank_color + "]" + rank_text + " " + player_name + "[/color] " + body
		return "[color=" + rank_color + "]" + player_name + "[/color] " + body

	# Generic chat lines like [ZeroDay] message
	if msg.begins_with("["):
		var end_idx: int = msg.find("]")
		if end_idx > 0:
			var nick: String = msg.substr(1, end_idx - 1)
			var body2: String = msg.substr(end_idx + 1).strip_edges()
			return "[color=#64E8FF]" + _bb(nick) + "[/color] " + _bb(body2)

	return _bb(msg)


func _push_chat(msg: String) -> void:
	chat_lines.append(msg)
	if chat_lines.size() > 3:
		chat_lines.pop_front()

	var text: String = ""
	for line in chat_lines:
		text += _format_chat_line(str(line)) + "
"

	chat_plain_label.clear()
	chat_plain_label.append_text(text)

func _equip_anonymous() -> void:
	avatar_grade = "Anonymous Mask"
	_feed("ANONYMOUS MASK 장착: 공격력 x3.0")

func _sigma_ascend() -> void:
	if level < max_level:
		_feed("한계돌파 조건: 현재 등급 60000 필요")
		return

	var before_name: String = _tier_name(sigma_level)
	sigma_level += 1
	level = 1
	current_exp = 0.0
	required_exp = _calc_required_exp(level)
	# base_dps는 유지, 한계돌파 배율은 _tier_power_multiplier()에서 처리

	var after_name: String = _tier_name(sigma_level)
	_feed("한계돌파: %s 60000 → %s 1 / 공격력 배율 x%.1f" % [before_name, after_name, _tier_power_multiplier()])
	_save_game()



func _rank_title_text() -> String:
	if weekly_rank == 1:
		return "RANK 1"
	elif weekly_rank == 2:
		return "RANK 2"
	elif weekly_rank == 3:
		return "RANK 3"
	elif weekly_rank >= 4 and weekly_rank <= 10:
		return "TOP10"
	return ""

func _rank_shield_path() -> String:
	if weekly_rank == 1:
		return "res://assets/rank/rank1_gold.png"
	elif weekly_rank == 2:
		return "res://assets/rank/rank2_red.png"
	elif weekly_rank == 3:
		return "res://assets/rank/rank3_blue.png"
	elif weekly_rank >= 4 and weekly_rank <= 10:
		return "res://assets/rank/top10_white.png"
	return ""

func _rank_title_text_color() -> Color:
	if weekly_rank == 1:
		return Color(1.0, 0.86, 0.20)
	elif weekly_rank == 2:
		return Color(1.0, 0.32, 0.34)
	elif weekly_rank == 3:
		return Color(0.35, 0.92, 1.0)
	elif weekly_rank >= 4 and weekly_rank <= 10:
		return Color(1.0, 1.0, 1.0)
	return Color(0.86, 0.96, 1.0)

func _rank_chat_color_hex() -> String:
	if weekly_rank == 1:
		return "#FFD92F"
	elif weekly_rank == 2:
		return "#FF4D55"
	elif weekly_rank == 3:
		return "#50EFFF"
	elif weekly_rank >= 4 and weekly_rank <= 10:
		return "#FFFFFF"
	return "#DDF4FF"

func _rank_chat_icon_bbcode() -> String:
	var shield_path: String = _rank_shield_path()
	if shield_path == "":
		return ""
	return "[img=18x18]" + shield_path + "[/img] "


func _update_rank_title_badge() -> void:
	if rank_shield_icon == null or rank_title_label == null:
		return

	var title_text: String = _rank_title_text()
	var shield_path: String = _rank_shield_path()

	if title_text == "" or shield_path == "":
		rank_shield_icon.visible = false
		rank_title_label.visible = false
		top_label.position = Vector2(74, 11)
		top_label.size.x = 220
		return

	rank_shield_icon.visible = true
	rank_title_label.visible = true
	rank_shield_icon.texture = load(shield_path)
	rank_title_label.text = title_text
	rank_title_label.add_theme_color_override("font_color", _rank_title_text_color())

	top_label.position = Vector2(162, 11)
	top_label.size.x = 150


func _tier_name(tier: int) -> String:
	if tier == 0:
		return "LV."
	elif tier == 1:
		return "제타"
	elif tier == 2:
		return "시그마"
	elif tier == 3:
		return "오메가"
	elif tier == 4:
		return "???"
	return "???"

func _tier_badge_path(tier: int) -> String:
	if tier == 1:
		return "res://assets/ui/tier_zeta.png"
	elif tier == 2:
		return "res://assets/ui/tier_sigma.png"
	elif tier == 3:
		return "res://assets/ui/tier_omega.png"
	elif tier == 4:
		return "res://assets/ui/tier_unknown.png"
	return ""

func _tier_display() -> String:
	if sigma_level <= 0:
		return "LV. " + str(level)
	elif sigma_level == 1:
		return "Z " + str(level)
	elif sigma_level == 2:
		return "Σ " + str(level)
	elif sigma_level == 3:
		return "Ω " + str(level)
	return "? " + str(level)


func _tier_color() -> Color:
	if sigma_level <= 0:
		return Color(0.86, 0.96, 1.0)
	elif sigma_level == 1:
		return Color(0.42, 1.0, 0.24) # 제타 연두
	elif sigma_level == 2:
		return Color(0.35, 0.82, 1.0) # 시그마 하늘색
	elif sigma_level == 3:
		return Color(1.0, 0.18, 0.18) # 오메가 빨강
	return Color(0.75, 0.40, 1.0)


func _can_transcend() -> bool:
	return level >= max_level


func _apply_visual_icons() -> void:
	pass

func _refresh_ui() -> void:
	var lv_text: String = _tier_display()

	var _exp_text: String = "EXP %.1f%%" % (_get_exp_percent() * 100.0)

	top_label.text = player_name
	_update_rank_title_badge()
	level_line_label.text = lv_text
	level_line_label.add_theme_color_override("font_color", _tier_color())
	dps_line_label.text = "⚡ " + _num_dps(_get_dps()) + _power_tag_text()
	dps_line_label.add_theme_color_override("font_color", Color(0.86, 0.96, 1.0))
	avatar_name_label.text = avatar_grade
	if avatar_grade == "Anonymous Mask":
		avatar_name_label.text = "Anonymous Mask  x3.0"
		avatar_name_label.add_theme_color_override("font_color", Color(0.65, 0.25, 1.0))
	else:
		avatar_name_label.add_theme_color_override("font_color", Color(0.0, 1.0, 0.8))

	resource_label.text = "₿ %s\n◆ %s\n▣ %s" % [_num_detail(bitcoin), _num_detail(crystal), _num_detail(token)]

	if exp_bar_bg != null and exp_bar_fill != null and exp_bar_label != null:
		var exp_percent: float = _get_exp_percent()
		exp_bar_label.text = "%.1f%%" % (exp_percent * 100.0)
		exp_bar_fill.size.x = 692.0 * exp_percent

	var p: float = 1.0 - (current_integrity / max_integrity)
	p = clamp(p, 0.0, 1.0)

	var world: Dictionary = worlds[min(wave_index, worlds.size() - 1)]
	var visual_data: Dictionary = stages[stage_index].duplicate()
	visual_data["wave_letter"] = _wave_letter(wave_index)
	visual_data["stage_number"] = stage_index + 1
	visual_data["world_name"] = world["name"]
	visual_data["core_name"] = world["core"]
	visual_data["current_hp"] = current_integrity
	visual_data["max_hp"] = max_integrity
	visual_data["is_boss"] = _is_boss_stage()
	visual_data["boss_time"] = boss_timer
	visual_data["boss_limit"] = boss_time_limit
	visual_data["tier_level"] = sigma_level
	visual_data["hp"] = current_integrity
	visual_data["max_hp"] = max_integrity
	wave_visual.set_stage(visual_data, p, avatar_grade == "Anonymous Mask", sigma_level > 0)

	wave_label.text = "현재: WAVE %s-%02d  |  %s  |  전투속도 x%.0f" % [_wave_letter(wave_index), stage_index + 1, world["name"], speed_multiplier]
	unlock_label.text = last_unlock_message
	if boss_alert_label != null:
		if _is_boss_stage():
			boss_alert_label.text = "⚠ ERROR CODE 0xB055  |  BOSS CORE  |  LIMIT " + _format_boss_time()
			boss_alert_label.add_theme_color_override("font_color", Color(1.0, 0.16, 0.22))
		else:
			boss_alert_label.text = ""

	btn_ddos.text = "☠ DDOS\n%s" % _cool_text("ddos")
	btn_sql.text = "◆ SQLi\n%s" % _cool_text("sql")
	btn_malware.text = "☣ Malware\n%s" % _cool_text("malware")
	btn_rootkit.text = "⚿ Rootkit\n%s" % _cool_text("rootkit")
	btn_backdoor.text = "▣ Backdoor\n%s" % _cool_text("backdoor")
	if btn_packet_upgrade != null:
		btn_packet_upgrade.text = "⚙ 능력치"
	if stats_popup_panel != null and stats_popup_panel.visible:
		_refresh_stats_popup()

	if btn_auto_toggle != null:
		if auto_enabled:
			btn_auto_toggle.text = "⚔ AUTO\n" + _format_auto_time()
		else:
			btn_auto_toggle.text = "⚔ AUTO\nOFF"





func _cool_text(skill: String) -> String:
	if skill_cd[skill] <= 0.0:
		return "READY"
	return "%.1fs" % skill_cd[skill]

func _dev_set_level_60000() -> void:
	level = max_level
	current_exp = required_exp
	_feed("DEV 60000 달성")

func _dev_force_sigma() -> void:
	level = max_level
	_sigma_ascend()

func _dev_next_stage() -> void:
	stage_index += 1
	if stage_index >= stages.size():
		_clear_wave()
	else:
		_start_stage(stage_index)

func _dev_next_wave() -> void:
	wave_index += 1
	stage_index = 0
	last_unlock_message = "DEV SKIP → WAVE %s UNLOCKED" % _wave_letter(wave_index)
	_start_stage(0)

func _dev_toggle_speed() -> void:
	if speed_multiplier < 5.0:
		speed_multiplier = 5.0
		btn_speed.text = "x1"
	else:
		speed_multiplier = 1.0
		btn_speed.text = "x5"

func _dev_reset_level() -> void:
	level = 1
	sigma_level = 0
	current_exp = 0.0
	required_exp = _calc_required_exp(level)
	avatar_grade = "Script Kiddie"
	base_dps = 124700.0
	wave_index = 0
	stage_index = 0
	auto_enabled = false
	auto_remaining = 0.0
	auto_skill_timer = 0.0
	_start_stage(0)
	_save_game()

func _feed(msg: String) -> void:
	if battle_feed != null:
		battle_feed.append_text("[color=#ff4d66]>[/color] %s\n" % msg)

func _wave_letter(i: int) -> String:
	var letters: String = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	if i >= 0 and i < letters.length():
		return letters.substr(i, 1)
	return "Z"

func _num(v) -> String:
	return _format_kr_compact(float(v))

func _num_dps(v) -> String:
	# DPS는 사장님 요청대로 단어 없이 아이콘 + 숫자만 표시.
	# 124700 -> 12만4700 처럼 하위 4자리까지 표시.
	return _format_kr_detailed(float(v))

func _num_detail(v) -> String:
	# 재화/주요 숫자는 하위 4자리까지 보이게 표시.
	return _format_kr_detailed(float(v))

func _format_kr_compact(value: float) -> String:
	var n: int = max(0, int(round(value)))
	var jo: int = n / 1000000000000
	var eok: int = (n % 1000000000000) / 100000000
	var man: int = (n % 100000000) / 10000
	var rest: int = n % 10000

	var parts: Array[String] = []
	if jo > 0:
		parts.append("%d조" % jo)
	if eok > 0:
		parts.append("%d억" % eok)
	if man > 0 and parts.size() < 2:
		parts.append("%d만" % man)
	if rest > 0 and parts.size() == 0:
		parts.append("%d" % rest)

	if parts.size() == 0:
		return "0"
	return " ".join(parts)

func _format_kr_detailed(value: float) -> String:
	var n: int = max(0, int(round(value)))
	var jo: int = n / 1000000000000
	var eok: int = (n % 1000000000000) / 100000000
	var man: int = (n % 100000000) / 10000
	var rest: int = n % 10000

	# 조 이상: 조 + 억 + 만까지 표시. 너무 길면 rest는 생략.
	if jo > 0:
		if eok > 0 and man > 0:
			return "%d조%d억%d만" % [jo, eok, man]
		if eok > 0:
			return "%d조%d억" % [jo, eok]
		return "%d조" % jo

	# 억 이상: 억 + 만 + 4자리 rest까지.
	if eok > 0:
		if man > 0 and rest > 0:
			return "%d억%d만%04d" % [eok, man, rest]
		if man > 0:
			return "%d억%d만" % [eok, man]
		if rest > 0:
			return "%d억%04d" % [eok, rest]
		return "%d억" % eok

	# 만 이상: 만 + 4자리 rest까지.
	if man > 0:
		if rest > 0:
			return "%d만%04d" % [man, rest]
		return "%d만0000" % man

	return str(n)


func _save_game() -> void:
	var data: Dictionary = {
		"level": level,
		"current_exp": current_exp,
		"required_exp": required_exp,
		"sigma_level": sigma_level,
		"avatar_grade": avatar_grade,
		"base_dps": base_dps,
		"packet_attack_level": packet_attack_level,
		"attack_speed_level": attack_speed_level,
		"critical_level": critical_level,
		"firewall_level": firewall_level,
		"bitcoin": bitcoin,
		"crystal": crystal,
		"token": token,
		"wave_index": wave_index,
		"stage_index": stage_index,
		"weekly_rank": weekly_rank,
		"auto_remaining": auto_remaining,
		"auto_enabled": auto_enabled,
		"boss_failed_count": boss_failed_count
	}
	var file: FileAccess = FileAccess.open("user://save.json", FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))

func _load_game() -> void:
	if not FileAccess.file_exists("user://save.json"):
		return
	var file: FileAccess = FileAccess.open("user://save.json", FileAccess.READ)
	if not file:
		return
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) == TYPE_DICTIONARY:
		level = int(parsed.get("level", level))
		current_exp = float(parsed.get("current_exp", current_exp))
		required_exp = float(parsed.get("required_exp", _calc_required_exp(level)))
		sigma_level = int(parsed.get("sigma_level", sigma_level))
		avatar_grade = str(parsed.get("avatar_grade", avatar_grade))
		base_dps = float(parsed.get("base_dps", base_dps))
		packet_attack_level = int(parsed.get("packet_attack_level", packet_attack_level))
		attack_speed_level = int(parsed.get("attack_speed_level", attack_speed_level))
		critical_level = int(parsed.get("critical_level", critical_level))
		firewall_level = int(parsed.get("firewall_level", firewall_level))
		bitcoin = float(parsed.get("bitcoin", bitcoin))
		crystal = int(parsed.get("crystal", crystal))
		token = int(parsed.get("token", token))
		wave_index = int(parsed.get("wave_index", wave_index))
		stage_index = int(parsed.get("stage_index", stage_index))
		weekly_rank = int(parsed.get("weekly_rank", weekly_rank))
		auto_remaining = float(parsed.get("auto_remaining", auto_remaining))
		auto_enabled = bool(parsed.get("auto_enabled", auto_enabled))
		boss_failed_count = int(parsed.get("boss_failed_count", boss_failed_count))
