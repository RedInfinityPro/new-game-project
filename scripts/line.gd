extends Node2D

@onready var baseLine: Line2D = $Line2D
var currentLine: Line2D = null
var lines: Array[Line2D] = []
var clickCount: int = 1

func _ready() -> void:
	baseLine.hide()
	
func _addStartPoint(currentPos: Vector2) -> void:
	clickCount += 1
	if clickCount % 2 == 0:
		startNewLine(currentPos)
	else:
		finishLine(currentPos)

func startNewLine(startPos: Vector2) -> void:
	currentLine = baseLine.duplicate()
	currentLine.clear_points()
	currentLine.show()
	
	var localPos = to_local(startPos)
	currentLine.add_point(localPos)
	currentLine.add_point(localPos)
	add_child(currentLine)
	lines.append(currentLine)

func finishLine(endPos: Vector2) -> void:
	if currentLine:
		# Snap the end of the line cleanly to the second button's position
		currentLine.set_point_position(1, to_local(endPos))
		currentLine = null
	
func _process(_delta: float) -> void:
	if currentLine:
		currentLine.set_point_position(1, get_local_mouse_position())
