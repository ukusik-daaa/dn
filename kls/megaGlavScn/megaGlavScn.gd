extends Node2D
class_name MegaGlavScn


const nachScn = "yyy_0_0"
const MGSitema:Dictionary[String, PackedScene] = {
	"menu" = preload("res://kls/megaGlavScn/menu/menu.tscn"),
	"dom_0_0" = preload("res://scn/lvl/dom_0/dom_0_0.tscn"),
	"dom_0_1" = preload("res://scn/lvl/dom_0/dom_0_1.tscn"),
	#"tst" = preload("res://scn/lvl/tst/tst.tscn")
	}

var scnScha:MGSitem


func _ready() -> void:
	scnScha = MGSitema.menu.instantiate()
	scnScha.megaGlavScn = self
	scnScha.info = {"tst" = "s"}
	call_deferred("add_child", scnScha)


func smenMGSitem(scn:String, msg = {}):
	#remove_child(scnScha)
	scnScha.queue_free()
	var inSAS:MGSitem = MGSitema[scn].instantiate()
	inSAS.megaGlavScn = self
	inSAS.info = msg
	call_deferred("add_child", inSAS)
	scnScha = inSAS
