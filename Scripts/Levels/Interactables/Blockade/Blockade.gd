extends Interactable

var wall_type : String

const GLASS_WALL : Dictionary = {"MinTime" : 0.5, "MaxTime" : 2.0}

var timer : Timer

func _interactable_ready() -> void:
	_stick_to_ground()
	position = data.get("Position")
	wall_type = data.get("WallType")
	if wall_type == "Glass":
		timer = Timer.new()
		add_child(timer)
		timer.wait_time = randf_range(GLASS_WALL.get("MinTime"), GLASS_WALL.get("MaxTime"))
		timer.timeout.connect(_play_glitter)
		timer.start()
	elif wall_type == "Tape":
		$CollisionShape2D.position.y = -50.0
		$CollisionShape2D.shape.size.y = 100
		area.get_child(0).position.y = -50.0
		area.get_child(0).shape.size.y = 100
	
	var anim = str("default_%s" % wall_type.to_lower())
	sprite.play(anim)

func _play_glitter():
	if sprite.animation != "broken_glass":
		sprite.play("default_glass")
		timer.wait_time = randf_range(GLASS_WALL.get("MinTime"), GLASS_WALL.get("MaxTime"))
