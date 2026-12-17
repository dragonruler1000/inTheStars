extends "scenes/game/levels/level.gd"

var coins: int = 1

func _ready() -> void:
	super._ready()
	# %ColorPickerButton.color = level_state.color
	# %BackgroundColor.color = level_state.color

func _on_color_picker_button_color_changed(_color : Color) -> void:
	# %BackgroundColor.color = color
	# level_state.color = color
	GlobalState.save()	

func _on_coin_collected() -> void:
	coins -= 1
	if coins == 0:
		level_won.emit(next_level_path)


func _on_level_area_left() -> void:
	level_lost.emit()
