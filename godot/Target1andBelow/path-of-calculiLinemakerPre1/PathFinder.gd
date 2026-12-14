extends Node2D

#placholders for collected x y vector values
var startX = 50
var startY = 50
var endX = 250
var endY = 150

@export var startPoint := Vector2(startX,startY)
@export var endPoint := Vector2(endX, endY)

func _draw() -> void:
	draw_line(startPoint, endPoint, Color.ANTIQUE_WHITE, 3.0)
