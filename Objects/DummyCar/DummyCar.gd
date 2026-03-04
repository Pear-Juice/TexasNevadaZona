extends Node

@export var crashes : Array[AudioStreamPlayer3D]

func _on_body_entered(_body: Node) -> void:
	for crash in crashes:
		if crash.playing:
			continue
		crash.play()
		break
	print("CRASH")
	
