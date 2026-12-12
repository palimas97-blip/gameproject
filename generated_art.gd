extends Control

@export var fire_shape: Texture2D
@export var potion_shape: Texture2D
@export var mirror_shape: Texture2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#fire
	for i in range(GameManager.fire_damage_taken):
		var fire_sprite = TextureRect.new()
		fire_sprite.texture = fire_shape
		fire_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		fire_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_size = randf_range(80.0,160.0)
		fire_sprite.size = Vector2(random_size, random_size)
		fire_sprite.pivot_offset = fire_sprite.size / 2
		fire_sprite.rotation = deg_to_rad(randf_range(0,360))
		fire_sprite.position = Vector2 (
			randi_range(0, 530),
			randi_range(0, 330)
		)
		
		add_child(fire_sprite)

		#potion
	for i in range(GameManager.potions_collected):
		var potions_collected = TextureRect.new()
		potions_collected.texture = potion_shape
		potions_collected.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		potions_collected.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_size = randf_range(80.0,160.0)
		potions_collected.size = Vector2(random_size, random_size)
		potions_collected.pivot_offset = potions_collected.size / 2
		potions_collected.rotation = deg_to_rad(randf_range(0,360))
		potions_collected.position = Vector2 (
			randi_range(0, 530),
			randi_range(0, 330)
		)
		
		add_child(potions_collected)

		#mirror
	for i in range(GameManager.mirrors_collected):
		var mirror_sprite= TextureRect.new()
		mirror_sprite.texture = mirror_shape
		mirror_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		mirror_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_size = randf_range(80.0,160.0)
		mirror_sprite.size = Vector2(random_size, random_size)
		mirror_sprite.pivot_offset = mirror_sprite.size / 2
		mirror_sprite.rotation = deg_to_rad(randf_range(0,360))
		mirror_sprite.position = Vector2 (
			randi_range(0, 530),
			randi_range(0, 330)
		)
		
		add_child(mirror_sprite)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
