# framework/core/game_flow.gd
extends Node

var _started := false

func start_game():
	if _started:
		return
	_started = true

	# Connect once
	if not DayManager.day_completed.is_connected(_on_day_completed):
		DayManager.day_completed.connect(_on_day_completed)

	DayManager.start_day(0)

func _on_day_completed(day_index: int):
	var next_day := day_index + 1

	if DayManager.has_day(next_day):
		DayManager.start_day(next_day)
	else:
		# No endings yet — just stop cleanly
		print("Game complete (no EndingManager yet)")
