extends Node
@export var dummy_car : PackedScene

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/World.tscn")


func _on_crash_pressed() -> void:
	var car = dummy_car.instantiate() as VehicleBody3D
	car.global_position = %Spawn.global_position
	
	add_child(car)
	car.global_rotation = %Spawn.global_rotation                     
	
	car.linear_velocity = Vector3(-car.transform.basis.z * 20).rotated(Vector3.UP, deg_to_rad(randf_range(-10,10)))


func _on_repeat_pressed() -> void:
	for car in get_tree().get_nodes_in_group("DummyCar"):
		car.queue_free()
		await get_tree().create_timer(.2).timeout


func _on_quit_pressed() -> void:
	get_tree().quit()
