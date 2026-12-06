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
@onready var knopkiBox: VBoxContainer = $Control/MarginContainer/ColorRect/MarginContainer/knopkiBox


var dialogLog:DialogLog

var sosScha:Sosy = Sosy.MOLCZIT
var replikaScha:int = 0

var skipNado = false

var knopkiFunkcii:Array[Callable]
var knopkiImjena:Array[String]


func _ready() -> void:
	for knopka in knopkiBox.get_children():
		knopka.pressed.connect(_on_knopka_box_knopka_pressed)
	pass


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("atk"):
		match sosScha:
			Sosy.UZZE_SKAZAL:
				if dialogLog is not KnopliDialogLog:
					if replikaScha != dialogLog.repliki.size():
						pisatj(replikaScha)
						await pisatjKoncz
						replikaScha += 1
					else:
						if dialogLog is not KnopliDialogLog:
							konczitj()
			Sosy.GOVORIT:
				if dialogLog is KnopliDialogLog:
					if replikaScha != dialogLog.knopkiMjesto:
						skipNado = true
				else:
					skipNado = true


func setKnopliFI(imjena:Array[String], funkcii:Array[Callable]):
	knopkiImjena = imjena
	knopkiFunkcii = funkcii

func naczatj(dl:DialogLog):
	dialogLog = dl
	
	anm.play("vylez")
	await anm.animation_finished
	pisatj(0)
	await pisatjKoncz
	replikaScha += 1

func prodolzzitj(dl:DialogLog):
	dialogLog = dl
	replikaScha = 0
	
	pisatj(0)

func konczitj():
	sosScha = Sosy.MOLCZIT
	replikaScha = 0
	anm.play("zalez")
	
	await anm.animation_finished
	
	textLabel.text = ""
	dialogKoncz.emit()

func pisatj(nomer:int):
	print(nomer)
	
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
	
	if dialogLog is KnopliDialogLog:
		if dialogLog.knopkiMjesto == nomer:
			dobavKnopku()
	
	sosScha = Sosy.UZZE_SKAZAL
	pisatjKoncz.emit()

func dobavKnopku():
	print("346657")
	for i in knopkiImjena.size():
		var knopka:Button = knopkiBox.get_child(i)
		
		knopka.visible = true
		knopka.text = knopkiImjena[i]
		knopka.pressed.connect(knopkiFunkcii[i])

func ubratjKnopki():
	for i in knopkiFunkcii.size():
		var knopka:Button = knopkiBox.get_child(i)
		
		knopka.visible = false
		knopka.text = ""
		knopka.pressed.disconnect(knopkiFunkcii[i])

func _on_knopka_box_knopka_pressed():
	ubratjKnopki()
