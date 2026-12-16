extends Node2D

signal scored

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
