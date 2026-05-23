class_name SplashScreen extends Control

var _time_counter: float = 0.0
var _changing_rooms: bool = false

func _process(delta):
	_time_counter += delta
	if _time_counter > 1.0 and not _changing_rooms:
		_changing_rooms = true
		get_tree().change_scene_to(load("res://rooms/scn_main.tscn"))
