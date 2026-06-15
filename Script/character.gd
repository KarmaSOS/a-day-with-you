extends Node2D

@onready var animated_sprite = $AnimatedSprite2D

const CHARACTER_FRAMES = {
	"MC" : preload("res://resources/MC_sprites.tres"),
	"NPC1" : preload("res://resources/NPC1_sprites.tres"),
	"NPC2" : preload("res://resources/NPC2_sprites.tres")
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func change_character(character_name : String, is_talking : bool = true):
	if character_name == " ":
		animated_sprite.play("idle")
	else:
		animated_sprite.sprite_frames = CHARACTER_FRAMES[character_name]
		if is_talking:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("idle")
