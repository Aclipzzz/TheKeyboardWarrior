class_name Enemy
extends Sprite2D

var image:Image
@export var health_value: int
@export var Health_bar:ProgressBar



@export var List:Enemy_WordBank
@export var typingText:RichTextLabel


func _ready() -> void:
	
	Health_bar.value = health_value
	_Set_Enemy()
	Global.TakeDamage.connect(_TakeDamage)
	
	pass
func _process(delta: float) -> void:
	typingText.text = Global.currnet_Text
	if health_value <= 1:
		#print("dead")
		Global.SlimeEnemy.emit()
		queue_free()

func _TakeDamage(damage: int):
	if health_value <= 1:
		#print("dead")
		Global.SlimeEnemy.emit()
		queue_free()
	health_value -= damage
	Health_bar.value = health_value
	_Set_Enemy()

func _Set_Enemy():
	var CurrentWord = List.words.pick_random()
	if str(CurrentWord) == Global.currnet_Text:
		_Set_Enemy()
		return
	Global.currnet_Text = str(CurrentWord)
	typingText.text = str(CurrentWord)
	print(CurrentWord)
