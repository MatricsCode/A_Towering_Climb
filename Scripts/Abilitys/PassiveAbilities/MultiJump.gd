extends Ability

var jump_count

func _ready():
	detectors.on_ground.connect(func(_is_true : bool): jump_count = 0)

func _process(_delta):
	if Input.is_action_just_pressed(player.inputs.Jump):
		_jump()

func _jump():
	if detectors.is_on_ground:
		return
	
	if jump_count < increased_power +1:
		jump_count += 1
		player.air._jump()
