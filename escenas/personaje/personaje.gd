extends CharacterBody2D

@export var lista_sprites: Array[Texture2D]
@export var sprite: Sprite2D
@export var escala_fija: Vector2 = Vector2(1.0, 1.0)

var velocidad: int = 300

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	elegir_aspecto()

func elegir_aspecto() -> void:
	if lista_sprites.size() > 0:
		var i = lista_sprites.pick_random()
		sprite.texture = i
		sprite.scale = escala_fija

func _physics_process(delta: float) -> void:
	velocity.x = velocidad
	move_and_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
