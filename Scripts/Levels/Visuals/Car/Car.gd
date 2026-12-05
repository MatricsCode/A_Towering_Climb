extends Node2D
class_name Car

var nodes := {}
var direction = -1
var speed = 500

func _car_ready():
	z_index = 10
	
	nodes.set("sprite", AnimatedSprite2D.new())
	nodes.get("sprite").sprite_frames = preload("uid://crdbljoeohshu")
	add_child(nodes.get("sprite"))
	var sprite_frame : SpriteFrames = nodes.get("sprite").sprite_frames
	var names : Array = sprite_frame.get_animation_names()
	
	var animation = randi_range(0, names.size()-1)
	
	nodes.get("sprite").play(names.get(animation))
	
	position.y = randf_range(123.0, 233.0)
	
	speed = randf_range(5,50) * direction
	
	if direction == -1:
		nodes.get("sprite").flip_h = true

func _physics_process(_delta):
	
	
	if position.x > 10000 or position.x < -1000000:
		queue_free()
	
	position.x += speed * direction
