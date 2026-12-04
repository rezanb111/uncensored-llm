# Uncensored LLM

Open WebUI + Ollama with **huihui_ai/qwen3.5-abliterated:27b** (uncensored).

## Image

```
ghcr.io/rezanb111/uncensored-llm:latest
```

## Run

```bash
docker run -d --gpus all \
  -p 3000:8080 \
  -v ollama:/root/.ollama \
  -v openwebui:/app/backend/data \
  --name llm \
  ghcr.io/rezanb111/uncensored-llm:latest
```

Then open http://localhost:3000

### Change model

```bash
docker run -d --gpus all \
  -e MODEL=your/model:tag \
  -p 3000:8080 \
  -v ollama:/root/.ollama \
  -v openwebui:/app/backend/data \
  --name llm \
  ghcr.io/rezanb111/uncensored-llm:latest
```

## Build locally

```bash
docker build -t uncensored-llm .
```
