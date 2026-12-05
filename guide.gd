extends Control

var score = 0
var taiyaki_scene = preload("res://taiyaki.tscn")
var eaten_scene = preload("res://taiyaki-eaten.tscn")
var taiyaki

func update_score():
	score += 1
	$Scoreboard/Score.text = "Score: " + str(score)

func booom():
	score -= 2
	$Scoreboard/Score.text = "Score: " + str(score)

func _on_timer_timeout() -> void:
	if randi_range(0, 1) == 0:
		taiyaki = taiyaki_scene.instantiate()
	else:
		taiyaki = eaten_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50, 1100), -50)
	add_child(taiyaki)
