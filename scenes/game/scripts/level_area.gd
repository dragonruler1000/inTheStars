extends Area2D

signal left


# Called when the node enters the scene tree for the first time.


func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		Events.levelAreaLeft.emit()
		
