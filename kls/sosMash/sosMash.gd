extends Node
class_name SosMash


@export var nachSos:Sos
@export var vkluch = true
@export var otchot = ""

var sosScha:Sos


func _ready() -> void:
	vkluch = false
	
	await get_tree().create_timer(0.1).timeout
	
	vkluch = true
	
	if vkluch:
		sosScha = nachSos
		for c in get_children():
			c.sosMash = self
		sosScha = nachSos
		sosScha._vkyl()

func _physics_process(delta: float) -> void:
	if vkluch:
		sosScha._inn_ph_p(delta)


func smenSos(sos:String, msg = {}):
	sosScha._vykl()
	sosScha = get_node(sos)
	sosScha._vkyl(msg)
	if sosScha.otchot:
		print(otchot + " " + sos)
