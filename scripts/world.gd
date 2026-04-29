extends Node2D
@onready var label_2: Label = $player/Label2
@onready var label: Label = $SOILDER/Label
func _ready() -> void:
	
	await get_tree().create_timer(5).timeout
	label_2.text = "COLLECT coins = INCREASE SCORE"
	
	await get_tree().create_timer(5).timeout
	label_2.text = "I NEED TO FIND THE PRINCESS!"
	await get_tree().create_timer(5).timeout
	label_2.visible = false

	

# Called when the node enters the scene tree for the first time.



func _on_soilder_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		label.visible = true
		
		await get_tree().create_timer(6).timeout
		label.visible = false
		


func _on_killarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/main.tscn")
