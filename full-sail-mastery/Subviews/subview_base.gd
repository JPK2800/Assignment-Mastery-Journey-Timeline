class_name Subview extends Node

@onready var ControlNode : Control = $Control	# All subviews should be children of Control
@onready var BGRect : TextureRect = $Control/BGRect
@onready var AnimPlayer : AnimationPlayer = $AnimationPlayer

@export var HeaderText : String = ""
@export var BodyText : Array = [""]

var Current_Text_Index : int = 0

var Is_Closing : bool = false

signal Close_Ready()
signal Close_Complete()

func _ready() -> void:
	open_subview()
	bind_buttons()
	$Control/BodyText.text = BodyText[0]
	$Control/HeaderText.text = HeaderText
	update_button_visability()

func continue_text():
	if (Current_Text_Index < BodyText.size() - 1):
		SoundPlayer.play_sound(SoundPlayer.Sound_Next)
		Current_Text_Index += 1
		$Control/BodyText.text = BodyText[Current_Text_Index]
		update_button_visability()

func back_text():
	if (Current_Text_Index > 0):
		SoundPlayer.play_sound(SoundPlayer.Sound_Next)
		Current_Text_Index -= 1
		$Control/BodyText.text = BodyText[Current_Text_Index]
		update_button_visability()

func update_button_visability():
	if (Current_Text_Index > 0):
		$Control/BackButton.visible = true
	else:
		$Control/BackButton.visible = false
	if (Current_Text_Index < BodyText.size() - 1):
		$Control/ContinueButton.visible = true
	else:
		$Control/ContinueButton.visible = false

func open_subview():
	AnimPlayer.play_backwards("CloseAnim")
	
func bind_buttons():
	$Control/CloseButton.pressed.connect(press_close)
	$Control/ContinueButton.pressed.connect(press_continue)
	$Control/BackButton.pressed.connect(press_back)

func press_close():
	if (Is_Closing):
		return
	Is_Closing = true
	AnimPlayer.play("CloseAnim")
	Close_Ready.emit()
	var close_timer : Timer = Timer.new()
	add_child(close_timer)
	close_timer.timeout.connect(close_time)
	close_timer.one_shot = true
	close_timer.start()

func press_continue():
	if (Is_Closing):
		return
	continue_text()

func press_back():
	if (Is_Closing):
		return
	back_text()

func close_time():
	Close_Complete.emit()
