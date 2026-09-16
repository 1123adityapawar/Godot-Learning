extends CharacterBody2D

var speed := 300
var double_jump := 0
var direction_x : float

@export var gravity := 10
@export var jump_strength := 10
# @export shows us these vars in the Inspector tab and you can edit them and see the changes during runtime too


# We create a separate func to get input
func get_input():
	direction_x = Input.get_axis("left", "right")
	# "left" returns -1.0, "right" returns 1.0, else returns 0
	
	if Input.is_action_just_pressed("shoot") and $ShootBuffer.is_stopped() :# 0.5s, Oneshot ON
			print("Shooting")
			$ShootBuffer.start()
		
	if Input.is_action_just_pressed("jump"):
		if is_on_floor() :
			velocity.y = -jump_strength
			double_jump = 0
		if !is_on_floor() and double_jump == 0:
			velocity.y = -jump_strength
			double_jump = 1
			

func apply_gravity(delta) :
	velocity.y += gravity * delta

func _physics_process(delta: float) -> void:
	get_input() 
	
	velocity.x = speed * direction_x
	
	apply_gravity(delta)
	move_and_slide()
