extends Ability

const BANANA_PEEL = preload("uid://biwyn4ai61hwm")

var timer : Timer

var min_time = 10
var max_time = 30

var waiting = false

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = randf_range(min_time/increased_power, max_time/increased_power)
	timer.timeout.connect(_timeout)
	add_child(timer)
	timer.start()

func _process(_delta):
	if waiting && player.current_state == player.States.GROUND:
		waiting = false
		Signals.spawn_projectile.emit([BANANA_PEEL, player.position, player._get_sprite_rotation(), 0, ["Banana Peel"]])

func _timeout():
	waiting = true
