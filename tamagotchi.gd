extends Node2D

var hunger = 100
var happiness = 50

func _process(delta: float) -> void:
	if hunger >= 100 and happiness >= 100:
		$Sprite2D.play("happy")
	elif hunger >= 55 and happiness >= 35:
		$Sprite2D.play("okay")
	else:
		$Sprite2D.play("not_happy")

func _on_feed_pressed() -> void:
	hunger += 5
	$Huger.text = "Hunger: " + str(hunger)
	$Happiness.text = "Happiness: " + str(happiness)

func _on_play_pressed() -> void:
	happiness += 5
	hunger -= 5
	$Huger.text = "Hunger: " + str(hunger)
	$Happiness.text = "Happiness: " + str(happiness)


func _on_timer_timeout() -> void:
	hunger -= 5
	happiness -=5
	$Huger.text = "Hunger: " + str(hunger)
	$Happiness.text = "Happiness: " + str(happiness)
	$Timer.start()
