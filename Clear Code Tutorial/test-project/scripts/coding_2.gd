extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	#To access property of root node itself
	position.x = 400 # moves the entire node to the right by 400px (i.e. the child nodes are moved too)
	
	#Properties (data members) of an object
	#$GodotIcon.flip_v = true # flips the sprite vertically
	$GodotIcon.rotation_degrees = 90 # rotates the sprite to 90 degrees
	
	#Methods of an object
	$GodotIcon.rotate(deg_to_rad(90)) # rotates sprite by 90 degrees (therefore total 180 rotated)
	# the .rotate() method takes radian values as arguments, hence we use deg_to_rad() func

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) :	# delta = 1/fps
	$GodotIcon.rotate(deg_to_rad(30)*delta) # rotates the object by 30 degrees/sec
	$GodotIcon.position.x += 100*delta # moves object to the right at a speed of 100 pixels/sec
	
	#Exercise
	$ExerciseSprite.position += Vector2(200,150)*delta #Vector2(position.x, position.y)
	$ExerciseSprite.scale += Vector2(0.3,0.3)*delta  #Vector2(scale.x, scale.y)
	
