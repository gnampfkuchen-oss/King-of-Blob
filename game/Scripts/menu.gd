extends Sprite2D

var base_enabled = preload("res://Assets/Graphics/upgradebase.png")
@export var base_price = 0
var enemy2_enabled = preload("res://Assets/Graphics/upgradebase.png")
@export var enemy2_price = 0

func _ready():
	hide()
	$UpgradeBase.modulate = Color.DARK_GRAY
	$Boss.modulate = Color.DARK_GRAY
	$Enemy2.modulate = Color.DARK_GRAY
	$Enemy3.modulate = Color.DARK_GRAY
	$Heart.modulate = Color.DARK_GRAY
	$Jump.modulate = Color.DARK_GRAY
	$MoreEnemy.modulate = Color.DARK_GRAY
	$Fire.modulate = Color.DARK_GRAY
	$Speed.modulate = Color.DARK_GRAY
	$Coins1_5.modulate = Color.DARK_GRAY
	$Coins2.modulate = Color.DARK_GRAY
	$Coins2_5.modulate = Color.DARK_GRAY

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if visible:
		if Input.is_action_pressed("ui_close_dialog"):
			get_tree().reload_current_scene()


func _on_upgrade_base_pressed() -> void:
	if Global.points >= base_price:
		$UpgradeBase.modulate = Color.WHITE
		Global.points -= base_price


func _on_boss_pressed() -> void:
	if Global.points >= base_price:
		$Boss.modulate = Color.WHITE
		Global.points -= base_price


func _on_enemy_2_pressed() -> void:
	if Global.points >= base_price:
		$Enemy2.modulate = Color.WHITE
		Global.points -= base_price


func _on_enemy_3_pressed() -> void:
	if Global.points >= base_price:
		$Enemy3.modulate = Color.WHITE
		Global.points -= base_price


func _on_heart_pressed() -> void:
	if Global.points >= base_price:
		$Heart.modulate = Color.WHITE
		Global.points -= base_price


func _on_jump_pressed() -> void:
	if Global.points >= base_price:
		$Jump.modulate = Color.WHITE
		Global.points -= base_price


func _on_more_enemy_pressed() -> void:
	if Global.points >= base_price:
		$MoreEnemy.modulate = Color.WHITE
		Global.points -= base_price


func _on_fire_pressed() -> void:
	if Global.points >= base_price:
		$Fire.modulate = Color.WHITE
		Global.points -= base_price


func _on_speed_pressed() -> void:
	if Global.points >= base_price:
		$Speed.modulate = Color.WHITE
		Global.points -= base_price


func _on_coins_1_5_pressed() -> void:
	if Global.points >= base_price:
		$Coins1_5.modulate = Color.WHITE
		Global.points -= base_price


func _on_coins_2_pressed() -> void:
	if Global.points >= base_price:
		$Coins2.modulate = Color.WHITE
		Global.points -= base_price


func _on_coins_2_5_pressed() -> void:
	if Global.points >= base_price:
		$Coins2_5.modulate = Color.WHITE
		Global.points -= base_price
