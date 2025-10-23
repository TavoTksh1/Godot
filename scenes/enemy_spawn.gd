extends Node2D

@onready var main = get_node("/root/Main/main")

signal hit_p  # Considera nombrarlo "hit_player" para más claridad

var slime_scene := preload("res://scenes/slime.tscn")
var spawn_points := []

func _ready() -> void:
	for i in get_children():
		if i is Marker2D:
			spawn_points.append(i)

func _on_timer_timeout():
	var spawn = spawn_points[randi() % spawn_points.size()]
	var slime = slime_scene.instantiate()
	slime.position = spawn.position  # Cambié a global_position
	slime.hit_player.connect(hit)
	main.add_child(slime)
	
func hit():
	hit_p.emit()
