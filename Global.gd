extends Node


var currnet_Text: String = "click the terminal box to start!"
var points:int = 0

signal TakeDamage(Amount: int)
signal SlimeEnemy(Name: String)


signal AddTime(TimeAmount: int)
signal RemoveTime(TimeREMAmount: int)

signal Submit

signal HasGameStarted
var HasStarted:bool = false
var Wave:int = 0


func _ready() -> void:
	SlimeEnemy.connect(_test)


func _test():
	#print("slimed")
	pass

func _process(delta: float) -> void:
	pass
