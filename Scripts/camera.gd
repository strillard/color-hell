extends Camera2D

@export var decay :float = 0.9 # a quel vitesse le tramblement s'arrete [0,1]
@export var max_offset : Vector2 = Vector2(100, 75) # nb max de pixel en hauteru/largeur
@export var max_roll : float = 0.1 # rotation max (radians)

var trauma : float = 0.0 # force actuelle du tremblement, max = 1
var trauma_power : int = 2 

func _ready() -> void:
	randomize()

func _process(delta: float) -> void:
	if trauma:
		trauma = max(trauma - decay * delta, 0)
		shake()
	
func add_trauma(value : float) -> void:
	trauma = min(trauma + value, 1.0)

func shake() -> void:
	var amount = pow(trauma, trauma_power)
	rotation = max_roll * amount * randf_range(-1, 1)
	offset.x = max_offset.x * amount * randf_range(-1, 1)
	offset.y = max_offset.y * amount * randf_range(-1, 1)

	
