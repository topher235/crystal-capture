class_name ClockHandSprite extends Sprite2D

@export var pivot_point: Marker2D


func rotate_pivot(progress_ratio: float) -> void:
    """
    Uses a Marker2D to define a pivot point and then rotates that node, so that one end is always
    at the fixed location and then the tip is rotated around the circle.

    Like having a pin pushed in on one end and then rotating the pin.
    """
    pivot_point.rotation_degrees = 360 * progress_ratio
