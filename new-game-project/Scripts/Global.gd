extends Node

var points:int = 0
var music:bool = true
var sfx:bool = true

func _ready() -> void:
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"),not sfx)
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"),not music)

#Upgrades
var upgrades: = {
	"enemy2":false,
	"enemy3":false,
	"boss":false,
	"points15":false,
	"points2":false,
	"points25":false,
	"extra_life": false,
	"higher_jump": false,
	"more_enemys": false,
	"no_firedamage": false,
	"more_speed": false,
}
