extends SceneTree
## Runs the lesson tests without opening a window. Start it with test.ps1.
##
## Options, after "--": a lesson name, --solution, and --check-starter.
## A lesson is any folder with a lesson.md. Every test_ method in its tests.gd is one test.

const PASSED := 0
# Not 1, because Godot uses 1 when this script itself can't run.
const FAILED := 3


## Collects errors. Godot keeps going after one, so without this a crashed test could pass.
class ErrorCatcher extends Logger:
	var messages: Array[String] = []

	func _log_error(_function: String, file: String, line: int, code: String,
			rationale: String, _editor_notify: bool, error_type: int,
			backtraces: Array[ScriptBacktrace]) -> void:
		if error_type == ERROR_TYPE_WARNING:
			return
		var message := code if rationale.is_empty() else rationale
		# push_error reports a place inside Godot, so use the script that called it.
		for trace in backtraces:
			if not file.begins_with("res://") and trace.get_frame_count() > 0:
				file = trace.get_frame_file(0)
				line = trace.get_frame_line(0)
				break
		messages.append("%s (%s, line %d)" % [message, file.get_file(), line])


var _errors := ErrorCatcher.new()
var _problems: Array[String] = []
var _checks := 0


func _initialize() -> void:
	OS.add_logger(_errors)
	var use_solution := false
	var check_starter := false
	var wanted := ""
	for arg in OS.get_cmdline_user_args():
		match arg:
			"--solution":
				use_solution = true
			"--check-starter":
				check_starter = true
			_:
				wanted = arg

	var lessons := _find_lessons("res://")
	if not wanted.is_empty():
		lessons = lessons.filter(func(path: String) -> bool: return path.get_file() == wanted)
	if lessons.is_empty():
		print("No lesson found. Use a folder name, such as: variables")
		quit(FAILED)
		return

	var all_good := true
	for lesson in lessons:
		if not _run_lesson(lesson, use_solution, check_starter):
			all_good = false
	quit(PASSED if all_good else FAILED)


## Tests call this. The hint shows only when the check fails.
func equal(actual: Variant, expected: Variant, hint := "") -> void:
	_checks += 1
	if typeof(actual) == typeof(expected) and actual == expected:
		return
	var problem := "expected %s, but got %s" % [var_to_str(expected), var_to_str(actual)]
	_problems.append(problem if hint.is_empty() else "%s. %s" % [problem, hint])


func _find_lessons(folder: String) -> Array[String]:
	var found: Array[String] = []
	if FileAccess.file_exists(folder.path_join("lesson.md")):
		found.append(folder)
	for child in DirAccess.get_directories_at(folder):
		if not child.begins_with("."):
			found.append_array(_find_lessons(folder.path_join(child)))
	return found


func _run_lesson(folder: String, use_solution: bool, check_starter: bool) -> bool:
	print("\n", folder.get_file(), " (solution)" if use_solution else "")
	var answers := "solution/exercises.gd" if use_solution else "exercises.gd"
	_errors.messages.clear()
	var exercises := _load_script(folder.path_join(answers))
	var tests := _load_script(folder.path_join("tests.gd"))
	if exercises == null or tests == null:
		print("  Can't run yet. Fix this first:")
		for message in _errors.messages:
			# This one only repeats that the file has the errors above it.
			if not message.begins_with("Failed to load script"):
				print("    ", message)
		return false

	var total := 0
	var good := 0
	for method in tests.get_script_method_list():
		var test_name: String = method.name
		if not test_name.begins_with("test_"):
			continue
		total += 1
		if _run_test(exercises, tests, test_name, check_starter):
			good += 1
	print("  %d of %d %s" % [good, total, "still blank" if check_starter else "passed"])
	return total > 0 and good == total


func _load_script(path: String) -> GDScript:
	var script := load(path) as GDScript
	return script if script != null and script.can_instantiate() else null


func _run_test(exercises: GDScript, tests: GDScript, test_name: String,
		check_starter: bool) -> bool:
	_errors.messages.clear()
	_problems.clear()
	_checks = 0
	tests.new().call(test_name, exercises.new(), self)

	var title := test_name.trim_prefix("test_").replace("_", " ")
	if check_starter:
		var blank := _errors.messages.any(
				func(message: String) -> bool: return message.begins_with("TODO"))
		print("  BLANK  " if blank else "  ANSWERED  ", title)
		return blank

	# An error explains more than the wrong value it leads to, so show only the errors.
	var reasons := _problems if _errors.messages.is_empty() else _errors.messages
	if reasons.is_empty() and _checks == 0:
		reasons = ["this test didn't check anything"] as Array[String]
	print("  PASS  " if reasons.is_empty() else "  FAIL  ", title)
	for reason in reasons:
		print("        ", reason)
	return reasons.is_empty()
