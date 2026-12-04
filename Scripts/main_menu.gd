extends Control

const BUTTON_SFX = preload("res://Assets/button.mp3")

func _on_button_pressed() -> void:
	GameManager.play_sfx(BUTTON_SFX, -12.0)
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://Scenes/level_01.tscn")
