class_name ClockFace extends Node

signal next_crystal_requested

const CRYSTAL_UI = preload("res://scenes/crystal/CrystalUI.tscn")

@export var clock_hand_hitbox: ClockHandHitbox
@export var path: Path2D
@export var clock_hand_sprite: ClockHandSprite
@export var tick_timer: Timer

var is_paused := false


func _ready() -> void:
    Events.level_over.connect(_on_level_over)
    clock_hand_hitbox.capture_requested.connect(_on_clock_hand_capture_requested)
    clock_hand_hitbox.speed_changed.connect(_on_hand_speed_changed)

    # Set up the tick timer based on the hand's speed
    tick_timer.wait_time = 1.0 / clock_hand_hitbox.speed


func _on_level_over(_is_win: bool) -> void:
    is_paused = true


func _on_clock_hand_capture_requested() -> void:
    for crystal in get_crystals():
        crystal.capture()


func get_crystals():
    return get_tree().get_nodes_in_group("crystals")


func setup_crystals() -> void:
    for crystal in get_crystals():
        if not crystal.captured.is_connected(_on_crystal_captured):
            crystal.captured.connect(_on_crystal_captured)


func _on_crystal_captured(crystal_data: BaseCrystal) -> void:
    print("gem captured")
    Events.add_points.emit(crystal_data.points)
    clock_hand_hitbox.apply_crystal_effects(crystal_data.effects)
    next_crystal_requested.emit()


func add_crystal_location(crystal_location: CrystalLocation) -> void:
    var new_crystal = CRYSTAL_UI.instantiate()
    new_crystal.data = crystal_location.crystal
    new_crystal.add_to_group("crystals")
    var new_path_follow: PathFollow2D = PathFollow2D.new()
    # TODO: we might want the path follow to be a part of the hitbox/crystalUI scene
    new_path_follow.add_child(new_crystal)
    
    path.add_child(new_path_follow)
    new_path_follow.progress_ratio = crystal_location.progress_ratio
    setup_crystals()


func _on_tick_timeout() -> void:
    if is_paused:
        return
    
    var move_amount = 1.0 / 16.0
    clock_hand_hitbox.move_tick(move_amount)
    clock_hand_sprite.rotate_pivot(clock_hand_hitbox.get_progress_ratio())


func _on_hand_speed_changed() -> void:
    print("speed change ", clock_hand_hitbox.speed)
    tick_timer.wait_time = 1.0 / clock_hand_hitbox.speed
