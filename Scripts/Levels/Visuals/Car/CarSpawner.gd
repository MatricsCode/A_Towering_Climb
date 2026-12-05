extends Node

var timer : Timer

func _ready():
	timer = Timer.new()
	add_child(timer)
	timer.timeout.connect(_spawn_car)
	timer.wait_time = randf_range(0.5,2.5)
	timer.start()
	
	var count = randi_range(5, 25)
	while count > 0:
		_spawn_car(true)
		count -= 1

func _spawn_car(overide := false):
	if !overide:
		timer.wait_time = randf_range(0.5,2.5)
		timer.start()
	
	var car = Car.new()
	add_child(car)
	
	var direction = 0
	
	while direction == 0:
		direction = randi_range(-1, 1)
	
	car.position.x = 5000 * direction * -1
	
	if overide:
		car.position.x = randf_range(-2500, 2500) * direction * -1
	car.direction = direction
	
	car._car_ready()
