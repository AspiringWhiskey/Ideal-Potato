extends Control

const BUTTON_SFX = preload("res://Assets/button.mp3")

@onready var menu_button: BaseButton = $VBoxContainer/Button
@onready var potato_sprite: TextureRect = $VBoxContainer/PotatoHolder/PotatoSprite

func _ready() -> void:
	GameManager.start_win_music()
	menu_button.pressed.connect(_on_menu_button_pressed)
	var tween := create_tween().set_loops()
	tween.tween_property(potato_sprite, "position:y", -18.0, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(potato_sprite, "scale", Vector2(0.85, 1.15), 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(potato_sprite, "position:y", 15.0, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(potato_sprite, "scale", Vector2(1.0, 1.0), 0.25)
	tween.tween_property(potato_sprite, "scale", Vector2(1.2, 0.8), 0.1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(potato_sprite, "scale", Vector2(1.0, 1.0), 0.12).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_menu_button_pressed() -> void:
	GameManager.play_sfx(BUTTON_SFX, -12.0)
	GameManager.stop_win_music()
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
