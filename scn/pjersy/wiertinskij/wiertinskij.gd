extends Pjers


func _getDialogLogScha() -> int:
	if glavScn.igoryok.dialogTagi.has("zloj_wiertinskij"):
		return glavScn.igoryok.dialogTagi.zloj_wiertinskij
	else:
		return 0

func _dialogKoncz():
	if glavScn.igoryok.dialogTagi.has("zloj_wiertinskij"):
		if glavScn.igoryok.dialogTagi.zloj_wiertinskij == 1:
			glavScn.igoryok.dialogTagi.zloj_wiertinskij = 2
