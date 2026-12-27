extends Node

# Resources
var wood = 0
var stone = 0
var gold = 0
var meat = 0
var bush = 0
var apple = 0
var dark_soul = 0
var ancient_key := 0
var soul_crystal := 0
var magic_stone := 0
var ancient_rune := 0
var diamond = 0
var potion = 0
var swamp_stone = 0
var marsh_reed = 0
var Venom = 0


# Tools
var wooden_axe = false
var iron_axe = false
var hunting_axe = false
var swamp_walker := false


# Signals
signal wood_changed(amount)
signal stone_changed(amount)
signal wooden_axe_changed(has_axe)
signal iron_axe_changed(has_axe)
signal gold_changed(amount)
signal meat_changed(amount)
signal hunting_axe_changed(has_axe)
signal bush_changed(amount)
signal apple_changed(amount)
signal dark_soul_changed(amount)
signal ancient_key_changed(amount)
signal soul_crystal_changed(amount)
signal magic_stone_changed(amount)
signal ancient_rune_changed(amount)
signal swamp_walker_changed(value)
signal potion_changed(amount)
signal diamond_changed(amount)
signal swamp_stone_changed(amount)
signal marsh_reed_changed(amount)
signal Venom_changed(amount)

signal item_picked_up


# Resource Collection

func add_Venom(amount):
	Venom += amount
	Venom_changed.emit(Venom)
	pickup_sound()


func add_marsh_reed(amount):
	marsh_reed += amount
	marsh_reed_changed.emit(marsh_reed)
	pickup_sound()


func add_swamp_stone(amount):
	swamp_stone += amount
	swamp_stone_changed.emit(swamp_stone)
	pickup_sound()


func add_diamond(amount):
	diamond += amount
	diamond_changed.emit(diamond)
	pickup_sound()


func add_potion(amount):
	potion += amount
	potion_changed.emit(potion)
	pickup_sound()


func add_swamp_walker():
	swamp_walker = true
	swamp_walker_changed.emit(swamp_walker)


func add_ancient_rune(amount):
	ancient_rune += amount
	ancient_rune_changed.emit(ancient_rune)
	pickup_sound()


func add_magic_stone(amount):
	magic_stone += amount
	magic_stone_changed.emit(magic_stone)
	pickup_sound()


func add_ancient_key(amount: int):
	ancient_key += amount
	ancient_key_changed.emit(ancient_key)

	QuestManager.check_ancient_key(ancient_key)
	pickup_sound()


func add_dark_soul(amount):
	dark_soul += amount
	dark_soul_changed.emit(dark_soul)
	pickup_sound()

	QuestManager.check_dark_soul(dark_soul)


func add_soul_crystal(amount):
	soul_crystal += amount
	soul_crystal_changed.emit(soul_crystal)
	pickup_sound()


func add_apple(amount):
	apple += amount
	apple_changed.emit(apple)
	pickup_sound()


func add_bush(amount):
	bush += amount
	bush_changed.emit(bush)

	if QuestManager:
		QuestManager.check_resources()

	pickup_sound()


func add_wood(amount):
	wood += amount
	wood_changed.emit(wood)

	if QuestManager:
		QuestManager.check_resources()

	pickup_sound()


func add_stone(amount):
	stone += amount
	stone_changed.emit(stone)

	if QuestManager:
		QuestManager.check_resources()

	pickup_sound()


func add_meat(amount):
	meat += amount
	meat_changed.emit(meat)
	pickup_sound()


func pickup_sound():
	AudioManager.play_sfx(preload("res://sounds/pickup.wav"))


# Wooden Axe Crafting

func craft_wooden_axe():
	if wooden_axe:
		return

	if wood >= 3:
		wood -= 3
		wood_changed.emit(wood)

		wooden_axe = true
		wooden_axe_changed.emit(true)


# Iron Axe Crafting

func craft_iron_axe():
	if iron_axe:
		return

	if wood >= 1 and stone >= 2:
		wood -= 1
		stone -= 2

		wood_changed.emit(wood)
		stone_changed.emit(stone)

		iron_axe = true
		iron_axe_changed.emit(true)


# Hunting Axe Crafting

func craft_hunting_axe():
	if hunting_axe:
		return

	if stone >= 3 and wood >= 2:
		stone -= 3
		wood -= 2

		stone_changed.emit(stone)
		wood_changed.emit(wood)

		hunting_axe = true
		hunting_axe_changed.emit(true)
	else:
		print("Need 3 Stone + 2 Wood")


# Gold Collection

func add_gold(amount):
	gold += amount
	gold_changed.emit(gold)

	if QuestManager:
		QuestManager.check_resources()
