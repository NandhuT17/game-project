extends Node3D

var is_entered = false
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

signal platform_position(plat_position)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D and not is_entered:
		is_entered = true
		platform_position.emit(position)
		audio_stream_player.play()
