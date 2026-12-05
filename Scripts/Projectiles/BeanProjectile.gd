extends Projectile

var fly_time : float = randf_range(0, 100)

func _physics_process(_delta):
	fly_time = fly_time if fly_time < 361.0 else 0.0
	fly_time += 0.1
	nodes.sprite.rotation = sin(fly_time)
	
	move_and_slide()
	
	print(velocity.x)

func _body_entered(body : Node2D) -> void:
	body.add_helper.emit(preload("uid://divido06nj2lw"), [3000, 100, 5])
	queue_free()

func _wall_entered(_nothing) -> void:
	queue_free()
