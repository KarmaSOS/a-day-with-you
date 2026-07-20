extends Node2D

@onready var animated_sprite = $AnimatedSprite2D

const CHARACTER_FRAMES = {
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

#change char yang lama
func change_character(character_name : String, is_talking : bool = true):
	if character_name != "MC":
		animated_sprite.play("Idle")
	else:
		animated_sprite.sprite_frames = CHARACTER_FRAMES[character_name]
		if is_talking:
			animated_sprite.play("Talking")
		else:
			animated_sprite.play("Idle")

#change character baru
#func change_character(character_name : Character.Name, is_talking : bool = true):
	#var sprite_frames = Character.CHARACTER_DETAILS[character_name]["sprite_frames"]
	#if sprite_frames:
		#animated_sprite.sprite_frames = sprite_frames
		#animated_sprite.play("Talking") 
		#if is_talking:
			#animated_sprite.play("Talking")
		#else:
			#animated_sprite.play("Idle")
	#else:
		#animated_sprite.play("Idle")


#func play_idle_animation():
	#animated_sprite.play("Idle")
