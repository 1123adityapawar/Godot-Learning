extends Area2D

var speed := 160
var direction := Vector2.LEFT

var car_color := [
	preload("res://graphics/cars/green.png"),
	preload("res://graphics/cars/red.png"),
	preload("res://graphics/cars/yellow.png"),
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = car_color.pick_random()
	if position.x < 0 : # the car spawned on a left marker
		direction = Vector2.RIGHT
		$Sprite2D.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += speed*direction*delta

	if position.x < -250 or position.x > 250 :
		queue_free() #despawns the instance of the node, i.e. the car
