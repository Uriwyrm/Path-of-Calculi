extends CharacterBody2D



var speed = 350

func _physics_process(delta):
	var direction = Input.get_vector("move_leftGOAL", "move_rightGOAL", "move_upGOAL", "move_downGOAL")
	velocity = direction * speed
	move_and_slide()
	
	
