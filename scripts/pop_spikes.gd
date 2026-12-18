extends Node2D

@onready var spikes = $Spikes

func _ready():
	spikes.hide()
	spikes.set_deferred("monitoring", false)
	$Trigger.body_entered.connect(_on_trigger_body_entered)

func _on_trigger_body_entered(body):
	if body.is_in_group("player"):
		spikes.show()
		spikes.set_deferred("monitoring", true)
