# VHS Template: Rust/Cargo Project
# Adapt this template to the specific project — do not use verbatim.
# Reference: https://github.com/charmbracelet/vhs

Output demo.gif
Set Shell "bash"
Set FontSize 16
Set Width 1200
Set Height 750
Set Theme "Dracula"
Set TypingSpeed 40ms
Set Padding 20

# --- Hidden Setup ---
# Build the project and start any services needed for the demo.
Hide
Type "cd /path/to/project && cargo build --release 2>&1 | tail -1"
Enter
Sleep 5s

# If the project is a server/daemon, start it in the background:
# Type "./target/release/my-server --config config.toml >/dev/null 2>&1 &"
# Enter
# Type "SERVER_PID=$!"
# Enter
# Sleep 2s

Type "clear"
Enter
Sleep 500ms
Show

# --- Visible Demo ---

# Introduce the project
Type "# my-project — a short description of what it does"
Enter
Sleep 1s

# Show help or version
Type "./target/release/my-project --help"
Enter
Sleep 2s

# Demonstrate core feature
Type "./target/release/my-project run --example flag"
Enter
Sleep 1.5s

# Show another feature or interesting output
Type "./target/release/my-project query 'SELECT * FROM demo'"
Enter
Sleep 2s

# Show a final impressive feature
Type "./target/release/my-project status"
Enter
Sleep 1.5s

# Closing comment
Type "# Built with Rust"
Enter
Sleep 2s

# --- Hidden Teardown ---
# Kill any background processes started in setup.
Hide
# Type "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null"
# Enter
# Sleep 500ms
Show
