## Returns [code]FAILURE[/code] if expression execution fails or the specified key doesn't exist.
## Returns [code]SUCCESS[/code] if blackboard has the specified key.
@tool
class_name BlackboardHasCondition extends ConditionLeaf

## Expression representing a blackboard key.
@export_placeholder(EXPRESSION_PLACEHOLDER) var key: String = ""

var _last_execution_error: String = ""

@onready var _key_expression: Expression = _parse_expression(key)
@onready var _key_expression_valid: bool = _key_expression.get_error_text().is_empty()


func tick(actor: Node, blackboard: Blackboard) -> int:
	# Parsing already reported the syntax error. Executing an invalid expression would
	# also log on every tick, and Godot can return null without setting has_execute_failed().
	if not _key_expression_valid:
		return FAILURE

	var key_value: Variant = _key_expression.execute([], blackboard, false)

	if _key_expression.has_execute_failed():
		var error := _key_expression.get_error_text()
		if error != _last_execution_error:
			push_error("[BlackboardHasCondition] Expression `%s` failed: %s" % [key, error])
			_last_execution_error = error
		return FAILURE

	_last_execution_error = ""

	return SUCCESS if blackboard.has_value(key_value) else FAILURE


func _get_expression_sources() -> Array[String]:
	return [key]
