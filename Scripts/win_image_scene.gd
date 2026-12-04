extends Control

@onready var next_button: BaseButton = $NextButton

func _ready() -> void:
	GameManager.start_win_music()
	next_button.pressed.connect(_on_next_pressed)

func _on_next_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/ending_scene.tscn")
