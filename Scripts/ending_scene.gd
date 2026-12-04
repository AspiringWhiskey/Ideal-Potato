extends Control

const BUTTON_SFX = preload("res://Assets/button.mp3")

@onready var menu_button: BaseButton = $VBoxContainer/Button

func _ready() -> void:
	GameManager.start_win_music()
	menu_button.pressed.connect(_on_menu_button_pressed)

func _on_menu_button_pressed() -> void:
	GameManager.play_sfx(BUTTON_SFX, -12.0)
	GameManager.stop_win_music()
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
