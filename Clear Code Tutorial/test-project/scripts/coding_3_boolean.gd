extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() :
	print(5<3) #prints false
	print(5>3) #prints true
	print(7!=5) #true
	print(7==5) #false
	
	if 5>3 :
		print("5 is greater than 3") #will print cause the if condition is true
	if 3>5 :
		print("3 is greater than 5") #won't print cause the if condition is false
	
	if 4==4 and 3==5 : #both condition need to be true, so it wont print anything
		print("4 is equal to 4, 3 is equal to 5")
	else: # will be executed since the if statement wont be 
		print("4 is equal to 4, 3 is not equal to 5")
		
		
	if 6<4 or 3==5 : #both condition are false 
		print("4 is greater than 6")
	elif 6>4 or 10>11 : #only one condition needs to be true, so this will print
		print("6 is greater than 4")
	
	#elif and else blocks dont run if the 'if' block returns true and gets executed
	
	var i := 0
	while i<5:
		print(i) # will print 0 to 4 
		i+=1


	for n in 5: # prints 0 to 4
		print(n) #n needs to NOT be decalared in current scope
	
	for n in range(5): # prints 0 to 4
		print(n)
	
	for n in range(1,10, 2) : #prints odd numbers from 1 to 10
		print(n) 
	
	for n in range(5, 0, -1) : #prints 4 to 0
		print(n)
