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
	"boss":"You come to the boss fight.",
	"points1_5":"You get more points each kill.",
	"points2":"You get even more points each kill.",
	"points2_5":"You get even even more points each kill.",
	"heart": "You get an extra life each round.",
	"more_enemys": "More enemys spawn.",
	"jump": "You jump higher.",
	"fire": "You don't get any damage from the burning enemys.",
	"speed": "You get faster.",
}

var prices: = {
	"base": "",
	"enemy2":"",
	"enemy3":"",
	"boss":"",
	"points1_5":"",
	"points2":"",
	"points2_5":"",
	"heart": "",
	"more_enemys": "",
	"jump": "",
	"fire": "",
	"speed": "",
}
