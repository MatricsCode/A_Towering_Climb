extends Node

@export var player : Player
@export var nodes : Dictionary[String, Node] = {}

func _ready():
	player.add_helper.connect(_add_helper)

func _add_helper(helper_script : Script, can_have_multiple : bool, data := []):
	var helper_ability = Node.new()
	var has_helper := false
	
	for i in get_children():
		if i.get_script() == helper_script:
			has_helper = true
	
	if has_helper && !can_have_multiple:
		return
	
	helper_ability.set_script(helper_script)
	
	helper_ability.data = data
	helper_ability.player = player
	helper_ability.nodes.assign(nodes)
	
	add_child(helper_ability)
	
	helper_ability._helper_ready()
