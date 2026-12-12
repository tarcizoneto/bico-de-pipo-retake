extends Node


# todo: criar um contador pra cada casa e ter níveis de experiência pra ganhar cada vez mais dinheiro quando tiver cada vez mais entegras na certa casa
# todo: no tutorial, quando se pega um pedido, mostrar com setinhas cada parte da notinha, tipo <- lugar de entrega
# todo: vai precisar se lembrar do número da casa?



const DEBUG = true

@onready var loc = {
	'banana': {'sing': 'banana', 'plural': 'bananas'},
	'maca': {'sing': 'maçã', 'plural': 'maçãs'},
	'limao': {'sing': 'limão', 'plural': 'limões'},
	'laranja': {'sing': 'laranja', 'plural': 'laranjas'},
}

const dificuldadeMax = 4.0
var dificuldade = 4
var dificuldadeMultiplier = 0.0

var limiteFrutas = 8
var limiteMultiplier = 1 # no futuro, essa coisita aqui vai ser usada pra definir o multiplicador do limite, se tipo a pessoa ja fez muito pedido grande, o multiplicador vai facilitar


var pipo = {
	'frutas': {
		'banana': 0, 
		'maca': 0,
		'limao': 0,
		'laranja': 0
		},
	'lugares': {
		'mariana': {'nome': 'Casa de Mariana', 'num': 15},
		'colegiojje': {'nome': 'Colégio JJE', 'num': 37},
		'colegioemotivo': {'nome': 'Colégio Emotivo', 'num': 38},
		#'colegiopadrededeus': {'nome': 'Padre de Deus', 'num': 39}
		
	},
	'dia': 1,
	'contPedidos': 0,
	'pedidoAberto': {'frutas': {}, 'lugar': ''},
	'data': [11, 'janeiro']
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	dificuldadeMultiplier = dificuldade/dificuldadeMax
	if pipo.pedidoAberto:
		print(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	dificuldadeMultiplier = dificuldade/dificuldadeMax


func gerarPedido(): # todo: adicionar uma lógica em que facilite, dificulte, salve os pedidos anteriores e crie o novo com base em tudo isso
	var frutasDisponiveis = pipo.frutas.keys()
	pipo.pedidoAberto = {'frutas': {}, 'lugar': ''} # dicionario padrao
	var pedido = pipo.pedidoAberto
	var qtdFrutasMax = len(frutasDisponiveis)*dificuldadeMultiplier
	var listaFrutas = []
	var qtdFrutas = 0
	if dificuldade > dificuldadeMax/2:
		qtdFrutas = randi_range(qtdFrutasMax/2, qtdFrutasMax)
	else:
		qtdFrutas = randi_range(0, qtdFrutasMax)
	
	var menorLimiteQtdFrutas = 1 # se a dificuldade estiver alta, deveriámos nem sonhar em ser só uma unidade de fruta pra entregar
	
	if DEBUG:
		print('[Novo pedido] Quantidade de frutas: '+ str(qtdFrutas)+" - Sorteado num alcance de 1 a " + str(qtdFrutasMax)+" - Dificuldade: "+str(dificuldadeMultiplier))
	
	
	var frutaEscolhida = ''
	for idx in range(qtdFrutas):
		frutaEscolhida = frutasDisponiveis[randi_range(0, len(frutasDisponiveis)-1)]
		while frutaEscolhida in listaFrutas: # resortear se ja existir
			frutaEscolhida = frutasDisponiveis[randi_range(0, len(frutasDisponiveis)-1)]
			
		if DEBUG:
			print('[Novo pedido] Fruta escolhida: '+frutaEscolhida)
		
		listaFrutas.append(frutaEscolhida)
	
	
	match randi_range(1,3): # opções de quantidade, 1 são numeros aleatorio, 2 são aqueles "fáceis" com uma sequência entre as frutas, e 3 eh um numero fixo
		1: 
			print("[Novo pedido] Forma escolhida: números aleatórios")
			for fruta in listaFrutas:
				pedido.frutas[fruta] = randi_range(1, limiteFrutas*limiteMultiplier)
		2: # pegar um numero e o resto ser uma ordem crescente/ decrescente
			print("[Novo pedido] Forma escolhida: ponto principal e em ordem crescente")
			var qtdInicial = randi_range(1, (limiteFrutas-len(frutasDisponiveis))*limiteMultiplier)
			for idxFruta in range(len(listaFrutas)):
				pedido.frutas[listaFrutas[idxFruta]] = qtdInicial+idxFruta
				
		3:
			print("[Novo pedido] Uma quantidade só p/ todas as frutas")
			var qtdInicial = randi_range(1, (limiteFrutas*2)*limiteMultiplier)
			for fruta in listaFrutas:
				pedido.frutas[fruta] = qtdInicial
			
	
	var lugarEscolhido = pipo.lugares.keys()[randi_range(0, len(pipo.lugares.keys())-1)]
	pedido['lugar'] = lugarEscolhido
	print("[Novo pedido] Lugar escolhido: "+ lugarEscolhido)
	
	pipo.contPedidos += 1
	
	if DEBUG:
		print("[Novo pedido] Pedido: "+ str(pipo.pedidoAberto))
		
