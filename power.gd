extends Area2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	position = Vector2(randi_range(0, 800), randi_range(0,250))

func _on_body_entered(body):
	if body.name == "Ball":
		body.activate_power()
	
		
	position = Vector2(randf_range(0, 500), randf_range(0, 300))
