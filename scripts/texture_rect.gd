extends TextureRect

@onready var label: Label = $"../Label"
@onready var button: Button = $GridContainer/VBoxContainer/HBoxContainer/NinePatchRect/Button
@onready var line_map: Node2D = $LineMap
var currentLines = 0
var redCounter = 0
var maxLines = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	maxLines = _getRandomNumber(1, 5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str(maxLines - currentLines)
	# change colors
	var halfNumber = maxLines / 2
	if currentLines > redCounter:
		redCounter += 1
		if redCounter > halfNumber:
			label.modulate = Color.from_rgba8(redCounter * 127, 0, 0, 255)

func _getRandomNumber(min, max) -> int:
	return randi_range(min, max)

func _on_button_pressed() -> void:
	if currentLines < maxLines:
		currentLines += 1
		line_map._addStartPoint(button.global_position)
