extends Node2D
class_name Pjers


@export var dialogLogi:Array[DialogLog]

@onready var vidZona: Area2D = $vidZona
@onready var glavScn:IgorMGSitem = owner


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("djejstvije"):
		if vidZona.igorVZonje:
			glavScn.anm.play("tjemnitj")
			glavScn.igoryok.dialogNach(dialogLogi[_getDialogLogScha()])
			
			await glavScn.igoryok.pjersInventar.dialogKoncz
			
			glavScn.anm.play("swjetlitj")
			glavScn.igoryok.dialogKoncz()


func _getDialogLogScha() -> int:
	return 0
