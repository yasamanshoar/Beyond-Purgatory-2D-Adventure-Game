extends CharacterBody2D

signal health_changed(current_health)

@export var max_health := 100
@export var speed := 200

var health := 100
var can_enter_temple = false
var hit_power = 1


func _physics_process(_delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	velocity = direction.normalized() * speed
	move_and_slide()

	if Input.is_action_just_pressed("craft_wooden"):
		Inventory.craft_wooden_axe()

	if Input.is_action_just_pressed("craft_hunting_axe"):
		Inventory.craft_hunting_axe()

	if Input.is_action_just_pressed("craft_iron"):
		Inventory.craft_iron_axe()

	if can_enter_temple and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://Temple.tscn")


func get_hit_power_tree():
	if Inventory.iron_axe:
		return 6
	if Inventory.wooden_axe:
		return 2
	return 1


func get_hit_power_stone():
	if Inventory.iron_axe:
		return 3
	return 1


func get_hit_power():
	return hit_power


func has_hunting_axe():
	return Inventory.hunting_axe


func take_damage(amount: int):
	AudioManager.play_sfx(preload("res://sounds/damage.wav"))
	health -= amount

	if health < 0:
		health = 0

	PlayerStats.health = health
	health_changed.emit(health)

	if health <= 0:
		die()


func die():
	PlayerStats.health = PlayerStats.max_health
	get_tree().change_scene_to_file("res://world.tscn")


func _ready():
	max_health = PlayerStats.max_health
	health = PlayerStats.health
	health_changed.emit(health)


func _process(_delta):
	if Input.is_action_just_pressed("eat_meat"):
		use_meat()


func use_meat():
	if Inventory.meat > 0 and health < max_health:
		AudioManager.play_sfx(preload("res://sounds/eating.wav"))
		Inventory.meat -= 1
		Inventory.meat_changed.emit(Inventory.meat)
		heal(25)


func heal(amount: int):
	health += amount

	if health > max_health:
		health = max_health

	PlayerStats.health = health
	health_changed.emit(health)
