#!/bin/bash
# Create GitHub Issues for Memory Layer AI Video Project

REPO="Jayanth1224/Memory-Layer-AI-Video"

# Create labels first
gh label create "P0" --description "Critical priority" --color "d73a4a" -R $REPO 2>/dev/null || true
gh label create "P1" --description "High priority" --color "fbca04" -R $REPO 2>/dev/null || true
gh label create "P2" --description "Medium priority" --color "0e8a16" -R $REPO 2>/dev/null || true
gh label create "infrastructure" --description "Infrastructure and setup" --color "d4c5f9" -R $REPO 2>/dev/null || true
gh label create "backend" --description "Backend development" --color "1d76db" -R $REPO 2>/dev/null || true
gh label create "frontend" --description "Frontend development" --color "5319e7" -R $REPO 2>/dev/null || true
gh label create "semantic-brain" --description "Knowledge Graph component" --color "006b75" -R $REPO 2>/dev/null || true
gh label create "structural-director" --description "Agentic orchestration" --color "b60205" -R $REPO 2>/dev/null || true
gh label create "asset-bank" --description "Asset management" --color "c5def5" -R $REPO 2>/dev/null || true
gh label create "hybrid-engine" --description "Rendering engine" --color "ff7619" -R $REPO 2>/dev/null || true
gh label create "qa-system" --description "Quality assurance" --color "0052cc" -R $REPO 2>/dev/null || true
gh label create "agents" --description "LangGraph agents" --color "fef2c0" -R $REPO 2>/dev/null || true
gh label create "replicate" --description "Replicate workflows" --color "e99695" -R $REPO 2>/dev/null || true
gh label create "monitoring" --description "Observability" --color "bfdadc" -R $REPO 2>/dev/null || true
gh label create "llm" --description "LLM integration" --color "d876e3" -R $REPO 2>/dev/null || true
gh label create "database" --description "Database related" --color "fbca04" -R $REPO 2>/dev/null || true
gh label create "storage" --description "Storage systems" --color "c2e0c6" -R $REPO 2>/dev/null || true
gh label create "rendering" --description "Video rendering" --color "f9d0c4" -R $REPO 2>/dev/null || true
gh label create "testing" --description "Testing and QA" --color "d4c5f9" -R $REPO 2>/dev/null || true
gh label create "documentation" --description "Docs and guides" --color "0075ca" -R $REPO 2>/dev/null || true
gh label create "api" --description "API development" --color "7057ff" -R $REPO 2>/dev/null || true
gh label create "brand" --description "Brand compliance" --color "008672" -R $REPO 2>/dev/null || true
gh label create "data-models" --description "Data models" --color "cfd3d7" -R $REPO 2>/dev/null || true

echo "Labels created!"

# Issue 1
gh issue create -R $REPO \
  --title "Task #1: Project Scaffolding & Dev Environment" \
  --label "P0,infrastructure" \
  --body "## Description
Set up monorepo structure, development environment, and CI/CD pipeline.

## Phase
Foundation (Week 1-3)

## Dependencies
None

