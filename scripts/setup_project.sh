#!/bin/bash
# Task #1: Project Scaffolding Setup Script
# Run this in your project root directory

set -e  # Exit on error

echo "🚀 Setting up Creative Memory Layer - Task #1"
echo "================================================"

# 1. Create directory structure
echo ""
echo "📁 Creating directory structure..."

mkdir -p backend/src/agents
mkdir -p backend/src/memory
mkdir -p backend/src/models
mkdir -p backend/src/api
mkdir -p backend/tests/unit
mkdir -p backend/tests/integration
mkdir -p backend/scripts

mkdir -p frontend/src/components
mkdir -p frontend/src/pages
mkdir -p frontend/src/hooks
mkdir -p frontend/public

mkdir -p workers/render
mkdir -p workers/qa

mkdir -p shared/schemas
mkdir -p shared/types
mkdir -p shared/utils

mkdir -p docker
mkdir -p data/memory
mkdir -p data/assets
mkdir -p data/ollama_models

mkdir -p .github/workflows

echo "✅ Directory structure created"

# 2. Create root .gitignore
echo ""
echo "📝 Creating .gitignore..."

cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg
MANIFEST
venv/
env/
ENV/

# Node
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*
.pnpm-debug.log*
.next/
out/
dist/

# Environment
.env
.env.local
.env.*.local

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# Data
data/memory/*
!data/memory/.gitkeep
data/assets/*
!data/assets/.gitkeep
data/ollama_models/*
!data/ollama_models/.gitkeep

# Docker
docker-compose.override.yml

# OS
.DS_Store
Thumbs.db

# Testing
.pytest_cache/
.coverage
htmlcov/

# Logs
*.log
logs/
EOF

echo "✅ .gitignore created"

# 3. Create .gitkeep files for empty directories
echo ""
echo "📌 Creating .gitkeep files..."

touch data/memory/.gitkeep
touch data/assets/.gitkeep
touch data/ollama_models/.gitkeep

echo "✅ .gitkeep files created"

# 4. Create README.md
echo ""
echo "📄 Creating README.md..."

cat > README.md << 'EOF'
# Creative Memory Layer for AI Video

> Middleware architecture for consistent, production-ready AI video generation

## 🎯 Project Overview

The Creative Memory Layer solves the fundamental consistency problem in AI video generation by decoupling **"what exists" (state)** from **"what is shown" (generation)**.

### Core Components

1. **Semantic Brain**: Knowledge Graphs for narrative logic and entity relationships
2. **Structural Director**: JSON-based state management and agentic orchestration
3. **Asset Bank**: LoRAs, IP-Adapters, and brand guidelines for visual consistency

## 🏗️ Architecture

```
creative-memory-layer/
├── backend/          # Python FastAPI backend
├── frontend/         # Next.js dashboard
├── workers/          # Background job processors
├── shared/           # Shared schemas and types
├── docker/           # Docker configurations
└── data/             # Local data storage
```

## 🚀 Quick Start

### Prerequisites

- Docker & Docker Compose
- Python 3.11+
- Node.js 18+
- Ollama (for local LLM inference)

### Setup

1. Clone the repository:
```bash
git clone https://github.com/Jayanth1224/Memory-Layer-AI-Video.git
cd Memory-Layer-AI-Video
```

2. Run setup script:
```bash
bash scripts/setup.sh
```

3. Start services:
```bash
docker-compose up -d
```

4. Install dependencies:
```bash
# Backend
cd backend
poetry install

# Frontend
cd frontend
pnpm install
```

5. Pull Ollama models:
```bash
ollama pull qwen2.5:14b
ollama pull qwen2-vl:7b
ollama pull llama3.2:3b
```

## 📚 Documentation

- [Architecture Overview](docs/architecture.md)
- [API Documentation](docs/api.md)
- [Development Guide](docs/development.md)

## 🧪 Testing

```bash
# Backend tests
cd backend
pytest

# Frontend tests
cd frontend
pnpm test
```

## 📦 Tech Stack

| Component | Technology |
|-----------|------------|
| Agent Framework | LangGraph |
| LLM (Local) | Ollama (Qwen 2.5 14B, Qwen2-VL 7B) |
| Knowledge Graph | Neo4j |
| Monitoring | Langfuse |
| Asset Storage | MinIO |
| Code Rendering | Manim + Remotion |
| Diffusion | Replicate (ComfyUI workflows) |
| API | FastAPI |
| Frontend | Next.js |

## 📄 License

MIT

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md)
EOF

echo "✅ README.md created"

# 5. Create backend structure
echo ""
echo "🐍 Creating Python backend structure..."

cat > backend/pyproject.toml << 'EOF'
[tool.poetry]
name = "creative-memory-layer-backend"
version = "0.1.0"
description = "Backend for Creative Memory Layer AI Video"
authors = ["Your Name <you@example.com>"]

[tool.poetry.dependencies]
python = "^3.11"
fastapi = "^0.109.0"
uvicorn = {extras = ["standard"], version = "^0.27.0"}
pydantic = "^2.5.0"
langchain = "^0.1.0"
langgraph = "^0.0.20"
langfuse = "^2.0.0"
neo4j = "^5.16.0"
redis = "^5.0.1"
boto3 = "^1.34.0"  # For MinIO/S3
httpx = "^0.26.0"
python-dotenv = "^1.0.0"

[tool.poetry.group.dev.dependencies]
pytest = "^7.4.0"
pytest-asyncio = "^0.21.0"
pytest-cov = "^4.1.0"
black = "^24.1.0"
ruff = "^0.1.0"
mypy = "^1.8.0"

[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"

[tool.black]
line-length = 100
target-version = ['py311']

[tool.ruff]
line-length = 100
target-version = "py311"

[tool.pytest.ini_options]
testpaths = ["tests"]
python_files = "test_*.py"
python_functions = "test_*"
EOF

cat > backend/README.md << 'EOF'
# Backend

Python FastAPI backend for Creative Memory Layer.

## Setup

```bash
poetry install
poetry shell
```

## Run

```bash
uvicorn src.api.main:app --reload
```

## Test

```bash
pytest
```
EOF

echo "✅ Backend structure created"

# 6. Create frontend structure
echo ""
echo "⚛️  Creating Next.js frontend structure..."

cat > frontend/package.json << 'EOF'
{
  "name": "creative-memory-layer-frontend",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "test": "jest"
  },
  "dependencies": {
    "next": "^14.0.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@types/node": "^20.10.0",
    "@types/react": "^18.2.0",
    "eslint": "^8.55.0",
    "eslint-config-next": "^14.0.0",
    "typescript": "^5.3.0",
    "prettier": "^3.1.0"
  }
}
EOF

cat > frontend/README.md << 'EOF'
# Frontend

Next.js dashboard for Creative Memory Layer.

## Setup

```bash
pnpm install
```

## Run

```bash
pnpm dev
```

Open http://localhost:3000
EOF

echo "✅ Frontend structure created"

# 7. Create shared schemas
echo ""
echo "📦 Creating shared schemas..."

cat > shared/schemas/character.py << 'EOF'
"""
Character schema - shared between backend and workers
"""
from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import datetime


class CharacterMemory(BaseModel):
    """Character entity in memory layer"""
    
    name: str
    species: Optional[str] = None
    breed: Optional[str] = None
    full_description: str = ""
    
    # Visual
    default_clothing: dict = Field(default_factory=dict)
    accessories: List[str] = Field(default_factory=list)
    
    # References
    lora_url: Optional[str] = None
    reference_images: List[str] = Field(default_factory=list)
    
    # Metadata
    created_at: datetime = Field(default_factory=datetime.now)
    appearances_count: int = 0
    
    class Config:
        arbitrary_types_allowed = True
EOF

echo "✅ Shared schemas created"

# 8. Create environment template
echo ""
echo "🔐 Creating .env.example..."

cat > .env.example << 'EOF'
# Backend
BACKEND_PORT=8000
BACKEND_HOST=0.0.0.0

# Neo4j
NEO4J_URI=bolt://localhost:7687
NEO4J_USER=neo4j
NEO4J_PASSWORD=your_password_here

# Redis
REDIS_URL=redis://localhost:6379

# MinIO
MINIO_ENDPOINT=localhost:9000
MINIO_ACCESS_KEY=minioadmin
MINIO_SECRET_KEY=minioadmin
MINIO_BUCKET=creative-memory

# Langfuse
LANGFUSE_PUBLIC_KEY=pk-lf-xxx
LANGFUSE_SECRET_KEY=sk-lf-xxx
LANGFUSE_HOST=http://localhost:3001

# Ollama
OLLAMA_BASE_URL=http://localhost:11434

# Replicate
REPLICATE_API_TOKEN=your_token_here

# Environment
ENV=development
LOG_LEVEL=INFO
EOF

echo "✅ .env.example created"

# 9. Summary
echo ""
echo "================================================"
echo "✅ Task #1 Setup Complete!"
echo "================================================"
echo ""
echo "📁 Directory structure created"
echo "📝 Configuration files created"
echo "🐍 Python backend initialized"
echo "⚛️  Next.js frontend initialized"
echo "📦 Shared schemas created"
echo ""
echo "📋 Next Steps:"
echo "1. Copy .env.example to .env and fill in values"
echo "2. Run: bash scripts/setup_docker.sh"
echo "3. Run: bash scripts/setup_ollama.sh"
echo "4. Install dependencies (Poetry, pnpm)"
echo ""