extends Node
class_name Ability

@export var player : Player
@export var sprite : AnimatedSprite2D
@export var detectors : Node2D
@export var particle_effects : Node2D

var activation_state := 0
var current_state := false
var active := false
var did_switch := false

var removing := false

var increased_power : float = 1.0 ## Variable for passive abilities, which can have more than 1 instance

func _ready():
	player.start_ability.connect(func(ability : Script, data : Array):
		if ability != self.get_script():
			return
		_signal_ability(ability, data))
	player.reset_abilities.connect(func():
		active = false
		did_switch = false
		_reset_ability())
	_ability_ready()

func _ability_ready():
	pass

func _switch_to_state(overide := true, new_state := 0, additional := ""):
	_reset_vars()
	did_switch = overide
	active = overide
	if overide:
		player._switch_ability(player.States.ABILITY, additional)
	else:
		player._switch_ability(new_state, additional)

func _signal_ability(_ability : Script, _data : Array = []):
	pass

func _reset_ability():
	pass
func _reset_vars():
	pass

func _remove():
	removing = true
	queue_free()
