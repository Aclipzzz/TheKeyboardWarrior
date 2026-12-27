extends Control


@export var WritingPad:TextEdit
@export var Point_text:RichTextLabel

@export var camera:Camera2D

@export var Wave_point_txt:RichTextLabel

@export var Currentpoint:RichTextLabel


@export var typing_Aduio:AudioStreamPlayer


@export var blabla:AudioStreamMP3

#@export var currentword_Test:RichTextLabel

func _ready() -> void:
	Wave_point_txt.text = str(Global.Wave)
	Point_text.text = str(Global.points)
	Global.Submit.connect(_CheckAnswer)


func _process(delta: float) -> void:
	pass
	#currentword_Test.text = str(Global.currnet_Text)
	#if WritingPad.text == str(Global.currnet_Text):
	#	print("shiReset")
	#GodFeel.shake_2d(0.6)


func _input(event: InputEvent) -> void:
	pass

func _on_text_edit_text_changed() -> void:
	GodFeel.shake_2d(0.35)
	#typing_Aduio.play()
	_playAduio()
	#$AudioStreamPlayer2D.play()
	pass # Replace with function body.

func _CheckAnswer():
	print("checking")
	if WritingPad.text.to_lower() == str(Global.currnet_Text.to_lower()):
		Global.points += 1
		Global.AddTime.emit(3)
		#Global.SlimeEnemy.emit()
		Global.TakeDamage.emit(25)
		Point_text.text = str(Global.points)
		WritingPad.clear()
		#Currentpoint
		GodFeel.punch_scale(Currentpoint, Vector2(1.25, 0.8), 0.7)
		for i in $Spawwner.get_children():
		#	print(i)
			GodFeel.punch_scale(i, Vector2(1.25, 0.8), 0.7)
	else:
		Global.RemoveTime.emit(5)
		WritingPad.clear()
		GodFeel.shake_2d(400000)
		pass

func _playAduio():
	var new_Aud = AudioStreamPlayer.new()
	new_Aud.stream = blabla
	new_Aud.volume_db = -16.0
	new_Aud.finished.connect(_Finished)
	get_parent().add_child(new_Aud)
	new_Aud.play()
	pass

func _Finished():
	pass




func _on_text_edit_focus_entered() -> void:
#	Global.HasGameStarted.emit()
	Global.HasGameStarted.emit()
	pass # Replace with function body.


func _on_text_edit_gui_input(event: InputEvent) -> void:
	#print("do shit")
	if not WritingPad.has_focus():
		return
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			print("do stuff")
			_CheckAnswer()
			get_viewport().set_input_as_handled()


func _on_background_music_finished() -> void:
	#$BackgroundMusic.play()
	pass # Replace with function body.
