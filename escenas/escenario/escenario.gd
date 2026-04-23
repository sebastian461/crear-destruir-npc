extends Node2D

#INFO ESTE CÓDIGO CREA Y DESTRUYE PERSONAJES CUANDO CUMPLEN CIERTAS CONDICIONES

#INFO variable de Nodo que no existe en la escena
@export var npc: PackedScene
var numero_de_personajes: int = 0
var nuevo_npc

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if numero_de_personajes == 1:
		destruir_personaje()
	
	if numero_de_personajes == 0:
		crear_personaje()

func crear_personaje() -> void:
	#INFO si el nodo existe instancialo, posicionalo en X y agregalo en el árbol de nodos
	if npc:
		nuevo_npc = npc.instantiate()
		nuevo_npc.position = Vector2i(-700, 0)
		add_child(nuevo_npc)
		numero_de_personajes += 1

func destruir_personaje() -> void:
	if nuevo_npc.position.x > 700:
		nuevo_npc.queue_free()
		numero_de_personajes -= 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
