extends Node2D


var score = 0

@export var star_scene: PackedScene
@export var bomb_scene: PackedScene

@onready var score_label = $Score
@onready var game_over_ui = $GameOverUI
@onready var game_over_text = $GameOverUI/Control/CenterContainer/TextureRect/VBoxContainer/GameOverText

func _ready():
	randomize()
	spawn_stars_loop()
	spawn_bombs_loop()

func spawn_star():
	var star = star_scene.instantiate()
	
	star.position = Vector2(randi_range(0, 800), randi_range(0, 800))
	
	add_child(star)

func spawn_stars_loop():
	while true:
		await get_tree().create_timer(5.0).timeout
		spawn_star()


func spawn_bombs_loop():
	while true:
		await get_tree().create_timer(10.0).timeout
		spawn_bomb()


func spawn_bomb():
	var bomb = bomb_scene.instantiate()
	
	bomb.position = Vector2(randi_range(0, 800), randi_range(0, 800))
	add_child(bomb)


func add_score(value):
	print("Adicinando score...")
	score += value
	score_label.text = "Score: " + str(score)


func game_over():
	print("Chamada da função Game Over")
	get_tree().paused = true #função interna para pausar o game
	game_over_ui.visible = true #por padrão deixamos esse canvas 
	#invisivel e só mostramos ele ao perder a partida
	game_over_text.text = "Game Over\nScore: " + str(score)
	#mostra o placar


func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_timer_timeout():
	game_over()
	
