@tool
extends Path2D

const SIZE = 32
const NUM_POINTS = 32

@export var clock_face_sprite: Sprite2D:
    set = _set_clock_face_sprite


func _ready() -> void:
    create_new_curve()


func _set_clock_face_sprite(value: Sprite2D) -> void:
    clock_face_sprite = value
    create_new_curve()


func create_new_curve() -> void:
    if not clock_face_sprite:
        return
    
    curve = Curve2D.new()
    for i in NUM_POINTS:
        curve.add_point(Vector2(0, -SIZE).rotated((i / float(NUM_POINTS)) * TAU))
    
    curve.add_point(Vector2(0, -SIZE))
    # center_curve()


# func center_curve() -> void:
#     global_position = calculate_center()


func calculate_center() -> Vector2:
    var parent = get_parent()
    var center_x = (parent.size.x) / 2
    var center_y = (parent.size.y) / 2
    return Vector2(center_x, center_y)
