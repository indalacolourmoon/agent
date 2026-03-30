---
description: System Diagnostic Handshake. Verifies Ollama connectivity, specialist routing, and skill access.
---

# /handshake - System Diagnostic Workflow

Use this command to verify that your Antigravity specialists and skills are correctly wired to your local Ollama model.

## Protocol

### 1. Pre-Flight Check (Ollama)
- **Action**: Verify `http://localhost:11434/api/tags` returns a 200 OK.
- **Goal**: Ensure the primary intelligence bridge is active.

### 2. Specialist Roll Call (Dry Run - Default)
Unless the `--write` flag is provided, execute a simulated orchestration:

- **@orchestrator**: "I am the master coordinator. I see the specialist library at `C:\Users\admin\antigravity-master`."
- **@frontend-specialist**: "I am active. I can read the `brand-identity` tokens (Primary: [INSERT TOKEN])."
- **@test-engineer**: "I am active. I am ready to generate Vitest/Jest suites using `testing-patterns`."
- **@security-auditor**: "I am active. I am monitoring for OWASP vulnerabilities."

### 3. Artifact Generation (Optional: --write)
If `/handshake --write` is called, generate the following file to prove write access:

#### [NEW] [SystemDiagnostic.md](SystemDiagnostic.md)
```markdown
# Antigravity Handshake Report
- **Timestamp**: [CURRENT_DATETIME]
- **Model**: gpt-oss:120b:cloud
- **Connectivity**: [PASS/FAIL]
- **Specialists Verified**: 20/20
- **Skills Verified**: 43/43
```

---

## Instructions for the AI

1. Respond as the **Orchestrator**.
2. Briefly summarize the status of the Ollama bridge.
3. Announce the "Ready" state of the primary specialists.
4. If no flags, end with: "✅ System Handshake Complete (Dry Run). All systems go."
5. If `--write` provided, create `SystemDiagnostic.md` and report success.
