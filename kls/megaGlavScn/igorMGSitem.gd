extends MGSitem
class_name IgorMGSitem


enum Gorizontali{
	VN,
	NORM,
}

@export var igoryokPos:Vector2

#@onready var mysh:Mysh = $CanvasLayer/mysh

@onready var stieny:TileMapLayer = $stjeny
@onready var zhivoeNoda:ZhivoeNoda = $zhivoeNoda

var igoryok:IgorBaza


func nachat(igorScn:PackedScene):
	
	var inSAS = igorScn.instantiate()
	igoryok = inSAS
	
	igoryok.position = igoryokPos
	igoryok.glavScn = self
	
	zhivoeNoda.add_child(igoryok)
	
	if !info.has("tst"):
		perehod()


func perehod():
	#igoryok.setSohranIgor(info.igorSohran)
	igoryok.position = info.pos
