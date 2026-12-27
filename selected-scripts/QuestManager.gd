extends Node

# Quest Stages

enum QuestStage {
	GATHER_RESOURCES = 0,
	DEFEAT_SPIRIT = 1,
	FIND_ANCIENT_KEY = 2,
	FIND_TEMPLE = 3,
	LEAVE_TEMPLE = 4,
	SPEAK_TO_TOTEM = 5,
	COMPLETE_TOTEM_REQUESTS = 6,
	FIND_FINAL_GATE = 7,
	COMPLETE = 8
}


# Current Quest State

var current_stage: QuestStage = QuestStage.GATHER_RESOURCES
var memory_puzzle_completed := false


# Resource Requirements

var required_wood := 3
var required_stone := 4
var required_gold := 2
var required_bush := 2

var resources_completed := false
var spirit_defeated := false
var required_dark_soul := 1


# Quest Texts

var quest_texts = {
	QuestStage.GATHER_RESOURCES:
		"""Gather resources to survive.
		Wood ×3
		Stone ×4
		Gold ×2
		Bush ×2""",

	QuestStage.DEFEAT_SPIRIT:
		"""Defeat the restless spirit
		and collect dark soul.""",

	QuestStage.FIND_ANCIENT_KEY:
		"Find the Ancient Key.",

	QuestStage.FIND_TEMPLE:
		"Find the Forgotten Temple.",

	QuestStage.LEAVE_TEMPLE:
		"""Leave the temple
		and find the ancient gate.""",

	QuestStage.SPEAK_TO_TOTEM:
		"Find the Soul Totem and speak with it.",

	QuestStage.COMPLETE_TOTEM_REQUESTS:
		"Complete the Soul Totem's requests.",

	QuestStage.FIND_FINAL_GATE:
		"Find the Final Gate.",

	QuestStage.COMPLETE:
		"Your journey has come to an end."
}


# Signals

signal quest_changed(new_stage, quest_text)


# Initialization

func _ready():
	print("QUEST MANAGER STARTED")
	print("CURRENT STAGE: ", current_stage)
	print("QUEST: ", get_current_quest())


# Get Current Quest

func get_current_quest() -> String:
	return quest_texts.get(current_stage, "Unknown Quest")


# Change Quest Stage

func set_stage(new_stage: QuestStage):
	if current_stage == new_stage:
		return

	current_stage = new_stage
	quest_changed.emit(current_stage, get_current_quest())


# Stage 0: Gather Resources

func check_resources():
	if current_stage != QuestStage.GATHER_RESOURCES:
		return

	var inventory = get_node_or_null("/root/Inventory")

	if inventory == null:
		return

	if (
		inventory.wood >= required_wood
		and inventory.stone >= required_stone
		and inventory.gold >= required_gold
		and inventory.bush >= required_bush
	):
		resources_completed = true
		set_stage(QuestStage.DEFEAT_SPIRIT)


# Stage 1: Defeat Spirit

func spirit_killed():
	if current_stage != QuestStage.DEFEAT_SPIRIT:
		return

	spirit_defeated = true


func check_dark_soul(amount):
	if current_stage != QuestStage.DEFEAT_SPIRIT:
		return

	if not spirit_defeated:
		return

	if amount >= required_dark_soul:
		set_stage(QuestStage.FIND_ANCIENT_KEY)


# Stage 2: Find Ancient Key

func ancient_key_found():
	if current_stage != QuestStage.FIND_ANCIENT_KEY:
		return

	set_stage(QuestStage.FIND_TEMPLE)


func check_ancient_key(amount):
	if current_stage != QuestStage.FIND_ANCIENT_KEY:
		return

	if amount > 0:
		ancient_key_found()


# Stage 3: Find Temple

func temple_found():
	if current_stage != QuestStage.FIND_TEMPLE:
		return

	set_stage(QuestStage.LEAVE_TEMPLE)


# Stage 4: Leave Temple

func temple_completed():
	if current_stage != QuestStage.LEAVE_TEMPLE:
		return

	set_stage(QuestStage.SPEAK_TO_TOTEM)


# Stage 5: Speak to Soul Totem

func totem_spoken():
	if current_stage != QuestStage.SPEAK_TO_TOTEM:
		return

	set_stage(QuestStage.COMPLETE_TOTEM_REQUESTS)


# Stage 6: Complete Totem Requests

func totem_requests_completed():
	if current_stage != QuestStage.COMPLETE_TOTEM_REQUESTS:
		return

	set_stage(QuestStage.FIND_FINAL_GATE)


# Stage 7: Find Final Gate

func final_gate_found():
	if current_stage != QuestStage.FIND_FINAL_GATE:
		return

	set_stage(QuestStage.COMPLETE)


# Stage 8: Complete

func game_completed():
	if current_stage != QuestStage.FIND_FINAL_GATE:
		return

	set_stage(QuestStage.COMPLETE)
	print("QUEST COMPLETE")
	print("GAME COMPLETED")
