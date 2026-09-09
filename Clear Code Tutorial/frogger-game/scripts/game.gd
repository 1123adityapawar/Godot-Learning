extends Node2D

#Storing the car scene
var car_scene : PackedScene = preload("res://scenes/car.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _car_timer_timeout() -> void:
	#Creating an instance of the car scene and storing it in a var
	var right_car = car_scene.instantiate() as Area2D #so while writing the code further, we get all Area2D suggestions whenever we use car var
	var left_car = car_scene.instantiate() as Area2D
	
	# get_children() method returns an array of the child nodes 
	# pick_random() method returns a random element from the array
	var right_pos_marker = $RightCarStartPositions.get_children().pick_random() as Marker2D
	var left_pos_marker = $LeftCarStartPositions.get_children().pick_random() as Marker2D
	
	#Setting the car spawn positions
	right_car.position = right_pos_marker.position
	left_car.position = left_pos_marker.position
	
	#Attaching the car scene to the main game scene i.e. spawning the car
	$Objects.add_child(right_car) 
	$Objects.add_child(left_car) 

func _on_finish_area_2d_body_entered(body: Node2D) -> void:
	print(body)
	print($Objects/Player)
	if body == $Objects/Player :
		print("Player entered")
	else :
		print("Unknown body entered")
