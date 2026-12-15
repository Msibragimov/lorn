extends CharacterBody2D

const SPEED = 60
const GRAVITY := 1200

var direction = 1

@onready var ray_cast_right: RayCast2D = $GroundRayCastRight
@onready var ray_cast_left: RayCast2D = $GroundRayCastLeft
@onready var ray_cast_wall_left: RayCast2D = $WallRayCastLeft
@onready var ray_cast_wall_right: RayCast2D = $WallRayCastRight
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Гравитация
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		velocity.y = 0
		
	# Проверка на наличие стены
	if ray_cast_wall_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	if ray_cast_wall_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
		
	# Проверка края платформы
	# Лучи должны смотреть немного вниз впереди врага
	if direction == 1 and not ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	elif direction == -1 and not ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
		
	velocity.x = direction * SPEED
	move_and_slide()
