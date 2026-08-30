extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(calculate(2,2,"add"))
	print(calculate(2,2,"subtract"))
	print(calculate(2,2,"multiply"))
	print(calculate(2,2,"divide"))
	print(calculate(2,2,"invalid"))


func calculate(a:int, b:int, operation:String) -> int:
	
	if operation == "add" :
		return a+b
	elif operation == "subtract" :
		return a-b
	elif operation == "multiply" :
		return a*b
	elif operation == "divide" :
		return int(a/b)
	else :
		return -1
		
