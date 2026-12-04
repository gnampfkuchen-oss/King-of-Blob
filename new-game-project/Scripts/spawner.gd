extends Node2D

@export var spawn_scene1: PackedScene
@export var spawn_scene2: PackedScene
@export var spawn_scene3: PackedScene
@export var spawn_scene4: PackedScene
@onready var timer: Timer = $Timer

var enemy1 = 0.6
var enemy2 = 0.75
var enemy3 = 1.0
	
func start_random_timer() -> void:
	timer.wait_time = randf_range(1, 3.0)
	timer.start()
	
func _on_timer_timeout() -> void:
	if (not get_parent().has_node("boss")):
		spawnenemy()
		start_random_timer()

func spawnenemy():
	var enemy = 1
	var randperc = 0
	if Global.upgrades["enemy3"]:
		randperc = randf_range(0, 1)
	elif Global.upgrades["enemy2"]:
		randperc = randf_range(0, 0.75)
	if randperc < enemy1:
		if randf() < 0.8:
			enemy = spawn_scene1.instantiate()
			enemy.name = "enemy1"
		else:
			enemy = spawn_scene4.instantiate()
			enemy.name = "fire"
	elif randperc < enemy2 and randperc > enemy1:
		enemy = spawn_scene2.instantiate()
		enemy.name = "enemy2"
	elif randperc < enemy3 and randperc > enemy2:
		enemy = spawn_scene3.instantiate()
		enemy.name = "enemy3"
	enemy.global_position = global_position
	get_parent().add_child(enemy)
	start_random_timer()
