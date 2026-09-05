extends Node2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _car_timer_timeout() -> void:
	print("Timer timeout") #autostart for Timer is On, so now this will print every 3secs once the game starts
	

func _on_finish_area_2d_body_entered(body: Node2D) -> void:
	print(body)
	print($Player)
	if body == $Player :
		print("Player entered")
	else :
		print("Unknown body entered")
