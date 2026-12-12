extends Node2D

var queueChangeAntiga = null
var queueChangeNova = null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui-inventario"):
			$Inventario.handleInventario()


func entrarSala(antiga, nova):
	queueChangeAntiga = get_node(antiga)
	queueChangeNova = get_node(nova)
	$Transicao/AnimationPlayer.play("trans", -1, .5)

func actualEntradaSala():
	queueChangeAntiga.hide()
	queueChangeNova.show()

# reaparentar o pipo quando mudar pra rua
#player.reparent(room.get_node("Objetos"))
#player.global_position = room.get_node("Spawn").global_position
