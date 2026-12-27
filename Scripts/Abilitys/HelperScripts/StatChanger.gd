extends HelperScript

var current_stats : Array

func _helper_ready():
	if data.get(0) is int or data.get(0) is float:
		nodes.set("timer", Timer.new())
		add_child(nodes.get("timer"))
		nodes.get("timer").wait_time = data.get(0)
		nodes.get("timer").start()
		nodes.get("timer").timeout.connect(_finished)
	
	var count = 0
	
	for dict in player.main_vars.values():
		for key in dict.keys():
			
			for change_key in data.get(1).keys():
				if key == change_key:
					dict[key] += data.get(1)[change_key]
					player.main_vars_reset[count] += data.get(1)[change_key]
			
			count += 1
func _finished():
	var count = 0
	
	for dict in player.main_vars.values():
		for key in dict.keys():
			
			for change_key in data.get(1).keys():
				if key == change_key:
					dict[key] -= data.get(1)[change_key]
					player.main_vars_reset[count] -= data.get(1)[change_key]
			
			count += 1
	
	queue_free()
