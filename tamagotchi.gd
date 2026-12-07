extends Node2D

var hunger = 65
var happiness = 50
var food_scene = preload("res://fish.tscn")

func _ready() -> void:
	$Name.text = Global.cat_name
	$Name.text_changed.connect(func(t): Global.cat_name = t; Global.save_game())
	$Back.pressed.connect(func(): Global.go("res://guide.tscn"))
	refresh()

func _process(delta: float) -> void:
	if hunger >= 100 and happiness >= 100:
		$Sprite2D.play("happy")
	elif hunger >= 55 and happiness >= 35:
		$Sprite2D.play("okay")
	else:
		$Sprite2D.play("not_happy")
	
func refresh():
	hunger = clamp(hunger,0, 100)
	happiness = clamp(happiness,0, 100)
	$HungerPB.value = hunger
	$HappyPB.value = happiness
	$TaiyakiLabel.text = "Taiyaki: " + str(Global.taiyaki)
	
func _on_feed_pressed() -> void:
	$Feed.release_focus()
	if Global.taiyaki <= 0:
		$Label.text = "Lack of taiyaki to feed!"
		await get_tree().create_timer(1.0).timeout
		$Label.text = ""
		return
	Global.taiyaki -= 1
	hunger += 5
	refresh()
	var food = food_scene.instantiate()
	food.position = Vector2(randf_range(200, 800), randf_range(200, 500))
	add_child(food)

func _on_play_pressed() -> void:
	$Play.release_focus()
	happiness += 5
	hunger -= 5
	refresh()

func _on_timer_timeout() -> void:
	hunger -= 5
	happiness -=5
	refresh()
