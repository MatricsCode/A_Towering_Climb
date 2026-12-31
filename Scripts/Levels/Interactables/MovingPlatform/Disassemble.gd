extends Effect

func _effect_ready():
	nodes.set("Timer", Timer.new())
	add_child(nodes.get("Timer"))
	nodes.get("Timer").timeout.connect(_activate)

func _activate():
	pass
