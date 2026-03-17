# VHS Template: Node.js/npm Project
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
# Install dependencies and build.
Hide
Type "cd /path/to/project && npm install --silent 2>&1 | tail -1"
Enter
Sleep 10s

Type "npm run build --silent 2>&1 | tail -1"
Enter
Sleep 5s

# If the project is a server, start it in the background:
# Type "npm start >/dev/null 2>&1 &"
# Enter
# Type "SERVER_PID=$!"
# Enter
# Sleep 3s

Type "clear"
Enter
Sleep 500ms
Show

# --- Visible Demo ---

# Introduce the project
Type "# my-project — a short description of what it does"
Enter
Sleep 1s

# Show CLI help or version
Type "npx my-project --help"
Enter
Sleep 2s

# Demonstrate core feature
Type "npx my-project create my-example"
Enter
Sleep 1.5s

# Show another feature
Type "npx my-project list --format table"
Enter
Sleep 2s

# Show API interaction if it's a server
# Type "curl -s http://localhost:3000/api/demo | jq ."
# Enter
# Sleep 1.5s

# Closing comment
Type "# Built with Node.js"
Enter
Sleep 2s

# --- Hidden Teardown ---
Hide
# Type "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null"
# Enter
# Sleep 500ms
Show
