# Changelog

All notable changes to the **GoSimDot** project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.2] - 2026-12-08

### Fixed
- Fixed a crash in the Flow-Based UI (`app/gui/menu_bar.gd`, `app/graph_main.gd`) when switching between saved networks (e.g. `router_2way.json` to `router_3way.json`) by detaching cleared `GraphNode` children synchronously via `remove_child()` before freeing them and guarding missing connection endpoints.
- Updated `examples/booking_clerk/clerk_example.gd` to show a completion summary dialog with a **Close Window** button when run in the Godot Editor while keeping headless CLI termination unchanged.
- Aligned the Three Processing Stages procedural example (`examples/processing_stages/three_processing_stages.gd`, `examples/processing_stages/README.md`) and Flow-Based UI network (`app/networks/three_processing_stages.json`) to the 70%/30% Type A/B product mix (Lang et al., 2021), adding per-server `DelayDecide` nodes (`DelayDecide2`, `DelayDecide3`) so sequence-dependent setups are tracked independently per workstation.
- Updated headless CLI instructions in `README.md` and `examples/dining_philosophers/README.md` to launch `.tscn` scenes directly (`godot --headless <scene.tscn>`) instead of passing `Node`-derived scripts with `-s`.
- Updated `examples/booking_clerk/clerk_example.gd` so `get_tree().quit()` is only called in headless mode, keeping the window open with a console notice when run from the Godot Editor.
- Added headless-only `get_tree().quit()` handling to `examples/customer_queue/customer_queue.gd`, `examples/customer_counter/customer_counter.gd`, and `examples/processing_stages/three_processing_stages.gd` (guarded with `get_parent() == get_tree().root` so `three_processing_stages_vis.tscn` is unaffected).
- Fixed stale `res://dining_philosophers/...` paths in `examples/dining_philosophers/` `.tscn` scenes to `res://examples/dining_philosophers/...`.
- Synchronized `nb_runs = 1000` with the `NumberRunsLineEdit` default and read the `LineEdit` inputs directly on button press in `examples/dining_philosophers/plotting/dining_philosophers_plotting.gd` and `dining_philosophers_plotting.tscn`.

### Documentation
- Added Godot binary `PATH` / symlink instructions to `README.md`.
- Explicitly documented pressing `F6` (`Cmd + R` on macOS, **Run Current Scene**) to launch `app/graph_main.tscn` and `examples/dining_philosophers/plotting/dining_philosophers_plotting.tscn`.
- Documented the console-only behavior of `examples/booking_clerk/clerk_example.tscn` when run in the Godot Editor.
- Replaced local absolute links in `app/README.md` with relative links.

## [0.1.1] - 2026-10-30

### Changed
- Added web renderer compatibility configuration and ignored local `builds/` directory.
- Added `BaseGraphNode`, node metrics UI enhancements, and graph serialization fixes in `app/`.

## [0.1.0] - 2026-10-03

### Added
- Initial release of GoSimDot core DES framework (`addons/gosimdot/`), Flow-Based UI prototype (`app/`), reference models (`examples/`), and verification tests (`tests/`).
