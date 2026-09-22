extends Node2D

var bullet_scene : PackedScene = preload("res://scenes/entities/bullet.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(get_tree().get_nodes_in_group("Drones"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	var bullet := bullet_scene.instantiate() as Area2D
	bullet.setup(pos, dir) #calls setup() func from bullet scene
	$Bullets.add_child(bullet)
