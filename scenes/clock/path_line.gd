@tool
extends Line2D

@export var target_path: Path2D


func _ready() -> void:
    create_line_from_path()


func create_line_from_path() -> void:
    if target_path:
        var baked_points = target_path.curve.get_baked_points()
        self.points = baked_points
        self.global_position = target_path.global_position
