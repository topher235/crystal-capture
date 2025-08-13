class_name BaseLevel extends Resource

@export var crystal_locations: Array[CrystalLocation]

var remaining_locations: Array[CrystalLocation]


func setup_level() -> void:
    for crystal_location in crystal_locations:
        # TODO: replace this loop with .duplicate()
        # I'm doing this twice right here to double the level length without typing everything out
        remaining_locations.append(crystal_location)
        remaining_locations.append(crystal_location)
