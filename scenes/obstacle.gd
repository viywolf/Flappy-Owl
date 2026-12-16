extends Node2D

signal scored
signal hit

const SPEED: float = 150

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.global_position.y += randf_range(0, 250)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	self.global_position.x -= SPEED * delta


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		scored.emit()


func _on_obs_2_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		hit.emit()


func _on_obs_1_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		hit.emit()
