extends Node2D
class_name Car

var nodes := {}
var direction = 0
var speed = 500

func _ready():
	nodes.set("sprite", AnimatedSprite2D.new())
	nodes.get("sprite").sprite_frames = preload("uid://cfoxbudysmmgk")
	add_child(nodes.get("sprite"))
	nodes.get("sprite").play("walk")
	
	position = Vector2.ZERO
	
	while direction == 0:
		direction = randi_range(-1,1)
	
	speed = randf_range(5,25)

func _physics_process(_delta):
	position.x += speed * direction
