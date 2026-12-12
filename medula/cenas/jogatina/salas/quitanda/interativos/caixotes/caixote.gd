extends StaticBody2D

@export var fruta = 'laranja'

var texturaFrutaSolo = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = load("res://medula/cenas/jogatina/salas/quitanda/interativos/caixotes/texturas/caixote_"+fruta+".png")
	texturaFrutaSolo = load("res://medula/cenas/jogatina/salas/quitanda/interativos/caixotes/texturas/"+fruta+".png")
	$Fruta/Dica/Acao.text = "Abrir cesto de "+ medula.loc[fruta].plural
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func abrirCaixote():
	get_parent().get_parent().abrirCaixote(fruta, $Sprite2D.texture, texturaFrutaSolo)
	get_parent().get_parent().foco = 'caixote'
