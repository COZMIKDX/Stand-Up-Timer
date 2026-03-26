extends Control
@onready var cat = $PanelContainer/MarginContainer/HBoxContainer/CatContainer/cat
@onready var timer = $PanelContainer/MarginContainer/HBoxContainer/TimeDisplay/Timer
@onready var time_display = $PanelContainer/MarginContainer/HBoxContainer/TimeDisplay
@onready var start_pause_button = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/StartPauseButton
@onready var music = $music

@export var sit_time = 30.0 #minutes
@export var stand_time = 5.0
enum states {
	SITTING,
	STANDING
}
var state = states.SITTING

func _ready():
	cat.stop()
	timer.wait_time = min_to_sec(sit_time)
	time_display.update_display()

func _process(delta):
	pass

func changeButtonText(text):
	start_pause_button.text = text
	
func min_to_sec(minutes):
	return minutes * 60

func _on_start_stop_button_toggled(toggled_on):
	if toggled_on:
		# If it's not paused, then it's to be a fresh timer.
		if not time_display.is_paused():
			time_display.start_timer(min_to_sec(sit_time))
			
		time_display.unpause_timer() # set the timers paused value just to be sure.
		changeButtonText("Pause")
		cat.play()
		if not music.stream_paused:
			music.play()
		else:
			music.stream_paused = false
	else:
		# stopped timers don't need to be paused. That might even lock them above in the
		# is_paused() if branch.
		if not time_display.is_stopped():
			time_display.pause_timer()
			music.stream_paused = true
		else:
			music.stop()
			
		changeButtonText("Start")
		cat.pause()
		
		


func _on_restart_button_pressed():
	state = states.SITTING
	time_display.unpause_timer()
	time_display.stop_timer()
	time_display.set_timer(min_to_sec(sit_time))
	changeButtonText("Start")
	start_pause_button.set_pressed_no_signal(false)
	cat.stop()
	music.stop()


func _on_timer_timeout():
	if state == states.SITTING:
		music.stop()
		state = states.STANDING
		time_display.start_timer(min_to_sec(stand_time))
		cat.change_cat("tilt")
		cat.play()
		music.play()
		
	else:
		state = states.SITTING
		time_display.start_timer(min_to_sec(sit_time))
		cat.change_cat("spin")
		cat.play()
		music.stop()

var dragging = false
var offset = Vector2i.ZERO
var mouse_position = Vector2.ZERO;
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
				mouse_position = get_global_mouse_position()
			else:
				dragging = false
	
	if event is InputEventMouseMotion and dragging:
		var offset = get_global_mouse_position() - mouse_position
		get_window().position = get_window().position + Vector2i(offset.x, offset.y)
		
		#var tempVal =  get_global_mouse_position() - offset
		#get_window().position = tempVal

		#var gbmp = get_global_mouse_position()
		#print("GBMP: (%.2f, %.2f)" % [gbmp.x, gbmp.y])
		#print("Offset: (%.2f, %.2f)" % [offset.x, offset.y])
		#print("Window Pos: (%d, %d)" % [get_window().position.x, get_window().position.y])
		#print("New window Pos: (%.2f, %.2f) \n" % [tempVal.x, tempVal.y])
