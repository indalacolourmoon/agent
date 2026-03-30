#!/bin/bash

# Antigravity Global Bootstrap Script (Bash/MINGW64)
# Source of Truth: C:\Users\admin\antigravity-master

MASTER_PATH="C:\Users\admin\antigravity-master"
OLLAMA_URL="http://localhost:11434/api/tags"

echo "🌌 Activating Antigravity Global Kit..."

# 1. Check for Ollama
if ! curl -s --head --request GET "$OLLAMA_URL" | grep "200 OK" > /dev/null; then
    echo "⚠️  Ollama is not detected at $OLLAMA_URL."
    read -p "❓ Would you like to launch Ollama now? (y/n): " launch_choice
    if [[ "$launch_choice" == "y" || "$launch_choice" == "Y" ]]; then
        echo "🚀 Launching Ollama (gpt-oss:120b:cloud)..."
        # Start in background if possible, or new terminal
        start ollama launch claude --model gpt-oss:120b:cloud
        echo "⏳ waiting for Ollama to initialize..."
        sleep 5
    else
        echo "⚠️  Proceeding without Ollama check. Specialists may be slower or fallback."
    fi
fi

# 2. Setup Project-Level Link
if [ -d ".agent" ] || [ -L ".agent" ]; then
    echo "ℹ️  .agent folder already exists. Refreshing link..."
    rm -rf .agent
fi

# Create Windows Directory Junction for best tool compatibility
if cmd //c mklink //D .agent "$MASTER_PATH" 2>/dev/null; then
    echo "✅ Antigravity Specialists linked successfully (Symlink)."
else
    echo "⚠️  Insufficient privileges for Symlink. Falling back to copy mode..."
    cp -r "$MASTER_PATH" ./.agent
    if [ $? -eq 0 ]; then
        echo "✅ Antigravity Specialists copied successfully (Standalone Mode)."
    else
        echo "❌ Error: Failed to activate specialists. Please check path: $MASTER_PATH"
    fi
fi

echo "🤖 Use '@orchestrator' or '/plan' to begin."
echo "🤝 Run '/handshake' to verify your Ollama bridge and specialists."
