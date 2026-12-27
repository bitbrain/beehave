# GdUnit generated TestSuite
class_name BlackboardHasConditionTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# TestSuite generated from
const __source = "res://addons/beehave/nodes/leaves/blackboard_has.gd"
const __blackboard = "res://addons/beehave/blackboard.gd"

const KEY: String = "test_key"

var blackboard_has: BlackboardHasCondition
var actor: Node
var blackboard: Blackboard

var runner: GdUnitSceneRunner


func before_test() -> void:
	blackboard_has = auto_free(load(__source).new())
	actor = null
	blackboard = auto_free(load(__blackboard).new())
	blackboard_has.key = '"%s"' % [KEY]


func test_key_exists() -> void:
	blackboard.set_value(KEY, 0)

	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.SUCCESS)


func test_variant_key_exists() -> void:
	blackboard.set_value(Vector2(0, 0), 0)
	blackboard_has.key = "Vector2(0, 0)"

	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.SUCCESS)


func test_key_exists_but_value_null() -> void:
	blackboard.set_value(KEY, null)

	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)


func test_key_does_not_exist() -> void:
	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)


func test_invalid_key_expression() -> void:
	blackboard_has.key = "this is invalid!!!"

	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)


func test_invalid_key_expression_wrong_format() -> void:
	blackboard_has.key = KEY

	runner = scene_runner(blackboard_has)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)

func test_invalid_key_expression_does_not_match_null_key() -> void:
	blackboard_has.key = ""
	blackboard.set_value(null, 42)
	runner = scene_runner(blackboard_has)
	await assert_error(func():
		assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)
	).is_success()


func test_key_execution_error_reported_once_until_recovery() -> void:
	blackboard_has.key = 'get_value("payload").foo'
	runner = scene_runner(blackboard_has)

	await assert_error(func():
		assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)
	).is_push_error(any_string())
	await assert_error(func():
		assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)
	).is_success()

	blackboard.set_value("payload", {"foo": KEY})
	blackboard.set_value(KEY, 42)
	assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.SUCCESS)

	blackboard.erase_value("payload")
	await assert_error(func():
		assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)
	).is_push_error(any_string())
	await assert_error(func():
		assert_that(blackboard_has.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE)
	).is_success()
