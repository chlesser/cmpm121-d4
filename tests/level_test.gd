extends "res://tests/test_case.gd"
const Level = preload("res://core/level.gd")


func test_loads_valid_level() -> void:
	var level := Level.from_text(
		"wwwww\n" +
		"wfffw\n" +
		"wfwfw\n" +
		"wfffw\n" +
		"wwwww"
	)

	assert_true(level.errors.is_empty())
	assert_eq(level.board.size, Vector2i(5, 5))


func test_converts_symbols_into_tiles() -> void:
	var level := Level.from_text(
		"www\n" +
		"wfw\n" +
		"www"
	)

	assert_eq(level.board.tiles[Vector2i(0, 0)], "wall")
	assert_eq(level.board.tiles[Vector2i(1, 1)], "floor")


func test_unknown_tile_produces_error() -> void:
	var level := Level.from_text(
		"www\n" +
		"w?w\n" +
		"www"
	)

	assert_true(not level.errors.is_empty())


func test_inconsistent_width_produces_error() -> void:
	var level := Level.from_text(
		"www\n" +
		"ww\n" +
		"www"
	)

	assert_true(not level.errors.is_empty())


func test_empty_level_produces_error() -> void:
	var level := Level.from_text("")

	assert_true(not level.errors.is_empty())