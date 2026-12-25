extends Interactable

signal just_pressed(body : Player)

var pressed = false

# Called when the node enters the scene tree for the first time.
func _ready():
	area.body_entered.connect(_pressed)
func _pressed(body : Player):
	just_pressed.emit(body)
	pressed = true
