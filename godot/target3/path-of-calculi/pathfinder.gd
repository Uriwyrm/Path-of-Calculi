extends Node2D

@onready var startPoint: Node2D = $Robot/CharacterBody2D
@onready var midGoal: Node2D = $Target/CharacterBody2D
@onready var endGoal: Node2D = $FinalGoal/CharacterBody2D
@onready var line1: Line2D = $Line2D1
@onready var line2: Line2D = $Line2D2


#sets the var and such for the line
func _ready() -> void:
	line1.clear_points()
	line1.add_point(Vector2.ZERO)
	line1.add_point(Vector2.ZERO)
	line1.width = 3.0
	line1.default_color = Color.ANTIQUE_WHITE
	
	line2.clear_points()
	line2.add_point(Vector2.ZERO)
	line2.add_point(Vector2.ZERO)
	line2.width = 3.0
	line2.default_color = Color.ANTIQUE_WHITE
	
var	fastestGoal = false
var dualPath = false
var line1safety = false
var line2safety = false
var line1_length: float = 0.0
var line2_length: float = 0.0

func _physics_process(_delta: float) -> void:
	

	
	#handle mode switches
	if Input.is_action_just_pressed("SwitchMode"):
		if fastestGoal == false and dualPath == false:
			fastestGoal = true
		elif fastestGoal == true and dualPath == false:
			dualPath = true
			fastestGoal = false
		elif fastestGoal == false and dualPath == true:
			fastestGoal = false
			dualPath = false
	
	
	
	var start := startPoint.global_position
	var goal1 := midGoal.global_position
	var goal2 := endGoal.global_position
	line1.set_point_position(0, line1.to_local(start))
	line1.set_point_position(1, line1.to_local(goal1))
	
	if fastestGoal == true:
		line2.set_point_position(0, line2.to_local(start))
		line2.set_point_position(1, line2.to_local(goal2))
	elif dualPath == true:
		line2.set_point_position(0, line2.to_local(goal1))
		line2.set_point_position(1, line2.to_local(goal2))
	#measures distance
	line1_length = start.distance_to(goal1)
	if dualPath == true:
		line2_length = start.distance_to(goal2)
	
	#creates a ray from start to end to check the path for obstruction
	var rayCheck1 := PhysicsRayQueryParameters2D.create(start, goal1)
	#removes goals from the ray check
	rayCheck1.exclude = [startPoint.get_rid(), midGoal.get_rid()]
	#does the check
	var hit1 := get_world_2d().direct_space_state.intersect_ray(rayCheck1)

	var rayCheck2 := PhysicsRayQueryParameters2D.create(start, goal2)
	
	if fastestGoal == true:
		rayCheck2.exclude = [startPoint.get_rid(), endGoal.get_rid()]
	elif dualPath == true:
		rayCheck2.exclude = [startPoint.get_rid(), endGoal.get_rid()]
	
	
	var hit2 := get_world_2d().direct_space_state.intersect_ray(rayCheck2)
	
	
	if hit1.is_empty(): 
		line1safety =true
	else:
		line1safety = false
	if hit2.is_empty():
		line2safety = true
	else:
		line2safety = false
	
	if fastestGoal == true:
		if line1safety == true and line2safety == true:
			if line1_length > line2_length:
				line1.default_color = Color.DARK_BLUE
				line2.default_color = Color.MEDIUM_AQUAMARINE
			else:
				line2.default_color = Color.DARK_BLUE
				line1.default_color = Color.MEDIUM_AQUAMARINE
		elif line1safety == false and line2safety == false:
			line1.default_color = Color.LIGHT_CORAL
			line2.default_color = Color.LIGHT_CORAL
		elif line1safety == false:
			line1.default_color = Color.LIGHT_CORAL
			line2.default_color = Color.ANTIQUE_WHITE
		elif line2safety == false:
			line2.default_color = Color.LIGHT_CORAL
			line1.default_color = Color.ANTIQUE_WHITE
	
	elif dualPath == true:
		if line1safety == true and line2safety == true:
			if line1_length > line2_length:
				line1.default_color = Color.LIME_GREEN
				line2.default_color = Color.MEDIUM_AQUAMARINE
			else:
				line2.default_color = Color.LIME_GREEN
				line1.default_color = Color.MEDIUM_AQUAMARINE
		elif line1safety == false and line2safety == false:
			line1.default_color = Color.LIGHT_CORAL
			line2.default_color = Color.LIGHT_CORAL
		elif line1safety == false:
			line1.default_color = Color.LIGHT_CORAL
			line2.default_color = Color.YELLOW
		elif line2safety == false:
			line2.default_color = Color.LIGHT_CORAL
			line1.default_color = Color.YELLOW
	
	else:
		if line1safety == false:
			line1.default_color = Color.LIGHT_CORAL
		else:
			line1.default_color = Color.ANTIQUE_WHITE
	
	
