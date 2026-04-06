extends Area2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	position = Vector2(randi_range(0, 800), randi_range(0,190))

func _on_body_entered(body):
	if body.name == "Ball":
		print("Tocou na pena")
		
		# Deixa a bola mais leve temporariamente 
		if body.name == "Ball" and body.has_method("set_light"):
			body.set_light() 
		
		position = Vector2(randf_range(10, 500), randf_range(10, 300))
