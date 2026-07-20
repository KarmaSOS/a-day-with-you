extends AudioStreamPlayer

const sound = {
	"TextBlip" : preload("res://assets/Sounds/sfx-blipmale.wav")
}

func play_sound():
	stream = sound["TextBlip"]
	play()
