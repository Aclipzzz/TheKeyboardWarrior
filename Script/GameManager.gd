extends Control


@export var WritingPad:TextEdit
@export var Point_text:RichTextLabel

@export var camera:Camera2D
func _ready() -> void:
	Point_text.text = str(Global.points)

func _process(delta: float) -> void:
	#if WritingPad.text == str(Global.currnet_Text):
	#	print("shiReset")
	if WritingPad.text == str(Global.currnet_Text):
		Global.points += 1
		Global.SlimeEnemy.emit()
		Point_text.text = str(Global.points)
		WritingPad.clear()
	#GodFeel.shake_2d(0.6)


func _input(event: InputEvent) -> void:
	#if WritingPad.has_focus():
	#	if event.keycode == KEY_ENTER:
	#		get_viewport().set_input_as_handled()
	pass
func _on_text_edit_text_changed() -> void:
	GodFeel.punch_scale(camera, Vector2(1.25, 0.8), 0.15)
	pass # Replace with function body.
