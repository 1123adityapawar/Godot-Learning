extends CharacterBody2D

var speed := 250
var double_jump := 0
var direction_x : float
var last_dir_x : float = 1 #default RIGHT dir

var dash := 0
var dash_strength := 250

#We map a dict according to the direction and sprite frames
const gun_dir := {
	Vector2i(1,0) : 0, #right
	Vector2i(1,1) : 1, #bottom right
	Vector2i(0,1) : 2, #bottom
	Vector2i(-1,1) : 3, #bottom left
	Vector2i(-1,0) : 4, #left
	Vector2i(-1,-1) : 5, #top left
	Vector2i(0,-1) : 6, #top
	Vector2i(1,-1) : 7 #top right
}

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
			
			$ShootAudio.play(0.0)
			
			
			#.normalized() makes the direction vector have a length of 1, i.e. √(x² + y²) = 1
			#so that bullet speed doesn't change based on how far the cursor is
			$ShootBuffer.start()
			var tween = get_tree().create_tween()
			tween.tween_property($Crosshair, "scale", Vector2(0.2, 0.2), 0.1) #to scale down
			tween.tween_property($Crosshair, "scale", Vector2(0.4, 0.4), 0.1) #to scale back up
	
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


func animation():
	var raw_dir := get_local_mouse_position().normalized()
	var adjusted_dir := Vector2i(round(raw_dir.x), round(raw_dir.y)) #vector2i takes only int
	#we're rounding off the normalized vector to 0, 1 or -1 for each axis (x,y)
	
	$Torso.frame = gun_dir[adjusted_dir] #we call the frames by giving it the direction vector2
	$Legs.flip_h = last_dir_x < 0 #LEFT
	
	if is_on_floor() and $DashTime.is_stopped() :
		if velocity.x : 
			$AnimationPlayer.play("run")
		else : 
			$AnimationPlayer.play("idle")
	
	elif !$DashTime.is_stopped() : 
		$AnimationPlayer.play("double_jump_and_dash")
	
	else : 
		$AnimationPlayer.play("jumping")
		
		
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
	animation()
	update_crosshair()


func update_crosshair() :
	$Crosshair.position = get_local_mouse_position().normalized() * 50
