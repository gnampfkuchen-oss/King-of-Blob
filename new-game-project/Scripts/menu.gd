extends Sprite2D

@export var base_price = 0
@export var enemy2_price = 0
@export var enemy3_price = 0
@export var boss_price = 0
@export var heart_price = 0
@export var jump_price = 0
@export var moreenemy_price = 0
@export var fire_price = 0
@export var speed_price = 0
@export var coins1_5_price = 0
@export var coins2_price = 0
@export var coins2_5_price = 0

func _ready():
	hide()
	$UpgradeBase.modulate = Color.DIM_GRAY
	$Boss.modulate = Color.DIM_GRAY
	$Enemy2.modulate = Color.DIM_GRAY
	$Enemy3.modulate = Color.DIM_GRAY
	$Heart.modulate = Color.DIM_GRAY
	$Jump.modulate = Color.DIM_GRAY
	$MoreEnemy.modulate = Color.DIM_GRAY
	$Fire.modulate = Color.DIM_GRAY
	$Speed.modulate = Color.DIM_GRAY
	$Coins1_5.modulate = Color.DIM_GRAY
	$Coins2.modulate = Color.DIM_GRAY
	$Coins2_5.modulate = Color.DIM_GRAY

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if visible:
		if Input.is_action_pressed("ui_close_dialog"):
			get_tree().reload_current_scene()


func _on_upgrade_base_pressed() -> void:
	if Global.points >= base_price:
		$UpgradeBase.modulate = Color.WHITE
		Global.points -= base_price
		Global.upgrades["base"]


func _on_boss_pressed() -> void:
	if Global.points >= boss_price:
		$Boss.modulate = Color.WHITE
		Global.points -= boss_price


func _on_enemy_2_pressed() -> void:
	if Global.points >= enemy2_price:
		$Enemy2.modulate = Color.WHITE
		Global.points -= enemy2_price


func _on_enemy_3_pressed() -> void:
	if Global.points >= enemy3_price:
		$Enemy3.modulate = Color.WHITE
		Global.points -= enemy3_price


func _on_heart_pressed() -> void:
	if Global.points >= heart_price:
		$Heart.modulate = Color.WHITE
		Global.points -= heart_price


func _on_jump_pressed() -> void:
	if Global.points >= jump_price:
		$Jump.modulate = Color.WHITE
		Global.points -= jump_price


func _on_more_enemy_pressed() -> void:
	if Global.points >= moreenemy_price:
		$MoreEnemy.modulate = Color.WHITE
		Global.points -= moreenemy_price


func _on_fire_pressed() -> void:
	if Global.points >= fire_price:
		$Fire.modulate = Color.WHITE
		Global.points -= fire_price


func _on_speed_pressed() -> void:
	if Global.points >= speed_price:
		$Speed.modulate = Color.WHITE
		Global.points -= speed_price


func _on_coins_1_5_pressed() -> void:
	if Global.points >= coins1_5_price:
		$Coins1_5.modulate = Color.WHITE
		Global.points -= coins1_5_price


func _on_coins_2_pressed() -> void:
	if Global.points >= coins2_price:
		$Coins2.modulate = Color.WHITE
		Global.points -= coins2_price


func _on_coins_2_5_pressed() -> void:
	if Global.points >= coins2_5_price:
		$Coins2_5.modulate = Color.WHITE
		Global.points -= coins2_5_price
