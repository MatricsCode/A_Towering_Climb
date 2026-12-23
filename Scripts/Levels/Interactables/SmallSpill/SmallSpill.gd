extends Node2D

const SLIP_DATA : Dictionary = {"Banana Peel" : [preload("uid://divido06nj2lw"), [1000, 100, 5]]}

@export var area : Area2D

var sticky := false

## Data contains the type of spill (I.e. Banana Peel, Oil Drum, Beanz, etc) this spill is
var data : Array = []

@warning_ignore("unused_variable") var direction
@warning_ignore("unused_variable") var speed

func _ready():
	
	
	
	area.body_entered.connect(_player_entered)

func _player_entered(body : Player):
	body.add_helper.emit(SLIP_DATA.get(data.get(0)).get(0), SLIP_DATA.get(data.get(0)).get(1))
 
