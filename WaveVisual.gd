extends Control
class_name WaveVisual

var wave_letter: String = "A"
var stage_number: int = 1
var world_name: String = "개인 PC"
var core_name: String = "PERSONAL DATA CORE"
var module_name: String = "OPEN PORT"
var kr_name: String = "열린 포트"
var weakness: String = "DDoS"
var current_hp: float = 1.0
var max_hp: float = 1.0
var progress: float = 0.0
var is_boss: bool = false
var boss_time: float = 60.0
var boss_limit: float = 60.0
var anonymous_mode: bool = false
var sigma_mode: bool = false
var tier_level: int = 0

var bg_tex: Texture2D = preload("res://assets/visual/v77_battle_bg.png")
var target_a_tex: Texture2D = preload("res://assets/visual/v77_target_a_pc.png")
var target_b_tex: Texture2D = preload("res://assets/visual/target_b_security_server.png")
var target_c_tex: Texture2D = preload("res://assets/visual/target_c_finance_mainframe.png")
var target_d_tex: Texture2D = preload("res://assets/visual/target_d_public_network.png")

var bg: TextureRect
var dark_overlay: ColorRect
var frame_panel: Panel
var title_panel: Panel
var title_label: Label
var sub_label: Label
var target_shadow: Panel
var target_rect: TextureRect

var trace_card: Panel
var trace_title: Label
var trace_value: Label
var auto_card: Panel
var auto_title: Label
var auto_value: Label
var system_card: Panel
var system_title: Label
var system_value: Label

var error_panel: Panel
var error_label: Label
var limit_panel: Panel
var limit_label: Label
var breach_panel: Panel
var breach_title: Label
var breach_value: Label

var hp_panel: Panel
var hp_title: Label
var hp_bar: ProgressBar
var hp_value: Label

func _ready() -> void:
	_build_nodes()
	_layout_nodes()
	_update_visuals()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_layout_nodes()

func set_stage(data: Dictionary, prog: float, is_anon: bool, is_sigma: bool) -> void:
	wave_letter = str(data.get("wave_letter", wave_letter))
	stage_number = int(data.get("stage_number", stage_number))
	world_name = str(data.get("world_name", world_name))
	core_name = str(data.get("core_name", core_name))
	module_name = str(data.get("name", module_name))
	kr_name = str(data.get("kr", kr_name))
	weakness = str(data.get("weak", weakness))
	current_hp = float(data.get("hp", current_hp))
	max_hp = max(1.0, float(data.get("max_hp", max_hp)))
	is_boss = bool(data.get("is_boss", false))
	boss_time = float(data.get("boss_time", boss_time))
	boss_limit = max(1.0, float(data.get("boss_limit", boss_limit)))
	tier_level = int(data.get("tier_level", tier_level))
	progress = clamp(prog, 0.0, 1.0)
	anonymous_mode = is_anon
	sigma_mode = is_sigma

	if bg == null:
		return
	_update_visuals()

