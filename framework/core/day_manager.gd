# framework/core/day_manager.gd
extends Node

signal day_started(day_index: int)
signal day_completed(day_index: int)

@export var day_scenes: Array[String] = [
	"res://game/days/day_1/day_1.tscn"
]

@export var game_root_path := NodePath("/root/Main/GameRoot")

var _current_day_index := -1
var _current_day_scene: Node = null

func has_day(index: int) -> bool:
	return index >= 0 and index < day_scenes.size()

func start_day(index: int):
	if not has_day(index):
		push_warning("No day at index %d" % index)
		return

	_cleanup_current_day()

	_current_day_index = index

	var packed: PackedScene = load(day_scenes[index])
	if packed == null:
		push_error("Failed to load day scene")
		return

	var scene: Node = packed.instantiate()
	_current_day_scene = scene

	var game_root := get_node_or_null(game_root_path)
	if game_root == null:
		push_error("GameRoot not found at %s" % game_root_path)
		return

	game_root.add_child(scene)

	# Contract signals
	scene.day_completed.connect(_on_day_completed)
	scene.player_failed.connect(_on_day_failed)

	scene.start_day()
	emit_signal("day_started", index)

func _on_day_completed():
	emit_signal("day_completed", _current_day_index)

func _on_day_failed():
	# For now, treat fail as completion
	emit_signal("day_completed", _current_day_index)

func _cleanup_current_day():
	if _current_day_scene:
		_current_day_scene.queue_free()
		_current_day_scene = null
