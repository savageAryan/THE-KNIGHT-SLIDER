extends Area2D

@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"

@onready var coincollect: AudioStreamPlayer = $coincollect



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		audio_stream_player.play()
		GameManager.coins += 1
		print(GameManager.coins)
		queue_free()
		
