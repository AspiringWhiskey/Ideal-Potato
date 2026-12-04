extends Control

const BUTTON_SFX = preload("res://Assets/button.mp3")

@onready var next_button: BaseButton = $NextButton

func _ready() -> void:
	GameManager.start_win_music()
	next_button.pressed.connect(_on_next_pressed)

func _on_next_pressed() -> void:
	GameManager.play_sfx(BUTTON_SFX, -12.0)
	get_tree().change_scene_to_file("res://Scenes/ending_scene.tscn")
