extends Node2D

var score = 0
var daven_scene = preload("res://happy_daven.tscn")
var daven

func _on_timer_timeout() -> void:
	daven = daven_scene.instantiate()
	daven.position = Vector2(randf_range(50, 1100), -50)
	add_child(daven)

func update_score():
	score += 1
	$Label.text = "Score: " + str(score)
