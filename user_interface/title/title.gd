class_name Title
extends Control
## The title screen for the game.
##
## Handles title screen and main menu operations, such as starting a new game,
## closing the game, and opening up options.


## The button to start the game
@export var start_button: Button = null
## The button to open the options menu.
@export var options_button: Button = null
## The button to opne the credits page.
@export var credits_button: Button = null
## The viewport for the Options menu.
@export var options_viewport: SubViewportContainer = null
## The viewport for the Credits page.
@export var credits_viewport: SubViewportContainer = null
## The options menu.
@export var options_menu: Options = null
## The credits page.
@export var credits_page: Credits = null

## The panel that hides the options to confirm if the player wants to play the
## tutorial.
@onready var _transition_panel: Panel = $TransitionPanel


## Places focus on the start button.
func _ready() -> void:
	start_button.grab_focus.call_deferred()
	ObjectiveTracker.reset_objective_progress()


## Starts a new game.
func _on_Start_pressed() -> void:
	_transition_panel.show()
	_transition_panel.get_child(1).grab_focus.call_deferred()


## Opens the options menu viewport.
func _on_Options_pressed() -> void:
	options_viewport.show()
	options_menu.open()


## Opens the credits page viewport.
func _on_Credits_pressed() -> void:
	credits_viewport.show()
	credits_page.open()


## Closes the game.
func _on_CloseGame_pressed() -> void:
	SceneController.close_game()


## Closes the options menu viewport.
func _on_OptionsMenu_closed() -> void:
	options_viewport.hide()
	options_button.grab_focus.call_deferred()


## Closes the credits page viewport.
func _on_Credits_closed() -> void:
	credits_viewport.hide()
	credits_button.grab_focus.call_deferred()


## Loads the tutorial.
func _on_TutorialYes_pressed() -> void:
	SceneController.change_scene_to_tutorial()


## Starts the game.
func _on_TutorialNo_pressed() -> void:
	SceneController.change_scene_to_landmark_zone("TownStart")
