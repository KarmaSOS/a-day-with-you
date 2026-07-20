extends Control

#untuk memberikan sinyal kalau animasinya kelar dan berubah ke idle
#signal text_animationo_done
signal choice_selected

#preload button choice
const ChoiceButtonScene = preload("res://Scene/player_choice.tscn")

@onready var dialog_line = %DialogLine
@onready var speaker_name =%SpeakerName
@onready var choice_list = %ChoiceList
@onready var text_blip_sound = %TextBlipSound
@onready var text_blip_timer = %BlipSoundTimer

const ANIMATION_SPEED : int = 15
var animate_text : bool  = false
var current_visible_characters : int = 0

func _ready():
	# connect signal
	text_blip_timer.timeout.connect(_on_text_blip_timeout)


func _process(delta):
	# make button choice hidden
	#choice_list.hide()
	if animate_text:
		choice_list.hide()
		if dialog_line.visible_ratio < 1:
			dialog_line.visible_ratio += (1.0/dialog_line.text.length()) * (ANIMATION_SPEED * delta)
			current_visible_characters = dialog_line.visible_characters
			#text_blip_sound.play_sound()
		else:
			animate_text = false
			text_blip_timer.stop()
			#animation_done.emit()
			#untuk ngasih tau kalau teksnya kelar bakal ganti animasi ke idle


func change_line(speaker : String, line : String):
	speaker_name.text = speaker
	current_visible_characters = 0
	dialog_line.text = line
	dialog_line.visible_characters = 0
	animate_text = true
	text_blip_timer.start()

func display_choices(choices: Array):
	#clear any existing choices first
	for child in choice_list.get_children():
		child.queue_free()

	
	# create button for each choices
	for choice in choices:
		var choice_button = ChoiceButtonScene.instantiate()
		choice_button.text = choice["text"]
		
		#attach signal to button
		choice_button.pressed.connect(_on_choice_button_pressed.bind(choice["goto"]))
		
		#add button to the choice container
		choice_list.add_child(choice_button)
	
	#show the choice list
	choice_list.show()

func skip_text_animation():
	dialog_line.visible_ratio = 1

func _on_text_blip_timeout():
	text_blip_sound.play_sound()

func _on_choice_button_pressed(anchor: String):
	choice_selected.emit(anchor)
	choice_list.hide()
