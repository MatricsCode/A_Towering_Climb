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
	if data.size() > 0:
		print("Array Recieved")
	
	if emitter == "Effects":
		emitters.get("Effects").texture = data[0]
	
	emitters.get(emitter).emitting = true
func _stop_emitting(emitter : String, data : Array = []):
	emitters.get(emitter).emitting = false
	if data.size() > 0:
		print("Array Recieved")
