# 🌌 Antigravity Kit

**Antigravity Kit** is a high-performance, modular AI agent framework designed for advanced agentic coding. It extends standard AI capabilities with 20+ specialized personas, 36+ domain-specific skills, and automated validation workflows.

---

## 📋 Requirements

To use the Antigravity Kit effectively, ensure you have the following installed:

1.  **AI Workspace**: A compatible agentic IDE (like Cursor or VS Code with agentic extensions).
2.  **Ollama (Optional but Recommended)**: For local inference of specialized models like `gpt-oss:120b:cloud`.
3.  **Python 3.10+**: Required for running master validation scripts (`checklist.py`, `verify_all.py`).
4.  **Shell Access**: `bash` (Linux/macOS/Git Bash) or `PowerShell` (Windows).

---

## 🚀 How to Use

Once the kit is integrated into your project, you can interact with it using slash commands or by mentioning specialized agents:

### 1. Slash Commands
- `/plan`: Create a structured implementation plan using the **Project Planner**.
- `/orchestrate`: Coordinate multiple specialists for complex features.
- `/debug`: Activate the **Debugger** for systematic root cause analysis.
- `/status`: Check the current project health and task progress.

### 2. Specialized Agents
Mention an agent (e.g., `@orchestrator` or `@frontend-specialist`) to apply their specific rules and domain knowledge.

---

## 🛠️ Implementing `ag-global`

The `ag-global` script is the bootstrap mechanism that links your project to the Antigravity master repository and ensures all specialists are active.

### How to Run it:
- **Windows (PowerShell)**:
  ```powershell
  ./.agent/scripts/ag-global.ps1
  ```
- **Linux/macOS/Git Bash**:
  ```bash
  ./.agent/scripts/ag-global.sh
  ```

### What it Does (Uses):
1.  **Ollama Verification**: Checks if your local model server is running and offers to launch it if not.
2.  **Symlink Creation**: Creates a directory junction (symlink) between your project's `.agent` folder and the master Antigravity source. This ensures you always have the latest specialist rules.
3.  **Standalone Fallback**: If Symlink permissions are denied, it automatically switches to **Standalone Mode** by copying the necessary files.
4.  **Environment Sync**: Refreshes your local agent configurations and workflows to match the latest standards.

---

## 🏗️ Architecture at a Glance

- **Agents**: Role-based personas (Frontend, Backend, Security, etc.).
- **Skills**: Modular knowledge (React, API Design, SEO, etc.).
- **Workflows**: Preset procedures for standard tasks like deployment or testing.
- **Scripts**: Python-based validation tools to ensure code quality and security.

---

> [!TIP]
> Always run `/handshake` after a fresh `ag-global` implementation to verify your specialists are responding correctly.
