extends Ability

var timer : Timer

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = 30
	timer.timeout.connect(_timeout)
	add_child(timer)

func _timeout():
	pass
