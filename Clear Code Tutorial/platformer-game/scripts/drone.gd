extends CharacterBody2D

var direction : Vector2
var speed := 75

var player : CharacterBody2D
var health := 3



func _physics_process(_delta: float) -> void:
	if player : 
		var dir = (player.position - position).normalized()
		velocity = dir * speed
		move_and_slide()


func explode() :
	#Hiding the drone sprite and showing the explosion sprite
		$Drone.hide()
		$Explosion.show()
	
		#Disabling all collisions/detections
		speed = 0 
		$DroneCollision.set_deferred("disabled", true)
		$DetectionArea.set_deferred("monitoring", false)
		$HitArea.set_deferred("monitoring", false)
		
		$Explosion.play("explode")
		await $Explosion.animation_finished #waiting until the animation finishes
		queue_free() #despawning the scene


func _on_detection_area_body_entered(player_body: CharacterBody2D) -> void:
	player = player_body


func _on_detection_area_body_exited(_body: Node2D) -> void:
	player = null


func _on_hit_area_body_entered(_body: Node2D) -> void:
	explode()


func hit():
	health -= 1
	if health <= 0:
		explode()
