class_name Enemy
extends Sprite2D

var image:Image
@export var List:Enemy_WordBank
@export var typingText:RichTextLabel


func _ready() -> void:
	_Set_Enemy()
	pass
	
func _Set_Enemy():
	var CurrentWord = List.words.pick_random()
	if str(CurrentWord) == Global.currnet_Text:
		_Set_Enemy()
		return
	Global.currnet_Text = str(CurrentWord)
	typingText.text = str(CurrentWord)
