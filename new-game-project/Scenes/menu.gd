extends Sprite2D

<<<<<<< Updated upstream
@export var base_disabled = preload("res://Assets/Graphics/upgradebase.png")
@export var base_enabled = preload("res://Assets/Graphics/upgradebase.png")
@export var base_price = 0

func _ready():
	hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
=======

var base_disabled = preload("res://Assets/Graphics/upgradebase.png")
var base_enabled = preload("res://Assets/Graphics/upgradebase.png")
var base_price = 0
var enemy1_disabled = preload("res://Assets/Graphics/enemyupgrade1.png")
var enemy1_enabled = preload("res://Assets/Graphics/enemyupgrade1.png")
@export var enemy1_price = 1
var enemy2_disabled = preload("res://Assets/Graphics/enemyupgrade2.png")
var enemy2_enabled = preload("res://Assets/Graphics/enemyupgrade2.png")
@export var enemy2_price = 10
var enemy3_disabled = preload("res://Assets/Graphics/enemyupgrade3.png")
var enemy3_enabled = preload("res://Assets/Graphics/enemyupgrade3.png")
@export var enemy3_price = 100
var boss_disabled = preload("res://Assets/Graphics/upgradebase.png")
var boss_enabled = preload("res://Assets/Graphics/upgradebase.png")
@export var boss_price = 1000

func _ready():
	hide()
	$UpgradeBase.texture_normal = base_disabled
	$UpgradeBase.texture_normal = enemy1_disabled
	$UpgradeBase.texture_normal = enemy2_disabled
	$UpgradeBase.texture_normal = enemy3_disabled
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if visible:
		if Input.is_action_pressed("ui_close_dialog"):
			await get_tree().create_timer(0.1).timeout
			get_tree().reload_current_scene()
>>>>>>> Stashed changes


func _on_upgrade_base_pressed() -> void:
	if Global.points >= base_price:
		$UpgradeBase.texture_normal = base_enabled
		Global.points -= base_price
<<<<<<< Updated upstream
=======


func _on_enemy_upgrade_1_pressed() -> void:
	if Global.points >= enemy1_price:
		$UpgradeBase.texture_normal = enemy1_enabled
		Global.points -= enemy1_price


func _on_enemy_upgrade_2_pressed() -> void:
	if Global.points >= enemy2_price:
		$UpgradeBase.texture_normal = enemy2_enabled
		Global.points -= enemy2_price


func _on_enemy_upgrade_3_pressed() -> void:
	if Global.points >= enemy3_price:
		$UpgradeBase.texture_normal = enemy3_enabled
		Global.points -= enemy3_price


func _on_boss_upgrade_pressed() -> void:
	if Global.points >= boss_price:
		$UpgradeBase.texture_normal = boss_enabled
		Global.points -= boss_price
>>>>>>> Stashed changes
