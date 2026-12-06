extends Area2D


@export var lvl:String
@export var posWyh:Vector2i

@onready var glavScn:IgorMGSitem = owner as IgorMGSitem


func _ready() -> void:
	body_entered.connect(_on_JA_SAM_body_entered)


func _on_JA_SAM_body_entered(_body:Node2D):
	var pos = glavScn.stieny.map_to_local(posWyh) + to_local(glavScn.igoryok.position) + Vector2(0,-8)
	
	glavScn.megaGlavScn.smenMGSitem(lvl, {
		"pos" = pos,
		"igorSohran" = glavScn.igoryok.getSohranIgor(),
		})
