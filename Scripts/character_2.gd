extends Node2D

@onready var animated_sprite2 = $char2

const CHARACTER_FRAMES2 = {
	"MC": preload("res://resources/Don_Quixote_Character.tres"),
	"Haruka": preload("res://resources/Sancho_Character.tres"),
	"Amicia": preload("res://resources/Amicia_sprite.tres"),
	"Mira": preload("res://resources/Mira_sprite.tres"),
	"Sakura": preload("res://resources/Sakura_sprite.tres"),
	"Teacher": preload("res://resources/Teacher_sprite.tres"),
	"???": preload("res://resources/Teacher_sprite.tres"),
	"Raya": preload("res://resources/Raya_sprite.tres"),
	"Riku": preload("res://resources/Riku_sprite.tres"),
	"????": preload("res://resources/Raya_sprite.tres"), #Raya
	"??": preload("res://resources/Mira_sprite.tres"),  #Mira
	"???1": preload("res://resources/Riku_sprite.tres"), #Riku
	"???2": preload("res://resources/Sakura_sprite.tres"), #Sakura
	"Everyone": preload("res://resources/everyone.tres")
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
func change_character2(character_name : String, is_talking : bool = true):
	if character_name == "MC":
		animated_sprite2.play("Idle")
	else:
		animated_sprite2.sprite_frames = CHARACTER_FRAMES2[character_name]
		if is_talking:
			animated_sprite2.play("Talking")
		else:
			animated_sprite2.play("Idle")
