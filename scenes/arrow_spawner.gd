extends Node2D

@onready var arrow_scene = preload("res://scenes/arrow.tscn")
@onready var spawn_timer = $SpawnTimer
@onready var screen_size = get_viewport().get_visible_rect().size

func _ready() -> void:
	spawn_timer.timeout.connect(_on_SpawnTimer_timeout)
	
func _on_SpawnTimer_timeout():
	var arrow =arrow_scene.instantiate()
	var player = get_node("/root/Game/Player")
	var side = randi() % 2 # 0 de droite a gauche et 1 de haut vers le bas
	
	if side == 0:
		# horizontal arrow
		var target_player = randf() < 0.5
		
		var y_spawn: float
		if target_player: 
			y_spawn = player.global_position.y - 10
		else:
			y_spawn = randf_range(0, player.global_position.y -10)
		
		y_spawn = clamp(y_spawn, 0, player.global_position.y -10)
		
		arrow.position = Vector2(screen_size.x + 100, y_spawn)
		arrow.direction = Vector2.LEFT
	elif side == 1:
		
		var x = randf_range(0, screen_size.x)
		arrow.position = Vector2(x, -100)
		arrow.direction = Vector2.DOWN
	
	get_tree().current_scene.add_child(arrow)
