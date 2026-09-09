extends CharacterBody2D

var direction := Vector2.ONE #Vector2(1,1)
var speed := 150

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
	if direction != Vector2.ZERO:
		if direction.x != 0 :
			$AnimatedSprite2D.animation = 'left' if direction.x < 0 else 'right'
		else :
			$AnimatedSprite2D.animation = 'forward' if direction.y < 0 else 'backward'

	else : 
		$AnimatedSprite2D.frame = 0
