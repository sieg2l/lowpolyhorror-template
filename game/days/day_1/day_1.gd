extends BaseDay

func day_start():
	set_flag("started")
	set_var("tension", 0)

func found_key():
	set_flag("has_key")
	add_choice("took_key")

func spooky_event():
	var t = NarrativeState.get_var("day_1:tension", 0)
	set_var("tension", t + 1)

func exit():
	complete_day()
