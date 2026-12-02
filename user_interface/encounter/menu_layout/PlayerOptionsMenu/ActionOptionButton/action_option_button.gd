class_name ActionOptionButton
extends Button
## A button that represents an option for a given action type.
##
## Tracks the action that this button is for. Passes along the action data when
## this button is pressed.


## Indicates that the action this button represents has been highlighted.
signal action_highlighted(action)

## The action this button represents.
var _action: Action = null
## Panel that greys out the button if the action cannot be performed.
var _grey_panel: Panel = null


## Creates a button with the provided action.
func _init(stored_action: Action) -> void:
	_action = stored_action
	name = _action.name
	text = name
	alignment = HORIZONTAL_ALIGNMENT_CENTER
	pressed.connect(_on_ActionOptionButton_pressed)
	focus_entered.connect(_on_ActionOptionButton_focus_entered)
	_indicate_action_is_usable()


## Checks if the action is usable, showing or hiding the grey panel to indicate
## the action is not or is respectively.
func _indicate_action_is_usable() -> void:
	var cooldown: Cooldown = _action.get_node_or_null("Cooldown")
	var wisp_cost: WispCost = _action.get_node_or_null("WispCost")
	if cooldown != null:
		disabled = cooldown.is_active()
		return
	if wisp_cost != null:
		disabled = not wisp_cost.is_met()
		return


### Inidicates that a character action has been selected.
func _on_ActionOptionButton_pressed() -> void:
	SignalBus.emit_character_action_selected(_action)


## Passes along the stored action.
func _on_ActionOptionButton_focus_entered() -> void:
	action_highlighted.emit(_action)
