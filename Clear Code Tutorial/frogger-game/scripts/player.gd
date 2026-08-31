extends Node2D

var direction := Vector2.ONE #Vector2(1,1)
var speed := 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down") # read notes to see how this method works
	
	position += direction * speed * delta
	
	#Exercise
	if Input.is_action_just_pressed("space") :
		print("Space bar pressed")
