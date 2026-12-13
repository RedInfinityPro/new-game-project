extends Node2D

@export var button: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for x in range(10):
		for y in range(10):
			if randi_range(1, 10) == 10:
				var cloneObj = button.instantiate()
				cloneObj.position = Vector2(x * 110,y * 160)
				add_child(cloneObj)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
