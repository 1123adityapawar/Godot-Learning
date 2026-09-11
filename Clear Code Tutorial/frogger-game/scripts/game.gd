extends Node2D

#Storing the car scene
var car_scene : PackedScene = preload("res://scenes/car.tscn")
var score : int

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _car_timer_timeout() -> void:
	#Creating an instance of the car scene and storing it in a var
	var right_car = car_scene.instantiate() as Area2D #so while writing the code further, we get all Area2D suggestions whenever we use car var
	var left_car = car_scene.instantiate() as Area2D
	
	right_car.connect("body_entered", car_collided)
	left_car.connect("body_entered", car_collided)
	# We dont give parenthesis to car_collisions func here as we dont wanna call it in the above line
	# We are basically telling Godot that when a body
	
	# get_children() method returns an array of the child nodes 
	# pick_random() method returns a random element from the array
	var right_pos_marker = $RightCarStartPositions.get_children().pick_random() as Marker2D
	var left_pos_marker = $LeftCarStartPositions.get_children().pick_random() as Marker2D

	#Setting the car spawn positions
	right_car.position = right_pos_marker.position
	left_car.position = left_pos_marker.position
	
	#Attaching the car scene to the main game scene i.e. spawning the car
	$Environment/SpawnedCars.add_child(right_car) 
	$Environment/SpawnedCars.add_child(left_car) 

func _on_finish_line_entered(body: Node2D) -> void:
	#We dont need to check if body == $Player anymore 
	#cause we've set up the Layers and Masks for the Finish line as well as the Player accordingly
	print(body)
	print("Finish Line Crossed")

#We'll use common func for right as well as left car's collisions
func car_collided(_body): # _body cuz we dont need it
	print("Car has collided with player")


func _on_score_timer_timeout() -> void:
	score += 1
	$CanvasLayer/Label.set_text('Score: ' + str(score))
	
