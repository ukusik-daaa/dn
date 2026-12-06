extends Pjers


func _dialogKoncz():
	if !glavScn.igoryok.dialogTagi.has("zloj_wiertinskij"):
		glavScn.igoryok.dialogTagi.assign({"zloj_wiertinskij" = 1})

func _getDialogLogScha() -> int:
	if glavScn.igoryok.dialogTagi.has("zloj_wiertinskij"):
		if glavScn.igoryok.dialogTagi.zloj_wiertinskij == 2:
			return 1
		else:
			return 4
	else:
		return 0


func DL_1_datj():
	#getPjersInventar().ubratjKnopki()
	getPjersInventar().prodolzzitj(dialogLogi[2])

func DL_1_nje_datj():
	PIDobavKnopki(3)

func DL_3_datj():
	#getPjersInventar().ubratjKnopki()
	getPjersInventar().prodolzzitj(dialogLogi[2])
