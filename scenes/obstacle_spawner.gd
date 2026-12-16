extends Timer

var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")

func _on_timeout() -> void:
	add_child(obstacle_scene.instantiate())
