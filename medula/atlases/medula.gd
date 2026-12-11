extends Node


@onready var loc = {
	'banana': {'sing': 'banana', 'plural': 'bananas'},
	'maca': {'sing': 'maçã', 'plural': 'maçãs'},
	'limao': {'sing': 'limão', 'plural': 'limões'},
	'laranja': {'sing': 'laranja', 'plural': 'laranjas'},
}

var pipo = {
	'frutas': {
		'banana': 0, 
		'maca': 0,
		'limao': 0,
		'laranja': 0
		}
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
