extends Sprite2D

@export var base_disabled = preload("res://Assets/Graphics/upgradebase.png")
@export var base_enabled = preload("res://Assets/Graphics/upgradebase.png")
@export var base_price = 0

func _ready():
	hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_upgrade_base_pressed() -> void:
	if Global.points >= base_price:
		$UpgradeBase.texture_normal = base_enabled
		Global.points -= base_price
