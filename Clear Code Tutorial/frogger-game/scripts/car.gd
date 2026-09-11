extends Area2D

var speed := 160
var direction := Vector2.LEFT



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if position.x < 0 : # the car spawned on a left marker
		direction = Vector2.RIGHT
		$Sprite2D.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += speed*direction*delta

	if position.x < -250 or position.x > 250 :
		queue_free() #despawns the instance of the node, i.e. the car
