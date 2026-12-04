extends Sprite2D

@export var base_price = 0
@export var enemy2_price = 10
@export var enemy3_price = 50
@export var boss_price = 1000
@export var heart_price = 300
@export var jump_price = 100
@export var moreenemy_price = 100
@export var fire_price = 500
@export var speed_price = 200
@export var coins1_5_price = 100
@export var coins2_price = 200
@export var coins2_5_price = 300
var done = true

func _ready():
	hide()
	$UpgradeBase.modulate = Color.DIM_GRAY
	$Boss.modulate = Color.DIM_GRAY
	$Enemy2.modulate = Color.DIM_GRAY
	$Enemy3.modulate = Color.DIM_GRAY
	$Heart.modulate = Color.DIM_GRAY
	$Jump.modulate = Color.DIM_GRAY
	$MoreEnemys.modulate = Color.DIM_GRAY
	$Fire.modulate = Color.DIM_GRAY
	$Speed.modulate = Color.DIM_GRAY
	$Coins1_5.modulate = Color.DIM_GRAY
	$Coins2.modulate = Color.DIM_GRAY
	$Coins2_5.modulate = Color.DIM_GRAY
	if Global.upgrades["base"]:
		$UpgradeBase.modulate = Color.WHITE
		
	if Global.upgrades["boss"]:
		$Boss.modulate = Color.WHITE
		
	if Global.upgrades["enemy2"]:
		$Enemy2.modulate = Color.WHITE
		
	if Global.upgrades["enemy3"]:
		$Enemy3.modulate = Color.WHITE
		
	if Global.upgrades["heart"]:
		$Heart.modulate = Color.WHITE
		
	if Global.upgrades["jump"]:
		$Jump.modulate = Color.WHITE
		
	if Global.upgrades["fire"]:
		$Fire.modulate = Color.WHITE
		
	if Global.upgrades["speed"]:
		$Speed.modulate = Color.WHITE
		
	if Global.upgrades["points1_5"]:
		$Coins1_5.modulate = Color.WHITE
		
	if Global.upgrades["points2"]:
		$Coins2.modulate = Color.WHITE
	
	if Global.upgrades["points2_5"]:
		$Coins2_5.modulate = Color.WHITE
	
	if Global.upgrades["more_enemys"]:
		$MoreEnemys.modulate = Color.WHITE
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if visible:
		if Input.is_action_pressed("ui_close_dialog"):
			get_tree().reload_current_scene()


func _on_upgrade_base_pressed() -> void:
	if Global.points >= base_price:
		$UpgradeBase.modulate = Color.WHITE
		Global.points -= base_price
		Global.upgrades["base"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_boss_pressed() -> void:
	if Global.points >= boss_price:
		$Boss.modulate = Color.WHITE
		Global.points -= boss_price
		Global.upgrades["boss"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_enemy_2_pressed() -> void:
	if Global.points >= enemy2_price:
		$Enemy2.modulate = Color.WHITE
		Global.points -= enemy2_price
		Global.upgrades["enemy2"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_enemy_3_pressed() -> void:
	if Global.points >= enemy3_price:
		$Enemy3.modulate = Color.WHITE
		Global.points -= enemy3_price
		Global.upgrades["enemy3"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_heart_pressed() -> void:
	if Global.points >= heart_price:
		$Heart.modulate = Color.WHITE
		Global.points -= heart_price
		Global.upgrades["heart"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_jump_pressed() -> void:
	if Global.points >= jump_price:
		$Jump.modulate = Color.WHITE
		Global.points -= jump_price
		Global.upgrades["jump"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_more_enemy_pressed() -> void:
	if Global.points >= moreenemy_price:
		$MoreEnemys.modulate = Color.WHITE
		Global.points -= moreenemy_price
		Global.upgrades["more_enemys"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_fire_pressed() -> void:
	if Global.points >= fire_price:
		$Fire.modulate = Color.WHITE
		Global.points -= fire_price
		Global.upgrades["fire"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_speed_pressed() -> void:
	if Global.points >= speed_price:
		$Speed.modulate = Color.WHITE
		Global.points -= speed_price
		Global.upgrades["speed"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_coins_1_5_pressed() -> void:
	if Global.points >= coins1_5_price:
		$Coins1_5.modulate = Color.WHITE
		Global.points -= coins1_5_price
		Global.upgrades["points1_5"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_coins_2_pressed() -> void:
	if Global.points >= coins2_price:
		$Coins2.modulate = Color.WHITE
		Global.points -= coins2_price
		Global.upgrades["points2"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)


func _on_coins_2_5_pressed() -> void:
	if Global.points >= coins2_5_price:
		$Coins2_5.modulate = Color.WHITE
		Global.points -= coins2_5_price
		Global.upgrades["points2_5"] = true
		ConfigFileHandler.save_vars()
		ConfigFileHandler.save_upgrades()
		$/root/UI/MarginContainer/Points.text = "Points = " + str(Global.points)
