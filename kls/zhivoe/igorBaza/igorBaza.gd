extends Zhivoe
class_name IgorBaza


const PRYG_VEL = -320.0
const SKOLJZ = 10.0

@onready var sosMash:SosMash = $SosMash
@onready var pjersInventar: PjersInventar = $PjersInventar

var dialogTagi:Dictionary = {
	"zloj_wiertinskij" = 2
}


func dialogNach(dialogLog:DialogLog):
	sosMash.smenSos("voz_fix")
	pjersInventar.naczatj(dialogLog)

func dialogKoncz():
	sosMash.smenSos("spk")

func getSohranIgor() -> Dictionary:
	return {
		"dialogTagi" = dialogTagi
		}

func setSohranIgor(sohran:Dictionary):
	var massKeys = sohran.keys()
	var massValues = sohran.values()
	
	for i in massKeys.size():
		set(massKeys[i], massValues[i])
