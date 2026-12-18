extends CharacterBody2D

func _physics_process(_delta: float):
	const SPEED: float = 100
	velocity = SPEED * Input.get_vector("move_left","move_right","move_up","move_down")	
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("interact")):
		print("尝试交互")


func _on_battery_battery_entered_range(battery: Node2D) -> void:
	print(battery.name)