func _build_nodes() -> void:
	bg = TextureRect.new()
	bg.texture = bg_tex
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	add_child(bg)

	dark_overlay = ColorRect.new()
	dark_overlay.color = Color(0, 0, 0, 0.10)
	add_child(dark_overlay)

	frame_panel = Panel.new()
	frame_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.0, 0.015, 0.030, 0.32), Color(0.0, 1.0, 0.85, 0.92), 2, 0))
	add_child(frame_panel)

	title_panel = Panel.new()
	title_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.0, 0.010, 0.024, 0.72), Color(0.0, 1.0, 0.85, 0.45), 1, 0))
	add_child(title_panel)

	title_label = _label("", 28, Color(0.96, 0.98, 1.0))
	title_panel.add_child(title_label)

	sub_label = _label("", 12, Color(0.0, 1.0, 0.86))
	title_panel.add_child(sub_label)

	target_shadow = Panel.new()
	target_shadow.add_theme_stylebox_override("panel", _panel_style(Color(0.0, 0.0, 0.0, 0.62), Color(0.0, 1.0, 0.86, 0.30), 2, 120))
	add_child(target_shadow)

	target_rect = TextureRect.new()
	target_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	target_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	add_child(target_rect)

	trace_card = _make_card(Color(1.0, 0.12, 0.18))
	trace_title = _label("TRACE", 12, Color(1.0, 0.18, 0.22))
	trace_value = _label("ACTIVE", 16, Color.WHITE)
	trace_card.add_child(trace_title)
	trace_card.add_child(trace_value)
	add_child(trace_card)

	auto_card = _make_card(Color(0.0, 1.0, 0.86))
	auto_title = _label("AUTO", 12, Color(0.0, 1.0, 0.86))
	auto_value = _label("READY", 16, Color.WHITE)
	auto_card.add_child(auto_title)
	auto_card.add_child(auto_value)
	add_child(auto_card)

	system_card = _make_card(Color(0.0, 1.0, 0.86))
	system_title = _label("SYSTEM", 12, Color(0.0, 1.0, 0.86))
	system_value = _label("SAFE", 16, Color.WHITE)
	system_card.add_child(system_title)
	system_card.add_child(system_value)
	add_child(system_card)

	error_panel = Panel.new()
	error_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.18, 0.0, 0.015, 0.86), Color(1.0, 0.08, 0.14, 1.0), 2, 0))
	add_child(error_panel)

	error_label = _label("ERROR CODE 0xB055  ·  BOSS CORE DETECTED", 18, Color(1.0, 0.18, 0.23))
	error_panel.add_child(error_label)

	limit_panel = Panel.new()
	limit_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.12, 0.0, 0.0, 0.86), Color(1.0, 0.08, 0.14, 1.0), 2, 0))
	add_child(limit_panel)

	limit_label = _label("", 13, Color.WHITE)
	limit_panel.add_child(limit_label)

	breach_panel = Panel.new()
	breach_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.09, 0.0, 0.01, 0.86), Color(1.0, 0.10, 0.16, 0.80), 2, 0))
	add_child(breach_panel)

	breach_title = _label("BREACH", 11, Color(1.0, 0.14, 0.18))
	breach_value = _label("0.0%", 20, Color(1.0, 0.14, 0.18))
	breach_panel.add_child(breach_title)
	breach_panel.add_child(breach_value)

	hp_panel = Panel.new()
	hp_panel.add_theme_stylebox_override("panel", _panel_style(Color(0.045, 0.004, 0.010, 0.98), Color(1.0, 0.10, 0.16, 0.98), 2, 0))
	add_child(hp_panel)

	hp_title = _label("HP", 18, Color(1.0, 0.18, 0.24))
	hp_panel.add_child(hp_title)

	hp_bar = ProgressBar.new()
	hp_bar.min_value = 0.0
	hp_bar.max_value = 1.0
	hp_bar.value = 1.0
	hp_bar.show_percentage = false
	hp_bar.add_theme_stylebox_override("background", _bar_style(Color(0.16, 0.02, 0.03, 0.95), Color(1.0, 0.10, 0.16, 0.35)))
	hp_bar.add_theme_stylebox_override("fill", _bar_style(Color(1.0, 0.10, 0.16, 0.95), Color(1.0, 0.24, 0.28, 0.95)))
	hp_panel.add_child(hp_bar)

	hp_value = _label("", 15, Color.WHITE)
	hp_panel.add_child(hp_value)

func _layout_nodes() -> void:
	var w: float = max(size.x, 1.0)
	var h: float = max(size.y, 1.0)

	_set_rect(bg, 0, 0, w, h)
	_set_rect(dark_overlay, 0, 0, w, h)

	_set_rect(frame_panel, 16, 24, w - 32, h - 92)
	_set_rect(title_panel, 34, 42, w - 68, 72)
	_set_rect(title_label, 20, 6, w - 108, 34)
	_set_rect(sub_label, 20, 42, w - 108, 22)

	var center: Vector2 = Vector2(w * 0.55, h * 0.34)
	_set_rect(target_shadow, center.x - 158, center.y - 158, 316, 316)
	_set_rect(target_rect, center.x - 176, center.y - 126, 352, 252)

	_set_rect(trace_card, 42, 156, 128, 50)
	_set_rect(trace_title, 10, 2, 110, 20)
	_set_rect(trace_value, 10, 22, 110, 24)

	_set_rect(auto_card, w - 168, 156, 128, 50)
	_set_rect(auto_title, 10, 2, 110, 20)
	_set_rect(auto_value, 10, 22, 110, 24)

	_set_rect(system_card, w - 168, 218, 128, 50)
	_set_rect(system_title, 10, 2, 110, 20)
	_set_rect(system_value, 10, 22, 110, 24)

	_set_rect(error_panel, 100, 116, w - 200, 38)
	_set_rect(error_label, 22, 4, w - 244, 28)

	_set_rect(limit_panel, w - 178, 158, 128, 28)
	_set_rect(limit_label, 14, 3, 100, 22)

	_set_rect(breach_panel, w * 0.34, h - 104, w * 0.32, 38)
	_set_rect(breach_title, 12, 1, 90, 18)
	_set_rect(breach_value, 92, 10, 120, 26)

	_set_rect(hp_panel, w * 0.20, h - 58, w * 0.60, 42)
	_set_rect(hp_title, 18, 4, 44, 32)
	_set_rect(hp_bar, 72, 12, hp_panel.size.x - 90, 16)
	_set_rect(hp_value, 158, 7, hp_panel.size.x - 180, 28)

