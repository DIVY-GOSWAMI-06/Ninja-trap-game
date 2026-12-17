@tool
extends StaticBody2D

@export var size := Vector2(200, 20):
	set(value):
		size = value
		_update()

func _ready():
	_update()

func _update():
	if not is_node_ready():
		return
	$ColorRect.size = size
	$ColorRect.position = -size / 2.0
	var shape := RectangleShape2D.new()
	shape.size = size
	$CollisionShape2D.shape = shape
