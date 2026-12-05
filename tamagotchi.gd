extends Node2D

var hunger = 65
var happiness = 50
var food_scene = preload("res://fish.tscn")

func _process(delta: float) -> void:
	if hunger >= 100 and happiness >= 100:
		$Sprite2D.play("happy")
	elif hunger >= 55 and happiness >= 35:
		$Sprite2D.play("okay")
	else:
		$Sprite2D.play("not_happy")
	
func _on_feed_pressed() -> void:
	hunger += 5
	$HungerPB.value = hunger
	var food = food_scene.instantiate()
	food.position = Vector2(randf_range(200, 800), randf_range(200, 500))
	add_child(food)
	$Feed.release_focus()

func _on_play_pressed() -> void:
	happiness += 5
	hunger -= 5
	$HungerPB.value = hunger
	$HappyPB.value = happiness
	$Play.release_focus()

func _on_timer_timeout() -> void:
	hunger -= 5
	happiness -=5
	$HungerPB.value = hunger
	$HappyPB.value = happiness
	$Timer.start()
