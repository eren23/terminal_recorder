# VHS Template: Generic Project
# Adapt this template to the specific project — do not use verbatim.
# Reference: https://github.com/charmbracelet/vhs
#
# VHS Directive Reference:
#   Output <file>         — output file (gif, mp4, webm)
#   Set Shell "bash"      — shell to use
#   Set FontSize <n>      — terminal font size
#   Set Width <n>         — terminal width in pixels
#   Set Height <n>        — terminal height in pixels
#   Set Theme "<name>"    — terminal theme (Dracula, Monokai, etc.)
#   Set TypingSpeed <dur> — delay between keystrokes (e.g., 40ms)
#   Set Padding <n>       — padding around terminal in pixels
#   Type "<text>"         — type text into the terminal
#   Enter                 — press Enter
#   Sleep <dur>           — pause (e.g., 500ms, 1s, 2.5s)
#   Hide                  — stop recording output
#   Show                  — resume recording output
#   Ctrl+C               — send Ctrl+C
#   # comment             — comment (not rendered)

Output demo.gif
Set Shell "bash"
Set FontSize 16
Set Width 1200
Set Height 750
Set Theme "Dracula"
Set TypingSpeed 40ms
Set Padding 20

# --- Hidden Setup ---
# Build, install, or start services needed for the demo.
# Everything between Hide and Show is not recorded.
Hide
Type "cd /path/to/project"
Enter
Sleep 500ms

# Add build/setup commands here:
# Type "make build"
# Enter
# Sleep 5s

# Start background services if needed:
# Type "./my-server >/dev/null 2>&1 &"
# Enter
# Type "SERVER_PID=$!"
# Enter
# Sleep 2s

Type "clear"
Enter
Sleep 500ms
Show

# --- Visible Demo ---
# Everything below is recorded into the GIF.

# Introduce the project
Type "# my-project — short description"
Enter
Sleep 1s

# Show help or version
Type "./my-project --help"
Enter
Sleep 2s

# Demo section 1: Core feature
Type "./my-project command-one --flag value"
Enter
Sleep 1.5s

# Demo section 2: Another feature
Type "./my-project command-two input.txt"
Enter
Sleep 2s

# Demo section 3: Impressive output
Type "./my-project status"
Enter
Sleep 1.5s

# Closing comment
Type "# Thanks for watching"
Enter
Sleep 2s

# --- Hidden Teardown ---
# Clean up background processes and temp files.
Hide
# Type "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null"
# Enter
# Sleep 500ms
Show
