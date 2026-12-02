class_name MoveLabel
extends Label
## Displays the button inputs for player overworld movement.
##
## Hides the label when the input source is gamepad.


## Connects to the InputController.s
func _ready() -> void:
	InputController.input_source_changed.connect(
			_on_InputController_input_source_changed
	)
	_update_visibility()


## Updates the visibility based on input source.
func _update_visibility() -> void:
	if InputController.source_is_gamepad():
		hide()
	else:
		show()


## Updates whether to hide the label.
func _on_InputController_input_source_changed() -> void:
	_update_visibility()
