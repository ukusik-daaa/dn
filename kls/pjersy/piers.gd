extends Node2D
class_name Pjers


@export var dialogLogi:Array[DialogLog]

@onready var vidZona: Area2D = $vidZona
@onready var glavScn:IgorMGSitem = owner


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("djejstvije"):
		if vidZona.igorVZonje:
			glavScn.anm.play("tjemnitj")
			var dl = dialogLogi[_getDialogLogScha()]
			glavScn.igoryok.dialogNach(dl)
			if dl is KnopliDialogLog:
				var funkcii:Array[Callable]
				for f in dl.knopkiFunkcii:
					funkcii.append(get(f))
				glavScn.igoryok.pjersInventar.setKnopliFI(dl.knopkiImjena, funkcii)
			
			await glavScn.igoryok.pjersInventar.dialogKoncz
			
			_dialogKoncz()
			glavScn.anm.play("swjetlitj")
			glavScn.igoryok.dialogKoncz()


func _getDialogLogScha() -> int:
	return 0

func _dialogKoncz():
	pass


func getPjersInventar() -> PjersInventar:
	return glavScn.get_node("zhivoeNoda/igoryok/PjersInventar")


func PIDobavKnopki(dlNomer:int):
	var dl = dialogLogi[dlNomer]
	var funkcii:Array[Callable]
	for f in dl.knopkiFunkcii:
		funkcii.append(get(f))
	
	#getPjersInventar().ubratjKnopki()
	getPjersInventar().setKnopliFI(dl.knopkiImjena, funkcii)
	getPjersInventar().prodolzzitj(dl)
