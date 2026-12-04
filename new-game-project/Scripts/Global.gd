extends Node

var points:int = 0
var music:bool = true
var sfx:bool = true

func _ready() -> void:
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"),not sfx)
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"),not music)

#Upgrades
var upgrades: = {
	"base": false,
	"enemy2":false,
	"enemy3":false,
	"boss":false,
	"points1_5":false,
	"points2":false,
	"points2_5":false,
	"heart": false,
	"more_enemys": false,
	"jump": false,
	"fire": false,
	"speed": false,
}
