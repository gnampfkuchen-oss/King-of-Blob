extends CharacterBody2D

var gravity = 0
var speed = 140.0
var max_speed = 350.0
var acceleration = 920.0
var deceleration = 4000.0
var damage = 1
var tween: Tween
var dead:bool = false
var extra_lifes = 1
var speed_boost = 1

signal point(pointss: int)
signal shake(intensity, duration)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity = 0
	while not Input.is_action_pressed("right") and not Input.is_action_pressed("left") : await get_tree().process_frame
	$hint.hide()
	gravity = 15
	if Global.upgrades["heart"]:
		extra_lifes += 1
	if Global.upgrades["speed"]:
		speed_boost = 1.05

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dead:
		return
	if Input.is_action_pressed("right") and not is_on_floor():
		speed = move_toward(speed * speed_boost, 1 * max_speed, acceleration * (3 if speed < 0 else 1) * delta)
	elif Input.is_action_pressed("left") and not is_on_floor():
		speed = move_toward(speed * speed_boost, -1 * max_speed, acceleration * (3 if speed > 0 else 1) * delta)
	else:
		speed = move_toward(speed * speed_boost, 0.0, deceleration * delta)

	if velocity.y > 225:
		squeeze()
	if velocity.y > 0:
		$AnimatedSprite2D.play("down")
	if velocity.y < 0:
		$AnimatedSprite2D.play("up")
	if velocity.y == 0 and not dead:
		$AnimatedSprite2D.scale = Vector2(5, 5)
		$AnimatedSprite2D.play("default")
	
	velocity.x = speed 
	velocity.y += gravity
	velocity.y = clamp(velocity.y, -700.0, 700.0)
	position += velocity * delta
	move_and_slide()
	clamp_to_screen()
	

func bouncefunc(force):
	if Global.upgrades["jump"]:
		velocity.y = -force -50
	else:
		velocity.y = -force 

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Arena":
		die("ground")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if dead:
		return
	squash()
	if area.is_in_group("enemy1"):
		bouncefunc(randi_range(520,580))
		point.emit(1)
		shake.emit(3, 0.35)
		$smash.pitch_scale = randf_range(1.3, 1.5)
		$smash.play()
	elif area.is_in_group("enemy2"):
		bouncefunc(randi_range(615,665))
		point.emit(2)
		shake.emit(7.5, 0.25)
		$smash.pitch_scale = randf_range(1.5, 1.6)
		$smash.play()
	elif area.is_in_group("enemy3"):
		bouncefunc(randi_range(270,320))
		point.emit(3)
		shake.emit(11, 0.7)
		$smash.pitch_scale = randf_range(0.9, 1.1)
		$smash.play()
		$Bigparticle1.emitting = true
		$Bigparticle2.emitting = true
	elif area.is_in_group("fire"):
		die("fire")
		$smash.play()
		shake.emit(7.5, 0.25)
	elif area.is_in_group("boss"):
		if area.attaking:
			die("boss")
		else:
			$smash.play()
			point.emit(5 * damage)
			bouncefunc(600)
		

func clamp_to_screen() -> void:
	var rect := get_viewport_rect()
	position.x = clamp(position.x, 0.0, rect.size.x - 50)

func _on_countdown_finished() -> void:
	$CollisionShape2D.set_deferred("disabled", false)
	gravity = 15

func squash():
	if dead:
		return
	reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(5.7,4), 0.15)
	await get_tree().create_timer(0.15).timeout
	reset_tween()
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(5,5), 0.35)

func squeeze():
	reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	if dead:
		tween.tween_property($AnimatedSprite2D, "scale", Vector2(5,5), 0.1)
	else:
		tween.tween_property($AnimatedSprite2D, "scale", Vector2(5,6.5), 0.25)

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()

func die(cause):
<<<<<<< HEAD
			if dead:
				return
			dead = true
			
			if tween:
				tween.kill()
				$AnimatedSprite2D.scale = Vector2(5, 5)
			
			$AnimatedSprite2D.play("dead")
			$lose.play()
			$Slimeparticle/Slimeparticle1.emitting = true
			$Slimeparticle/Slimeparticle2.emitting = true
			$Slimeparticle/Slimeparticle3.emitting = true
			
			$CollisionShape2D.set_deferred("disabled", true)
			
			if cause == "fire" and extra_lifes < 1:
				$flame.play()
				await get_tree().create_timer(0.7).timeout
			elif cause == "fire" and extra_lifes >= 1:
				extra_lifes -= 1
			else:
				await get_tree().create_timer(1).timeout
			ConfigFileHandler.save_vars()
			ConfigFileHandler.save_upgrades()
			
			$"/root/Main/UI/MarginContainer/Menu".show()
			
=======
	if dead:
		return
	dead = true
	
	if tween:
		tween.kill()
		$AnimatedSprite2D.scale = Vector2(5, 5)
	
	$AnimatedSprite2D.play("dead")
	$lose.play()
	$Slimeparticle/Slimeparticle1.emitting = true
	$Slimeparticle/Slimeparticle2.emitting = true
	$Slimeparticle/Slimeparticle3.emitting = true
	
	$CollisionShape2D.set_deferred("disabled", true)
	
	if cause == "fire" and extra_lifes < 1:
		await get_tree().create_timer(0.5).timeout
	elif cause == "fire" and extra_lifes >= 1:
		extra_lifes -= 1
	else:
		await get_tree().create_timer(1).timeout
	ConfigFileHandler.save_vars()
	ConfigFileHandler.save_upgrades()
	
	$"/root/Main/UI/MarginContainer/Menu".show()
	
>>>>>>> 43edd1c8949bbbdecf52697aecfab8191bea7b0d
