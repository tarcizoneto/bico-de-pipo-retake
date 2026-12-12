extends Node2D

var frutaAberta = null
var foco = null # vai precisar pra saber em que nó dar o fechar()? acho que sim, por enquanto ui-back sempre sai só a cena do caixote
var frutaVoadoraPre = preload("res://medula/cenas/comum/componentes/fruta-voadora.tscn")
var acresIndicadorPre = preload("res://medula/cenas/comum/componentes/indicador_acres.tscn")
var texturaFrutaSolo = null

func _ready() -> void:
	pass
	

func  _process(delta: float) -> void:
	if visible:
		if frutaAberta:
			$PegaFruta/Item/Quantidade.text = str(medula.pipo.frutas[frutaAberta])
	else:
		$Pipo/Camera2D.enabled = false
	

func _input(event: InputEvent) -> void:
	if visible:
		if Input.is_action_just_pressed('ui-back'):
			match foco:
				'caixote':
					if frutaAberta:
						frutaAberta = null
						$Pipo.can_move = true
						$PegaFruta/AnimationPlayer.play("focus-exit")
				'pedido':
						$Pipo.can_move = true
						$Popups/Nota/AnimationPlayer.play("hide")
			foco = null
		elif Input.is_action_just_pressed("ui-grab"):
			if frutaAberta:
				pegarFruta()
		

func abrirCaixote(fruta:String,caixote:CompressedTexture2D,texFruta:CompressedTexture2D):
	if frutaAberta == null:
		frutaAberta = fruta
		$PegaFruta/Caixote.texture = caixote
		$PegaFruta/Item/ItemTextura.texture = texFruta
		$Pipo.can_move = false
		$PegaFruta/AnimationPlayer.play("focus")
		texturaFrutaSolo = texFruta

func pegarFruta():
	# animar
	$PegaFruta/Caixote/AnimationPlayer.stop()
	$PegaFruta/Caixote/AnimationPlayer.play("pegar")
	var frutaVoadora = frutaVoadoraPre.instantiate()
	frutaVoadora.texture = texturaFrutaSolo
	$Efeitos.add_child(frutaVoadora)
	$Efeitos.add_child(acresIndicadorPre.instantiate())
	
	medula.pipo.frutas[frutaAberta] += 1
