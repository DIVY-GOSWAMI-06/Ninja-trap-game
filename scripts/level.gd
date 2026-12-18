extends Node2D

@export_file("*.tscn") var next_level: String
@export var level_width := 1280

@onready var player = $Player
@onready var key = $Key
@onready var door = $Door

var has_key := false

func _ready():
	_setup_level_bounds()
	player.died.connect(_on_player_died)
	key.collected.connect(_on_key_collected)
	door.reached.connect(_on_door_reached)

func _setup_level_bounds():
	var camera: Camera2D = player.get_node("Camera2D")
	camera.enabled = true
	camera.make_current()
	print("active camera: ", get_viewport().get_camera_2d(), "  level_width: ", level_width)
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = level_width
	camera.limit_bottom = 720

	var wall_right = get_node_or_null("WallRight")
	if wall_right:
		wall_right.position.x = level_width + 20
	var background = get_node_or_null("Background")
	if background:
		background.size.x = level_width
	var ceiling = get_node_or_null("Ceiling")
	if ceiling:
		ceiling.position.x = level_width / 2.0

func _on_player_died():
	get_tree().reload_current_scene.call_deferred()

func _on_key_collected():
	has_key = true
	door.set_open(true)

func _on_door_reached():
	if not has_key:
		return
	if next_level != "":
		get_tree().change_scene_to_file.call_deferred(next_level)
	else:
		print("Last level done!")
