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
	#match gorizontal:
		#Gorizontali.VN:
			#igoryok = IgorVNscn.instantiate()
			#print("sss")
		#Gorizontali.NORM:
			#pass
	
	var inSAS = igorScn.instantiate()
	igoryok = inSAS
	
	igoryok.position = igoryokPos
	igoryok.glavScn = self
	
	zhivoeNoda.add_child(igoryok)
	
	if !info.has("tst"):
		perehod()

func nachatVN(igor:PackedScene):
	#var inSAS:IgorVN = igor.instantiate()
	#igoryokVN = inSAS
	#igoryokVN.position = igoryokPos
	#igoryokVN.glavScn = self
	#zhivoeNoda.add_child(igoryokVN)
	#
	#igorBaza = igoryokVN
	
	if !info.has("tst"):
		perehod()
	#else:
		#igoryokVN.inventar.vkluch()
	
	if info.has("zagruz"):
		#var sohranIgor = megaGlavScn.fileSohran.get_value("igoryok", "sohranIgor")
		#igoryokVN.setSohranIgor(sohranIgor)
		#igoryokVN.position = megaGlavScn.fileSohran.get_value("igoryok", "pos")
		#igoryokVN.inventar.vkluch()
		
		await get_tree().create_timer(0.1).timeout
		
		#chatEvent.emit("я тебя вспомнил...", Color(1,1,1))
	
	#if info.has("tst") && !info.has("zagruz"):
		#for s in igoryokVN.inventar.dobavPredmety:
			#igoryokVN.inventar.dobavPredmetBlizhash(s.predmet, s.col)
	
	#setInventarMysh()

func perehod():
	igoryok.setSohranIgor(info.igorSohran)
	igoryok.position = info.pos
	#if igoryok != null:
		#igoryok.setSohranIgor(info.igorSohran)
		#igoryok.position = info.pos
		#igoryok.inventar.vkluch()
		
		#megaGlavScn.nochNach.connect(igoryok._on_noch_nach)
		#megaGlavScn.nochKonjec.connect(igoryok._on_noch_konjec)

#func polozhPredmet(predmet:Predmet, kol:int, pos:Vector2) -> PredmetPol:
	#var inSAS:PredmetPol = preload("res://kls/inventar/predmet/predmetPol/predmetPol.tscn").instantiate()
	#inSAS.position = pos
	#add_child(inSAS)
	#inSAS.setPredmet(predmet, kol)
	#return inSAS

#func pisatChat(msg:String, cvet:Color):
	#chatEvent.emit(msg, cvet)


#func getSohranIgor() -> Dictionary:
	#if igoryok != null:
		#return igoryok.getSohranIgor()
	#else:
		#return igoryokVN.getSohranIgor()
#
#func setInventarMysh():
	#for i:Inventar in get_tree().get_nodes_in_group("inventar"):
		#i.mysh = mysh
		#print(i.name)
