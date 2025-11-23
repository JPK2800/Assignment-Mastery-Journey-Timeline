extends Node

static var Sound_Click := preload("res://Sound/ui-pop-up-243471.mp3")
static var Sound_Close := preload("res://Sound/ui-exit-menu-243462.mp3")
static var Sound_Next := preload("res://Sound/ui-droid-243468.mp3")

@onready var AudioPlayer : AudioStreamPlayer = $AudioStreamPlayer

func play_sound(sound : Variant):
	AudioPlayer.stream = sound
	AudioPlayer.play()
