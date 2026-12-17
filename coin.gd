extends Area2D

var score := 0

signal collected

func _ready() -> void:
	print(score)
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		score += 1
		print(score)
		%player/scoreLabel.text = "Score: %d" % score
		collected.emit()
		queue_free()
