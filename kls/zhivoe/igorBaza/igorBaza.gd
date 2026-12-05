extends Zhivoe
class_name IgorBaza


const PRYG_VEL = -300.0
const SKOLJZ = 10.0

@onready var sosMash:SosMash = $SosMash
@onready var pjersInventar: PjersInventar = $PjersInventar

var dialogTagi:Dictionary


func dialogNach(dialogLog:DialogLog):
	sosMash.smenSos("voz_fix")
	pjersInventar.naczatj(dialogLog)

func dialogKoncz():
	sosMash.smenSos("spk")
