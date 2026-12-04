extends Node

var points:float = 0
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
	"base": "0 Points",
	"enemy2":"10 Points",
	"enemy3":"50 Points",
	"boss":"1000 Points",
	"points1_5":"100 Points",
	"points2":"200 Points",
	"points2_5":"300 Points",
	"heart": "300 Points",
	"more_enemys": "100 Points",
	"jump": "100 Points",
	"fire": "500 Points",
	"speed": "200 Points",
}

func reset():
	points = 0
	music = true
	sfx = true

	upgrades = {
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

	tooltips = {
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

	prices = {
		"base": "0 Points",
		"enemy2":"10 Points",
		"enemy3":"50 Points",
		"boss":"1000 Points",
		"points1_5":"100 Points",
		"points2":"200 Points",
		"points2_5":"300 Points",
		"heart": "300 Points",
		"more_enemys": "100 Points",
		"jump": "100 Points",
		"fire": "500 Points",
		"speed": "200 Points",
	}
