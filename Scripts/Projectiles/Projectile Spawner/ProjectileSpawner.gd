extends MultiplayerSpawner

func _ready():
	spawn_function = _spawn_projectile
	
	Signals.spawn_projectile.connect(spawn)

func _spawn_projectile(data : Array):
	var projectile = data.get(0).instantiate()
	
	projectile.position.x = data.get(1).x + 43.0 * data.get(2)
	projectile.position.y = data.get(1).y - 81
	
	projectile.direction = data.get(2)
	projectile.speed = data.get(3)
	projectile.data = data.get(4)
	
	projectile.set_multiplayer_authority(1)
	
	return projectile
