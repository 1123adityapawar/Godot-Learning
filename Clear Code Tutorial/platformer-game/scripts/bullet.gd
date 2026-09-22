extends Area2D

var direction : Vector2
var speed := 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	var tween := get_tree().create_tween()
	tween.tween_property($Default, "scale", Vector2(1.5, 1.5), 0.5).from(Vector2(0.5, 0.5))
	# .from() then makes the original scale to 0.5,0.5 so then it scales to 1.5,1.5


func _physics_process(delta: float) -> void:
	position += speed * direction * delta
	#Area2D doesn't have a velocity and move_and_slide() property and method resp


func setup(pos: Vector2, dir: Vector2):
	position = pos + dir*16 #so the bullets start from player border not from inside the player
	direction = dir
	

func _on_body_entered(body: Node2D) -> void:
	
	#checks if the collided body has a .hit() func
	if "hit" in body: #so this runs when drone gets hit, doesnt run when terrain gets hit
		body.hit() 
	
	queue_free() # to delete bullet when it hits the drone or terrain
