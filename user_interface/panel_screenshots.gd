class_name PanelScreenshots
extends Panel
## Displays screenshots that provide context for tutorial dialogue.
##
## Defines the screenshots that should be displayed for each tutorial step, as
## well as during which dialogue step each image should be presented. If a
## step or section has no screenshot specified, the entire panel will be hidden.


## The screenshots for the intro step and the sections they are displayed.
@export var intro_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}
## The screenshots for the movement step and the sections they are displayed.
@export var movement_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}
## The screenshots for the technique step and the sections they are displayed.
@export var technique_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}
## The screenshots for the spell step and the sections they are displayed.
@export var spell_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}
## The screenshots for the summon step and the sections they are displayed.
@export var summon_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}
## The screenshots for the end step and the sections they are displayed.
@export var end_screenshots: Dictionary[Texture2D, PackedInt32Array] = {}

## The current step in the tutorial.
var tutorial_step := Tutorial.Step.INTRO
## The paragraph of dialogue that is current on display.
var dialogue_paragraph: int = 0

## The texture that displays the screenshot.
@onready var _texture_rect: TextureRect = $TextureRect


## Gets the screenshot data for the current tutorial step.
func _get_data_for_step() -> Dictionary[Texture2D, PackedInt32Array]:
	match tutorial_step:
		Tutorial.Step.INTRO:
			return intro_screenshots
		Tutorial.Step.MOVEMENT:
			return movement_screenshots
		Tutorial.Step.TECHNIQUE:
			return technique_screenshots
		Tutorial.Step.SPELL:
			return spell_screenshots
		Tutorial.Step.SUMMON:
			return summon_screenshots
		Tutorial.Step.END:
			return end_screenshots
		_:
			return {}


## Updates the screenshot to match the current paragraph.
func _on_PanelDialogue_paragraph_updated(paragraph: int) -> void:
	dialogue_paragraph = paragraph
	var screenshot_data := _get_data_for_step()
	if screenshot_data.is_empty():
		hide()
		return
	for screenshot: Texture2D in screenshot_data.keys():
		if screenshot_data[screenshot].has(dialogue_paragraph):
			show()
			_texture_rect.texture = screenshot
			return
	hide()
