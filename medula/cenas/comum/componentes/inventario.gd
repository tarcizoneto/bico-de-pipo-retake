extends CanvasLayer

var itemPreCarregadoPre = preload("res://medula/cenas/comum/componentes/item.tscn")
var active = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func handleInventario():
	$AnimationPlayer.stop()
	if not active:
		$AnimationPlayer.play("show")
		# frutas
		
		for fruta in medula.pipo.frutas.keys():
			var itemPreCarregado = itemPreCarregadoPre.instantiate()
			itemPreCarregado.get_node("ItemTextura").texture = load("res://medula/cenas/jogatina/salas/quitanda/interativos/caixotes/texturas/"+fruta+".png")
			itemPreCarregado.get_node("Quantidade").text = str(medula.pipo.frutas[fruta])
			$ColorRect/Background/CenterContainer/GridContainer.add_child(itemPreCarregado)
			active = true
	else:
		for child in $ColorRect/Background/CenterContainer/GridContainer.get_children():
			child.queue_free()
		$AnimationPlayer.play("hide")
		active = false
		
	
