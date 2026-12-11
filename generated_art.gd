extends Control

@export var fire_shape: Texture2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(GameManager.fire_damage_taken):
		var fire_sprite = TextureRect.new()
		fire_sprite.texture = fire_shape
		fire_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		fire_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		fire_sprite.size = Vector2(120,120)
		fire_sprite.position = Vector2 (
			randi_range(0, 530),
			randi_range(0, 330)
		)
		
		add_child(fire_sprite)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
