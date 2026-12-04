extends Area2D

@export_file("*.tscn") var next_level: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)

const LEVEL_FINISH_SFX = preload("res://Assets/level finish.mp3")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Potato") and next_level != "":
		GameManager.play_sfx(LEVEL_FINISH_SFX, -2.0)
		get_tree().call_deferred("change_scene_to_file", next_level)
