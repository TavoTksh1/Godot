extends CharacterBody2D

var is_touching = false
var move_speed = 700
var stopping_distance = 2  # Distancia mínima para detenerse

func _unhandled_input(event):
	if event.is_action_pressed("touch"):
		is_touching = true
	elif event.is_action_released("touch"):
		is_touching = false
		velocity = Vector2.ZERO  # Detener inmediatamente al soltar

func _physics_process(delta):
	if is_touching:
		var target_position = get_global_mouse_position()
		var distance = global_position.distance_to(target_position)
		
		if distance > stopping_distance:
			# Velocidad suavizada según distancia
			var current_speed = min(move_speed, distance * 5)
			var direction = (target_position - global_position).normalized()
			velocity = direction * current_speed
			# Aquí activar animación de caminar
		else:
			velocity = Vector2.ZERO
			global_position = target_position  # Asegura posición exacta
			# Aquí activar animación de idle/quieto
			
	move_and_slide()
