extends Interactable

@export var buttons : Array

var active = false

# Called when the node enters the scene tree for the first time.
func _ready():
	for i in get_parent().get_children():
		if i.name.contains("Button"):
			buttons.append(i)
	#for i in buttons:
		#i.just_pressed.connect(func(_body : Player):
			#for y in buttons:
				#if y.pressed == false:
					#return
			#active = true)

func _active():
	pass
