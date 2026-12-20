class_name Battery extends Area2D

signal battery_entered_range(battery: Battery)
signal battery_exited_range(battery: Battery)

func _on_body_entered(body: Node2D) -> void:
	battery_entered_range.emit(self)


func _on_body_exited(body: Node2D) -> void:
	battery_exited_range.emit(self)

func pick_up() -> void:
	self.hide()
	monitoring=false

func put_down(current_position: Vector2) -> void:
	position=current_position
	self.show()
	monitoring=true
	
