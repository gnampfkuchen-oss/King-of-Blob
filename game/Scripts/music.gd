extends Node2D

var tween: Tween

func stop():
	$Background.stop()

func _on_background_finished() -> void:
	$Background.play()

func bossmusic():
	$Boss.volume_db = -80.0
	$Boss.play()
	tween = create_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($Background, "volume_db", -80, 1)
	$Boss.volume_db = 3.0
	await tween.finished
	$Background.stop()

func _on_boss_finished() -> void:
	$Boss.play()
