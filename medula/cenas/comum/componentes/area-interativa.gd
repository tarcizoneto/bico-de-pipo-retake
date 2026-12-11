extends Area2D

var dicaAtiva = false

func entrar():
	$Dica/AnimationPlayer.play("show")
	dicaAtiva = true


func sair():
	$Dica/AnimationPlayer.play("hide")
	dicaAtiva = false

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == 'show':
		$Dica/AnimationPlayer.play('idle')
