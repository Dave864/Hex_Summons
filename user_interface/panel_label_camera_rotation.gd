class_name PanelLabelCameraRotation
extends Panel
## Displays the input for rotating and moving the camera.
##
## Allows for the defining of different text for various input sources.
## Automatically changes the text and input label to reflect the current input.


## The text to display for gamepad input.
@export_multiline var text_gamepad := ""
## The text to display for keyboard and mouse input.
@export_multiline var text_keymouse := ""

## The label for the text.
@onready var _label: Label = $Label
## The input label displaying the input for camera rotation.
@onready var _input_label: InputLabel = $InputLabel


## Connects the InputController source changed signal to this node.
func _ready() -> void:
	InputController.input_source_changed.connect(
			_on_InputController_input_source_changed
	)
	_match_to_input_source()


## Updates the label and input label to reflect the input source.
func _match_to_input_source() -> void:
	if InputController.source_is_gamepad():
		_label.text = text_gamepad
		# Currently no input visual for rotating camera via gamepad.
		_input_label.hide()
	else:
		_label.text = text_keymouse
		_input_label.show()


## Updates the text and label to reflect the current input source.
func _on_InputController_input_source_changed() -> void:
	_match_to_input_source()
