extends CharacterBody2D



var speed = 350

func _physics_process(delta):
	var direction = Input.get_vector("move_leftBALL", "move_rightBALL", "move_upBALL", "move_downBALL")
	velocity = direction * speed
	move_and_slide()
	
	
