extends Node


var currnet_Text: String = "w"
var points:int = 0

signal TakeDamage(Amount: int)
signal SlimeEnemy(Name: String)


signal AddTime(TimeAmount: int)
signal RemoveTime(TimeREMAmount: int)

var Wave:int = 0


func _ready() -> void:
	SlimeEnemy.connect(_test)


func _test():
	print("slimed")
	pass

func _process(delta: float) -> void:
	pass
