extends Node2D
class_name MegaGlavScn


const nachScn = "yyy_0_0"
const MGSitema:Dictionary[String, PackedScene] = {
	"menu" = preload("res://kls/megaGlavScn/menu/menu.tscn"),
	"tst" = preload("res://scn/lvl/tst/tst.tscn")
	}

var scnScha:MGSitem


func _ready() -> void:
	scnScha = MGSitema.menu.instantiate()
	scnScha.megaGlavScn = self
	scnScha.info = {"tst" = "s"}
	add_child(scnScha)


func smenMGSitem(scn:String, msg = {}):
	#remove_child(scnScha)
	scnScha.queue_free()
	var inSAS:MGSitem = MGSitema[scn].instantiate()
	inSAS.megaGlavScn = self
	inSAS.info = msg
	add_child(inSAS)
	scnScha = inSAS
