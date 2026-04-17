extends Sprite2D
@export var speed:float = 400

@onready var cannon = $Cannon

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	var direction = int(Input.is_action_pressed("move_right")) -  int(Input.is_action_pressed("move_left"))
	position.x += direction * speed * delta 
	var mouse_position:Vector2 = get_global_mouse_position()
	var cannon_direction_vector:Vector2 = (mouse_position - global_position).normalized()
	cannon.rotation = cannon_direction_vector.angle()
	
	print(cannon_direction_vector)	
func _physics_process(delta: float) -> void:
	pass
