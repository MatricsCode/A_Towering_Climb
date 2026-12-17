extends Node

func steve(duration, intensity, direction, cam):
	
		var count = 0
		if count >= duration * 100:
			return
		else:
			cam.offset = Vector2(randf_range(intensity*-1,intensity),randf_range(intensity*-1,intensity))*direction
