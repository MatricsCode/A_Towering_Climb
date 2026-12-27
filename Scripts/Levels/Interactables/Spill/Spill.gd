extends Node2D

signal player_exited(body)

var SLIP_DATA : Dictionary = {"Banana Peel" : [preload("uid://divido06nj2lw"), [1000, 25, 5]], 
	"Liquid Drum" : [preload("uid://c81q6uhqxyje7"), [self, {"speed" : 20}]],
	"Beans" : [preload("uid://divido06nj2lw"), [2500, 100, 3]]}

@export var area : Area2D

@export var animation : AnimationPlayer

## Data contains the type of spill (I.e. Banana Peel, Oil Drum, Beanz, etc) this spill is
var data : Array = []

@warning_ignore("unused_variable") var direction
@warning_ignore("unused_variable") var speed

func _ready():
	await get_tree().create_timer(0.1).timeout
	if $RayCast2D.is_colliding():
		position = $RayCast2D.get_collision_point()
	animation.play(data.get(0))
	
	area.body_entered.connect(_player_entered)
	area.body_exited.connect(_player_exited)
	
	if data.get(0) == "Banana Peel":
		var timer = Timer.new()
		add_child(timer)
		timer.timeout.connect(queue_free)
		timer.wait_time = randf_range(5,25)
		timer.start()
	
	if data.get(0) == "Liquid Drum":
		SLIP_DATA.get("Liquid Drum").get(1).set(2, data.get(1))

func _player_entered(body : Player):
	body.add_helper.emit(SLIP_DATA.get(data.get(0)).get(0), false, SLIP_DATA.get(data.get(0)).get(1))

func _player_exited(body : Player):
	player_exited.emit(body)
