# framework/base_scenes/BaseDay.gd
extends DayContract
class_name BaseDay

@export var day_id: String

var _active := false

func start_day():
	if _active:
		return
	_active = true
	on_day_start()

func on_day_start():
	pass

# ---------- Narrative helpers ----------

func set_flag(flag_id: String, value := true):
	NarrativeState.set_flag(_scoped(flag_id), value)

func set_var(var_id: String, value):
	NarrativeState.set_var(_scoped(var_id), value)

func add_choice(choice_id: String):
	NarrativeState.add_choice(_scoped(choice_id))

func _scoped(id: String) -> String:
	# Prevent collisions across days
	return "%s:%s" % [day_id, id]

# ---------- Completion ----------

func complete_day():
	if not _active:
		return
	_active = false
	emit_signal("day_completed")

func fail_day():
	if not _active:
		return
	_active = false
	emit_signal("player_failed")
