extends Node

var timer : Timer

func _ready():
	timer = Timer.new()
	add_child(timer)
	timer.timeout.connect(_spawn_car)
	timer.wait_time = randf_range(0.5,2.5)
	timer.start()

func _spawn_car():
	timer.wait_time = randf_range(0.5,2.5)
	timer.start()
	
	var car = Car.new()
	add_child(Car.new())
	
	var direction = 0
	
	while direction == 0:
		direction = randi_range(-1, 1)
	
	car.position.x = 100000 * direction
	car.direction = direction
	car._car_ready()
