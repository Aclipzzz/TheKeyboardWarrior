extends Timer

@export var time_txt: RichTextLabel 
#var has_Started: bool
func _process(delta: float) -> void:
	time_txt.text = str(int(time_left))

func _ready():
	Global.AddTime.connect(TimeAdder)
	Global.RemoveTime.connect(RemoveTimer)
	Global.HasGameStarted.connect(startttttt)
	#Global.Submit.connect()
	pass

func startttttt():
	start()

#func _input(event: InputEvent) -> void:
	#if event is InputEventKey and event.pressed:
		#if Global.HasStarted == false:
			#start()
			#Global.HasStarted = true
		##sprint("started")


func TimeAdder(amount: int):
	#amount = 2
	print(amount)
	#var time = wait_time
	#wait_time = time + amount
	start(time_left + amount)
	pass

func RemoveTimer(amount:int):
	start(time_left - amount)

func TimeSubtractor(amount: int):
	#amount = 2
	print(amount)
	#var time = wait_time
	#wait_time = time + amount
	start(time_left + amount)
	pass


func _on_timeout() -> void:
	get_tree().reload_current_scene()
	pass # Replace with function body.
