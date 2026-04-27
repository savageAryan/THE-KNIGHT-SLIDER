extends Control
@onready var label: Label = $Panel/Label


# Called when the node enters the scene tree for the first time.
func _process(delta: float) -> void:
	label.text = str(GameManager.coins)
