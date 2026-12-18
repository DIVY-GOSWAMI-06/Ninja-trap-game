extends StaticBody2D

@export var delay := 0.3
var triggered := false

func _ready():
	$Sensor.body_entered.connect(_on_sensor_body_entered)
	$Timer.timeout.connect(_vanish)

func _on_sensor_body_entered(body):
	if triggered or not body.is_in_group("player"):
		return
	triggered = true
	$Timer.start(delay)

func _vanish():
	hide()
	$CollisionShape2D.set_deferred("disabled", true)
