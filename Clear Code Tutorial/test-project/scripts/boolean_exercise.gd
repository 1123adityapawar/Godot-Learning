extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var direction := 1
var speed := 250
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x >= 1152 : 
		direction = -1 # move to left
	elif position.x <= 0 : 
		direction = 1  # move to right
	
	position.x += speed*direction*delta
