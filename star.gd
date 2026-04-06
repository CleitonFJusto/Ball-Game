extends Area2D
# Define que este objeto é uma área de detecção.
# Area2D detecta quando outros corpos entram na área,
# mas não bloqueia movimento como um corpo físico.
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	position = Vector2(randi_range(0, 800), randi_range(0,400))


func _on_body_entered(body):
	if body.name == "Ball":
		body.collect_star()
	
		position = Vector2(randf_range(10, 500), randf_range(10, 300))
