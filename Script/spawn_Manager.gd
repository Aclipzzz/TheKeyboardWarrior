extends Node2D

@export var Enemy: PackedScene

func _ready() -> void:
	_nextEnemy()
	Global.SlimeEnemy.connect(_nextEnemy)

func _nextEnemy():
	var SpawnEnemy = Enemy.instantiate()
	for i in self.get_children():
		i.queue_free()
	#SpawnEnemy.position = self.position
	self.add_child(SpawnEnemy)
	pass
