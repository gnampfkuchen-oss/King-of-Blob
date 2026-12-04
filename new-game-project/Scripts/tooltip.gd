extends Control

func _process(_delta: float) -> void:
	global_position = get_global_mouse_position() + Vector2(15, 18)

func _on_enemy_2_mouse_entered() -> void:
	$".".show()


func _on_enemy_2_mouse_exited() -> void:
	$".".hide()


func _on_enemy_3_mouse_entered() -> void:
	$".".show()


func _on_enemy_3_mouse_exited() -> void:
	$".".hide()


func _on_boss_mouse_entered() -> void:
	$".".show()


func _on_boss_mouse_exited() -> void:
	$".".hide()


func _on_speed_mouse_entered() -> void:
	$".".show()


func _on_speed_mouse_exited() -> void:
	$".".hide()


func _on_jump_mouse_entered() -> void:
	$".".show()


func _on_jump_mouse_exited() -> void:
	$".".hide()


func _on_heart_mouse_entered() -> void:
	$".".show()


func _on_heart_mouse_exited() -> void:
	$".".hide()


func _on_more_enemys_mouse_entered() -> void:
	$".".show()


func _on_more_enemys_mouse_exited() -> void:
	$".".hide()


func _on_coins_1_5_mouse_entered() -> void:
	$".".show()


func _on_coins_1_5_mouse_exited() -> void:
	$".".hide()


func _on_coins_2_mouse_entered() -> void:
	$".".show()


func _on_coins_2_mouse_exited() -> void:
	$".".hide()


func _on_coins_2_5_mouse_entered() -> void:
	$".".show()


func _on_coins_2_5_mouse_exited() -> void:
	$".".hide()


func _on_fire_mouse_entered() -> void:
	$".".show()


func _on_fire_mouse_exited() -> void:
	$".".hide()
