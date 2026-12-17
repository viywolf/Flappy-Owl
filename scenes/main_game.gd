extends Node2D

@onready var final_score_label: Label = $CanvasLayer/GameOverScreen/VBoxContainer/FinalScoreLabel
@onready var game_over_screen: Control = $CanvasLayer/GameOverScreen


var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")
var gift_scene: PackedScene = load("res://scenes/gift.tscn")

var is_spawning_obs: bool = true
var obs_spawned: int = 0

var is_spawning_gifts: bool = false
var gifts_spawned: int = 0

var score: int = 0


func _process(_delta: float) -> void:
	if obs_spawned >= 6:
		is_spawning_obs = false
		is_spawning_gifts = true
		obs_spawned = 0
		
	if gifts_spawned >= 10:
		is_spawning_obs = true
		is_spawning_gifts = false
		gifts_spawned = 0
		
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)


func _on_obstacle_spawner_timeout() -> void:
	if is_spawning_obs:
		var new_obstacle: Node2D = obstacle_scene.instantiate()
		new_obstacle.scored.connect(increase_score)
		new_obstacle.hit.connect(die)
		$Obstacles.add_child(new_obstacle)
		obs_spawned += 1
	elif is_spawning_gifts:
		spawn_gift()


func increase_score() -> void:
	score += 1


func die() -> void:
	is_spawning_obs = false
	for obstacle in $Obstacles.get_children():
		obstacle.speed = 0
	final_score_label.text = "Final Score: " + str(score)
	game_over_screen.show()
	$Player.enabled = false
	

func spawn_gift() -> void:
	var new_gift: Node2D = gift_scene.instantiate()
	new_gift.gift_picked_up.connect(gift_picked_up)
	$Gifts.add_child(new_gift)
	gifts_spawned += 1
	
	
func gift_picked_up() -> void:
	score += 1


func _on_play_again_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
