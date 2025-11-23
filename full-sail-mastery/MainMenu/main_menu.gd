extends Control

@onready var AnimPlayer : AnimationPlayer = $AnimationPlayer

var Input_Ready : bool = true
var Active_Subview : Subview = null

func _ready() -> void:
	AnimPlayer.play_backwards("CloseAnim")
	bind_buttons()

func bind_buttons():
	$Button_CareerGoal.pressed.connect(press_careergoal)
	$Button_GraduationGoal.pressed.connect(press_graduationgoal)
	$Button_Graduation6Steps.pressed.connect(press_graduationsixsteps)
	$Button_Networking.pressed.connect(press_networking)
	$Button_References.pressed.connect(press_references)
	$Button_Exit.pressed.connect(press_exit)

func press_careergoal():
	if (!Input_Ready):
		return
	SoundPlayer.play_sound(SoundPlayer.Sound_Click)
	clear_active_subview()
	set_active_subview("res://Subviews/Views/subview_careergoal.tscn")

func press_graduationgoal():
	if (!Input_Ready):
		return
	SoundPlayer.play_sound(SoundPlayer.Sound_Click)
	clear_active_subview()
	set_active_subview("res://Subviews/Views/subview_graduationgoal.tscn")

func press_graduationsixsteps():
	if (!Input_Ready):
		return
	SoundPlayer.play_sound(SoundPlayer.Sound_Click)
	clear_active_subview()
	set_active_subview("res://Subviews/Views/subview_sixsteps.tscn")

func press_networking():
	if (!Input_Ready):
		return
	SoundPlayer.play_sound(SoundPlayer.Sound_Click)
	clear_active_subview()
	set_active_subview("res://Subviews/Views/subview_networking.tscn")

func press_references():
	if (!Input_Ready):
		return
	SoundPlayer.play_sound(SoundPlayer.Sound_Click)
	clear_active_subview()
	set_active_subview("res://Subviews/Views/subview_references.tscn")

func press_exit():
	if (!Input_Ready):
		return
	get_tree().quit()

func enable_inputs():
	Input_Ready = true
	SoundPlayer.play_sound(SoundPlayer.Sound_Close)

func clear_active_subview():
	if (Active_Subview):
		Active_Subview.queue_free()
		Active_Subview = null

func set_active_subview(subview_type : String):
	var loaded_type : Resource = load(subview_type)
	if (loaded_type):
		var new_subview : Subview = loaded_type.instantiate()
		if (new_subview):
			Input_Ready = false
			Active_Subview = new_subview
			add_child(new_subview)
			new_subview.Close_Ready.connect(enable_inputs)
			new_subview.Close_Complete.connect(clear_active_subview)
