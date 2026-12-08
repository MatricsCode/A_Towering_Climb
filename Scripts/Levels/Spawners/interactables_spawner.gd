extends MultiplayerSpawner

@export var interactables : Array[PackedScene]
@export var data : Array[Dictionary]

func _ready():
	spawn_function = _spawning
	
	for i in interactables.size():
		spawn(i)

func _spawning(number : int):
	var child : Interactable = null
	
	child = interactables.get(number).instantiate()
	add_child(child)
	
	child._interactable_ready(data.get(number))
