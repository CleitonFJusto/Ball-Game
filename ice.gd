extends Area2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	position = Vector2(randi_range(0, 700), randi_range(0,300))

func _on_body_entered(body):
	if body.name == "Ball":
		print("Tocou no Gelo")
		
		# Deixa a bola lenta temporariamente 
		if body.name == "Ball" and body.has_method("set_ice"):
			body.set_ice() 
		
		position = Vector2(randf_range(10, 500), randf_range(10, 300))
