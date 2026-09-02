extends CharacterBody2D

var direction := Vector2.ONE #Vector2(1,1)
var speed := 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down") # read notes to see how this method works
	
	if direction.x < 0 and position.x <= -185 : #Left
		direction.x = 0
	if direction.x > 0 and position.x >= 185 : #Right
		direction.x = 0
	if direction.y < 0 and position.y <= -315 : #Top
		direction.y = 0
	if direction.y > 0 and position.y >= 280 : #Bottom
		direction.y = 0
	
	#Velocity is a property of CharacterBody2D and it's necessary for collisions to take place
	velocity = direction * speed
	move_and_slide()
