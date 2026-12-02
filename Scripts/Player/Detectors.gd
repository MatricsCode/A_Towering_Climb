extends Node2D

signal on_roof(is_true : bool)
signal on_ground(is_true : bool)
signal on_wall(is_true : bool)
signal on_edge(is_true : bool)
signal half_on_ground(is_true : bool)

@export_group("Others")
@export var player : CharacterBody2D

@export_group("RayCasts")
@export var left_roof : RayCast2D
@export var right_roof : RayCast2D
@export var left_ground : RayCast2D
@export var right_ground : RayCast2D
@export var left_wall : RayCast2D
@export var right_wall : RayCast2D
@export var left_edge : RayCast2D
@export var right_edge : RayCast2D


var is_on_roof := false
var is_on_ground := false
var is_on_wall := false
var is_on_edge := false
var is_half_on_ground := false

var ignore := false

func _physics_process(_delta):
	if ignore:
		return
	
	_on_roof()
	_on_ground()
	_on_wall()
	_on_edge()

func _on_roof():
	var current_situation : bool
	
	var left_collision = left_roof.is_colliding()
	var right_collision = right_roof.is_colliding()
	
	if left_collision or right_collision:
		current_situation = true
	
	else:
		current_situation = false
	
	if current_situation != is_on_roof:
		on_roof.emit(current_situation)
		is_on_roof = current_situation
func _on_ground():
	var current_situation : bool
	var current_half_situation : bool
	
	var left_collision = left_ground.is_colliding()
	var right_collision = right_ground.is_colliding()
	
	if left_collision && !right_collision or !left_collision && right_collision:
		current_situation = true
		current_half_situation = true
	elif left_collision and right_collision:
		current_situation = true
		current_half_situation = false
	else:
		current_situation = false
		current_half_situation = false
	
	if current_situation != is_on_ground:
		on_ground.emit(current_situation)
		is_on_ground = current_situation
	
	if current_half_situation != is_half_on_ground:
		half_on_ground.emit(current_half_situation)
		is_half_on_ground = current_half_situation
func _on_wall():
	var current_situation : bool
	
	var left_collision = left_wall.is_colliding()
	var right_collision = right_wall.is_colliding()
	
	if left_collision or right_collision:
		current_situation = true
	else:
		current_situation = false
	
	if current_situation != is_on_wall:
		on_wall.emit(current_situation)
		is_on_wall = current_situation
func _on_edge():
	var current_situation : bool
	
	var left_collision = left_edge.is_colliding()
	var right_collision = right_edge.is_colliding()
	
	if left_collision or right_collision:
		current_situation = true
	else:
		current_situation = false
	
	if current_situation != is_on_edge:
		on_edge.emit(current_situation)
		is_on_edge = current_situation

func _return_direction():
	if left_roof.is_colliding() or  left_ground.is_colliding() or left_wall.is_colliding() or left_edge.is_colliding():
		return -1
	elif right_roof.is_colliding() or  right_ground.is_colliding() or right_wall.is_colliding() or right_edge.is_colliding():
		return 1
