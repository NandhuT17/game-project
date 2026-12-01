extends Node3D

@export var scene : PackedScene
@onready var platform: Node3D = $Platform

func _ready() -> void:
	platform.platform_position.connect(spawn_platform)
	

func spawn_platform(plat_position) :
	var new_platform = scene.instantiate()
	new_platform.platform_position.connect(spawn_platform)
	new_platform.position = plat_position + Vector3(randi_range(-1,-2),randi_range(1,2),randi_range(-2,-3))
	add_child(new_platform)
