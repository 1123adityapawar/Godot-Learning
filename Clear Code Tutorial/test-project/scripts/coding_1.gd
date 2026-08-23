extends Node2D

#Exercise to print variables/constants and use operators
const side_a = 10	#constant
const side_b = 20
var side_c = ((side_a**2)+(side_b**2))**0.5	  #variable

#Forcing a var to hold a certain datatype
var test1:int = 10
#Shortcut way to force a datatype on a var
var test2 := "Hello" # test2 var will hold only String datatype now

func _ready():
	print("Side c = ", side_c)
	
	#Overwriting a variable (you cannot do this to constants)
	side_c = 25
	print("Side a = ", side_c)
	
	print("Test1 var = ", test1) # overwriting test = "string" will throw an error
	print("Test2 var = ", test2) 
