extends Ability

const BEAN_PROJECTILE = preload("uid://braksrjkmjujf")

var collected_beans = 0

func _ability_ready():
	pass

func _physics_process(_delta):
	if (collected_beans > 0 && Input.is_action_just_pressed(player.inputs.get("Ability"))
		 && !player.main_vars.other_vars.get("ability_overide")):
		_shoot_bean()

func _shoot_bean():
	collected_beans -= 1
	Signals.spawn_projectile.emit([BEAN_PROJECTILE, player.position, 
		player._get_sprite_rotation(), 750 * increased_power, [player._get_sprite_rotation()]])

func _signal_ability(_ability : Script, data : Array = []):
	collected_beans += data.get(0)
