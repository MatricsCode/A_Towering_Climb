extends Interactable

var doors : Array = []

func _interactable_ready() -> void:
	for i : int in data.get(0):
		doors.append(get_parent().get_child(i))
