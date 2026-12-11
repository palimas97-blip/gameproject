extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Frog":
		#body.mirrors_collected +=1
		#print("Mirrors collected: ", body.mirrors_collected)
		GameManager.mirrors_collected +=1
		print("Mirrors collected: ", GameManager.mirrors_collected)
		queue_free()
