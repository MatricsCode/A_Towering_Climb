extends Projectile

func projectile_ready() -> void:
	nodes.sprite.rotation_degrees *= randf_range(-45, 45)
	
