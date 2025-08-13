extends Node2D

@export var level: BaseLevel
@export var clock_face: ClockFace
@export var score_label: Label
@export var level_over_label: Label

var points := 0


func _ready() -> void:
    clock_face.next_crystal_requested.connect(add_next_crystal)
    Events.add_points.connect(_on_add_points)
    level.setup_level()

    add_next_crystal()


func _on_add_points(_points: int) -> void:
    points += _points
    update_points_label()


func update_points_label() -> void:
    score_label.text = "Points: %s" % var_to_str(points)


func add_next_crystal() -> void:
    if level.remaining_locations.size() == 0:
        Events.level_over.emit(true)
        win_level()
        return
    
    var crystal_location: CrystalLocation = level.remaining_locations.pop_back()
    clock_face.add_crystal_location(crystal_location)


func win_level() -> void:
    level_over_label.text = "You won!"
