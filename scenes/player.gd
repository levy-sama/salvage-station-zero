extends CharacterBody2D

func _physics_process(_delta: float):
	const SPEED: float = 100
	velocity = SPEED * Input.get_vector("move_left","move_right","move_up","move_down")	
	move_and_slide()
