extends Label

@onready var timer = $Timer


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	update_display()

func update_display():
	var minutes = floor(timer.time_left / 60)
	var seconds  = int(timer.time_left) % 60
	text = "%02d:%02d" % [minutes, seconds]

func set_timer(seconds):
	timer.wait_time = seconds

func start_timer(seconds):
	set_timer(seconds)
	timer.start()

func stop_timer():
	timer.stop()

func is_stopped():
	return timer.is_stopped()

func pause_timer():
	timer.paused = true
	
func unpause_timer():
	timer.paused = false
	
func is_paused():
	return timer.paused
