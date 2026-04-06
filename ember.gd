extends Area2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	position = Vector2(randi_range(0, 660), randi_range(0,250))

func _on_body_entered(body):
	if body.name == "Ball":
		print("Tocou no fogo")
		
		# Deixa a bola mais rápida temporariamente 
		if body.name == "Ball" and body.has_method("set_ember"):
			body.set_ember() 
		
		position = Vector2(randf_range(10, 500), randf_range(10, 300))
