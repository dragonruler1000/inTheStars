extends "level.gd"

@export var coins: int = 1
@export var level: int = 0

func _ready() -> void:
	super._ready()
	Events.coin_collected.connect(_on_coin_collected)
	Events.damaged.connect(damaged)
	Events.levelAreaLeft.connect(_on_level_area_left)
	print("Level ", level)
	print("coins left: ", coins)
	# %ColorPickerButton.color = level_state.color
	# %BackgroundColor.color = level_state.color

func _on_color_picker_button_color_changed(_color : Color) -> void:
	# %BackgroundColor.color = color
	# level_state.color = color
	GlobalState.save()	

func _on_coin_collected() -> void:
	coins -= 1
	print("coins left: ", coins)
	if coins == 0:
		level_won.emit(next_level_path)

func damaged() -> void:
	level_lost.emit()


func _on_level_area_left() -> void:
	level_lost.emit()