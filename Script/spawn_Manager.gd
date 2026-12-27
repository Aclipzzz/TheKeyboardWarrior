extends Node2D

@export var Enemy: PackedScene

func _ready() -> void:
	pass
	#var SpawnEnemy = Enemy.instantiate()
	#self.add_child(SpawnEnemy)
	Global.SlimeEnemy.connect(Sawn_Enemy)



func Sawn_Enemy():
	Global.AddTime.emit(20)
	var SpawnEnemy = Enemy.instantiate()
	#for i in self.get_children():
	#	i.queue_free()
	#SpawnEnemy.position = self.position
	self.add_child(SpawnEnemy)
	pass
