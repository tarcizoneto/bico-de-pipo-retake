extends Control

var frutaNotaPre = preload("res://medula/cenas/jogatina/salas/quitanda/interface/componentes/item_inpedido.tscn")

func atualizarNota():
	var pedidoAberto = medula.pipo.pedidoAberto
	$FundoNota/NumPedido.text = 'Pedido n°'+str(medula.pipo.contPedidos)
	$FundoNota/Onde.text = medula.pipo.lugares[pedidoAberto.lugar].nome
	$FundoNota/Dia.text = 'Catende, '+str(medula.pipo.data[0]) + ' de ' + medula.pipo.data[1]
	
	
	for child in $FundoNota/ScrollContainer/Itens.get_children():
		child.queue_free()
	
	for fruta in pedidoAberto.frutas.keys():
		var frutaNota = frutaNotaPre.instantiate()
		frutaNota.text = "#    " + str(pedidoAberto.frutas[fruta]) + ' ' + medula.loc[fruta].plural + '    #'
		$FundoNota/ScrollContainer/Itens.add_child(frutaNota)
		
		var separador = ColorRect.new()
		separador.color = Color("#7b919f")
		separador.custom_minimum_size.x = 4
		$FundoNota/ScrollContainer/Itens.add_child(separador)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
