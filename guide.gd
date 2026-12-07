extends Control

var score = 0
var time_left = 30.0
var taiyaki_scene = preload("res://taiyaki.tscn")
var playing = true
var eaten_scene = preload("res://taiyaki-eaten.tscn")

func _ready() -> void:
	$Restart.hide()
	$ToPet.hide()
	$Restart.pressed.connect(func(): get_tree().reload_current_scene())
	$ToPet.pressed.connect(func(): Global.go("res://tamagotchi.tscn"))

func _process(delta:float) -> void:
	if not playing:
		return
	time_left -= delta
	$TimeLabel.text = "Time: " + str(int(ceil(time_left))) + "s"
	$Player.position.x = clamp($Player.position.x, 60, 1090)
	if time_left <= 0:
		game_over()

func update_score():
	score += 1
	$Scoreboard/Score.text = "Score: " + str(score)

func booom():
	score = max(score - 2, 0)
	$Scoreboard/Score.text = "Score: " + str(score)

func game_over():
	playing = false
	$Timer.stop()
	if score > Global.best_score:
		Global.best_score = score
	$TimeLabel.text = "Time's up! Best: " + str(Global.best_score)
	$Scoreboard/Score.text = "Total: " + str(score)
	Global.taiyaki += score
	$Restart.show()
	$ToPet.show()
	
	
func _on_timer_timeout() -> void:
	var t = taiyaki_scene.instantiate() if randi_range(0, 1) == 0 else eaten_scene.instantiate()
	t.speed = 200 + score * 8
	t.position = Vector2(randf_range(50, 1100), -50)
	add_child(t)
