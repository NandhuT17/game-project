extends Control




func _on_pause_button_pressed() -> void:
	get_tree().paused = true
	get_tree().change_scene_to_packed(preload("uid://bonjfl87e8jp7"))
