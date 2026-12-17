extends Node2D

signal gift_picked_up

const ROTATION_SPEED = 500

var speed_x: float
var speed_y: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed_x = randf_range(100, 300)
	speed_y = randf_range(10, 100)
	self.global_position.x = randf_range(500, 1000)
	self.global_position.x += 500


func _physics_process(delta: float) -> void:
	self.global_position.x -= speed_x * delta
	self.global_position.y += speed_y * delta
	if self.global_position.y > 1500:
		queue_free()
	self.rotation += ROTATION_SPEED * delta / speed_x




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		gift_picked_up.emit()
		queue_free()
