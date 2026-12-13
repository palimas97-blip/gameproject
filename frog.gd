extends CharacterBody2D


@onready var frog_sprite = $Sprite2D
@onready var movement_sound= $MovementSound
@onready var jump_sound = $JumpSound

const SPEED = 325.0
const JUMP_VELOCITY = -575.0

var is_invincible: bool = false
var is_knocked_back: bool = false
var flash_count: int = 0

var potions_collected: int = 0
var flies_collected: int = 0
var mirrors_collected: int = 0
var damage_taken: int = 0
var fire_damage_taken: int = 0
var poison_damage_taken: int = 0

var respawn_position: Vector2
var is_respawning: bool = false

func _ready() -> void:
	respawn_position = global_position

func _physics_process(delta: float) -> void:
	if is_respawning:
		frog_sprite.rotation += 4.0 * delta
	
	#Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	if not is_knocked_back and not is_respawning:
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			
			if not movement_sound.playing:
				movement_sound.play()
				
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
			movement_sound.stop()

	elif is_respawning:
		velocity.x = 0
	else:
		velocity.x = move_toward(velocity.x, 0, 100.0 * delta)
	
	if is_on_floor() and abs(velocity.x) < 10:
		respawn_position = global_position
		
	move_and_slide()
	
	
func take_damage():
	if is_invincible:
		return
			
	is_invincible = true
	frog_sprite.modulate = Color.RED
	flash_count = 0
	$FlashTimer.start()
	$InvincibilityTimer.start()
	velocity.y = -250.0
	
	is_knocked_back = true
	velocity.x = -100.0


func _on_invincibility_timer_timeout() -> void:
	is_invincible = false
	is_knocked_back = false
	$FlashTimer.stop()
	frog_sprite.modulate = Color.WHITE
	


func _on_flash_timer_timeout() -> void:
	if frog_sprite.modulate == Color.RED:
		frog_sprite.modulate = Color.WHITE
		flash_count += 1
		
		if flash_count >= 2:
			$FlashTimer.stop()
			
	else:
		frog_sprite.modulate = Color.RED
		
		
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode== KEY_P:
			print("P key pressed!")
			get_tree().change_scene_to_file("res://gameproject/postcard.tscn")

func respawn() -> void:
	#set_physics_process(false)
	if is_respawning: 
		return
		
	is_respawning = true
	print("Respawning: ", is_respawning)
	await get_tree().create_timer(1.0).timeout
	global_position= respawn_position
	frog_sprite.rotation = 0
	velocity = Vector2.ZERO
	set_physics_process(true)
	is_respawning = false
