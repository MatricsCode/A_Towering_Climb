extends CharacterBody2D
class_name Projectile

@export var nodes : Dictionary[String, Node]

var direction : int
var speed : float
var data : Array

func _ready() -> void:
	velocity.x = direction * speed
	await get_tree().create_timer(0.1).timeout
	
	_projectile_ready()
	
	nodes.get("body_area").body_entered.connect(_body_entered)
	nodes.get("body_area").body_exited.connect(_body_exited)
	
	nodes.get("wall_area").body_entered.connect(_wall_entered)
	nodes.get("wall_area").body_exited.connect(_wall_exited)

func _projectile_ready() -> void:
	pass

func _body_entered(_body : Node2D) -> void:
	pass
func _body_exited(_body : Node2D) -> void:
	pass

func _wall_entered(_nothing) -> void:
	pass
func _wall_exited(_nothing) -> void:
	pass
