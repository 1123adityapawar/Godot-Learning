extends Node2D

var bullet_scene : PackedScene = preload("res://scenes/entities/bullet.tscn")

#This comment marks the final commit for Clear Code Tutorial's Platformer game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var lights := $BannerLights.get_children()
	#So now all the banner lights flicker
	for light in lights : 
		var light_tween := get_tree().create_tween()
		light_tween.set_loops() #no args means the tween animations will loop infinitely
		light_tween.tween_property(light, "energy", 0.5, 0.5)
		light_tween.tween_property(light, "energy", 1.5, 0.5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	var bullet := bullet_scene.instantiate() as Area2D
	bullet.setup(pos, dir) #calls setup() func from bullet scene
	$Bullets.add_child(bullet)
