extends Node2D

@onready var final_score_label: Label = $CanvasLayer/GameOverScreen/VBoxContainer/FinalScoreLabel
@onready var game_over_screen: Control = $CanvasLayer/GameOverScreen


var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")

var is_spawning: bool = true

var score: int = 0

func _on_obstacle_spawner_timeout() -> void:
	if is_spawning == false: return
	var new_obstacle: Node2D = obstacle_scene.instantiate()
	new_obstacle.scored.connect(increase_score)
	new_obstacle.hit.connect(die)
	$Obstacles.add_child(new_obstacle)


func increase_score() -> void:
	score += 1
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)


func die() -> void:
	is_spawning = false
	for obstacle in $Obstacles.get_children():
		obstacle.speed = 0
	final_score_label.text = "Final Score: " + str(score)
	game_over_screen.show()


func _on_play_again_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
