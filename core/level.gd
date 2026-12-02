class_name Level
extends RefCounted

const LEGEND := {
    "w": "wall",
    "f": "floor",
}

var board := Board.new()
var errors: Array[String] = []

## Opens text file and creates a level from its contents.
static func from_file(path: String) -> Level:
    if not FileAccess.file_exists(path):
        var level := Level.new()
        level.errors.append("File not found: " + path)
        return level
    
    return from_text(FileAccess.get_file_as_string(path))


## Creates a level from text
static func from_text(contents: String) -> Level:
    var level := Level.new()
    var rows := contents.split("\n", false)

    if rows.is_empty():
        levels.errors.append("Level is empty")
        return level

    var width := rows[0].strip_edges().length()
    level.board.size = Vector2i(width, height)
    for y in rows.size():
        var row := rows[y].strip_edges()
        if row.length() != width:
            levels.errors.append("Row %d has an inconsistent width" % (y + 1))
            continue
        
        for x in row.length():
            var symbol := row[x]
            var cell := Vector2i(x,y)

            if not LEGEND.has(symbol):
                level.erros.append("Unknown tile '%s' at row %d, column %d" % [symbol, y + 1, x + 1])
                continue

            level.board.tiles[cell] = LEGEND[symbol]
            
    return level