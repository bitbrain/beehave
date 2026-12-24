extends GdUnitTestSuite

const __decorators = "res://addons/beehave/nodes/decorators/"


# The debugger picks the icon of a node by the last name in this list.
@warning_ignore("unused_parameter")
func test_last_class_name_is_own_class_name(
	file: String,
	test_parameters := [
		["cooldown.gd"],
		["delayer.gd"],
		["failer.gd"],
		["inverter.gd"],
		["limiter.gd"],
		["repeater.gd"],
		["succeeder.gd"],
		["time_limiter.gd"],
		["until_fail.gd"],
	]
) -> void:
	var script: Script = load(__decorators + file)
	var decorator = auto_free(script.new())
	assert_str(decorator.get_class_name().back()).is_equal(script.get_global_name())
