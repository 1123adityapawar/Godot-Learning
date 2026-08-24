extends Sprite2D

var pos := Vector2.ONE #gives (1.0, 1.0)
var speed := 250
var direction := Vector2.ONE


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(direction)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x >= 1152 or position.x <= 0 :
		direction.x *= -1
	
	if position.y >= 648 or position.y <= 0 :
		direction.y *= -1
	
	position.x += pos.x * speed * direction.x * delta
	position.y += pos.y * speed * direction.y * delta
