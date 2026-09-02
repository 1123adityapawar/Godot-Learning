extends CharacterBody2D

var direction := Vector2.ONE #Vector2(1,1)
var speed := 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down") # read notes to see how this method works
	
	#Velocity is a property of CharacterBody2D and it's necessary for collisions to take place
	velocity = direction * speed
	
	animation()
	move_and_slide()

func animation() :
	if direction:
		if direction.x < 0 : #left
			$AnimatedSprite2D.play("left")
		if direction.x > 0 : #right
			$AnimatedSprite2D.play("right")
		if direction.y < 0 : #forward
			$AnimatedSprite2D.play("forward")
		if direction.y > 0 : #backward
			$AnimatedSprite2D.play("backward")
	else : 
		$AnimatedSprite2D.frame = 0
