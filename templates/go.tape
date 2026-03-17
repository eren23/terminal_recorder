# VHS Template: Go Project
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
# Build the project.
Hide
Type "cd /path/to/project && go build -o my-project . 2>&1 | tail -1"
Enter
Sleep 5s

# If the project is a server, start it in the background:
# Type "./my-project serve >/dev/null 2>&1 &"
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
Type "./my-project --help"
Enter
Sleep 2s

# Demonstrate core feature
Type "./my-project run --input example.txt"
Enter
Sleep 1.5s

# Show another feature
Type "./my-project stats --verbose"
Enter
Sleep 2s

# Show API interaction if it's a server
# Type "curl -s http://localhost:8080/api/health | jq ."
# Enter
# Sleep 1.5s

# Closing comment
Type "# Built with Go"
Enter
Sleep 2s

# --- Hidden Teardown ---
Hide
# Type "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null"
# Enter
# Sleep 500ms
Show
