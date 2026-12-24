extends Ability

const BANANA_PEEL = preload("uid://biwyn4ai61hwm")

var timer : Timer

var min_time = 30
var max_time = 60

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = randf_range(min_time/increased_power, max_time/increased_power)
	timer.timeout.connect(_timeout)
	add_child(timer)
	#timer.start()

func _physics_process(_delta):
	if Input.is_action_just_pressed("Dev1"):
		_timeout()

func _timeout():
	Signals.spawn_projectile.emit([BANANA_PEEL, player.position, player._get_sprite_rotation(), 0, ["Banana Peel"]])
