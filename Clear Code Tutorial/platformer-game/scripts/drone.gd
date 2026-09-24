extends CharacterBody2D

var direction : Vector2
var speed := 75

var player : CharacterBody2D
var health := 3

#The Drone light flickering is on Autoplay in AnimationPlayer
#The Drone's idle animation is on Autoplay in AnimatedSprite2D


func _ready() -> void:
	$DroneVisuals/Drone.material = $DroneVisuals/Drone.material.duplicate()
	# .duplicate() so each drone in the scene has its own shader material 
	# and all the drones in the scene dont share the same shader material
	# otherwise if you shoot one drone, all the drones in the scene will flash white

func _physics_process(_delta: float) -> void:
	if player : 
		var player_dir = (player.position - position).normalized()
		direction = player_dir
		velocity = direction * speed
		move_and_slide()
	
	$DroneVisuals.scale.x = -1 if (direction.x>=0) else 1
	#-1 means flip.h = true, 1 means flip.h = false
	#We're putting the Sprite and Light inside this Node2D so that both flip


func explode() :
	#Hiding the drone sprite and showing the explosion sprite
		$DroneVisuals.hide() #hides sprite as well as light
		$Explosion.show()
	
		#Disabling all collisions/detections
		speed = 0 
		$DroneCollision.set_deferred("disabled", true)
		$DetectionArea.set_deferred("monitoring", false)
		$HitArea.set_deferred("monitoring", false)
		
		$AnimationPlayer.play("explosion")
		await $AnimationPlayer.animation_finished #waiting until the animation finishes
		
		queue_free() #despawning the scene

func chain_reaction_explode():
	for drone in get_tree().get_nodes_in_group("Drones"):
		if position.distance_to(drone.position) < 40 :
			drone.explode()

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
	
	var tween = create_tween()
	tween.tween_property($DroneVisuals/Drone.material, "shader_parameter/Progress", 0.0, 0.1) #flashes white
	tween.tween_property($DroneVisuals/Drone.material, "shader_parameter/Progress", 1, 0.7) #gets its color back
