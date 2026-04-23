extends CharacterBody2D

var velocidad: int = 300

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	
	#if position.x < 0:
		#velocity.x = velocidad
		
	velocity.x = velocidad
	
	
	#if Input.is_action_pressed("ui_right"):
		#velocity.x = velocidad
	#elif Input.is_action_pressed("ui_left"):
		#velocity.x = -velocidad
	#elif Input.is_action_pressed("ui_up"):
		#velocity.y = -velocidad
	#elif Input.is_action_pressed("ui_down"):
		#velocity.y = velocidad
	#else:
		#velocity = Vector2i(0, 0)
	
	move_and_slide()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
