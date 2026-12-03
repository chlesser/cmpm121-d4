# Design

## Target

A lion dance dragon that eats stone embers. Playing should feel smooth and it
should have the behavior similar to a snake.

## Menu choices

Two items from two different groups (see the D4 guide's "The menu" tab).

| Item                  | Group    | Done when (in your words)                                                                                       |
| --------------------- | -------- | --------------------------------------------------------------------------------------------------------------- |
| Levels in text files  | Language | A test loads every level in `levels/`, and a test checks each level is playable — for example the start is clear. Adding a level means writing a text file, no code. |
| Release pipeline      | Process  | When we tag a release, GitHub Actions publishes the web build to itch.io next to the Pages site, and `CHANGELOG.md` says what changed.                              |

## Words we use

Each word your project uses, what it means, and where it lives in code. A few
are already here from the starter; keep them accurate as you change things.

| Word          | Meaning                                                                                                                                        | In code                                                                              |
| ------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| cell          | one square of the grid                                                                                                                         | `Vector2i`                                                                           |
| session       | one run at the game, from the first tick until it ends. It owns the board and the dragon                                                       | `Session` in `core/session.gd`                                                       |
| tick          | one step of the rules. The dragon moves one cell                                                                                               | `Session.tick()`, `Dragon.tick()`                                                    |
| tile kind     | what a cell is made of, such as `floor` or `wall`                                                                                              | `Board.TILES`, `TILES` in `tools/build_art.py`                                       |
| food          | the one thing the dragon eats: sitting on a free cell, eaten when the head enters it, then it respawns on another free cell and the body grows | `Session.food`, `_place_food()` in `core/session.gd`, `FOOD` in `tools/build_art.py` |
| piece         | one model in the kit: head, straight, turn, tail                                                                                               | `Kit.Piece`, `PIECES` in `tools/build_art.py`                                        |
| kit           | every model the game loads from one glb: the four dragon pieces, the tiles, the food                                                           | `Kit` in `core/kit.gd`, registries in `tools/build_art.py`, `art/dragon_kit.glb`     |
| board         | the grid of cells one run is played on                                                                                                         | `Board` in `core/board.gd`                                                           |
| voxel         | one cube of a model: a 4x4 letter layer, four layers per cell, stacked from the ground up                                                      | `VOXELS`, `voxels()` in `tools/build_art.py`                                         |
| builder       | one function that draws one piece out of voxel letters                                                                                         | values of `PIECES`, `TILES`, `FOOD` in `tools/build_art.py`                          |
| palette       | one material per voxel character                                                                                                               | `PALETTE`, `make_materials()` in `tools/build_art.py`                                |
| opening       | where a piece may join another: 2 voxels wide, 1 tall, centered, so a chain of pieces reads as one body                                        | `Kit.OPENINGS` in `core/kit.gd`                                                      |
| layout        | which piece goes in which cell as the dragon bends                                                                                             | `Kit.layout` in `core/kit.gd`                                                        |
| growth        | the cell gained by eating. it appears at the head the tick after the bite, so the tail survives one bite                                       | `Dragon.grow()` in `core/dragon.gd`                                                  |
| state         | what a run is doing: READY, PLAYING, or GAMEOVER                                                                                               | `Session.State` in `core/session.gd`                                                 |
| score         | how many embers the dragon has eaten                                                                                                           | `Session.score` in `core/session.gd`                                                 |
| seeded random | random choices started from a fixed number (121), so the same seed gives the same choices every time, even headless                            | `Session.RNG_SEED`, the RNG in `core/session.gd`                                     |
| legend        | the character-to-tile-kind map for level text files                                                                                            | `Level.LEGEND` in `core/level.gd`                                                    |
| bloom         | what a strong emission does on screen: it glows, because the stage's glow effect is on                                                         | `pbr_material()` in `tools/build_art.py`, `_world()` in `app/stage.gd`               |
| adapter       | the code in `app/` that shows the core to a person and passes input back                                                                       | `app/main.gd`                                                                        |
| signal        | Godot's built-in event: the core emits one (such as `state_changed`), the adapter listens and redraws                                          | `state_changed` in `core/session.gd`                                                 |
| glTF          | the file format models travel in from Blender to Godot; only some material settings survive the trip                                           | `art/dragon_kit.glb`, exported by `tools/build_art.py`                               |
| PBR material  | a material described by physical properties: base color, metallic, roughness, emission (glow)                                                  | `pbr_material()` in `tools/build_art.py`                                             |
| headless      | running a tool with no window, as tests and imports do                                                                                         | `deno task test`, `deno task import`                                                 |
| boundary      | the line between `core/` and `app/`: `core/` never refers to nodes, input, or the screen                                                       | `deno task boundary`                                                                 |
| gate          | a check the tools run for you that refuses work breaking a rule                                                                                | the checks inside `deno task ci`                                                     |
| transfer      | using an idea learned in one setting in another, and knowing what changed: problem, practice, mechanism                                        | the "One idea we carried over" section below                                         |
| SOLID         | five design principles from earlier quarters; this project leans on single responsibility, open/closed, dependency inversion                   | named in the "Patterns" bullets above                                                |
| _word_        | _meaning_                                                                                                                                      | _where_                                                                              |

## Where things live

The rules live in `core/` as plain `RefCounted` classes: `Session`
(`core/session.gd`) owns one run: state, ticks, food, score. `Dragon`
(`core/dragon.gd`) moves and grows the body. `Level` (`core/level.gd`) reads a
`levels/*.txt` file into a board. `Kit` (`core/kit.gd`) picks which piece joins
where. None of them touch the scene tree, input, or screen as
`deno task boundary` fails if one does.

Drawing lives in `app/`: `main.gd` reads the keys, sends them to the Session,
and redraws what changed. `Stage` in `app/stage.gd` picks each model out of
`art/dragon_kit.glb`. `app/kit_viewer.gd` is the same without a game, for
looking at pieces.

A key press: `main.gd` asks the Session to tick or turn. After, the Session
works out its new state and announces it with `state_changed`. `main.gd` redraws
(`_draw_dragon`, `_draw_food`, `_draw_score`).

## Adding a tile kind

A tile kind is one name shared by three files; everything else finds it by that
name:

1. Add the kind's rule meaning to `Board.TILES` in `core/board.gd`, for example
   `"cloud": {"solid": false}`. Solid means the dragon cannot enter the cell.
2. Give the kind a character in `Level.LEGEND` in `core/level.gd`, for example
   `"c": "cloud"`, not one of the taken `w` and `f`.
3. Add a builder under the same name to the `TILES` registry in
   `tools/build_art.py` — a `voxels()` block. Give a walkable tile
   `below_ground=1` so its top lies at z = 0.
4. Draw the character into a level layout in `levels/*.txt` to test it.
5. Rebuild the kit: `deno task art`, then `deno task import`.
6. Check it: `deno task test`, and look at the result in `deno task dev`
   (`deno task ci` before pushing).

## Patterns, and what they bought us

- **Command** — `Dragon.turn` queues turns and applies one per tick
  (`core/dragon.gd`). Bought: two quick presses are two turns, not a U-turn into
  the neck.

- **Type Object** — `Board.TILES` in `core/board.gd` makes each tile kind a row
  of data, with a builder of the same name in `tools/build_art.py`. Open/closed:
  a new kind is a row and a builder, never an edit to the rules (see "Adding a
  tile kind"). What it made harder: the name must match in three files, or the
  model silently comes up empty.

- **Flyweight** — every segment shares one of four meshes, and each tile kind is
  drawn by one `MultiMesh` (`app/stage.gd`). Brought us a whole board of tiles
  costs one node per kind.

- **Data-driven lookup** — `Kit.OPENINGS` plus a quarter-turn search picks the
  piece and turn for every cell (`core/kit.gd`). Brought us a no case per corner
  anywhere in the code.

- **Game Loop** — rules advance on fixed ticks while drawing happens every frame
  (`main.gd` keeps the clock). Allowed play speed independent of framerate.

And three we leaned on ourselves:

- **Boundary with one adapter** — `core/` never touches nodes, input, or the
  screen; `app/main.gd` is the one adapter; `deno task boundary` is the gate.
  Dependency inversion: the rules depend on no engine. Bought: all tests run
  headless and deterministic (the seeded RNG, seed 121).
- **Observer** — the Session announces every change with `state_changed`;
  `main.gd` listens and redraws. Bought: restart and game-over wiring stayed out
  of `core/`.
- **Data-driven content** — models are voxel letters in `tools/build_art.py` and
  levels are text files through `Level.LEGEND`. Open/closed again: a new look or
  a new level is new data, not new code. Bought: the lion-dance reskin changed
  nothing but letters.

## One idea we carried over

**The Command queue**, from E2: store what the player asked for, and let the
rules act on it at their own pace.

- **The problem:** without it, input that arrives between ticks is either lost
  or applied instantly and two quick presses would reverse the dragon into its
  own neck. Any game whose rules step on a clock has this gap between real time
  and rule time.

- **The practice:** every press becomes a Command that waits in a queue; each
  tick, the rules take exactly one. `Dragon.turn` queues at most 2 turns
  (`MAX_QUEUED_TURNS`) and ignores a press that would reverse the dragon or
  repeat the last turn.

- **The mechanism:** in GDScript the queue is `_turns: Array[Vector2i]` in
  `core/dragon.gd` which are plain directions instead of objects. A TypeScript
  Command was a class with an `execute()`. `Vector2i` is the whole command,
  because every command does the same thing: change the heading. Made no classes
  to write or dispatch. A direction only knows which way to turn. If we want
  special behavior (dashes for instance), we would need to use command objects like we had in
  TypeScript.

## Sources we relied on

Claims about how Godot or Blender behaves, checked against the documentation for
the versions we run (Godot 4.7, Blender 5.2). Add a row when a decision depends
on one.

| Claim                                                                                                            | Source (link)                                                                                                                                                                                                 | How we checked it                                                                                                                                                     |
| ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The tail ember's emission strength (3.0) survives the Blender → glTF → Godot trip, so the glow shows in the game | Blender manual, glTF exporter: "If any component of emissiveFactor is > 1.0, `KHR_materials_emissive_strength` extension will be used." — <https://docs.blender.org/manual/en/latest/addons/scene_gltf2.html> | Confirmed by reading the manual page (Dec 2026); the 5.2 exporter source writes the same extension when a component exceeds 1.0; and in `deno task kit` the tail's ember glows and blooms (the stage's glow effect is on) |
