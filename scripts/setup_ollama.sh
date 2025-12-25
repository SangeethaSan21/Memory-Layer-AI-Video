#!/bin/bash
# scripts/setup_ollama.sh
# Task #1: Pull required Ollama models

set -e

echo "🤖 Setting up Ollama Models"
echo "============================"
echo ""

# Check if Ollama is installed
if ! command -v ollama &> /dev/null; then
    echo "❌ Ollama not found!"
    echo ""
    echo "Please install Ollama first:"
    echo "  macOS: brew install ollama"
    echo "  Linux: curl -fsSL https://ollama.com/install.sh | sh"
    echo "  Or visit: https://ollama.com/download"
    exit 1
fi

echo "✅ Ollama found: $(ollama --version)"
echo ""

# Start Ollama service (if not running)
echo "🔄 Checking Ollama service..."
if ! pgrep -x "ollama" > /dev/null; then
    echo "Starting Ollama service..."
    ollama serve > /dev/null 2>&1 &
    sleep 5
fi
echo "✅ Ollama service running"
echo ""

# Function to pull model with progress
pull_model() {
    local model=$1
    local description=$2
    
    echo "📥 Pulling $model ($description)..."
    echo "   This may take 10-30 minutes depending on your connection..."
    
    if ollama pull "$model"; then
        echo "✅ $model downloaded successfully"
        
        # Get model info
        echo "   Model info:"
        ollama show "$model" --modelfile | head -n 5 | sed 's/^/   /'
    else
        echo "❌ Failed to download $model"
        return 1
    fi
    
    echo ""
}

# Pull models
echo "📦 Required Models for Creative Memory Layer:"
echo "   1. qwen2.5:14b    - Main reasoning & planning (8.5GB)"
echo "   2. qwen2-vl:7b    - Vision QA & validation (4.7GB)"
echo "   3. llama3.2:3b    - Fast simple tasks (2GB)"
echo ""
echo "Total download: ~15GB"
echo ""

read -p "Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

echo ""
echo "Starting downloads..."
echo "================================================"
echo ""

# Pull each model
pull_model "qwen2.5:14b" "Main reasoning engine"
pull_model "qwen2-vl:7b" "Vision & QA"
pull_model "llama3.2:3b" "Fast tasks"

# Summary
echo "================================================"
echo "✅ All models downloaded successfully!"
echo "================================================"
echo ""
echo "📊 Installed models:"
ollama list
echo ""
echo "🧪 Test the models:"
echo "   ollama run qwen2.5:14b"
echo "   ollama run qwen2-vl:7b"
echo "   ollama run llama3.2:3b"
echo ""
echo "🔧 Configure in .env:"
echo "   OLLAMA_BASE_URL=http://localhost:11434"
echo ""