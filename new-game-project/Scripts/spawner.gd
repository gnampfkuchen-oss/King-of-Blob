extends Node2D

@export var spawn_scene1: PackedScene
@export var spawn_scene2: PackedScene
@export var spawn_scene3: PackedScene
@export var spawn_scene4: PackedScene
@onready var timer: Timer = $Timer

var enemy1 = 0.6
var enemy2 = 0.75
var enemy3 = 1.0

func _ready() -> void:
	if Global.upgrades["fire"] == true:
		pass
	if not Global.upgrades["boss"]:
		spawnenemy()

func start_random_timer() -> void:
	if Global.upgrades["more_enemys"]:
		timer.wait_time = randf_range(0.7, 2.3)
		timer.start()
	else:
		timer.wait_time = randf_range(1, 2.8)
		timer.start()
	
func _on_timer_timeout() -> void:
	if (not get_parent().has_node("boss")):
		spawnenemy()
		start_random_timer()

func spawnenemy():
	var enemy
	var randperc = ["1"]
	var randp = "1"
	if Global.upgrades["enemy2"]:
		randperc.append("2")
	if Global.upgrades["enemy3"]:
		randperc.append("3")
	randp = randperc.pick_random()
	if randp == "1":
		if Global.upgrades["fire"]:
			if randf() < 0.95:
				enemy = spawn_scene1.instantiate()
				enemy.name = "enemy1"
			else:
				enemy = spawn_scene4.instantiate()
				enemy.name = "fire"
		else:
			if randf() < 0.75:
				enemy = spawn_scene1.instantiate()
				enemy.name = "enemy1"
			else:
				enemy = spawn_scene4.instantiate()
				enemy.name = "fire"
	elif randp == "2":
		enemy = spawn_scene2.instantiate()
		enemy.name = "enemy2"
	elif randp == "3":
		enemy = spawn_scene3.instantiate()
		enemy.name = "enemy3"
	enemy.global_position = global_position
	get_parent().add_child.call_deferred(enemy)
	start_random_timer()

func _on_spawn_wave(number):
	match number:
		1:
			wave1()
		2:
			wave2()
		3:
			wave3()

func wave1():
	var enemy
	enemy = spawn_scene2.instantiate()
	enemy.name = "enemy2"
	enemy.global_position = global_position
	get_parent().add_child.call_deferred(enemy)
	await get_tree().create_timer(1).timeout
	var enemy_2
	enemy_2 = spawn_scene2.instantiate()
	enemy_2.name = "enemy2"
	enemy_2.global_position = global_position
	get_parent().add_child.call_deferred(enemy_2)

func wave3():
	var enemy
	enemy = spawn_scene3.instantiate()
	enemy.name = "enemy3"
	enemy.global_position = global_position
	get_parent().add_child.call_deferred(enemy)
	await get_tree().create_timer(3).timeout
	var enemy_2
	enemy_2 = spawn_scene3.instantiate()
	enemy_2.name = "enemy3"
	enemy_2.global_position = global_position
	get_parent().add_child.call_deferred(enemy_2)

func wave2():
	var enemy
	enemy = spawn_scene1.instantiate()
	enemy.name = "enemy1"
	enemy.global_position = global_position
	get_parent().add_child.call_deferred(enemy)
	await get_tree().create_timer(1.3).timeout
	var enemy_2
	enemy_2 = spawn_scene1.instantiate()
	enemy_2.name = "enemy2"
	enemy_2.global_position = global_position
	get_parent().add_child.call_deferred(enemy_2)
