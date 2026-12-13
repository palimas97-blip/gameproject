extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_again_button_pressed() -> void:
	GameManager.potions_collected = 0
	GameManager.mirrors_collected = 0
	GameManager.flies_collected = 0
	GameManager.damage_taken = 0
	GameManager.fire_damage_taken = 0
	GameManager.poison_damage_taken= 0
	
	get_tree().change_scene_to_file("res://gameproject/level.tscn")
