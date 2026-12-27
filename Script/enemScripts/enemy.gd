class_name Enemy
extends Sprite2D

var image:Image
@export var health_value: int
@export var Health_bar:ProgressBar



@export var List:Enemy_WordBank
@export var typingText:RichTextLabel

var start = false	
func _ready() -> void:
	Global.TakeDamage.connect(_TakeDamage)
	Global.HasGameStarted.connect(_Set_Enemy)
	Global.Submit.connect(UpdateHealth)
	
	pass
func _process(delta: float) -> void:
	typingText.text = Global.currnet_Text
	if health_value <= 1:
		#print("dead")
		Global.SlimeEnemy.emit()
		queue_free()
	#typingText.text == "start typing to start!"
	#if Global.HasStarted == false:
		#typingText.text == "start typing to start!"
	#else:
		#typingText.text = Global.currnet_Text
		#if start == false:
			#Health_bar.value = health_value
			#_Set_Enemy()
			#start = true
	#if health_value <= 1:
		##print("dead")
		#Global.SlimeEnemy.emit()
		#queue_free()
	pass
func UpdateHealth():
	typingText.text = Global.currnet_Text
	if start == false:
		Health_bar.value = health_value
		_Set_Enemy()
		start = true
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
