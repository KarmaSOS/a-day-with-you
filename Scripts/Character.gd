class_name Character

extends Node

enum Name{
	SANCHO,
	DQ
}

const CHARACTER_DETAILS : Dictionary = {
	Name.SANCHO: {
		"name" : "Sancho",
		"gender" : "Female",
		"sprite_frames" : preload("res://resources/Sancho_Character.tres")
	},
	
	Name.DQ: {
		"name" : "Don Quixote",
		"gender" : "Male",
		"sprite_frames" : preload("res://resources/Don_Quixote_Character.tres")
	}
}

static func get_enum_from_string(string_value : String) -> int:
	var upper_string = string_value.to_upper()
	if Name.has(upper_string):
		return Name[upper_string]
	else:
		push_error("Invalid Character name: " + string_value)
		return -1
