extends Projectile

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _projectile_ready() -> void:
	var player_source : PlayerSource 
	player_source = data[0]
	
	var sprite_name_index : int = GlobalScript.SPRITES.values().find(player_source.sprite_frame)
	var sprite_name : String = GlobalScript.SPRITES.keys().get(sprite_name_index)
	
	
	nodes.get("sprite").play(sprite_name)
	nodes.get("sprite").visible = true
	
	if direction == -1:
		nodes.get("sprite").flip_h = true

func _physics_process(_delta) -> void:
	move_and_slide()

func _body_entered(body : Node2D) -> void:
	
	if body.is_class("CharacterBody2D"):
		body.current_state = body.States.AIR
		body.air._jump()
		body.velocity.x += speed * direction
		body.velocity.y += -speed * 5
func _wall_entered(_nothing) -> void:
	queue_free()
