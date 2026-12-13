extends Camera2D

@export var zoomSpeed: float = 10;
var zoomTarget: Vector2

func _ready() -> void:
	zoomTarget = zoom

func _process(delta):
	Zoom(delta)
	SimplePan(delta)

func Zoom(delta):
	if Input.is_action_just_pressed("camera_zoomIn") and zoom < Vector2(7.400249, 7.400249):
		zoomTarget *= 1.1
	if Input.is_action_just_pressed("camera_zoomOut") and zoom > Vector2(0.197845, 0.197845):
		zoomTarget /= 1.1
	zoom = zoom.slerp(zoomTarget, zoomSpeed * delta)

func SimplePan(delta):
	var moveAmount = Vector2.ZERO
	if Input.is_action_pressed("Camera_moveRight"):
		moveAmount.x += 1
	if Input.is_action_pressed("Camera_moveLeft"):
		moveAmount.x -= 1
	if Input.is_action_pressed("Camera_moveDown"):
		moveAmount.y += 1
	if Input.is_action_pressed("Camera_moveUp"):
		moveAmount.y -= 1
		
	moveAmount = moveAmount.normalized()
	position += moveAmount * delta * 1000 * (1/zoom.x)
