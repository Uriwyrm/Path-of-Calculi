extends CharacterBody2D



var speed = 600

func _physics_process(delta):
	var direction = Input.get_vector("move_leftPLAY", "move_rightPLAY", "move_upPLAY", "move_downPLAY")
	velocity = direction * speed
	move_and_slide()
	
	
