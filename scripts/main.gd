extends Control
@onready var button_1: AudioStreamPlayer = $Button/button1
@onready var button_2: AudioStreamPlayer = $Button2/button2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	button_1.play()
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _on_button_2_pressed() -> void:
	button_1.play()
	await button_1.finished
	get_tree().quit()
