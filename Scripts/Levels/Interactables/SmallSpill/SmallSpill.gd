extends Node2D

const SLIP_DATA : Dictionary = {"Banana Peel" : [preload("uid://divido06nj2lw"), [1000, 25, 5]], 
	"Liquid Drum" : [preload("uid://c81q6uhqxyje7"), []]}

@export var area : Area2D

@export var animation : AnimationPlayer

var sticky := false

## Data contains the type of spill (I.e. Banana Peel, Oil Drum, Beanz, etc) this spill is
var data : Array = []

@warning_ignore("unused_variable") var direction
@warning_ignore("unused_variable") var speed

func _ready():
	
	await get_tree().create_timer(0.1).timeout
	if $RayCast2D.is_colliding():
		position = $RayCast2D.get_collision_point()
	
	#animation.play(data.get(0))
	#
	#await animation.animation_finished
	
	area.body_entered.connect(_player_entered)

func _player_entered(body : Player):
	body.add_helper.emit(SLIP_DATA.get(data.get(0)).get(0), false, SLIP_DATA.get(data.get(0)).get(1))
 
