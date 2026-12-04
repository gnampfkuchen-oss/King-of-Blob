extends Node2D

var tween: Tween



func stop():
	$Background.stop()
	$Bossmusic.stop()

func _on_background_finished() -> void:
	$Background.play()

func bossmusic():
	$Bossmusic.volume_db = -80.0
	$Bossmusic.play()
	tween = create_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($Background, "volume_db", -80.0, 2.0)
	$Bossmusic.volume_db = 3
	await tween.finished
	$Background.stop()

func _on_bossmusic_finished() -> void:
	$Bossmusic.play()
