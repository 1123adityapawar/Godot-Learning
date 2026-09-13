extends Control

var score : int
var game_result : int 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score = Global.score
	game_result = Global.game_result
	
	"If game_result is Null then the score wont be visible
	And the game_result will be Null only when the player has collided with the car since 
	we're passing a value to Global.game_result = 0 when the game has ended 
	'cause of player collision with car, we pass 1 when game has ended 'cause of finish line collision"
	if game_result : # if game_result != 0 or Null
		$Result.set_text("WON!")
		$Score.set_text("Score:"+str(score))
	else : 
		$Result.set_text("LOST")
		$Score.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("confirm") :
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	#We dont need call deferred here since there aren't any physics object in the Title screen
