extends CharacterBody2D

var nearby_battery: Battery = null
var carried_battery: Battery = null

var player_current: PlayerStatus = PlayerStatus.NORMAL

const NORMAL_SPEED: float = 200

enum PlayerStatus {
	NORMAL,
	CARRYING,
}

func _physics_process(_delta: float):
	var speed;
	if (player_current==PlayerStatus.CARRYING):
		speed=NORMAL_SPEED*0.75
	else:
		speed=NORMAL_SPEED
		
	velocity = speed * Input.get_vector("move_left","move_right","move_up","move_down")
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("interact")):
		match player_current:
			PlayerStatus.NORMAL:
				on_pickup_battery(nearby_battery)
			PlayerStatus.CARRYING:
				on_put_down_battery(carried_battery)

func on_pickup_battery(battery: Battery) -> void:
	if(nearby_battery == null):
		return
	carried_battery = battery
	battery.pick_up()
	player_current = PlayerStatus.CARRYING
	$CarriedBatterySprite.show()

func on_put_down_battery(battery: Battery) -> void:
	carried_battery = null
	battery.put_down(global_position)
	player_current = PlayerStatus.NORMAL
	$CarriedBatterySprite.hide()

func _on_battery_battery_entered_range(battery: Battery) -> void:
	if(nearby_battery == null):
		nearby_battery = battery


func _on_battery_battery_exited_range(battery: Battery) -> void:
	if(nearby_battery == battery):
		nearby_battery = null
