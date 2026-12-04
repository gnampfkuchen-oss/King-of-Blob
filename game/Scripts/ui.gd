extends Control


func _ready() -> void:
	$MarginContainer/HBoxContainer/Music.button_pressed = not Global.music
	$MarginContainer/HBoxContainer/Sound.button_pressed = not Global.sfx

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("upgrades"):
		if visible:
			get_tree().paused = false
		else:
			get_tree().paused = true



func _on_sound_toggled(toggled_on: bool) -> void:
	if toggled_on:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"),true)
		Global.music = false
		Global.sfx = false
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"),false)
		Global.sfx = true
		Global.music = true
	ConfigFileHandler.save_vars()


func _on_music_toggled(toggled_on: bool) -> void:
	if toggled_on:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"),true)
		Global.music = false
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"),false)
		Global.music = true
	ConfigFileHandler.save_vars()


func _on_enemy_3_pressed() -> void:
	pass # Replace with function body.


func _on_coins_2_pressed() -> void:
	pass # Replace with function body.
