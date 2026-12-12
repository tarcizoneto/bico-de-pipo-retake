extends CharacterBody2D

# movimentação e integração da animação feita com ajuda de ia generativa


const FRAME_SIZE := Vector2i(32, 32)
const IDLE_FRAMES := 8
const WALK_FRAMES := 4
const ANIM_ROWS: Array[String] = [
	"idle_down", "idle_up", "idle_left", "idle_right",
	"walk_down", "walk_up", "walk_left", "walk_right",
]

@export var sheet: Texture2D
@export var speed: float = 60.0
@export_group("Animação")
@export var idle_fps: float = 4.0
@export var walk_fps: float = 8.0
## Move o sprite para que a origem do nó fique nos PÉS do Pipo (bom para Y-sort).
@export var origin_at_feet: bool = true
@export_group("Input")
@export var action_left: StringName = &"left"
@export var action_right: StringName = &"right"
@export var action_up: StringName = &"up"
@export var action_down: StringName = &"down"

## Desligue para travar o Pipo (diálogos, cutscenes...). Ele continua em idle.
var can_move: bool = true
## "down", "up", "left" ou "right"
var facing: String = "down"

# //
var celerando = false
var colisoesPassadas = []
var focoInterativo = null
var ativo = true

@onready var scaleCamNormal = $Camera2D.zoom
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	if sheet == null:
		push_error("Pipo: arraste o pipo_spritesheet.png para o campo 'Sheet' no Inspector.")
		return
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST  # pixel art sem borrar
	if origin_at_feet:
		sprite.offset = Vector2(0, -14)
	sprite.sprite_frames = _build_frames()
	sprite.play("idle_down")
	# //
	
	


func _physics_process(_delta: float) -> void:
	var dir := Vector2.ZERO
	if can_move:
		dir = Input.get_vector(action_left, action_right, action_up, action_down)
	velocity = dir * speed
	if velocity.x != 0 or velocity.y != 0:
		if Input.is_action_pressed("action_speed"):
			
			velocity.x *= 1.5
			velocity.y *= 1.5
			walk_fps *= 1.5
			
			if !celerando:
				runAnim()
				celerando = true
		if Input.is_action_just_released("action_speed"):
			runAnim(false)
			celerando = false
	move_and_slide()
	_update_animation(dir)
	if velocity == Vector2.ZERO and celerando:
		runAnim(false)
		celerando = false
		
	
	# //
	#var colisoesAtuais = []
	#
	#for i in get_slide_collision_count():
		#var objetoColisao = get_slide_collision(i).get_collider()
		#if objetoColisao not in colisoesAtuais:
			#colisoesAtuais.append(objetoColisao)
		#
		#for objeto in colisoesAtuais:
			#if objeto not in colisoesPassadas:
				#_on_body_entered(objeto)
		#
		#for objeto in colisoesPassadas:
			#if objeto not in colisoesAtuais:
				#_on_body_exited(objeto)
			#
			#
	#colisoesPassadas = colisoesAtuais
	
	if get_parent().visible:
		ativo = true
		can_move = true
		$Camera2D.enabled = true
	else:
		ativo = false
		can_move = false
		$Camera2D.enabled = false
	


func _update_animation(dir: Vector2) -> void:
	if sprite.sprite_frames == null:
		return
	if dir == Vector2.ZERO:
		_play("idle_" + facing)
		return
	if absf(dir.x) > absf(dir.y):
		facing = "right" if dir.x > 0.0 else "left"
	else:
		facing = "down" if dir.y > 0.0 else "up"
	_play("walk_" + facing)


func _play(anim: String) -> void:
	if sprite.animation != anim:
		sprite.play(anim)


func _build_frames() -> SpriteFrames:
	var frames := SpriteFrames.new()
	if frames.has_animation("default"):
		frames.remove_animation("default")
	for row in ANIM_ROWS.size():
		var anim: String = ANIM_ROWS[row]
		frames.add_animation(anim)
		frames.set_animation_loop(anim, true)
		frames.set_animation_speed(anim, idle_fps if anim.begins_with("idle") else walk_fps)
		var count := IDLE_FRAMES if anim.begins_with("idle") else WALK_FRAMES
		for col in count:
			var tex := AtlasTexture.new()
			tex.atlas = sheet
			tex.region = Rect2(col * FRAME_SIZE.x, row * FRAME_SIZE.y, FRAME_SIZE.x, FRAME_SIZE.y)
			frames.add_frame(anim, tex)
	return frames

# //

func runAnim(start=true):
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN)
	if start:
		tween.tween_property($Camera2D, "zoom", scaleCamNormal * 1.05, .2)
		print(scaleCamNormal * 1.05)
	else:
		tween.tween_property($Camera2D, "zoom", scaleCamNormal, .5)
	
	
	
	
	




func _on_area_entered(area: Area2D) -> void:
	if 'Entrar' in area.name:
		handleEntreSalas(area)
		return
	var objeto = area.get_parent()
	area.entrar()
	focoInterativo = area


func _on_area_exited(area: Area2D) -> void:
	if 'Entrar' in area.name:
		return
	var objeto = area.get_parent()
	if area.dicaAtiva:
		area.sair()
	if focoInterativo != null:
		if focoInterativo.name == area.name:
			focoInterativo = null


func _input(event: InputEvent) -> void:
	if ativo:
		if Input.is_action_just_pressed("ui-interacte") and focoInterativo:
			handleInteracao()

func handleEntreSalas(area):
	print('trocando '+str(area))
	match area.name:
		'EntrarQuitanda':
			get_parent().get_parent().entrarSala('Rua', 'Quitanda')
			#position = Vector2(216.0, 664.0)
		'EntrarRua':
			get_parent().get_parent().entrarSala('Quitanda', 'Rua')
			#position = Vector2(640.0, 270.0)

func handleInteracao():
	var objeto = focoInterativo.get_parent()
	match focoInterativo.name:
		'Pedido':
			if len(medula.pipo.pedidoAberto.frutas.keys()) == 0:
				objeto.criarPedido()
			else:
				objeto.pedidoJaExistente()
		'Fruta':
			objeto.abrirCaixote()
		_:
			return
	focoInterativo.sair()
	focoInterativo = null
