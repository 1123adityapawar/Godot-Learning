extends Node2D

# Global var
var global_var := "This is global var"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Func calling
	test1() 	#non parameterized
	add(1,2)	#parameterized	(O/P : 1+2=3)
	multiply()	#func has default parameters so doesnt throw error when u dont pass args (O/P : 1x1=1)
	
	print(global_var) #local_var cant be accessed in this func cuz it exists only in scope_resolution() func
	scope_resolution()
	
	print(subtract(5,2)) #printing the returned value (here, 3)
	

func scope_resolution() :
	# Local var
	var local_var := "This is a local var"
	
	print(global_var) #accessing global var
	print(local_var)  #accessing local var
	
# Non parameterized func
func test1():
	print("Test1 func called (non parameterized)")


# Parameterized func
func add(a:int, b:int) : #we have forced int datatype on the parameter 
	print(a,"+",b, " = ",a+b)


#Parameterized func with default values
func multiply(a:int = 1, b:int = 1):
	print(a, "x", b, " = ", a*b)
	

#Function which returns a value
func subtract(a:int, b:int) -> int : #this func will only return int datatype, else will throw error
	return a-b
