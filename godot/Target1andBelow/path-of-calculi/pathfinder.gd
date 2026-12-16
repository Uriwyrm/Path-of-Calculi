extends Node2D

@onready var startPoint: Node2D = $Robot/CharacterBody2D
@onready var endPoint: Node2D = $Target/CharacterBody2D
@onready var line: Line2D = $Line2D

func _ready() -> void:
	line.clear_points()
	line.add_point(Vector2.ZERO)
	line.add_point(Vector2.ZERO)
	line.width = 3.0
	line.default_color = Color.ANTIQUE_WHITE

func _process(delta: float) -> void:
	line.set_point_position(0, line.to_local(startPoint.global_position))
	line.set_point_position(1, line.to_local(endPoint.global_position))
