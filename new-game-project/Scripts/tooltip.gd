extends Control


func _ready() -> void:
	$".".hide()


func _process(_delta: float) -> void:
	global_position = get_global_mouse_position() + Vector2(15, 18)

func _on_enemy_2_mouse_entered() -> void:
	$Price.text = Global.prices["enemy2"]
	$Name.text = Global.tooltips["enemy2"]
	$".".show()


func _on_enemy_2_mouse_exited() -> void:
	$".".hide()


func _on_enemy_3_mouse_entered() -> void:
	$Price.text = Global.prices["enemy3"]
	$Name.text = Global.tooltips["enemy3"]
	$".".show()


func _on_enemy_3_mouse_exited() -> void:
	$".".hide()


func _on_boss_mouse_entered() -> void:
	$Price.text = Global.prices["boss"]
	$Name.text = Global.tooltips["boss"]
	$".".show()


func _on_boss_mouse_exited() -> void:
	$".".hide()


func _on_speed_mouse_entered() -> void:
	$Price.text = Global.prices["speed"]
	$Name.text = Global.tooltips["speed"]
	$".".show()


func _on_speed_mouse_exited() -> void:
	$".".hide()


func _on_jump_mouse_entered() -> void:
	$Price.text = Global.prices["jump"]
	$Name.text = Global.tooltips["jump"]
	$".".show()


func _on_jump_mouse_exited() -> void:
	$".".hide()


func _on_heart_mouse_entered() -> void:
	$Price.text = Global.prices["heart"]
	$Name.text = Global.tooltips["heart"]
	$".".show()


func _on_heart_mouse_exited() -> void:
	$".".hide()


func _on_more_enemys_mouse_entered() -> void:
	$Price.text = Global.prices["more_enemys"]
	$Name.text = Global.tooltips["more_enemys"]
	$".".show()


func _on_more_enemys_mouse_exited() -> void:
	$".".hide()


func _on_coins_1_5_mouse_entered() -> void:
	$Price.text = Global.prices["points1_5"]
	$Name.text = Global.tooltips["points1_5"]
	$".".show()


func _on_coins_1_5_mouse_exited() -> void:
	$".".hide()


func _on_coins_2_mouse_entered() -> void:
	$Price.text = Global.prices["points2"]
	$Name.text = Global.tooltips["points2"]
	$".".show()


func _on_coins_2_mouse_exited() -> void:
	$".".hide()


func _on_coins_2_5_mouse_entered() -> void:
	$Price.text = Global.prices["points2_5"]
	$Name.text = Global.tooltips["points2_5"]
	$".".show()


func _on_coins_2_5_mouse_exited() -> void:
	$".".hide()


func _on_fire_mouse_entered() -> void:
	$Price.text = Global.prices["fire"]
	$Name.text = Global.tooltips["fire"]
	$".".show()


func _on_fire_mouse_exited() -> void:
	$".".hide()


func _on_upgrade_base_mouse_entered() -> void:
	$Price.text = "SLIMY!"
	$Name.text = "You are the allROUNDer!"
	$".".show()


func _on_upgrade_base_mouse_exited() -> void:
	$".".hide()
