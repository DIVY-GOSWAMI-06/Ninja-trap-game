extends Area2D

signal reached

func _ready():
	body_entered.connect(_on_body_entered)

func set_open(value: bool):
	$ColorRect.color = Color(0.2, 0.8, 0.3) if value else Color(0.5, 0.3, 0.1)

func _on_body_entered(body):
	if body.is_in_group("player"):
		reached.emit()
