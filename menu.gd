extends Control

func _ready() -> void:
	Global.start_music()
	$box/Catch.pressed.connect(func(): Global.go("res://guide.tscn"))
	$box/Flip.pressed.connect(func(): Global.go("res://flip.tscn"))
	$box/VisitCat.pressed.connect(func(): Global.go("res://tamagotchi.tscn"))

func _process(delta: float) -> void:
	pass
