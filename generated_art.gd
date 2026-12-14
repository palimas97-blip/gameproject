extends Control

#collectibles
@export var potion_shape: Texture2D
@export var mirror_shape: Texture2D
@export var fly_shape: Texture2D

#damage
@export var spike_shape: Texture2D
@export var poison_shape: Texture2D
@export var fire_shape: Texture2D

#decorative shapes
@export var decor_shape_1: Texture2D
@export var decor_shape_2: Texture2D
@export var decor_shape_3: Texture2D

var large_shapes_count = 0
var medium_shapes_count = 0

const MAX_LARGE_SHAPES = 4
const MAX_MEDIUM_SHAPES =3
const DAMAGE_WEIGHT = 3
const COLLECTIBLE_WEIGHT = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var available_shapes: Array[Texture2D] = []
	for i in range(GameManager.fire_damage_taken * DAMAGE_WEIGHT):
		available_shapes.append(fire_shape)
		
	for i in range(GameManager.poison_damage_taken * DAMAGE_WEIGHT):
		available_shapes.append(poison_shape)
		
	for i in range(GameManager.damage_taken * DAMAGE_WEIGHT):
		available_shapes.append(spike_shape)
		
	for i in range(GameManager.potions_collected * COLLECTIBLE_WEIGHT):
		available_shapes.append(potion_shape)
	
	for i in range(GameManager.mirrors_collected * COLLECTIBLE_WEIGHT):
		available_shapes.append(mirror_shape)
		
	for i in range(GameManager.flies_collected * COLLECTIBLE_WEIGHT):
		available_shapes.append(fly_shape)
		
	available_shapes.shuffle()
	var selected_shapes: Array[Texture2D] = []
	for i in range(min(7, available_shapes.size())):
		selected_shapes.append((available_shapes[i]))
		
	#large shapes
	for i in range(min(4, selected_shapes.size())):
		var shape = TextureRect.new()
		shape.texture = selected_shapes[i]
		shape.expand_mode= TextureRect.EXPAND_IGNORE_SIZE
		shape.stretch_mode= TextureRect.STRETCH_KEEP_CENTERED
		
		var random_size = randf_range(55.0, 85.0)
		shape.size = Vector2(random_size, random_size)
		shape.pivot_offset = shape.size / 2
		shape.rotation = deg_to_rad((randf_range(0, 360)))
		
		shape.position= Vector2(
			randf_range(0, size.x - shape.size.x),
			randf_range(0, size.y - shape.size.y)	
		)
		
		add_child(shape)
		
		#medium
	for i in range(4, min(7, selected_shapes.size())):
		var shape = TextureRect.new()
		shape.texture = selected_shapes[i]
		shape.expand_mode= TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
		shape.stretch_mode= TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_size = randf_range(200.0, 140.0)
		shape.size = Vector2(random_size, random_size)
		shape.pivot_offset = shape.size / 2
		shape.rotation = deg_to_rad((randf_range(0, 360)))
		
		shape.position= Vector2(
			randf_range(0, size.x - shape.size.x),
			randf_range(0, size.y - shape.size.y)	
		)
		
		add_child(shape)
		
	var decorative_shapes: Array[Texture2D] = [
		decor_shape_1,
		decor_shape_2,
		decor_shape_3
	]
	
	for i in range(12):
		var shape= TextureRect.new()
		shape.texture= decorative_shapes.pick_random()
		shape.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		shape.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	
		var decor_size = randf_range(50.0, 75.0)
		shape.size = Vector2(decor_size, decor_size)
		shape.pivot_offset = shape.size / 2
		shape.rotation = deg_to_rad((randf_range(0, 360)))
			
		shape.position= Vector2(
			randf_range(0, size.x - shape.size.x),
			randf_range(0, size.y - shape.size.y)	
		)
		
		add_child(shape)
		
	return
	
		
		
	#fire
	for i in range(GameManager.fire_damage_taken):
		var fire_sprite = TextureRect.new()
		fire_sprite.texture = fire_shape
		fire_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		fire_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		#first layer
		if random_layer < 0.7:
			random_size = randf_range(100.0, 140.0)
			fire_sprite.z_index = 0
			
		#second layber
		elif random_layer <0.4:
			random_size = randf_range(45.0, 75.0)
			fire_sprite.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			fire_sprite.z_index = 2
		
		
		fire_sprite.size = Vector2(random_size, random_size)
		fire_sprite.pivot_offset = fire_sprite.size / 2
		fire_sprite.rotation = deg_to_rad(randf_range(0,360))
		fire_sprite.position = Vector2 (
			randf_range(0, size.x - fire_sprite.size.x),
			randf_range(0, size.y - fire_sprite.size.y)
		)
		
		add_child(fire_sprite)
		
		
		#poison
	for i in range(GameManager.poison_damage_taken):
		var poison_sprite= TextureRect.new()
		poison_sprite.texture = poison_shape
		poison_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		poison_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		if random_layer < 0.1:
			random_size = randf_range(100.0, 140.0)
			poison_sprite.z_index = 0
			
			
		elif random_layer <0.3:
			random_size = randf_range(45.0, 75.0)
			poison_sprite.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			poison_sprite.z_index = 2
			
		
		poison_sprite.size = Vector2(random_size, random_size)
		poison_sprite.pivot_offset = poison_sprite.size / 2
		poison_sprite.rotation = deg_to_rad(randf_range(0,360))
		poison_sprite.position = Vector2 (
			randf_range(0, size.x - poison_sprite.size.x),
			randf_range(0, size.y - poison_sprite.size.y)
		)
		
		add_child(poison_sprite)


		#spike
	for i in range(GameManager.damage_taken):
		var spike_sprite= TextureRect.new()
		spike_sprite.texture = spike_shape
		spike_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		spike_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		if random_layer < 0.7:
			random_size = randf_range(100.0, 140.0)
			spike_sprite.z_index = 0
			
			
		elif random_layer <0.4:
			random_size = randf_range(45.0, 75.0)
			spike_sprite.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			spike_sprite.z_index = 2
			
			
		spike_sprite.size = Vector2(random_size, random_size)
		spike_sprite.pivot_offset = spike_sprite.size / 2
		spike_sprite.rotation = deg_to_rad(randf_range(0,360))
		spike_sprite.position = Vector2 (
			randf_range(0, size.x - spike_sprite.size.x),
			randf_range(0, size.y - spike_sprite.size.y)
		)
		
		add_child(spike_sprite)


		#potion
	for i in range(GameManager.potions_collected):
		var potions_collected = TextureRect.new()
		potions_collected.texture = potion_shape
		potions_collected.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		potions_collected.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		if random_layer < 0.1:
			random_size = randf_range(100.0, 140.0)
			potions_collected.z_index = 0
			
			
		elif random_layer <0.4:
			random_size = randf_range(45.0, 75.0)
			potions_collected.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			potions_collected.z_index = 2
			
		potions_collected.size = Vector2(random_size, random_size)
		potions_collected.pivot_offset = potions_collected.size / 2
		potions_collected.rotation = deg_to_rad(randf_range(0,360))
		potions_collected.position = Vector2 (
			randf_range(0, size.x - potions_collected.size.x),
			randf_range(0, size.y - potions_collected.size.y)
		)
		
		add_child(potions_collected)

		#mirror
	for i in range(GameManager.mirrors_collected):
		var mirror_sprite= TextureRect.new()
		mirror_sprite.texture = mirror_shape
		mirror_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		mirror_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		if random_layer < 0.1:
			random_size = randf_range(100.0, 140.0)
			mirror_sprite.z_index = 0
			
			
		elif random_layer <0.4:
			random_size = randf_range(45.0, 75.0)
			mirror_sprite.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			mirror_sprite.z_index = 2
			
			
		mirror_sprite.size = Vector2(random_size, random_size)
		mirror_sprite.pivot_offset = mirror_sprite.size / 2
		mirror_sprite.rotation = deg_to_rad(randf_range(0,360))
		mirror_sprite.position = Vector2 (
			randf_range(0, size.x - mirror_sprite.size.x),
			randf_range(0, size.y - mirror_sprite.size.y)
		)
		
		add_child(mirror_sprite)
		
		#fly
	for i in range(GameManager.flies_collected):
		var fly_sprite= TextureRect.new()
		fly_sprite.texture = fly_shape
		fly_sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		fly_sprite.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var random_layer = randf()
		var random_size: float
		
		#layers
		if random_layer < 0.1:
			random_size = randf_range(100.0, 140.0)
			fly_sprite.z_index = 0
			
			
		elif random_layer < 0.2:
			random_size = randf_range(45.0, 75.0)
			fly_sprite.z_index = 1
			
		else:
			random_size = randf_range(12.0, 30.0)
			fly_sprite.z_index = 2
			
		fly_sprite.size = Vector2(random_size, random_size)
		fly_sprite.pivot_offset = fly_sprite.size / 2
		fly_sprite.rotation = deg_to_rad(randf_range(0,360))
		fly_sprite.position = Vector2 (
			randf_range(0, size.x - fly_sprite.size.x),
			randf_range(0, size.y - fly_sprite.size.y)
		)
		
		add_child(fly_sprite)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
