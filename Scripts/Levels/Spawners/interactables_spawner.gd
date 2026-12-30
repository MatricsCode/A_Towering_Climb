extends MultiplayerSpawner

@export var interactables : Array[PackedScene]
@export var data : Array[Dictionary]

func _ready():
	spawn_function = _spawning
	
	for i in interactables.size()-1:
		spawn(i)
		get_child(i)._interactable_ready()

func _spawning(number : int):
	var child : Interactable = null
	
	child = interactables.get(number).instantiate()
	child.data = data.get(number)
	
	return child
