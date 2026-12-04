extends CanvasLayer

@onready var panel: PanelContainer = $PanelContainer
@onready var coin_label: Label = $PanelContainer/HBoxContainer/CoinLabel

var pop_tween: Tween

func _ready() -> void:
	coin_label.text = str(GameManager.coins)
	GameManager.coins_updated.connect(_on_coins_updated)

func _on_coins_updated(new_total: int) -> void:
	coin_label.text = str(new_total)
	if pop_tween:
		pop_tween.kill()
	panel.scale = Vector2(1.2, 1.2)
	pop_tween = create_tween()
	pop_tween.set_trans(Tween.TRANS_QUAD)
	pop_tween.set_ease(Tween.EASE_OUT)
	pop_tween.tween_property(panel, "scale", Vector2(1.0, 1.0), 0.15)