func _update_visuals() -> void:
	title_label.text = "WAVE %s-%02d  /  %s" % [wave_letter, stage_number, world_name]
	sub_label.text = "TARGET NETWORK  ·  " + core_name

	target_rect.texture = _target_texture()

	var hp_ratio: float = clamp(current_hp / max_hp, 0.0, 1.0)
	hp_bar.value = hp_ratio
	hp_value.text = _format_kr_num(current_hp)

	error_panel.visible = is_boss
	limit_panel.visible = is_boss
	breach_panel.visible = is_boss

	var sec: int = max(0, int(ceil(boss_time)))
	limit_label.text = "LIMIT %02d:%02d" % [int(sec / 60), sec % 60]

	var breach: float = clamp(1.0 - hp_ratio, 0.0, 1.0) * 100.0
	breach_value.text = "%.1f%%" % breach

func _target_texture() -> Texture2D:
	if wave_letter == "A":
		return target_a_tex
	elif wave_letter == "B":
		return target_b_tex
	elif wave_letter == "C":
		return target_c_tex
	elif wave_letter == "D":
		return target_d_tex
	return target_b_tex

func _label(text: String, font_size: int, color: Color) -> Label:
	var l: Label = Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.clip_text = true
	return l

func _make_card(border: Color) -> Panel:
	var p: Panel = Panel.new()
	p.add_theme_stylebox_override("panel", _panel_style(Color(0.0, 0.014, 0.030, 0.84), Color(border.r, border.g, border.b, 0.82), 1, 0))
	return p

func _panel_style(bg_color: Color, border_color: Color, border_width: int, radius: int) -> StyleBoxFlat:
	var s: StyleBoxFlat = StyleBoxFlat.new()
	s.bg_color = bg_color
	s.border_color = border_color
	s.border_width_left = border_width
	s.border_width_right = border_width
	s.border_width_top = border_width
	s.border_width_bottom = border_width
	s.corner_radius_top_left = radius
	s.corner_radius_top_right = radius
	s.corner_radius_bottom_left = radius
	s.corner_radius_bottom_right = radius
	return s

func _bar_style(bg_color: Color, border_color: Color) -> StyleBoxFlat:
	var s: StyleBoxFlat = StyleBoxFlat.new()
	s.bg_color = bg_color
	s.border_color = border_color
	s.border_width_left = 1
	s.border_width_right = 1
	s.border_width_top = 1
	s.border_width_bottom = 1
	s.corner_radius_top_left = 2
	s.corner_radius_top_right = 2
	s.corner_radius_bottom_left = 2
	s.corner_radius_bottom_right = 2
	return s

func _set_rect(node: Control, x: float, y: float, w: float, h: float) -> void:
	node.position = Vector2(x, y)
	node.size = Vector2(max(w, 1.0), max(h, 1.0))

func _format_kr_num(value: float) -> String:
	var n: int = max(0, int(round(value)))
	var eok: int = int(n / 100000000)
	var man: int = int((n % 100000000) / 10000)
	var rest: int = n % 10000
	if eok > 0:
		if man > 0:
			return "%d억%d만" % [eok, man]
		return "%d억" % eok
	if man > 0:
		if rest > 0:
			return "%d만%04d" % [man, rest]
		return "%d만" % man
	return str(n)
