extends Node2D

@onready var background = %BackGround
@onready var character = %CharacterAnimated
@onready var character2 = %character2
#@onready var character3 = %character_3
@onready var dialog_ui = %DialogUI 

var transition_effect: String = "fade"
var dialog_file: String = "res://resources/story/chapter_2.json"
var dialog_index : int = 0

##contoh dialog lama
#const dialog_lines : Array[String] = [
	#"Don Quixote: Sancho",
	#"Sancho: ...",
	#"Don Quixote: I have conceived an idea most ingenious",
	#"Sancho: *Sigh",
	#"Sancho: What is it this time?"
#]


var dialog_lines : Array = []

func _ready():
	#dialog_ui = %DialogUI
	#dialog
	dialog_lines = load_dialog(dialog_file)
	
	# untuk connect signal
	#dialog_ui.animation_done.connect(_on_text_animation_done)
	dialog_ui.choice_selected.connect(_on_choice_selected)
	SceneManager.transition_out_completed.connect(_on_transition_out_completed)
	SceneManager.transition_in_completed.connect(_on_transition_in_completed)
	# process first line of dialog.
	dialog_index = 0
	process_current_line()

func _input(event):
	var line = dialog_lines[dialog_index]
	var has_choices = line.has("choices")
	if event.is_action_pressed("next_line") and not has_choices:
		#testing skip animate text
		if dialog_ui.animate_text:
			dialog_ui.skip_text_animation()
		else:
			if dialog_index < len(dialog_lines) - 1:
				dialog_index += 1
				process_current_line()

##untuk baca dialog lama
#func parse_line(line: String):
	#var line_info = line.split(":")
	#assert(len(line_info) >= 2)
	#return{
		#"speaker_name" : line_info[0],
		#"dialog_line" : line_info[1]
	#}




func process_current_line():
	var line = dialog_lines[dialog_index]
	
	if line.has("next_scene"):
		var next_scene = line["next_scene"]
		dialog_file = "res://resources/story/" + next_scene + ".json" if !next_scene.is_empty() else ""
		transition_effect = line.get("transition", "fade")
		SceneManager.transition_out(transition_effect)
		return
	
	#check if we need to change the location
	if line.has("location"):
		var background_file = "res://assets/" + line["location"]+ ".png"
		background.texture = load(background_file)
		dialog_index += 1
		process_current_line()
		return
	
	#cek goto command
	if line.has("goto"):
		dialog_index = get_anchor_position(line["goto"])
		process_current_line()
		return
	
	#check if this just an anchor declaration (not displayable content)
	if line.has("anchor"):
		dialog_index += 1
		process_current_line()
		return
		
	if line.has("choices"):
		#display choices
		dialog_ui.display_choices(line["choices"])
	else:
		#yang lama untuk baca dialog
		dialog_ui.change_line(line["speaker"], line["text"])
		character.change_character(line["speaker"])
		character2.change_character2(line["speaker"])
		#character3.change_character3(line["speaker"])
		
		##manggil dialog lama
		#var line_info = parse_line(line)
		
		#var character_name = Character.get_enum_from_string(line_info["speaker_name"])
		#dialog_ui.speaker_name.text = line_info["speaker_name"]
		#dialog_ui.dialog_line.text = line_info["dialog_line"]
		
	
	##yang baru blm ketemu gimana nampilin 2 char
	#dialog_ui.change_line(line["speaker"], line["text"])
	#character.change_character("speaker")
	#character2.change_character2("speaker")
	
func get_anchor_position(anchor : String):
	#find anchor entry with matching name
	for i in range(dialog_lines.size()):
		if dialog_lines[i].has("anchor") and dialog_lines[i]["anchor"] == anchor:
			return i 
	
	#if we get here, the anchor wasn't found
	printerr("error: could not find the anchor '" + anchor + "'")
	return null

func load_dialog(file_path):
	#cek file
	if not FileAccess.file_exists(file_path):
		printerr("Error: file does not exist", file_path)
		return null
	
	#open file
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		printerr("Error: file does not exist", file_path)
		return null
	
	#read content as text
	var content = file.get_as_text()
	
	#parse the JSON
	var json_content = JSON.parse_string(content)
	#cek apakah format JSON nya sesuai
	if json_content == null:
		printerr("Error: failed to parse JSON from file", file_path)
		return null
	
	#return the dialog
	return json_content


#func _on_text_animation_done():
	#character.play_idle_animation()
	#character2.play_idle_animation2()

func _on_choice_selected(anchor: String):
	dialog_index = get_anchor_position(anchor)
	process_current_line()
	
func _on_transition_out_completed():
	#load new dialog
	if !dialog_file.is_empty():
		
		dialog_lines = load_dialog(dialog_file)
		dialog_index = 0
		var first_line = dialog_lines[dialog_index]
		if first_line.has("location"):
			
			background.texture = load("res://assets/" + first_line["location"] + ".png")
			
			dialog_index += 1
		SceneManager.transition_in(transition_effect)
	else:
		print("End")
func _on_transition_in_completed():
	#start processing dialog
	process_current_line()
