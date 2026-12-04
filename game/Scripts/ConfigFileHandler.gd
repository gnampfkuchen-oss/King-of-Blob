extends Node

var config = ConfigFile.new()
const SETTINGS_FILE_PATH = "user://settings.ini"

func _ready() -> void:
	if FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.load(SETTINGS_FILE_PATH)
		load_vars()
		load_upgrades()
	else:
		Global.points = 0
		Global.music = true
		Global.sfx = true
		save_vars()
		save_upgrades()


func save_vars():
	config.set_value("vars", "points", Global.points)
	config.set_value("vars", "music", Global.music)
	config.set_value("vars", "sfx", Global.sfx)
	config.save(SETTINGS_FILE_PATH)

func load_vars():
	Global.points = config.get_value("vars", "points")
	Global.music = config.get_value("vars", "music")
	Global.sfx = config.get_value("vars", "sfx")

func save_upgrades():
	for upgrade in Global.upgrades:
		config.set_value("upgrades", upgrade, Global.upgrades[upgrade])
	config.save(SETTINGS_FILE_PATH)

func load_upgrades():
	for upgrade in Global.upgrades:
		Global.upgrades[upgrade] = config.get_value("upgrades", upgrade)
	print(Global.upgrades)
