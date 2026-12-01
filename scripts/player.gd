extends CharacterBody3D

var gravity : float = 9.81
var jump_velocity : float = 8.0
var rotation_speed : float = 5.0
var movement_speed : float = 2.0
@onready var animation_player: AnimationPlayer = $"character-female-a2/AnimationPlayer"


func _physics_process(delta: float) -> void:
	velocity.y -= gravity * delta
	player_movement(delta)
	player_animations()
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	

func player_movement(delta) :
	if Input.is_action_pressed("left") :
		rotate_y(rotation_speed * delta)
	elif Input.is_action_pressed("right") :
		rotate_y(-rotation_speed * delta)
	
	if Input.is_action_pressed("forward") :
		velocity.x = transform.basis.z.x * movement_speed
		velocity.z = transform.basis.z.z * movement_speed
	elif Input.is_action_pressed("backward") :
		velocity.x = -transform.basis.z.x * movement_speed
		velocity.z = -transform.basis.z.z * movement_speed
	else :
		velocity.x = 0
		velocity.z = 0


func player_animations() :
	if velocity.y > 0 :
		animation_player.play("jump")
	elif velocity.y < 0 :
		animation_player.play("fall")
