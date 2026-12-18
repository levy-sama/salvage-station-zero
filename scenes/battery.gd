extends Area2D

signal battery_entered_range(battery: Node2D)

var player_in_range: bool = false

func _on_body_entered(body: Node2D) -> void:
	player_in_range = true
	battery_entered_range.emit(self)


func _on_body_exited(body: Node2D) -> void:
	player_in_range = false
	battery_entered_range.emit()
