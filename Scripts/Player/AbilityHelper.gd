extends Node

@export var player : Player
@export var nodes : Dictionary[String, Node] = {}

func _ready():
	player.add_helper.connect(_add_helper)

func _add_helper(helper_ability : HelperScript):
	helper_ability.player = player
	helper_ability.nodes.assign(nodes)
	
	add_child(helper_ability)
