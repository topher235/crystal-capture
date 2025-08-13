class_name CrystalUI extends Node2D

signal captured(data: BaseCrystal)

@export var collision_area: Area2D
@export var sprite: Sprite2D
@export var data: BaseCrystal:
    set = _set_data

var can_be_captured := false


func _on_area_2d_area_exited(_area: Area2D) -> void:
    print('player exited')
    can_be_captured = false


func _on_area_2d_area_entered(_area: Area2D) -> void:
    print('player entered')
    can_be_captured = true


func _set_data(value: BaseCrystal) -> void:
    data = value
    sprite.texture = data.texture


func capture() -> void:
    print("trying to capture")
    if not can_be_captured:
        print("cannot be capture")
        return
    
    captured.emit(data)
    get_parent().queue_free()
