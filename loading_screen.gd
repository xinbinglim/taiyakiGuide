extends Control

var next_scene: String = "res://tamagotchi.tscn"
@onready var progress_bar = $ProgressBar


func _ready() -> void:
	ResourceLoader.load_threaded_request(next_scene, "")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var progress = []
	var loaded_status = ResourceLoader.load_threaded_get_status(next_scene, progress)
	var new_progress = progress[0] * 100
	progress_bar.value = new_progress
	
	if loaded_status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
		var packed_next_scene = ResourceLoader.load_threaded_get(next_scene)
		get_tree().change_scene_to_packed(packed_next_scene)