## Acceptance Criteria
- [ ] Monorepo structure with \`backend/\`, \`frontend/\`, \`workers/\`, \`shared/\` directories
- [ ] Docker Compose for local development (Neo4j, Redis, MinIO, Langfuse)
- [ ] Python environment with Poetry/uv, Node environment with pnpm
- [ ] Ollama setup with model pull scripts
- [ ] Pre-commit hooks (ruff, black, prettier, eslint)
- [ ] GitHub Actions for linting and testing
- [ ] README with setup instructions

## Estimated Effort
Small (S)"

echo "Issue 1 created"

# Issue 2
gh issue create -R $REPO \
  --title "Task #2: Langfuse Monitoring Setup" \
  --label "P0,monitoring,infrastructure" \
  --body "## Description
Deploy self-hosted Langfuse for agent tracing and observability.

## Phase
Foundation (Week 1-3)

## Dependencies
Task #1

## Acceptance Criteria
- [ ] Langfuse deployed via Docker Compose
- [ ] LangGraph callback handler integration
- [ ] Trace visualization for agent workflows
- [ ] Token usage tracking per model
- [ ] Latency metrics dashboard
- [ ] Documentation for accessing traces

## Estimated Effort
Small (S)"

echo "Issue 2 created"

# Issue 3
gh issue create -R $REPO \
  --title "Task #3: Core Data Models & Pydantic Schemas" \
  --label "P0,backend,data-models" \
  --body "## Description
Define the Video Object Schema and all supporting Pydantic models.

## Phase
Foundation (Week 1-3)

## Dependencies
Task #1

## Acceptance Criteria
- [ ] \`ProjectConfig\` schema (aspect_ratio, frame_rate, brand_palette)
- [ ] \`Character\` schema (id, name, lora_url, reference_images, pronouns)
- [ ] \`Scene\` schema (id, duration, render_mode, precondition, postcondition)
- [ ] \`TimelineEntry\` schema (scene, camera, audio, elements)
- [ ] \`BrandGuidelines\` schema (colors, fonts, logos)
- [ ] Full \`VideoProject\` schema combining all above
- [ ] JSON schema export for LLM structured outputs

## Estimated Effort
Medium (M)"

echo "Issue 3 created"

# Issue 4
gh issue create -R $REPO \
  --title "Task #4: Ollama LLM Integration" \
  --label "P0,backend,llm" \
  --body "## Description
Set up Ollama with required models and create Python wrapper.

## Phase
Foundation (Week 1-3)

## Dependencies
Task #1

## Acceptance Criteria
- [ ] Ollama installed and configured
- [ ] Models pulled: qwen2.5:14b, qwen2-vl:7b, llama3.2:3b
- [ ] Python client wrapper with async support
- [ ] Model routing logic (task → appropriate model)
- [ ] Structured output parsing with Pydantic
- [ ] Retry logic for failed generations
- [ ] Unit tests for all LLM operations

## Estimated Effort
Medium (M)"

echo "Issue 4 created"

# Issue 5
gh issue create -R $REPO \
  --title "Task #5: Knowledge Graph Infrastructure (Neo4j)" \
  --label "P0,semantic-brain,database" \
  --body "## Description
Set up Neo4j database with entity schemas and basic CRUD operations.

## Phase
Semantic Brain (Week 4-6)

## Dependencies
Task #1

## Acceptance Criteria
- [ ] Neo4j deployed via Docker Compose
- [ ] Entity node types: Character, Prop, Location, Event
- [ ] Relationship types: LOCATED_IN, HOLDS, WEARS, INTERACTS_WITH
- [ ] Python driver wrapper with async support
- [ ] Basic CRUD operations for entities and relationships
- [ ] Query helpers for state retrieval
- [ ] Unit tests for all graph operations

## Estimated Effort
Medium (M)"

echo "Issue 5 created"

# Issue 6
gh issue create -R $REPO \
  --title "Task #6: Entity Extraction Agent" \
  --label "P0,semantic-brain,agents" \
  --body "## Description
Build LangGraph agent that extracts entities from scripts and populates the Knowledge Graph.

## Phase
Semantic Brain (Week 4-6)

## Dependencies
Task #3, Task #4, Task #5

## Acceptance Criteria
- [ ] LangGraph agent with Ollama (Qwen 2.5 14B) backend
- [ ] Langfuse tracing integration
- [ ] Prompt engineering for entity extraction
- [ ] Structured output enforcement via Pydantic
- [ ] Automatic Knowledge Graph population
- [ ] Conflict detection and resolution flow
- [ ] F1 score > 0.90 on test scripts

## Estimated Effort
Large (L)"

echo "Issue 6 created"

# Issue 7
gh issue create -R $REPO \
  --title "Task #7: State Tracking System" \
  --label "P0,semantic-brain" \
  --body "## Description
Implement dynamic state updates as narrative progresses.

## Phase
Semantic Brain (Week 4-6)

## Dependencies
Task #5, Task #6

## Acceptance Criteria
- [ ] State transition detection from script events
- [ ] Automatic relationship updates
- [ ] State history/versioning for rollback
- [ ] Query API: \"Get world state at Scene N\"
- [ ] State propagation: Scene N → Scene N+1
- [ ] Integration tests with multi-scene scenarios

## Estimated Effort
Medium (M)"

echo "Issue 7 created"

# Issue 8
gh issue create -R $REPO \
  --title "Task #8: Planner Agent (Scene Decomposition)" \
  --label "P0,structural-director,agents" \
  --body "## Description
LangGraph agent that decomposes high-level requests into scene sequences.

## Phase
Structural Director (Week 7-9)

## Dependencies
Task #3, Task #4

## Acceptance Criteria
- [ ] Input: User prompt + optional script
- [ ] Output: Ordered list of scenes with narrative logic
- [ ] Scene duration estimation
- [ ] Render mode suggestion (code_first vs diffusion)
- [ ] Integration with Knowledge Graph
- [ ] Critique/revision loop for quality
- [ ] Test with 5+ explainer scenarios

## Estimated Effort
Large (L)"

echo "Issue 8 created"

# Issue 9
gh issue create -R $REPO \
  --title "Task #9: JSON State Manager" \
  --label "P0,structural-director" \
  --body "## Description
Generate complete Video Object Schema JSON for each scene.

## Phase
Structural Director (Week 7-9)

## Dependencies
Task #3, Task #8

## Acceptance Criteria
- [ ] Full JSON generation per scene
- [ ] Precondition/postcondition propagation
- [ ] Schema validation before output
- [ ] Error handling with repair prompts
- [ ] 100% schema compliance rate

## Estimated Effort
Medium (M)"

echo "Issue 9 created"

# Issue 10
gh issue create -R $REPO \
  --title "Task #10: Asset Bank - Storage Layer" \
  --label "P0,asset-bank,storage" \
  --body "## Description
Object storage system for LoRAs, reference images, and brand assets.

## Phase
Asset Bank (Week 10-11)

## Dependencies
Task #1

## Acceptance Criteria
- [ ] MinIO integration for file storage
- [ ] Asset metadata database (SQLite)
- [ ] Upload API with validation
- [ ] Tag-based organization
- [ ] Version control for assets
- [ ] Pre-signed URLs for Replicate access

## Estimated Effort
Medium (M)"

echo "Issue 10 created"

# Issue 11
gh issue create -R $REPO \
  --title "Task #11: Asset Bank - LoRA Manager" \
  --label "P1,asset-bank" \
  --body "## Description
Manage Style and Character LoRAs with automatic loading.

## Phase
Asset Bank (Week 10-11)

## Dependencies
Task #10

## Acceptance Criteria
- [ ] LoRA registration API
- [ ] Project-to-LoRA mapping
- [ ] URL generation for Replicate injection
- [ ] LoRA preview generation via Replicate

## Estimated Effort
Medium (M)"

echo "Issue 11 created"

# Issue 12
gh issue create -R $REPO \
  --title "Task #12: Asset Bank - Brand Guidelines" \
  --label "P1,asset-bank,brand" \
  --body "## Description
Store and enforce brand guidelines as immutable constants.

## Phase
Asset Bank (Week 10-11)

## Dependencies
Task #10

## Acceptance Criteria
- [ ] Brand palette definition (hex codes)
- [ ] Font file storage
- [ ] Logo SVG storage
- [ ] Brand validation API
- [ ] CSS variable export for Remotion

## Estimated Effort
Small (S)"

echo "Issue 12 created"

# Issue 13
gh issue create -R $REPO \
  --title "Task #13: Asset Bank - IP-Adapter Integration" \
  --label "P1,asset-bank" \
  --body "## Description
Store and manage canonical reference images for IP-Adapter.

## Phase
Asset Bank (Week 10-11)

## Dependencies
Task #10, Task #11

## Acceptance Criteria
- [ ] Reference image upload with face detection
- [ ] Character-to-reference mapping
- [ ] Quality scoring
- [ ] URL generation for Replicate FaceID

## Estimated Effort
Medium (M)"

echo "Issue 13 created"

# Issue 14
gh issue create -R $REPO \
  --title "Task #14: Replicate Workflow - Text-to-Image" \
  --label "P0,hybrid-engine,replicate" \
  --body "## Description
Create and deploy custom ComfyUI workflow for styled image generation.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #10

## Acceptance Criteria
- [ ] ComfyUI workflow: FLUX/SDXL + Style LoRA
- [ ] Cog packaging with input schema
- [ ] Deploy to Replicate
- [ ] Python client wrapper
- [ ] LoRA injection support
- [ ] Test with 10+ prompts

## Estimated Effort
Large (L)"

echo "Issue 14 created"

# Issue 15
gh issue create -R $REPO \
  --title "Task #15: Replicate Workflow - Image-to-Video" \
  --label "P0,hybrid-engine,replicate" \
  --body "## Description
Create workflow for animating static images with consistency.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #14

## Acceptance Criteria
- [ ] ComfyUI workflow: SVD/AnimateDiff + IP-Adapter
- [ ] Motion prompt support
- [ ] Duration control (2-8 seconds)
- [ ] Deploy to Replicate
- [ ] Python client wrapper

## Estimated Effort
Large (L)"

echo "Issue 15 created"

# Issue 16
gh issue create -R $REPO \
  --title "Task #16: Replicate Workflow - Video-to-Video" \
  --label "P1,hybrid-engine,replicate" \
  --body "## Description
Apply neural stylization to Manim/Remotion output.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #14, Task #15

## Acceptance Criteria
- [ ] ComfyUI workflow with ControlNet (depth/canny)
- [ ] Low denoising (0.3-0.5) for structure preservation
- [ ] Style prompt injection
- [ ] Deploy to Replicate

## Estimated Effort
Medium (M)"

echo "Issue 16 created"

# Issue 17
gh issue create -R $REPO \
  --title "Task #17: Replicate Workflow - Face Consistent Generation" \
  --label "P1,hybrid-engine,replicate" \
  --body "## Description
Character generation with IP-Adapter FaceID anchoring.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #13, Task #14

## Acceptance Criteria
- [ ] ComfyUI workflow with FaceID node
- [ ] Multi-reference support
- [ ] Character LoRA injection
- [ ] Deploy to Replicate

## Estimated Effort
Medium (M)"

echo "Issue 17 created"

# Issue 18
gh issue create -R $REPO \
  --title "Task #18: Hybrid Engine - Manim Integration" \
  --label "P0,hybrid-engine,rendering" \
  --body "## Description
Generate and execute Manim code for data visualizations.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #9

## Acceptance Criteria
- [ ] LLM-powered Manim code generation
- [ ] Sandboxed Python execution
- [ ] Data viz templates (bar, line, pie)
- [ ] Brand color injection
- [ ] Error handling with code repair
- [ ] 100% text rendering accuracy

## Estimated Effort
Large (L)"

echo "Issue 18 created"

# Issue 19
gh issue create -R $REPO \
  --title "Task #19: Hybrid Engine - Remotion Integration" \
  --label "P1,hybrid-engine,rendering" \
  --body "## Description
React-based motion graphics for titles and kinetic typography.

## Phase
Hybrid Engine (Week 12-14)

## Dependencies
Task #9, Task #12

## Acceptance Criteria
- [ ] Remotion project setup
- [ ] Template library (title card, bullet list)
- [ ] CSS variable injection from brand
- [ ] JSON-to-component binding
- [ ] Video export pipeline

## Estimated Effort
Large (L)"

echo "Issue 19 created"

# Issue 20
gh issue create -R $REPO \
  --title "Task #20: QA System - Vision LLM Validation" \
  --label "P1,qa-system" \
  --body "## Description
Automated content validation using Qwen2-VL.

## Phase
QA System (Week 15-16)

## Dependencies
Task #4

## Acceptance Criteria
- [ ] Frame extraction from videos
- [ ] Vision LLM comparison vs. criteria
- [ ] Text accuracy validation (OCR)
- [ ] Pass/fail classification
- [ ] Integration with re-generation loop

## Estimated Effort
Medium (M)"

echo "Issue 20 created"

# Issue 21
gh issue create -R $REPO \
  --title "Task #21: QA System - Brand Compliance" \
  --label "P1,qa-system,brand" \
  --body "## Description
Automated brand guideline validation.

## Phase
QA System (Week 15-16)

## Dependencies
Task #12, Task #20

## Acceptance Criteria
- [ ] Color sampling and validation
- [ ] Logo detection
- [ ] Violation flagging with timestamps
- [ ] Correction suggestions

## Estimated Effort
Medium (M)"

echo "Issue 21 created"

# Issue 22
gh issue create -R $REPO \
  --title "Task #22: QA System - Character Consistency" \
  --label "P1,qa-system" \
  --body "## Description
Embedding-based character identity verification.

## Phase
QA System (Week 15-16)

## Dependencies
Task #13

## Acceptance Criteria
- [ ] Face extraction from frames
- [ ] Embedding generation (CLIP/ArcFace)
- [ ] Cosine similarity calculation
- [ ] Threshold-based pass/fail (>0.90)
- [ ] Drift alerts with frame timestamps

## Estimated Effort
Medium (M)"

echo "Issue 22 created"

# Issue 23
gh issue create -R $REPO \
  --title "Task #23: API Layer" \
  --label "P0,backend,api" \
  --body "## Description
FastAPI backend exposing all system capabilities.

## Phase
Foundation (Week 1-3)

## Dependencies
Task #6, Task #8, Task #9, Task #10

## Acceptance Criteria
- [ ] Project CRUD endpoints
- [ ] Script upload and entity extraction
- [ ] Scene planning and JSON generation
- [ ] Asset management endpoints
- [ ] Render job submission and status
- [ ] WebSocket for progress updates
- [ ] OpenAPI documentation

## Estimated Effort
Large (L)"

echo "Issue 23 created"

# Issue 24
gh issue create -R $REPO \
  --title "Task #24: Frontend - Project Dashboard" \
  --label "P2,frontend" \
  --body "## Description
Web interface for project management.

## Phase
Frontend

## Dependencies
Task #23

## Acceptance Criteria
- [ ] Project list and creation
- [ ] Script editor with entity highlighting
- [ ] Knowledge Graph visualization
- [ ] Scene timeline view
- [ ] Render queue and progress
- [ ] Video preview and download

## Estimated Effort
Large (L)"

echo "Issue 24 created"

# Issue 25
gh issue create -R $REPO \
  --title "Task #25: End-to-End Integration Testing" \
  --label "P0,testing" \
  --body "## Description
Full pipeline testing from script to final video.

## Phase
QA System (Week 15-16)

## Dependencies
All previous tasks

## Acceptance Criteria
- [ ] Test harness with 5+ scenarios
- [ ] Automated pipeline execution
- [ ] Quality metrics collection
- [ ] Regression testing framework
- [ ] Performance benchmarking

## Estimated Effort
Large (L)"

echo "Issue 25 created"

# Issue 26
gh issue create -R $REPO \
  --title "Task #26: Documentation & Deployment" \
  --label "P1,documentation" \
  --body "## Description
Comprehensive documentation and deployment setup.

## Phase
Polish (Week 15-16)

## Dependencies
Task #25

## Acceptance Criteria
- [ ] Architecture documentation
- [ ] API reference
- [ ] User guide
- [ ] Docker Compose production config
- [ ] Runbook for common issues

## Estimated Effort
Medium (M)"

echo "Issue 26 created"

echo ""
echo "✅ All 26 issues created successfully!"
echo "View issues at: https://github.com/Jayanth1224/Memory-Layer-AI-Video/issues"
