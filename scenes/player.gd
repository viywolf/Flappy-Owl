extends CharacterBody2D


const GRAVITY: float = 900
const FLAP_SPEED: float = -400

func _physics_process(delta: float) -> void:
	self.velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("space"):
		self.velocity.y = FLAP_SPEED

	move_and_slide()
