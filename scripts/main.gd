class_name MainGame extends Node

const MAX_SHUFFLE_IDX: int = 5
const TICK_LENGTH: float = 0.1

export(Array) var entries: Array

export(NodePath) var shuffle_mouth: NodePath
export(NodePath) var shuffle_eyes: NodePath
export(NodePath) var shuffle_hair: NodePath
export(NodePath) var shuffle_top: NodePath
export(NodePath) var shuffle_bottom: NodePath

export(NodePath) var label_mouth: NodePath
export(NodePath) var label_eyes: NodePath
export(NodePath) var label_hair: NodePath
export(NodePath) var label_top: NodePath
export(NodePath) var label_bottom: NodePath
export(NodePath) var label_name: NodePath

var _shuffle_mouth: Sprite
var _shuffle_eyes: Sprite
var _shuffle_hair: Sprite
var _shuffle_top: Sprite
var _shuffle_bottom: Sprite

var _mouth_idx: int = -1
var _eyes_idx: int = -1
var _hair_idx: int = -1
var _top_idx: int = -1
var _bottom_idx: int = -1

var _current_shuffle_idx: int = 0
var _tick_counter: float = 0.0

func _ready():
	_shuffle_mouth = get_node(shuffle_mouth)
	_shuffle_eyes = get_node(shuffle_eyes)
	_shuffle_hair = get_node(shuffle_hair)
	_shuffle_top = get_node(shuffle_top)
	_shuffle_bottom = get_node(shuffle_bottom)
	
	reset()
	update_entries()

func update_entries() -> void:
	_shuffle_mouth.texture = entries[_mouth_idx].mouth if _mouth_idx > -1 else null
	_shuffle_eyes.texture = entries[_eyes_idx].eyes if _eyes_idx > -1 else null
	_shuffle_hair.texture = entries[_hair_idx].hair if _hair_idx > -1 else null
	_shuffle_top.texture = entries[_top_idx].top if _top_idx > -1 else null
	_shuffle_bottom.texture = entries[_bottom_idx].bottom if _bottom_idx > -1 else null
	
	get_node(label_mouth).text = entries[_mouth_idx].name if _mouth_idx > -1 else ""
	get_node(label_eyes).text = entries[_eyes_idx].name if _eyes_idx > -1 else ""
	get_node(label_hair).text = entries[_hair_idx].name if _hair_idx > -1 else ""
	get_node(label_top).text = entries[_top_idx].name if _top_idx > -1 else ""
	get_node(label_bottom).text = entries[_bottom_idx].name if _bottom_idx > -1 else ""

func update_name() -> void:
	var label: Label = get_node(label_name)
	
	var display_name: String = ""
	var name_array: Array = [entries[_mouth_idx].name, entries[_eyes_idx].name, entries[_hair_idx].name, entries[_top_idx].name, entries[_bottom_idx].name]
	for i in name_array.size():
		var cur_name: String = name_array[i]
		var subsec: int = floor(cur_name.length() / 5)
		
		if i != name_array.size() - 1:
			display_name += cur_name.substr(subsec * i, subsec)
		else:
			display_name += cur_name.substr(subsec * i)
	
	label.text = display_name

func _process(delta):
	_tick_counter += delta
	if _tick_counter > TICK_LENGTH:
		increase_index()
		update_entries()
		
		_tick_counter = 0

func increase_index() -> void:
	match _current_shuffle_idx:
		0:
			_mouth_idx = (_mouth_idx + 1) % entries.size()
		1:
			_eyes_idx = (_eyes_idx + 1) % entries.size()
		2:
			_hair_idx = (_hair_idx + 1) % entries.size()
		3:
			_top_idx = (_top_idx + 1) % entries.size()
		4:
			_bottom_idx = (_bottom_idx + 1) % entries.size()

func move_to_next_shuffle() -> void:
	if _current_shuffle_idx < MAX_SHUFFLE_IDX:
		_current_shuffle_idx += 1
		
		if _current_shuffle_idx >= MAX_SHUFFLE_IDX:
			update_name()

func reset() -> void:
	_current_shuffle_idx = 0
	
	_mouth_idx = -1
	_eyes_idx = -1
	_hair_idx = -1
	_top_idx = -1
	_bottom_idx = -1
	
	get_node(label_name).text = ""
	
	update_entries()
