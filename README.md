# terminal-recorder

Auto-generate terminal demo GIFs for any project using [VHS](https://github.com/charmbracelet/vhs). A Claude Code plugin that detects your project, proposes a demo, generates a `.tape` file, and renders the GIF.

![Demo](https://vhs.charm.sh/vhs-6srpfxihwoNP2ac0RMsR1g.gif)

## Installation

```bash
claude plugin add https://github.com/erenatas/terminal-recorder.git
```

Or clone manually:

```bash
git clone https://github.com/erenatas/terminal-recorder.git ~/.claude/plugins/terminal-recorder
```

## Usage

In any project directory, run:

```
/demo-gif
```

## What Happens

1. **Checks for VHS** — installs it if missing (`brew install vhs` on macOS)
2. **Detects project type** — Rust, Node.js, Python, Go, or generic
3. **Reads your project** — README, build files, and source code
4. **Analyzes what to demo** — identifies build steps and key features
5. **Proposes a demo script** — presents a plan for your approval
6. **Generates `demo.tape`** — a VHS tape file tailored to your project
7. **Renders the GIF** — runs `vhs demo.tape` and outputs `demo.gif`

## Customization

Edit the generated `demo.tape` to adjust:

| Setting | Default | Description |
|---------|---------|-------------|
| `Output` | `demo.gif` | Output file (supports `.gif`, `.mp4`, `.webm`) |
| `Set Theme` | `"Dracula"` | Terminal theme |
| `Set FontSize` | `16` | Font size |
| `Set Width` | `1200` | Terminal width in pixels |
| `Set Height` | `750` | Terminal height in pixels |
| `Set TypingSpeed` | `40ms` | Delay between keystrokes |
| `Set Padding` | `20` | Padding around terminal |

Then re-render with `vhs demo.tape`.

## Requirements

- [VHS](https://github.com/charmbracelet/vhs) (installed automatically if missing)
- [Claude Code](https://claude.ai/claude-code)

## Templates

Included templates for common project types:

- **`rust-cargo.tape`** — Cargo build, optional server startup, CLI demo
- **`node-npm.tape`** — npm install/build, optional server, CLI/API demo
- **`python.tape`** — pip install or venv setup, CLI/library demo
- **`go.tape`** — go build, optional server, CLI demo
- **`generic.tape`** — Minimal template with full VHS directive reference

Templates are structural references — the skill adapts them to your specific project.

## Contributing

1. Fork the repo
2. Add a new template in `templates/` or improve the skill in `skills/demo-gif/SKILL.md`
3. Open a PR

## License

MIT
