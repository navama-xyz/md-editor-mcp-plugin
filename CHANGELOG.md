# Changelog

All notable changes to the md-editor MCP plugin are listed here. The format
follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the
project uses [Semantic Versioning](https://semver.org/). The plugin's version
is its own, independent of md-editor's.

## [Unreleased]

## [0.1.1] - 2026-12-28

### Fixed

- `press_key` accepts the digit key names `Num0`-`Num9`, which it documented
  but md-editor refused (`unknown key Num1`). Its description now names the
  digit keys `0`-`9`.

### Changed

- Built from egui-mcp 0.1.1 (shared-libs-rust).

## [0.1.0] - 2026-12-24

### Added

- The MCP server plugin for md-editor: `md-editor --mcp` serves the Model
  Context Protocol over standard input and output (protocol versions
  2025-06-18, 2025-03-26 and 2024-11-05).
- Tools: `get_state`, `list_commands`, `run_command`, `get_layout`,
  `screenshot`, `move_pointer`, `click`, `click_part`, `drag`, `type_text`,
  `press_key`, `scroll`, `wait`, `start_recording`, `stop_recording`.
- Recording to MP4 (H.264, 30 fps) with the system's ffmpeg: the agent's
  pointer is drawn and glides, text is typed at a readable pace, and the MCP
  badge is hidden.
- When the agent disconnects, md-editor saves and closes.
- Built from egui-mcp 0.1.0 (shared-libs-rust), for plugin interface 1.
