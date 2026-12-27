extends AnimatedSprite2D

@onready var ray_cast_2d = $RayCast2D


func _ready():
	await get_tree().create_timer(0.1).timeout
	
	if ray_cast_2d.is_colliding():
		position.y = ray_cast_2d.get_collision_point().y - 160.0
		position.x = ray_cast_2d.get_collision_point().x
