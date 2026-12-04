extends Control

const WIN_MUSIC = preload("res://Assets/win music.mp3")

@onready var menu_button: BaseButton = $Button

func _ready() -> void:
	GameManager.stop_bgm()
	var win_player := AudioStreamPlayer.new()
	win_player.stream = WIN_MUSIC
	add_child(win_player)
	win_player.finished.connect(win_player.play)
	win_player.play()
	menu_button.pressed.connect(_on_menu_button_pressed)

func _on_menu_button_pressed() -> void:
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
