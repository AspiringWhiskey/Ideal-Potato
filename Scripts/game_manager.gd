extends Node

signal coins_updated(new_total: int)
signal hearts_updated(new_hearts: int)

var coins: int = 0
var max_hearts: int = 3
var hearts: int = 3

const DEATH_SFX = preload("res://Assets/death.mp3")
const BGM = preload("res://Assets/background music.ogg")
const WIN_MUSIC = preload("res://Assets/win music.mp3")

var bgm_player: AudioStreamPlayer
var win_player: AudioStreamPlayer

func _ready() -> void:
	bgm_player = AudioStreamPlayer.new()
	bgm_player.stream = BGM
	bgm_player.volume_db = -10.0
	add_child(bgm_player)
	bgm_player.finished.connect(bgm_player.play)
	win_player = AudioStreamPlayer.new()
	win_player.stream = WIN_MUSIC
	win_player.volume_db = -4.0
	add_child(win_player)
	win_player.finished.connect(win_player.play)

func start_bgm() -> void:
	if not bgm_player.playing:
		bgm_player.play()

func stop_bgm() -> void:
	if bgm_player.playing:
		bgm_player.stop()

func start_win_music() -> void:
	stop_bgm()
	if not win_player.playing:
		win_player.play()

func stop_win_music() -> void:
	if win_player.playing:
		win_player.stop()

func play_sfx(stream: AudioStream, volume_db: float = 0.0) -> void:
	var sfx := AudioStreamPlayer.new()
	sfx.stream = stream
	sfx.volume_db = volume_db
	add_child(sfx)
	sfx.finished.connect(sfx.queue_free)
	sfx.play()

func add_coin(amount: int = 1) -> void:
	coins += amount
	coins_updated.emit(coins)

func lose_heart(amount: int = 1) -> void:
	play_sfx(DEATH_SFX, -2.0)
	hearts = max(hearts - amount, 0)
	hearts_updated.emit(hearts)
	
	if hearts <= 0:
		reset_game()
		get_tree().call_deferred("change_scene_to_file", "res://Scenes/level_01.tscn")
	else:
		get_tree().call_deferred("reload_current_scene")

func reset_game() -> void:
	coins = 0
	hearts = max_hearts
	coins_updated.emit(coins)
	hearts_updated.emit(hearts)
