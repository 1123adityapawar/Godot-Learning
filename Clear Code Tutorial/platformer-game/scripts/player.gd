extends CharacterBody2D

var speed := 250
var double_jump := 0
var direction_x : float
var last_dir_x : float = 1 #default RIGHT dir

var dash := 0
var dash_strength := 250

@export var gravity := 10
@export var jump_strength := 10
# @export shows us these vars in the Inspector tab and you can edit them and see the changes during runtime too

#CUSTOM SIGNALS
signal shoot(pos:Vector2, dir:Vector2) #this signal will be visible in the Inspector tab for the Root Node of the Player


# We create a separate func to get input
func get_input():
	direction_x = Input.get_axis("left", "right")
	# "left" returns -1.0, "right" returns 1.0, else returns 0
	if direction_x != 0 :
		last_dir_x = direction_x
		#so that player dashes in the last direction even if they arent holding movement keys
	
	#FLOOR RESETS
	if is_on_floor():
		double_jump = 0
		dash = 0
	
	#SHOOT
	if Input.is_action_just_pressed("shoot") and $ShootBuffer.is_stopped() :# 0.4s, Oneshot ON
			#Emitting custom signal
			shoot.emit(position, get_local_mouse_position().normalized())
			#get_local_mouse_position() gives us the cursor pos relative to the player.
			
			#.normalized() makes the direction vector have a length of 1, i.e. √(x² + y²) = 1
			#so that bullet speed doesn't change based on how far the cursor is
			$ShootBuffer.start()
	
	#DASH
	if Input.is_action_just_pressed("dash") and $DashCooldown.is_stopped() :
		if direction_x == 0 : #if input is 0
			direction_x = last_dir_x
			
		if is_on_floor() :
			speed += dash_strength
			$DashTime.start() #0.3s wait time
			$DashCooldown.start() #0.55s wait time, so actual cooldown = 0.55 - 0.3 = 0.25s 
			
		if !is_on_floor() and dash == 0 : #only one dash permitted in air
			speed += dash_strength
			dash = 1
			$DashTime.start()
			$DashCooldown.start()
		
	#JUMP	
	if Input.is_action_just_pressed("jump"):
		if is_on_floor() :
			velocity.y = -jump_strength
			
		if !is_on_floor() and double_jump == 0:
			velocity.y = -jump_strength
			double_jump = 1


func apply_gravity(delta) :
	velocity.y += gravity * delta


func _physics_process(delta: float) -> void:
	get_input() 
	
	if $DashTime.is_stopped(): #DASH INACTIVE
		speed = 250 #resetting to original
		apply_gravity(delta)
		velocity.x = speed * direction_x
	else : #DASH ACTIVE
		velocity.x = speed * last_dir_x
		velocity.y = 0
		
	move_and_slide()
	
	
#func _on_dash_time_timeout() -> void:
	#speed = 250 #resetting to original
