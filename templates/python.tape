# VHS Template: Python Project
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
# Set up the environment and install the project.
Hide
Type "cd /path/to/project"
Enter
Sleep 500ms

# Option A: Install in editable mode (if pyproject.toml or setup.py exists)
Type "pip install -e . --quiet 2>&1 | tail -1"
Enter
Sleep 10s

# Option B: Create a venv and install requirements
# Type "python -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt --quiet 2>&1 | tail -1"
# Enter
# Sleep 10s

# If the project is a server, start it in the background:
# Type "python -m my_project serve >/dev/null 2>&1 &"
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

# Show CLI help
Type "my-project --help"
Enter
Sleep 2s

# Demonstrate core feature
Type "my-project analyze data.csv"
Enter
Sleep 1.5s

# Show another feature
Type "my-project export --format json"
Enter
Sleep 2s

# Interactive Python usage (if it's a library)
# Type "python -c \"import my_project; print(my_project.demo())\""
# Enter
# Sleep 1.5s

# Closing comment
Type "# Built with Python"
Enter
Sleep 2s

# --- Hidden Teardown ---
Hide
# Type "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null"
# Enter
# Type "deactivate 2>/dev/null"
# Enter
# Sleep 500ms
Show
