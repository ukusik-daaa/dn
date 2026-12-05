extends CanvasLayer
class_name PjersInventar


enum Sosy{
	MOLCZIT,
	UZZE_SKAZAL,
	GOVORIT,
	}

signal pisatjKoncz
signal dialogKoncz

@onready var imjaLabel: Label = $Control/MarginContainer/ColorRect/MarginContainer/VBoxContainer/imja
@onready var textLabel: Label = $Control/MarginContainer/ColorRect/MarginContainer/VBoxContainer/text
@onready var anm: AnimationPlayer = $anm

var dialogLog:DialogLog

var sosScha:Sosy = Sosy.MOLCZIT
var replikaScha:int = 0

var skipNado = false


func _ready() -> void:
	#anm.play("vylez")
	#await anm.animation_finished
	#pisatj("АХАХАХАХАХАХААХАХАХАХАХАХАХАХАХААХАХАХАХА", "врун, болтун и хохотун")
	pass


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("atk"):
		print(replikaScha)
		match sosScha:
			Sosy.UZZE_SKAZAL:
				if replikaScha != dialogLog.repliki.size():
					pisatj(replikaScha)
					await pisatjKoncz
					replikaScha += 1
				else:
					konczitj()
			Sosy.GOVORIT:
				skipNado = true


func naczatj(dl:DialogLog):
	dialogLog = dl
	
	anm.play("vylez")
	await anm.animation_finished
	pisatj(0)
	await pisatjKoncz
	replikaScha += 1

func konczitj():
	sosScha = Sosy.MOLCZIT
	replikaScha = 0
	anm.play("zalez")
	
	await anm.animation_finished
	
	textLabel.text = ""
	dialogKoncz.emit()

func pisatj(nomer:int):
	sosScha = Sosy.GOVORIT
	
	imjaLabel.text = dialogLog.imjena[nomer]
	textLabel.text = ""
	var mass = dialogLog.repliki[nomer].split("")
	
	for s in mass:
		if skipNado:
			textLabel.text = dialogLog.repliki[nomer]
			sosScha = Sosy.UZZE_SKAZAL
			skipNado = false
			break
		else:
			textLabel.text += s
			await get_tree().create_timer(0.05).timeout
	
	sosScha = Sosy.UZZE_SKAZAL
	pisatjKoncz.emit()
