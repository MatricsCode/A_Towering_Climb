extends Node2D
class_name Car

var nodes := {}
var direction = -1
var speed = 500

func _ready():
	z_index = randi_range(0,10)
	
	nodes.set("sprite", AnimatedSprite2D.new())
	nodes.get("sprite").sprite_frames = preload("uid://cfoxbudysmmgk")
	add_child(nodes.get("sprite"))
	nodes.get("sprite").play("walk")
	
	nodes.set("label", Label.new())
	nodes.get("label").text = "This is a car"
	add_child(nodes.get("label"))
	nodes.get("label").position.y -= 50
	nodes.get("label").scale = Vector2(2,2)
	
	position = Vector2.ZERO
	
	while direction == 0:
		direction = randi_range(-1,1)
	
	
	
	speed = randf_range(5,25)

func _physics_process(_delta):
	if position.x > 10000 or position.x < -1000000:
		queue_free()
	
	position.x += speed * direction
