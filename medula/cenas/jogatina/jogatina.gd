extends Node2D

var escalaPipoQuitanda : Vector2 = Vector2(0.5,0.5)
var escalaPipoRua : Vector2 = Vector2(1,1)

@onready var Pipo = get_node("Quitanda/Pipo")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_quitanda_visibility_changed()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quitanda_visibility_changed() -> void:
	if $Quitanda.visible:
		$Quitanda/Pipo.scale = escalaPipoQuitanda

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui-inventario"):
			$Inventario.handleInventario()


# reaparentar o pipo quando mudar pra rua
#player.reparent(room.get_node("Objetos"))
#player.global_position = room.get_node("Spawn").global_position
