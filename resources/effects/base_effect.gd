"""
This is the base class of the effect that a crystal will provide when it is captured.

It is constructed in such a way that if this base class is attached to a crystal, then it
will have no effect.
"""

class_name BaseEffect extends Resource

@export var speed_delta := 0
@export var direction := 1
@export var progress_ratio := 0.0
@export var is_visible := true
