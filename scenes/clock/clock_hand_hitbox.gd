class_name ClockHandHitbox extends Node

signal capture_requested
signal speed_changed

@export var path_follow: PathFollow2D
# speed is the number of ticks per second to complete a full rotation
@export var speed: int = 10
@export var direction: int = 1
@export var controller: Node


func get_progress_ratio() -> float:
    return path_follow.progress_ratio


func _input(event: InputEvent) -> void:
    if event.is_action_pressed("smash"):
        capture_gem()


func move_along_path(delta: float) -> void:
    """
    Moves the player along its path in the current direction. When direction is -1, it will move
    along the path backwards.

    DEPRECATED - look at `move_tick`
    """
    path_follow.progress_ratio += (direction * ((speed * 0.01) * delta))


func move_tick(move_amount: float) -> void:
    """
    Moves the player along its path in the current direction by a specified amount. When the direction is -1,
    it will move along the path backwards.

    This is called on a timer's timeout to simulate a real clock's movement.
    """
    path_follow.progress_ratio += (direction * move_amount)


func capture_gem() -> void:
    """
    If the player's area is overtop a target's area, then the player can "capture" the gem.
    This will destroy the target, causing some effect and points
    """
    print("pressed capture_gem key")
    capture_requested.emit()


func apply_crystal_effects(effects: Array[BaseEffect]) -> void:
    for effect in effects:
        speed += effect.speed_delta
        # If the speed is changing, we need to inform the clock face so that the
        # ticks happen more often
        if effect.speed_delta != 0.0:
            speed_changed.emit()
        
        direction *= effect.direction
        path_follow.progress_ratio += effect.progress_ratio
        # effect.is_visible
