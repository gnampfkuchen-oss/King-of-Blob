extends MarginContainer


func _on_menu_points() -> void:
	$Points.text = "Points = " + str(Global.points)
