extends Node2D

#Function declaration
func test_function(): 
	#Function definition
	print("\nSomething")
	print(123)

# Called when the node enters the scene tree for the first time.
func _ready():
	print("Hello world")
	test_function() #Function calling


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) :
	pass
	
