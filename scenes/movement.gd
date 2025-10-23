extends CharacterBody2D

var player_speed : int
var player_stopping_distance : int
var player_screen_size : Vector2

func _ready():
	player_screen_size = get_viewport_rect().size
	position = player_screen_size / 2  # Aparece en el centro
	player_speed = 200
	player_stopping_distance = 2

func _physics_process(_delta):
	var player_target_position = get_global_mouse_position()
	var player_distance = global_position.distance_to(player_target_position)
	
	# Calcular dirección para animación (4 direcciones)
	var player_direction_vector = (player_target_position - global_position).normalized()
	var player_angle = snappedf(player_direction_vector.angle(), PI/2) / (PI/2)
	player_angle = wrapi(int(player_angle), 0, 4)
	
	# Animación
	$AnimatedSprite2D.animation = "walk" + str(player_angle)
	
	# Mantener dentro de pantalla
	position = position.clamp(Vector2.ZERO, player_screen_size)
	
	if player_distance > player_stopping_distance:
		var player_current_speed = min(player_speed, player_distance * 5)
		velocity = player_direction_vector.normalized() * player_current_speed
		$AnimatedSprite2D.play()
	else:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.animation = "walk1"
		$AnimatedSprite2D.frame = 0
		
	move_and_slide()
