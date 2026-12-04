extends Node2D




func stop():
	$Background.stop()

func _on_background_finished() -> void:
	$Background.play()
