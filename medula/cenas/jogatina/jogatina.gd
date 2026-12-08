extends Node2D

@export var escalaPipoQuitanda : Vector2 = Vector2(1,1)
@export var escalaPipoRua : Vector2 = Vector2(1,1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quitanda_visibility_changed() -> void:
	if $Quitanda.visible:
		$Pipo.scale = escalaPipoQuitanda
