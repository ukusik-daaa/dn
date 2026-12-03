extends CharacterBody2D
class_name Zhivoe


const SHIP_URON = 16

signal zdoh(imja:String, gde:Vector2)
signal vEbal(komu:Zhivoe)
signal izmenHp(value:int)
signal vEbaLi(kto:Zhivoe)

@export var maxHp:int
@export var skor = 56.0
#@export var uron = 0

@export var imyaSpisok:String

@export var kastomData:Dictionary = {}

@export var pechatatDebag = {
	"vEba" = false,
	"atakovat" = false,
	"zdoh" = false
}

var glavScn:IgorMGSitem

@onready var hp:int = maxHp:
	set(value):
		var predHp = hp
		hp = value
		izmenHp.emit(value - predHp)

@onready var razvorot:Node2D = get_node("razvorot")

var jaJaZdoh = false


func _zdoh():
	pass


func vEba(uron:int, kto:Zhivoe):
	vEbaLi.emit(kto)
	if hp - uron > 0:
		hp -= uron
		if pechatatDebag.vEba:
			print(name + " vEba " + str(uron))
	elif !jaJaZdoh:
		hp = 0
		zdoh.emit(name, position)
		_zdoh()
		if pechatatDebag.zdoh:
			print("zdoh " + str(uron))

func ljechitj(ljech:int):
	if hp + ljech <= maxHp:
		hp += ljech
	else:
		hp = maxHp

func atakovat(kogo:Zhivoe, uron:int):
	kogo.vEba(uron, self)
	vEbal.emit(kogo)
	if pechatatDebag.atakovat:
		print("Я ВЪЕБАЛ " + kogo.name)


#func getSohran():
	#var sohran = ZhivoeSohran.new()
	#sohran.imya = name
	#sohran.imyaSpisok = imyaSpisok
	#sohran.position = position
	#sohran.velocity = velocity
	#sohran.hp = hp
	#sohran.kastomData = kastomData
	#if has_node("SosMash"):
		#sohran.sosSchaImya = get_node("SosMash").sosScha.name
	#return sohran
#
#func setSohran(sohran:ZhivoeSohran):
	#if imyaSpisok == sohran.imyaSpisok:
		#name = sohran.imya
		#position = sohran.position
		#velocity = sohran.velocity
		#hp = sohran.hp
		#if has_node("SosMash"):
			#get_node("SosMash").sosScha.name = sohran.sosSchaImya
		#kastomData = sohran.kastomData
	#else:
		#print("Я НЕ " + sohran.imyaSpisok)


func _on_ship_atk_body_entered(_body: Node2D) -> void:
	vEba(SHIP_URON, null)
