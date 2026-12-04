extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 400.0
const JUMP_VELOCITY = -1000.0
const BOING_SFX = preload("res://Assets/boing sound.mp3")
const SQUISH_SFX = preload("res://Assets/squish.mp3")

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var was_in_air: bool = false
var squash_tween: Tween

func _ready() -> void:
	add_to_group("Potato")
	GameManager.start_bgm()

func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		GameManager.play_sfx(BOING_SFX, -4.0)
		apply_squash_and_stretch(0.75, 1.3, 0.2)
	
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction and !is_on_floor():
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)	
	
	if position.y > 2000:
		position.y = -1.0
		position.x = 0
	
	move_and_slide()
	
	if was_in_air and is_on_floor():
		GameManager.play_sfx(SQUISH_SFX, -6.0)
		apply_squash_and_stretch(1.35, 0.75, 0.18)
	was_in_air = !is_on_floor()

	if direction != 0 and !is_on_floor():
		animated_sprite.play("Player Animation")
		animated_sprite.flip_h = direction < 0
	else:
		animated_sprite.pause()

func apply_squash_and_stretch(x_factor: float, y_factor: float, duration: float = 0.15) -> void:
	if squash_tween:
		squash_tween.kill()
	
	animated_sprite.scale = Vector2(x_factor, y_factor)
	
	squash_tween = create_tween()
	squash_tween.set_trans(Tween.TRANS_QUAD)
	squash_tween.set_ease(Tween.EASE_OUT)
	squash_tween.tween_property(animated_sprite, "scale", Vector2(1.0, 1.0), duration)
