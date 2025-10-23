extends CharacterBody2D

@onready var main = get_node("/root/Main")
@onready var player = get_node("/root/Main/player/jugador")

signal hit_player

var alive : bool
var entered : bool
var speed : int = 100
var direction : Vector2
const DROP_CHANCE : float = 0.1

func _ready():
	alive = true
	entered = false
	
	# Obtener el centro del mundo (no de la pantalla)
	var viewport = get_viewport()
	var camera = viewport.get_camera_2d()
	var world_center = Vector2.ZERO
	
	if camera:
		world_center = camera.global_position
	else:
		world_center = viewport.get_visible_rect().size / 2
	
	# Calcular dirección al centro
	var dist = world_center - global_position
	
	if abs(dist.x) > abs(dist.y):
		direction = Vector2(sign(dist.x), 0)  # Solo horizontal
	else:
		direction = Vector2(0, sign(dist.y))  # Solo vertical
	
	print("Enemigo en: ", global_position, " | Centro: ", world_center, " | Dirección: ", direction)

func _physics_process(_delta):
	if entered:
		# Calcular dirección fresca hacia el jugador
		var enemy_direction = (player.global_position - global_position).normalized()
		velocity = enemy_direction * speed
	else:
		# Usar dirección inicial al centro (ya normalizada)
		velocity = direction.normalized() * speed
	
	move_and_slide()
		
	if velocity.x != 0:
		$AnimatedSprite2D.flip_h = velocity.x < 0

func _on_entrance_timer_timeout():
	entered = true

func _on_area_2d_body_entered(_body):
	hit_player.emit()
