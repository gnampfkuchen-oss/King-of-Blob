extends Area2D
@export var speed: float = 150.0
@export var lifes: int = 12
var attaking:bool = false

signal attak(number)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("boss")
	$AnimatedSprite2D.play("walk")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (position.x >= 1115):
		speed = speed * -1
		$AnimatedSprite2D.flip_h = true
	elif (position.x <= 5):
		speed = speed * -1
		$AnimatedSprite2D.flip_h = false
	position.x += speed * delta
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		lifes -= 1
	if lifes == 10:
		wave(1)
		await get_tree().create_timer(1.4).timeout
		$Swordon.play()
		attaking = true
		$AnimatedSprite2D.play("attak")
		await get_tree().create_timer(3.3).timeout
		$Swordof.play()
		attaking = false
		$AnimatedSprite2D.play("walk")
	if lifes == 7:
		wave(2)
		await get_tree().create_timer(1.6).timeout
		$Swordon.play()
		attaking = true
		$AnimatedSprite2D.play("attak")
		await get_tree().create_timer(7).timeout
		$Swordof.play()
		attaking = false
		$AnimatedSprite2D.play("walk")
	if lifes == 4:
		wave(3)
		await get_tree().create_timer(2.6).timeout
		$Swordon.play()
		attaking = true
		$AnimatedSprite2D.play("attak")
		await get_tree().create_timer(3.5).timeout
		$Swordof.play()
		attaking = false
		$AnimatedSprite2D.play("walk")
	if lifes <= 0:
		$AnimatedSprite2D.play("smashed")
		get_tree().paused = true
		await get_tree().create_timer(1.5).timeout
		get_tree().paused = false
		get_tree().change_scene_to_file("res://Scenes/won.tscn")

func wave(number):
	attak.emit(number)
