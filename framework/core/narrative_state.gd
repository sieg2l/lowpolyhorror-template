# framework/core/narrative_state.gd
extends Node

# Binary facts: "has_key", "met_stranger"
var flags := {}

# Scalar story values: suspicion, sanity, trust
var vars := {}

# Ordered record of meaningful choices
var choices: Array[String] = []

func set_flag(id: String, value := true):
	flags[id] = value

func get_flag(id: String) -> bool:
	return flags.get(id, false)

func set_var(id: String, value):
	vars[id] = value

func get_var(id: String, default = null):
	return vars.get(id, default)

func add_choice(choice_id: String):
	choices.append(choice_id)
