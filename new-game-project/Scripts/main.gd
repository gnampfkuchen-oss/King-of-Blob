extends Node2D

var BOSS_SCENE = preload("res://Scenes/boss.tscn")
var spawned = false

#signal attak(wave)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$UI/MarginContainer/Points.text = "Points = " + str(Global.points)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Global.upgrades["boss"] and (not spawned):
		Music.bossmusic()
		var enemy_instance = BOSS_SCENE.instantiate()
		enemy_instance.attak.connect($"SpawnerL"._on_spawn_wave)
		enemy_instance.attak.connect($"SpawnerR"._on_spawn_wave)
		enemy_instance.position = Vector2(1000, 600 - 20)
		add_child(enemy_instance)
		spawned = true


func _on_player_point(pointss) -> void:
	var multipyer = 1
	if Global.upgrades["points1_5"]:
		multipyer += 0.5
	if Global.upgrades["points1_5"] and Global.upgrades["points2"]:
		multipyer += 0.5
	if Global.upgrades["points1_5"] and Global.upgrades["points2"] and Global.upgrades["points2_5"]:
		multipyer += 0.5
	Global.points += pointss * multipyer
	ConfigFileHandler.save_vars()
	$UI/MarginContainer/Points.text = "Points = " + str(Global.points)
