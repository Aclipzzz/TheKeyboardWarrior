extends Timer

@export var time_txt: RichTextLabel 
var has_Started: bool
func _process(delta: float) -> void:
	time_txt.text = str(int(time_left))

func _ready():
	Global.AddTime.connect(TimeAdder)
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if has_Started == false:
			start()
			has_Started = true
		print("started")


func TimeAdder(amount: int):
	print("added time!")
	var time = wait_time
	wait_time = time + amount
	pass


func _on_timeout() -> void:
	get_tree().reload_current_scene()
	pass # Replace with function body.
