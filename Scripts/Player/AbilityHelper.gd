extends Node

@export var player : Player
@export var nodes : Dictionary[String, Node] = {}

func _ready():
	player.add_helper.connect(_add_helper)

func _add_helper(helper_script : Script, data := []):
	var helper_ability = Node.new()
	
	helper_ability.set_script(helper_script)
	
	helper_ability.data = data
	helper_ability.player = player
	helper_ability.nodes.assign(nodes)
	
	add_child(helper_ability)
	
	helper_ability._helper_ready()
