extends Node2D

@onready var player = $Player
@onready var key = $Key
@onready var door = $Door

var has_key := false

func _ready():
	player.died.connect(_on_player_died)
	key.collected.connect(_on_key_collected)
	door.reached.connect(_on_door_reached)

func _on_player_died():
	get_tree().reload_current_scene.call_deferred()

func _on_key_collected():
	has_key = true
	door.set_open(true)

func _on_door_reached():
	if has_key:
		print("Level complete!")
