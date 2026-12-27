extends RefCounted
# Each test_ function is one test. "exercises" is your file, and "check" compares the results.


func test_1_takes_damage_away_from_health(exercises, check) -> void:
	check.equal(exercises.take_damage(50, 20), 30, "Damage should make health smaller")


func test_1_keeps_health_the_same_with_no_damage(exercises, check) -> void:
	check.equal(exercises.take_damage(80, 0), 80, "No damage means nothing changes")


func test_1_can_go_below_zero(exercises, check) -> void:
	check.equal(exercises.take_damage(10, 25), -15, "This exercise doesn't stop at 0")
