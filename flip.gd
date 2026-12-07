extends Control

var ROUNDS = 5
const BAR_X = 176.0
const BAR_W = 800.0
var font

var round_no = 0
var hits = 0
var pos = 0.0
var dir = 1
var speed = 1.0
var zone_start = 0.0
var zone_w = 0.2
var active = true

func _ready():
	font = load("res://Taiyaki Assets/taiyaki.CytOCdWv.woff2")
	$Flip.focus_mode = Control.FOCUS_NONE
	$Flip.pressed.connect(attempt)
	new_round()

func new_round() -> void:
	$zone.set_anchors_preset(Control.PRESET_TOP_LEFT)
	$zone.custom_minimum_size = Vector2(zone_w * BAR_W, 50)
	$zone.size = $zone.custom_minimum_size
	round_no += 1
	zone_w = max(0.22 - round_no * 0.025, 0.07)
	zone_start = randf_range(0.05, 0.95 - zone_w)
	speed = 0.7 + round_no * 0.25
	pos = 0.0
	dir = 1
	$zone.position.x = BAR_X + zone_start * BAR_W
	$zone.size.x = zone_w * BAR_W
	$info.text = "Round %d / %d" % [round_no, ROUNDS]
	
func _process(delta: float) -> void:
	if not active:
		return
	pos += dir * speed * delta
	if pos >= 1.0:
		pos = 1.0
		dir = -1
	elif pos <= 0.0:
		pos = 0.0
		dir = 1
	$marker.position.x = BAR_X + pos * BAR_W - $marker.size.x / 2

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		attempt()

func attempt() -> void:
	if not active:
		return
	active = false
	if pos >= zone_start and pos <= zone_start + zone_w:
		hits += 1
		$info.text = "Perfect!"
		Global.sfx("res://Taiyaki Assets/Catch.wav")
	else:
		$info.text = "Burnt!"
		Global.sfx("res://Taiyaki Assets/bad.wav")
	await get_tree().create_timer(0.8).timeout
	if round_no >= ROUNDS:
		finish()
	else:
		active = true
		new_round()
		
	
func finish() -> void:
	var reward = hits * 2
	Global.taiyaki += reward
	$info.text = "%d perfect! You get %d taiyaki!" % [hits, reward]
	_make_button("Again", Vector2(335, 540), func(): get_tree().reload_current_scene())
	_make_button("Visit Cat", Vector2(595, 540), func(): Global.go("res://tamagotchi.tscn"))
	

func _make_button(text: String, p: Vector2, cb: Callable) -> void:
	var b = Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", font)
	b.add_theme_font_size_override("font_size", 36)
	b.position = p
	b.size = Vector2(220, 70)
	b.pressed.connect(cb)
	add_child(b)
