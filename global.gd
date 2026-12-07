extends Node

const SAVE_PATH = "user://save.cfg"
var cat_name = ""
var best_score = 0

var MENU = "res://menu.tscn"
var taiyaki = 0
var music: AudioStreamPlayer
var menu_button: Button

func _ready() -> void:
	music = AudioStreamPlayer.new()
	music.volume_db = -8
	add_child(music)
	if ResourceLoader.exists("res://Taiyaki Assets/bgm.mp3"):
		var s = load("res://Taiyaki Assets/bgm.mp3")
		s.loop = true
		music.stream = s
	
	var layer = CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	menu_button = Button.new()
	menu_button.text = "Menu"
	menu_button.focus_mode = Control.FOCUS_NONE
	menu_button.position = Vector2(20, 600)
	menu_button.visible = false
	menu_button.pressed.connect(func(): go(MENU))
	layer.add_child(menu_button)

func go(path:String) -> void:
	menu_button.visible = (path != MENU)
	get_tree().change_scene_to_file(path)

func start_music() -> void:
	if music.stream and not music.playing:
		music.play()

func toggle_music() -> void:
	if music.playing:
		music.stop()
	else:
		start_music()

func sfx(path: String) -> void:
	if not ResourceLoader.exists(path):
		return
	var p = AudioStreamPlayer.new()
	p.stream = load(path)
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()

func add_taiyaki(n: int) -> void:
	taiyaki = max(taiyaki + n, 0)
	save_game()

func save_game() -> void:
	var c = ConfigFile.new()
	c.set_value("game", "taiyaki", taiyaki)
	c.set_value("game", "best", best_score)
	c.set_value("game", "cat_name", cat_name)
	c.save(SAVE_PATH)

func load_game() -> void:
	var c = ConfigFile.new()
	if c.load(SAVE_PATH) == OK:
		taiyaki = c.get_value("game", "taiyaki", 0)
		best_score = c.get_value("game", "best", 0)
		cat_name = c.get_value("game", "cat_name", "")
