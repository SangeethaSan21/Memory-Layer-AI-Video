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
