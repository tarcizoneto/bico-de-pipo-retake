extends StaticBody2D

func criarPedido():
	medula.gerarPedido()
	get_parent().get_node("Popups/Nota/AnimationPlayer").play('show')
	get_parent().foco = 'pedido'
	
func pedidoJaExistente():
	print("ja tem pedido merda!!") #3 fzer um po´pup
