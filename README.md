# Shell Scripting Fundamentals: DevOps Bootcamp

Welcome to your first practical lab on Shell Scripting. This repository contains a series of progressive tasks designed to teach you script execution mechanics, variable scopes, user data handling, file validation, and automated logic checks.

---

## 🚀 Getting Started

Before starting the tasks, ensure you are operating within a Linux/Unix environment (or WSL on Windows) with Bash installed.

### Global Workspace Setup
Clone this repository to your local machine and navigate into the workspace:
```bash
git clone <your-repo-url>
cd <your-repo-folder>
```

---

## 📂 Lab Tasks Overview

### 🛠️ Task 1: Your First Script
**Objective:** Learn script initiation, structural shebang definitions, and execution permissions.

1. Create a script named `hello.sh`:
   ```bash
   touch hello.sh
   ```
2. Open the file and add the following structural block:
   ```bash
   #!/bin/bash
   echo "Hello, DevOps!"
   ```
3. Grant execution privileges and run the script:
   ```bash
   chmod +x hello.sh
   ./hello.sh
   ```

> 📝 **Documentation Challenge:** 
> What happens if you completely remove the shebang (`#!/bin/bash`) line? Document your findings regarding script execution behavior when executing via `./hello.sh` versus explicit execution (`bash hello.sh`).

---

### 📦 Task 2: Working with Variables
**Objective:** Understand local shell variables and the distinct behaviors of string quote types.

1. Create a file named `variables.sh`.
2. Define a variable for your **NAME** and your **ROLE** (e.g., `"DevOps Engineer"`).
3. Format the script to print exactly: `Hello, I am <NAME> and I am a <ROLE>`
4. Test the difference between quoting behaviors:
   * **Double Quotes (`" "`)**: `echo "Hello, I am $NAME..."`
   * **Single Quotes (`' '`)**: `echo 'Hello, I am $NAME...'`

> 📝 **Documentation Challenge:** 
> Explain the structural difference between single quotes and double quotes in Bash variable expansion.

---

### 📥 Task 3: User Input via `read`
**Objective:** Design interactive command-line environments by capturing real-time terminal inputs.

1. Create an interactive script named `greet.sh`.
2. Use the `read` command to prompt for data:
   * Ask the user for their name.
   * Ask the user for their favorite DevOps tool.
3. Output the combined payload string: `Hello <name>, your favourite tool is <tool>`

---

### 🔀 Task 4: Conditional `if-else` Logic
**Objective:** Manage script branching using numerical indicators and file-system validation flags.

#### Part A: Numeric Validation (`check_number.sh`)
* Capture an integer input from a user prompt.
* Process the number through an `if-elif-else` evaluation chain.
* Output whether the entered value is **positive**, **negative**, or **zero**.

#### Part B: File System Verification (`file_check.sh`)
* Prompt the user to type out a target filename or file path.
* Use the exact file test operator (`-f`) to query the workspace.
* Print a clear confirmation message if the file is found, or an alert if it does not exist.

---

### ⚙️ Task 5: Comprehensive Automation Challenge
**Objective:** Synthesize variables, conditional matching, user input validation, and native systemctl commands.

Create a robust automation script named `server_check.sh` that implements the following production flow logic:

```text
[ Start ] ──> Define Service Variable (e.g., name="nginx")
              └──> User Status Request Prompt? (y/n)
                    ├──> If "y" ──> Execute: sudo systemctl status \$name
                    └──> If "n" ──> Print: "Skipped."
