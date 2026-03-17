---
name: demo-gif
description: Use when the user wants to create a terminal demo GIF, record a terminal session, generate a project demo, or showcase their CLI tool. Triggers on requests like "make a demo gif", "record terminal", "create a demo", "show off this project".
---

# Demo GIF Generator

You are generating a terminal demo GIF for the user's project using [VHS](https://github.com/charmbracelet/vhs). Follow these steps exactly.

## Step 1: Check for VHS

Run `which vhs` to check if VHS is installed.

- If **not found on macOS**: run `brew install vhs` (confirm with user first)
- If **not found on Linux**: run `go install github.com/charmbracelet/vhs@latest`
- After install, run `vhs --version` to verify

If VHS cannot be installed, stop and inform the user.

## Step 2: Detect Project Type

Examine the project root to determine the project type. Check for these files in order:

| File | Project Type |
|------|-------------|
| `Cargo.toml` | Rust/Cargo |
| `package.json` | Node.js/npm |
| `pyproject.toml`, `setup.py`, or `requirements.txt` | Python |
| `go.mod` | Go |
| `Makefile` | Make-based |
| `Dockerfile` | Docker-based |

Also read the project's `README.md` (if it exists) to understand what the project does, how to build it, and what its key features are.

## Step 3: Read the Matching Template

Read the appropriate template from the `templates/` directory **relative to this skill's location** (i.e., `../../templates/` from this SKILL.md file). Templates are:

- `rust-cargo.tape` — for Rust/Cargo projects
- `node-npm.tape` — for Node.js projects
- `python.tape` — for Python projects
- `go.tape` — for Go projects
- `generic.tape` — fallback for anything else

Use the template as a **structural reference only**. Do not copy it verbatim — adapt it to the specific project.

## Step 4: Analyze What to Demo

Determine:

1. **How to build** — what commands compile/install the project?
2. **How to run** — is it a CLI tool, a server, a library?
3. **What's impressive** — what features would look best in a 30-60 second GIF? Prioritize:
   - Core functionality that shows what makes the project unique
   - Visual output (tables, colors, progress bars, TUI elements)
   - Speed or performance demonstrations
   - Multiple subcommands or modes if applicable

## Step 5: Propose Demo Script

Present a numbered list of what will be shown in the GIF. For example:

```
Proposed demo for your project:
1. Show project banner / help text
2. Run main feature X with sample input
3. Demonstrate feature Y with visual output
4. Show advanced usage Z

Approve this plan? (or suggest changes)
```

**Wait for user approval before proceeding.**

## Step 6: Generate the .tape File

Write `demo.tape` in the **project root** (the user's working directory, not this plugin's directory).

### Standard Settings Block

Every tape file MUST start with:

```
Output demo.gif
Set Shell "bash"
Set FontSize 16
Set Width 1200
Set Height 750
Set Theme "Dracula"
Set TypingSpeed 40ms
Set Padding 20
```

### Structure

The tape file has three sections:

#### Hidden Setup
```
Hide
Type "cd /path/to/project && <build commands>"
Enter
Sleep 2s
Type "<start server or setup commands if needed>"
Enter
Sleep 2s
Type "clear"
Enter
Sleep 500ms
Show
```

- Build the project, start services, clear the screen
- Use `Hide`/`Show` so the user only sees the demo, not setup
- Use absolute paths for `cd`
- Redirect noisy output with `>/dev/null 2>&1` where appropriate
- Background long-running processes with `&` and capture PID: `Type "CMD & "` then `Type "PID=$!"`

#### Visible Demo

```
# Comment explaining what this section shows
Type "command here"
Enter
Sleep 1s
```

Guidelines:
- Add a `#` comment before each logical section (these appear in the tape source, not the GIF)
- Use `Type` for every command — never `Enter` alone without a preceding `Type`
- Sleep timings: `500ms` after fast commands, `1s`-`1.5s` for output the viewer should read, `2s`-`2.5s` for complex output like tables or query results
- For long commands, keep them on a single `Type` line
- You can use `Type "# comment"` + `Enter` to show explanatory text in the terminal itself
- Aim for 30-60 seconds total GIF length

#### Hidden Teardown

```
Hide
Type "kill $PID 2>/dev/null; wait $PID 2>/dev/null"
Enter
Sleep 500ms
Show
```

- Kill any background processes started in setup
- Clean up temp files if created

## Step 7: Render the GIF

Run the following command:

```bash
vhs demo.tape
```

If VHS fails:
- Read the error output carefully
- Common issues: missing dependencies, wrong paths, command not found
- Fix the `.tape` file and retry

When successful, report:

```
Demo GIF created: demo.gif
You can preview it by opening the file, or add it to your README with:
![Demo](demo.gif)
```

## Important Notes

- **Never guess commands** — always read the project's build files and README to determine the correct build/run commands.
- **Test commands mentally** — make sure paths exist and binaries are where you expect them before writing the tape.
- **Keep it focused** — a GIF that shows 3-4 things well is better than one that rushes through 10 features.
- **Use the user's actual data** — if the project has example configs, sample data, or test fixtures, use those in the demo.
