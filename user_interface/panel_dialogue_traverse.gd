@tool
class_name PanelDialogueTraverse
extends PanelDialogue
## Panel that displays dialogue text. Able to go back to prior text.
##
## Breaks down provided text into distinct sections where the character count
## falls within the character limit of the panel.


## The posiiton of the input label tp go back to previous dialogue.
const INPUT_LABEL_PRIOR_POSITION := Vector2(10.0, 48.0)


## Initializes the text label if not present.
func _ready() -> void:
	if not has_node("InputPriorLabel"):
		_init_InputPriorLabel()
	super._ready()
	_text_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER


## Progresses the dialogue by either immediately displaying all text of the
## current block or displaying the next selected block.
func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("dialogue_next"):
		accept_event()
		if _text_label.visible_ratio < 1.0:
			_text_label.visible_characters = -1
			_asp_speak_dialogue.play()
			_asp_progress_dialogue.play()
		elif _displayed_paragraph < _text_details.size() - 1:
			if _displayed_section < _text_details[_displayed_paragraph].size() - 1:
				_displayed_section += 1
			else:
				_displayed_section = 0
				_displayed_paragraph += 1
				paragraph_updated.emit(_displayed_paragraph)
			_text_label.text = (
					_text_details[_displayed_paragraph][_displayed_section]
			)
			_text_label.visible_characters = 0
			_asp_progress_dialogue.play()
		else:
			hide()
			exhausted.emit()
	elif event.is_action_pressed("dialogue_prior"):
		accept_event()
		if _displayed_paragraph > 0:
			_displayed_section -= 1
			if _displayed_section < 0:
				_displayed_paragraph -= 1
				_displayed_section = 0
				paragraph_updated.emit(_displayed_paragraph)
		_text_label.text = (
				_text_details[_displayed_paragraph][_displayed_section]
		)
		_text_label.visible_characters = 0
		_asp_progress_dialogue.play()


## Instantiates a new InputLabel to display the input to progress dialogue.
func _init_InputNextLabel() -> InputLabel:
	var input_label := super._init_InputNextLabel()
	input_label.input_event = "dialogue_next"
	return input_label


## Instantiates a new InputLabel to display the input to go back to prior
## dialogue.
func _init_InputPriorLabel() -> void:
	var input_label: InputLabel = (
			load("res://user_interface/InputLabel/InputLabel.tscn").instantiate()
	)
	add_child(input_label)
	input_label.name = "InputPriorLabel"
	if Engine.is_editor_hint():
		input_label.set_owner(get_tree().edited_scene_root)
	input_label.set_anchors_preset.call_deferred(Control.PRESET_BOTTOM_LEFT)
	input_label.set_position.call_deferred(INPUT_LABEL_PRIOR_POSITION)
	input_label.set_size.call_deferred(INPUT_LABEL_SIZE)
	input_label.z_index = 1
	input_label.input_event = "dialogue_prior"
