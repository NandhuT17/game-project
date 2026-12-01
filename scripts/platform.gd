extends Node3D


@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

signal platform_position(plat_position)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D :
		platform_position.emit(position)
		audio_stream_player.play()
