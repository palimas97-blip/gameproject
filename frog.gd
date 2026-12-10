extends CharacterBody2D




const SPEED = 325.0
const JUMP_VELOCITY = -475.0

var is_invincible: bool = false
var is_knocked_back: bool = false

var potions_collected: int = 0
var flies_collected: int = 0
var mirrors_collected: int = 0
var damage_taken: int = 0
var fire_damage_taken: int = 0
var poison_damage_taken: int = 0

func _physics_process(delta: float) -> void:
	 #Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if not is_knocked_back:
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	
func take_damage():
	if is_invincible:
		return
			
	is_invincible = true
	$InvincibilityTimer.start()
	velocity.y = -250.0
	
	is_knocked_back = true
	velocity.x = -100.0


func _on_invincibility_timer_timeout() -> void:
	is_invincible = false
	is_knocked_back = false
	
