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

var tooltips: = {
	"base": "",
	"enemy2":"Add a new enemy that runs faster.",
	"enemy3":"Add a new enemy that splits by dieing into to smaller enemys.",
	"boss":"Jurek ist noch nicht so weit.",
	"points1_5":"Jurek ist noch nicht so weit.",
	"points2":"Jurek ist noch nicht so weit.",
	"points2_5":"Jurek ist noch nicht so weit.",
	"heart": "Jurek ist noch nicht so weit.",
	"more_enemys": "Jurek ist noch nicht so weit.",
	"jump": "Jurek ist noch nicht so weit.",
	"fire": "Jurek ist noch nicht so weit.",
	"speed": "Jurek ist noch nicht so weit.",
}
