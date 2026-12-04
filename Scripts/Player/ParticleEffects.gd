extends Node2D

@export var player : Player

signal start(emitter : String, data : Array)
signal stop(emitter : String, data : Array)

var emitters = {}

func _ready():
	for i in get_children():
		emitters[i.name] = i
	
	start.connect(_start_emitting)
	stop.connect(_stop_emitting)

func _start_emitting(emitter : String, data : Array = []):
	emitters.get(emitter).emitting = true
	
	if emitter == "Effects":
		emitters.get("Effects").texture = data[0]
	
	if emitter == "Climbing":
		if emitters.get("Climbing").position.x > 0 && data.get(0) == -1 or emitters.get("Climbing").position.x < 0 && data.get(0) == 1:
			emitters.get("Climbing").position.x *= -1
	
	emitters.get(emitter).emitting = true
func _stop_emitting(emitter : String, data : Array = []):
	emitters.get(emitter).emitting = false
	if data.size() > 0:
		print("Array Recieved")
