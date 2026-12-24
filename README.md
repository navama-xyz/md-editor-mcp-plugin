# md-editor MCP plugin

Lets AI agents drive [md-editor](https://github.com/navama-xyz/md-editor)
through the [Model Context Protocol](https://modelcontextprotocol.io): read
what's open, run its commands, click, drag and type, take screenshots and
record short MP4 videos. Made for testing md-editor with AI agents and for
making promo videos.

It is an md-editor plugin: one file,
`md-editor-mcp-plugin-<version>-linux-x86_64.so`, for Linux x86_64 (RHEL 9
and later, Fedora). md-editor loads it only when started with `--mcp`.

## Install

1. Download the `.so` from [Releases](https://github.com/navama-xyz/md-editor-mcp-plugin/releases)
   (check it with `sha256sum -c SHA256SUMS`).
2. In md-editor: ☰ menu → **Plugins…** → **Install from file…**, pick the
   `.so`, check the details and click **Install**.
3. Add md-editor to your agent's MCP servers:

```json
{ "mcpServers": { "md-editor": { "command": "md-editor", "args": ["--mcp"] } } }
```

The agent starts md-editor, which shows an **MCP** badge in its status bar
while the agent is connected, and closes when the agent is done.

Recording needs `ffmpeg` with an H.264 encoder (`sudo dnf install ffmpeg`).

## Tools

| Tool | What it does |
|---|---|
| `get_state` | What is open: folder, file, text, cursor and selection, view, sidebar, find bar, unsaved files, settings, window size |
| `list_commands` / `run_command` | md-editor's commands, the same as its menu items, buttons and shortcuts (open a folder or file, save, switch the view, format, export…) |
| `get_layout` | Where the main parts of the window are, in points |
| `screenshot` | A PNG of the window |
| `move_pointer`, `click`, `click_part`, `drag`, `scroll` | The mouse, as a user would use it; `click_part` clicks a part named by `get_layout` |
| `type_text`, `press_key` | The keyboard |
| `wait` | Pause, e.g. to pace a video |
| `start_recording` / `stop_recording` | Record the window to an MP4 (default `~/Videos/md-editor-<date>-<time>.mp4`); the pointer is drawn and glides, and text is typed at a readable pace |

## Running unattended

md-editor answers the agent only while its window can draw, so a locked
screen pauses it. Give it a virtual display of its own, for example with
KDE's compositor:

```sh
kwin_wayland --virtual --no-lockscreen --socket md-editor-agent &
```

```json
{ "mcpServers": { "md-editor": {
    "command": "md-editor", "args": ["--mcp"],
    "env": { "WAYLAND_DISPLAY": "md-editor-agent", "WGPU_BACKEND": "vulkan" } } } }
```

## Build

The plugin is the [`egui-mcp`](https://github.com/navama-xyz/shared-libs-rust/tree/main/egui-mcp)
server from shared-libs-rust, with md-editor's name and instructions. It
uses shared-libs-rust's libraries by their version tags, at exact versions
(see `Cargo.toml`).

```sh
cargo build --release                 # target/release/libmd_editor_mcp_plugin.so
scripts/build.sh v0.1.0               # dist/md-editor-mcp-plugin-0.1.0-linux-x86_64.so, in the RHEL 9 container
```

Pushing a tag `v<version>` (matching `Cargo.toml`'s version) builds the `.so`
in md-editor's RHEL 9 build container and drafts a GitHub Release with it and
its `SHA256SUMS`.

## License

MIT
