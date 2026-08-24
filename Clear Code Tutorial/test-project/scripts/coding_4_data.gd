extends Node2D

# Using Vectors
#var init_pos := Vector2(150,100)
#var direction := Vector2(1, 1)
#var speed := 200

# Using Arrays
var arr := [1, 2.0, "Hello", true, [4,5,6]] #can store all kinds of values

#Using Dictionaries
var dict := {'a':1, 'b':5.0, 'c': 'test', 4:[1,2,3]}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Icon.position = init_pos # places the sprite at coordinate (150,100)
	
	for i in arr:
		print(i) # traverses and prints each array element
		
	print(dict) #printing entire dict
	print(dict['c']) #printing a specific value in a dict using a key -> here, 'test'
	
	print("DICT KEYS")
	for i in dict:
		print(i) # traverses and prints all the keys of the dict (not values)
	
	print("DICT VALUES")
	for i in dict.values():
		print(i) # traverses and prints all the values of the dict (not keys)

func _process(_delta: float) -> void:
	#$Icon.position += direction*speed*delta
	pass
