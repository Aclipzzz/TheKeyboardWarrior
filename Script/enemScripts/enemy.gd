class_name Enemy
extends Sprite2D

var image:Image
@export var List:Enemy_WordBank
@export var typingText:RichTextLabel


func _ready() -> void:
	_Set_Enemy()
	pass
	
func _Set_Enemy():
	Global.points += 1
	var CurrentWord = List.words.pick_random()
	Global.currnet_Text = str(CurrentWord)
	typingText.text = str(CurrentWord)
