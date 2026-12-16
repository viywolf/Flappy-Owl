extends Node2D

var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")

var score = 0

func _on_obstacle_spawner_timeout() -> void:
	var new_obstacle: Node2D = obstacle_scene.instantiate()
	new_obstacle.scored.connect(increase_score)
	new_obstacle.hit.connect(die)
	add_child(new_obstacle)

func increase_score() -> void:
	score += 1
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)


func die() -> void:
	print("dead")
	pass
