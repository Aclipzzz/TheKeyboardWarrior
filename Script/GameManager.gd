extends Control


@export var WritingPad:TextEdit

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if WritingPad.text == str(Global.currnet_Text):
		Global.SlimeEnemy.emit()
		WritingPad.clear()
