extends Node2D

@onready var animated_sprite3 = $character3

const CHARACTER_FRAMES3 = {
	"Don Quixote": preload("res://resources/Don_Quixote_Character.tres"),
	"Sancho": preload("res://resources/Sancho_Character.tres"),
	"Amicia": preload("res://resources/Amicia_sprite.tres")
}

# called when the node enters the scene tree for the first time.
func _ready():
	pass

##ganti char2 yang lama
#func change_character2(character_name : String,expression: String, is_talking : bool = true):
	#var stance = "Talking" if is_talking else "Idle"
	#var animation_name = expression
	#
	##if the character has sprite frame, update animated_sprite and play the animation
	#if character_name != "Sancho":
		#animated_sprite2.play("Idle")
		##check if the associated expression animation exist
		##if not, play the default (stance) animation
	#else:
		#animated_sprite2.sprite_frames = CHARACTER_FRAMES2[character_name]
		#if is_talking:
			#animated_sprite2.play(stance)
		#elif animated_sprite2.sprite_frames.has_animation(animation_name):
			#animated_sprite2.play(animation_name)
			#
		#else:
			#animated_sprite2.play("Idle")
	#if sprite_frames:
		#animated_sprite2.sprite_frames = sprite_frames
		#animated_sprite2.play("Talking") 
		#if is_talking:
			#animated_sprite2.play("Talking")
		#else:
			#animated_sprite2.play("Idle")
	#else:
		#animated_sprite2.play("Idle")

#func play_idle_animation2():
	#animated_sprite2.play("Idle")

#func change character expressiojn cuman talking idle
func change_character3(character_name : String, is_talking : bool = true):
	if character_name != "Amicia":
		animated_sprite3.play("Idle")
	else:
		animated_sprite3.sprite_frames = CHARACTER_FRAMES3[character_name]
		if is_talking:
			animated_sprite3.play("Talking")
		else:
			animated_sprite3.play("Idle")
