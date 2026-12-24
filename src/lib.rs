//! The MCP server plugin for md-editor (md-editor RD v0.7 FR-42 to FR-45).
//!
//! md-editor loads it when started with `--mcp`; an AI agent then drives
//! md-editor in the Model Context Protocol over standard input and output.
//! The server itself is `egui-mcp` from shared-libs-rust; this crate gives it
//! md-editor's name and instructions, and makes it a plugin.

use egui_mcp::egui_plugin::plugin::{Host, StartResult};

egui_mcp::egui_plugin::export_plugin! {
    id: "mcp",
    name: "MCP server",
    version: env!("CARGO_PKG_VERSION"),
    author: "NAVAMA.xyz",
    description: "Lets AI agents drive md-editor, for testing and short videos. It loads only when md-editor starts with --mcp.",
    feature: "mcp",
    start: start,
}

/// What an agent reads when it connects.
const INSTRUCTIONS: &str = "\
md-editor is a Markdown editor: a sidebar (Files / Outline), an editor and a live preview.

- Start with get_state (what is open, the text, the view) and get_layout (where things are, in points).
- Most actions are commands: list_commands, then run_command (e.g. folder.open {path}, file.open {path}, view.set {view}, file.save).
- To edit text: run_command editor.select {start, end} (character indices) puts the caret there, then type_text. press_key with modifiers for shortcuts, e.g. S + ctrl saves.
- The pointer tools (click, click_part, drag, scroll, move_pointer) act as a user would; click_part takes a part name from get_layout, e.g. view_preview or menu_button.
- screenshot shows the window. Check your work with it or with get_state.
- For a video: start_recording, then act at a calm pace (wait between steps; typing is paced automatically), then stop_recording. The pointer is drawn and glides; the MCP badge is hidden.";

fn start(host: Host) -> StartResult {
    egui_mcp::start(
        host,
        egui_mcp::Server { name: "md-editor", version: env!("CARGO_PKG_VERSION"), instructions: INSTRUCTIONS },
    )
}
